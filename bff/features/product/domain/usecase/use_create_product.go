package usecase

import (
	"bff/features/product/domain/dto"
	"bff/features/product/domain/entities"
	"bff/features/product/domain/repositories"
)

type UseCreateProduct interface {
	CreateProduct(input dto.CreateProductDto) (entities.Product, error)
}

func NewCreateProductUsecase(repoRepo repositories.ProductRepository) UseCreateProduct {
	return &productUsecase{
		productRepo: repoRepo,
	}
}

func (uc *productUsecase) CreateProduct(input dto.CreateProductDto) (entities.Product, error) {
	return uc.productRepo.CreateProduct(input)
}
