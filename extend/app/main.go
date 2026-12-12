package main

import (
	"fmt"
	"net/http"
	"os"
)

func main() {
	port := os.Getenv("APP_PORT")
	fmt.Println("Run app in port : " + port)
	http.HandleFunc("/", HelloServer)
	http.ListenAndServe(":"+port, nil)
}

func HelloServer(w http.ResponseWriter, r *http.Request) {
    mode := os.Getenv("MODE") // ambil value MODE dari env dockerfile
    response := "Hello " + mode // hello sesuai mode app nya
			fmt.Fprintf(w, response)
}