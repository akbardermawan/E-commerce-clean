package datasources

import (
	"bff/features/product/data/model"
	"bff/features/product/domain/dto"
	"bytes"
	"encoding/json"
	"errors"
	"net/http"
)

type ProductRemoteDataSource interface {
	FetchProducts() ([]model.ProductModel, error)
	CreateProduct(input dto.CreateProductDto) (model.ProductModel, error)
}

type productRemoteDataSource struct {
	baseURL string
}

func NewProductRemoteDataSource(baseURL string) ProductRemoteDataSource {
	return &productRemoteDataSource{
		baseURL: baseURL,
	}
}

// FetchProducts memanggil API untuk mendapatkan semua produk
func (ds *productRemoteDataSource) FetchProducts() ([]model.ProductModel, error) {
	resp, err := http.Get(ds.baseURL + "/api/product")
	if err != nil {
		return nil, err
	}
	defer resp.Body.Close()

	if resp.StatusCode != http.StatusOK {
		return nil, errors.New("failed to fetch products: status " + resp.Status)
	}

	var products []model.ProductModel
	if err := json.NewDecoder(resp.Body).Decode(&products); err != nil {
		return nil, err
	}

	return products, nil
}

// CreateProduct mengirim produk baru ke API
func (ds *productRemoteDataSource) CreateProduct(input dto.CreateProductDto) (model.ProductModel, error) {
	payload, err := json.Marshal(input)
	if err != nil {
		return model.ProductModel{}, err
	}

	resp, err := http.Post(ds.baseURL+"/api/product", "application/json", bytes.NewBuffer(payload))
	if err != nil {
		return model.ProductModel{}, err
	}
	defer resp.Body.Close()

	if resp.StatusCode != http.StatusCreated && resp.StatusCode != http.StatusOK {
		return model.ProductModel{}, errors.New("failed to create product: status " + resp.Status)
	}

	var created model.ProductModel
	if err := json.NewDecoder(resp.Body).Decode(&created); err != nil {
		return model.ProductModel{}, err
	}

	return created, nil
}
