package handlers

import (
	"bff/features/product/domain/dto"
	"bff/features/product/domain/usecase"
	"net/http"

	"github.com/labstack/echo/v4"
)

type ProductHandler struct {
	getAllUC    usecase.UseGetAllProduct
	createUC    usecase.UseCreateProduct
}

func NewProductHandler(getAllUC usecase.UseGetAllProduct, createUC usecase.UseCreateProduct) *ProductHandler {
	return &ProductHandler{
		getAllUC: getAllUC,
		createUC: createUC,
	}
}

func (h *ProductHandler) GetAllProducts(c echo.Context) error {
	products, err := h.getAllUC.GetAllProducts()
	if err != nil {
		return c.JSON(http.StatusInternalServerError, map[string]string{"error": err.Error()})
	}
	return c.JSON(http.StatusOK, products)
}

func (h *ProductHandler) CreateProduct(c echo.Context) error {
	var input dto.CreateProductDto
	if err := c.Bind(&input); err != nil {
		return c.JSON(http.StatusBadRequest, map[string]string{"error": "Invalid input"})
	}

	product, err := h.createUC.CreateProduct(input)
	if err != nil {
		return c.JSON(http.StatusInternalServerError, map[string]string{"error": err.Error()})
	}

	return c.JSON(http.StatusCreated, product)
}
