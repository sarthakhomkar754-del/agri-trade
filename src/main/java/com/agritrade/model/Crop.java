package com.agritrade.model;

import java.sql.Timestamp;

public class Crop {
    private int id;
    private int farmerId;
    private String cropName;
    private int quantity;
    private double price;
    private String harvestDate;
    private String status; // AVAILABLE, SOLD, EXPIRED
    private String category;
    private String imageUrl;
    private Timestamp createdAt;

    public Crop() {
    }

    public Crop(int id, int farmerId, String cropName, int quantity, double price, String harvestDate, String status,
            String category, String imageUrl) {
        this.id = id;
        this.farmerId = farmerId;
        this.cropName = cropName;
        this.quantity = quantity;
        this.price = price;
        this.harvestDate = harvestDate;
        this.status = status;
        this.category = category;
        this.imageUrl = imageUrl;
    }

    // Getters and Setters
    public String getCategory() {
        return category;
    }

    public void setCategory(String category) {
        this.category = category;
    }

    public String getImageUrl() {
        return imageUrl;
    }

    public void setImageUrl(String imageUrl) {
        this.imageUrl = imageUrl;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public int getFarmerId() {
        return farmerId;
    }

    public void setFarmerId(int farmerId) {
        this.farmerId = farmerId;
    }

    public String getCropName() {
        return cropName;
    }

    public void setCropName(String cropName) {
        this.cropName = cropName;
    }

    public int getQuantity() {
        return quantity;
    }

    public void setQuantity(int quantity) {
        this.quantity = quantity;
    }

    public double getPrice() {
        return price;
    }

    public void setPrice(double price) {
        this.price = price;
    }

    public String getHarvestDate() {
        return harvestDate;
    }

    public void setHarvestDate(String harvestDate) {
        this.harvestDate = harvestDate;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public Timestamp getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(Timestamp createdAt) {
        this.createdAt = createdAt;
    }
}
