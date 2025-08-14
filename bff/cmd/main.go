package main

import (
	"bff/app"
	"fmt"
)

// main.go is the entry point of the application
// It initializes the application and starts the server
func main() {
	e := app.InitApp()

	
	fmt.Println("BFF server running on http://localhost:8080")
	e.Start(":8080")
}
