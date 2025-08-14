package app

import (
	"bff/features/product/data/datasources"
	"bff/features/product/data/repositories"
	"bff/features/product/domain/usecase"
	"bff/features/product/presentation/handlers"
	"bff/routes"

	"github.com/labstack/echo/v4"
	"github.com/labstack/echo/v4/middleware"
)

// InitApp menginisialisasi semua dependency dan router
func InitApp() *echo.Echo {
	e := echo.New()

  e.Use(middleware.CORSWithConfig(middleware.CORSConfig{
    AllowOrigins: []string{"*"},
    AllowMethods: []string{echo.GET, echo.POST, echo.PUT, echo.DELETE},
  }))

	//Product
	// 1. Init datasource
	productRemoteDS := datasources.NewProductRemoteDataSource("http://localhost:3000")
	// 2. Init repository
	productRepo := repositories.NewProductRepository(productRemoteDS)
	// 3. Init usecases
	getAllProductUC := usecase.NewGetAllProductUsecase(productRepo)
	createProductUC := usecase.NewCreateProductUsecase(productRepo)
	// 4. Init handlers
	productHandler := handlers.NewProductHandler(getAllProductUC, createProductUC)
	// 5. Register routes
	routes.RegisterProductRoutes(e, productHandler)

	return e
}