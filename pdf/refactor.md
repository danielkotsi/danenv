# Refactor Reference: Services, Repos, and Adapters

This document is a practical reference for refactoring this codebase toward cleaner separation between:

- `domain` (business concepts and interfaces)
- `app` (use-cases/services and orchestration)
- `infra` (adapters: HTTP, DB, OAuth clients, session/cookies, realtime)

## Why Refactor

The project already has a strong base, but a few responsibilities are mixed:

- App services still leak infra details in places.
- Some handlers call repositories directly instead of app services.
- Some repositories include business rules or response/presentation formatting.
- The main app container is too broad, so handlers receive much more than they need.

The goal is to make app services the center of all business workflows and keep infra adapters focused on transport/persistence.

---

## Target Dependency Direction

Keep this rule strict:

`domain <- app <- infra`

- `domain` has entities and repository/service interfaces.
- `app` depends on domain interfaces and shared providers.
- `infra` implements domain/app interfaces.
- `app` must never import a concrete infra package.

---

## Service Design in `internal/app`

Instead of one large `app.Services` with direct repo leaks (for example `ChatRepo`), use feature services.

### 1) App Composition Container

```go
// internal/app/services.go (target shape)
package app

type Services struct {
	User         UserService
	Topic        TopicService
	Comment      CommentService
	Category     CategoryService
	Vote         VoteService
	OAuth        OAuthService
	Activity     ActivityService
	Chat         ChatService
	Notification NotificationService
}

type Dependencies struct {
	Repos Repositories
	Ports Ports
}

type Repositories struct {
	User         user.Repository
	Topic        topic.Repository
	Comment      comment.Repository
	Category     category.Repository
	Vote         vote.Repository
	OAuth        oauth.Repository
	Activity     activity.Repository
	Chat         chat.Repository
	Notification notification.Repository
}

type Ports struct {
	IDGen          uuid.Provider
	PasswordHasher bcrypt.Provider
	Notifier       notificationapp.Publisher
}

func NewServices(d Dependencies) Services {
	return Services{
		User:         userapp.NewService(d.Repos.User, d.Ports.IDGen, d.Ports.PasswordHasher),
		Topic:        topicapp.NewService(d.Repos.Topic, d.Repos.Comment, d.Repos.Category),
		Comment:      commentapp.NewService(d.Repos.Comment),
		Category:     categoryapp.NewService(d.Repos.Category),
		Vote:         voteapp.NewService(d.Repos.Vote),
		OAuth:        oauthapp.NewService(d.Repos.OAuth, d.Ports.IDGen),
		Activity:     activityapp.NewService(d.Repos.Activity),
		Chat:         chatapp.NewService(d.Repos.Chat, d.Repos.User, d.Ports.IDGen),
		Notification: notificationapp.NewService(d.Repos.Notification, d.Ports.Notifier),
	}
}
```

### 2) Feature Service Example (`user`)

```go
// internal/app/user/service.go
package userapp

type Service struct {
	Commands Commands
	Queries  Queries
}

type Commands struct {
	Register usercommands.UserRegisterRequestHandler
}

type Queries struct {
	LoginByEmail    userqueries.UserLoginEmailRequestHandler
	LoginByUsername userqueries.UserLoginUsernameRequestHandler
	GetAllUsers     userqueries.GetAllUsersRequestHandler
}

func NewService(repo user.Repository, ids uuid.Provider, hash bcrypt.Provider) Service {
	return Service{
		Commands: Commands{
			Register: usercommands.NewUserRegisterHandler(repo, ids, hash),
		},
		Queries: Queries{
			LoginByEmail:    userqueries.NewUserLoginEmailHandler(repo, hash),
			LoginByUsername: userqueries.NewUserLoginUsernameHandler(repo, hash),
			GetAllUsers:     userqueries.NewGetAllUsersRequestHandler(repo),
		},
	}
}
```

### 3) Handler Injection Becomes Narrow

```go
// before (too broad): handler has full app.Services
// after: handler depends only on userapp.Service or even narrower interface

type Handler struct {
	User userapp.Service
}

func (h *Handler) LoginEmail(...) {
	user, err := h.User.Queries.LoginByEmail.Handle(ctx, req)
	...
}
```

---

## Adapter Model (Recommended)

Use explicit ports/adapters per direction.

### Inbound adapters

- HTTP handlers
- WebSocket handlers
- SSE streaming handlers

Responsibility: parse transport input, call app service, map output to transport response.

### Outbound adapters

- SQLite repositories
- OAuth provider clients
- Session/cookie store
- Realtime publisher

Responsibility: implement interfaces required by app/domain.

---

## What Should Move Out of Repositories

Repositories should focus on persistence. Move these out:

- Business decisions (example: vote toggle behavior)
- ID generation policy (example: create chat ID in app service)
- Presentation formatting (example: date string formatting for API responses)

### Example: Vote rule in app service

```go
package voteapp

type Store interface {
	GetExistingReaction(ctx context.Context, userID string, target vote.Target) (int, bool, error)
	UpsertVote(ctx context.Context, userID string, target vote.Target, reaction int) error
	DeleteVote(ctx context.Context, userID string, target vote.Target) error
}

type Service struct {
	store Store
}

func (s Service) CastVote(ctx context.Context, userID string, target vote.Target, reaction int) error {
	current, exists, err := s.store.GetExistingReaction(ctx, userID, target)
	if err != nil {
		return err
	}
	if exists && current == reaction {
		return s.store.DeleteVote(ctx, userID, target)
	}
	return s.store.UpsertVote(ctx, userID, target, reaction)
}
```

---

## Notification Service Split (Example)

Separate DB writes from delivery.

```go
type NotificationRepo interface {
	Create(ctx context.Context, n *notification.Notification) error
}

type NotificationPublisher interface {
	PublishToUser(ctx context.Context, userID string, n *notification.Notification) error
}

type NotificationService struct {
	repo NotificationRepo
	pub  NotificationPublisher
}

func (s NotificationService) CreateAndPublish(ctx context.Context, n *notification.Notification) error {
	if err := s.repo.Create(ctx, n); err != nil {
		return err
	}
	return s.pub.PublishToUser(ctx, n.UserID, n)
}
```

`infra/storage/notifications` can implement `NotificationRepo`, and an SSE/WS adapter can implement `NotificationPublisher`.

---

## Practical Refactor Order (Low-Risk)

1. Create app feature services and narrow handler dependencies.
2. Move chat handlers/WS flows to call app chat service (remove direct repo use).
3. Move vote business rule from repo to app vote service.
4. Split notification orchestration (app) from notification adapters (infra).
5. Remove formatting logic from repos and move to response mappers.
6. Add a composition root (`bootstrap`) for wiring all adapters/services.

This order keeps the app running while progressively improving boundaries.

---

## Quick Checklist

- [ ] App imports no concrete infra package.
- [ ] Handlers call app services, not repos.
- [ ] Repos contain SQL/persistence only.
- [ ] Business rules live in app services.
- [ ] Transport formatting stays in adapters/presenters.
- [ ] Wiring is centralized in composition root.
