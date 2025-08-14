package routes

import (
	"bff/features/product/presentation/handlers"

	"github.com/labstack/echo/v4"
)

func RegisterProductRoutes(e *echo.Echo, productHandler *handlers.ProductHandler) {
	// Register product-related routes
	e.GET("/api/product", productHandler.GetAllProducts)
	e.POST("/api/product", productHandler.CreateProduct)
}