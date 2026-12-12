package main

import (
	"fmt"
	"net/http"
	"os"
)

func main() {
	port := os.Getenv("APP_PORT") // ambil value port dari Dockerfile
	fmt.Println("Run app in port : " + port) // tampilkan log port nya
	http.HandleFunc("/", HelloServer) // hanndle url /
	http.ListenAndServe(":"+port, nil) 
}

func HelloServer(w http.ResponseWriter, r *http.Request) {
	fmt.Fprintf(w, "Hello, World!") // tampilkan Hello, World! saat user akses base_url:port/
}