package repositories

import (
	"bff/features/product/data/datasources"
	"bff/features/product/domain/dto"
	"bff/features/product/domain/entities"
	"bff/features/product/domain/repositories"
)

// productRepositoryImpl adalah implementasi ProductRepository di domain layer
type productRepositoryImpl struct {
	remoteDS datasources.ProductRemoteDataSource
}

// NewProductRepository membuat instance repository baru
func NewProductRepository(remoteDS datasources.ProductRemoteDataSource) repositories.ProductRepository {
	return &productRepositoryImpl{
		remoteDS: remoteDS,
	}
}

// GetAllProducts mengambil semua produk dari datasource
func (r *productRepositoryImpl) GetAllProducts() ([]entities.Product, error) {
	products, err := r.remoteDS.FetchProducts()
	if err != nil {
		return nil, err
	}

	// Map model ke entity
	var result []entities.Product
	for _, p := range products {
		result = append(result,  p.ToEntity())
	}

	return result, nil
}

// CreateProduct membuat produk baru melalui datasource
func (r *productRepositoryImpl) CreateProduct(product dto.CreateProductDto) (entities.Product, error) {
	created, err := r.remoteDS.CreateProduct(product)
	if err != nil {
		return entities.Product{}, err
	}

	return created.ToEntity(), nil
}
