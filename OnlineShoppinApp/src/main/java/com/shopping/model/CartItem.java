package com.shopping.model;

import java.io.Serializable;

public class CartItem implements Serializable {
    private static final long serialVersionUID = 1L;

    private int id;
    private int userId;
    private int productId;
    private Product product;
    private int quantity;

    public CartItem() {
        this.quantity = 1;
    }

    public CartItem(int id, int userId, int productId, Product product, int quantity) {
        this.id = id;
        this.userId = userId;
        this.productId = productId;
        this.product = product;
        this.quantity = quantity;
    }

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }

    public int getProductId() { return productId; }
    public void setProductId(int productId) { this.productId = productId; }

    public Product getProduct() { return product; }
    public void setProduct(Product product) { this.product = product; }

    public int getQuantity() { return quantity; }
    public void setQuantity(int quantity) { this.quantity = quantity; }

    public double getSubtotal() {
        if (product != null) {
            return product.getPrice() * quantity;
        }
        return 0.0;
    }

    public double getOriginalSubtotal() {
        if (product != null) {
            double orig = product.getOriginalPrice() > 0 ? product.getOriginalPrice() : product.getPrice();
            return orig * quantity;
        }
        return 0.0;
    }

    public double getSavings() {
        return getOriginalSubtotal() - getSubtotal();
    }
}
