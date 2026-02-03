package main

import (
	"log"
	"net/http"
)

func main() {
	// Folder containing your game (HTML, JS, CSS, assets)
	fs := http.FileServer(http.Dir("./public"))

	// Wrap with a basic CORS header (optional, only needed for external requests)
	handler := http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		w.Header().Set("Access-Control-Allow-Origin", "*")
		fs.ServeHTTP(w, r)
	})

	// Serve on localhost:8080
	log.Println("Serving on http://localhost:8080")
	if err := http.ListenAndServe(":8080", handler); err != nil {
		log.Fatal(err)
	}
}
