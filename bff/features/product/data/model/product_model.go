package model

import "bff/features/product/domain/entities"

// ProductModel adalah representasi data produk dari API
type ProductModel struct {
	ID           string  `json:"id"`
	CreatedAt    string  `json:"createdAt"`
	Name         string  `json:"name"`
	Image        string  `json:"image"`
	Brand        string  `json:"brand"`
	Quantity     float64 `json:"quantity"`
	Description  string  `json:"description"`
	Price        float64 `json:"price"`
	CountInStock int     `json:"countInStock"`
	Rating       float64 `json:"rating"`
	NumReviews   int     `json:"numReviews"`
}

// ToEntity mengubah ProductModel menjadi domain entities.Product
func (m ProductModel) ToEntity() entities.Product {
	return entities.Product{
		ID:           m.ID,
		CreatedAt:    m.CreatedAt,
		Name:         m.Name,
		Image:        m.Image,
		Brand:        m.Brand,
		Quantity:     m.Quantity,
		Description:  m.Description,
		Price:        m.Price,
		CountInStock: m.CountInStock,
		Rating:       m.Rating,
		NumReviews:   m.NumReviews,
	}
}

// FromEntity mengubah entities.Product menjadi ProductModel
func FromEntity(e entities.Product) ProductModel {
	return ProductModel{
		ID:           e.ID,
		CreatedAt:    e.CreatedAt,
		Name:         e.Name,
		Image:        e.Image,
		Brand:        e.Brand,
		Quantity:     e.Quantity,
		Description:  e.Description,
		Price:        e.Price,
		CountInStock: e.CountInStock,
		Rating:       e.Rating,
		NumReviews:   e.NumReviews,
	}
}
