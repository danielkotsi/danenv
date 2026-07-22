#!/bin/bash

echo hello

CURRENT_DIR=$(pwd)

podman run -it \
	--network=host \
	--security-opt label=disable \
       	--volume=$CURRENT_DIR/config:/root/config:rw \
       	--volume=$CURRENT_DIR/config/nvim:/root/.config/nvim:rw \
       	--volume=$CURRENT_DIR/config/yazi:/root/.config/yazi:rw \
       	--volume=$CURRENT_DIR/config/tmux:/root/.tmux:rw \
       	--volume=/var/run/docker.sock:/var/run/docker.sock:rw \
       	--volume=$CURRENT_DIR/config/opencode.json:/root/.config/opencode/opencode.json:rw \
       	--volume=$CURRENT_DIR/config/AGENTS.md:/root/.config/opencode/AGENTS.md:rw \
       	--volume=$CURRENT_DIR/pdf:/root/Projects/pdf:rw \
	docker.io/danielkotsi/danenvbase:latest
