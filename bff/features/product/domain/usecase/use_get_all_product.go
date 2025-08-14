package usecase

import (
	"bff/features/product/domain/entities"
	"bff/features/product/domain/repositories"
)

type UseGetAllProduct interface {
	GetAllProducts() ([]entities.Product, error)
}

type productUsecase struct {
	productRepo repositories.ProductRepository
}

func NewGetAllProductUsecase(repo repositories.ProductRepository) UseGetAllProduct {
	return &productUsecase{
		productRepo: repo,
	}
}

func (uc *productUsecase) GetAllProducts() ([]entities.Product, error) {
	products, err := uc.productRepo.GetAllProducts()
	if err != nil {
		return nil, err
	}

	if len(products) > 5 {
		products = products[:5]
	}

	return products, nil
}
