package repositories

import (
	"bff/features/product/domain/dto"
	"bff/features/product/domain/entities"
)

type ProductRepository interface {
	GetAllProducts() ([]entities.Product, error)
	CreateProduct(product dto.CreateProductDto) (entities.Product, error)
}

