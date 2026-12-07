package com.javaweb.model;

public class ProductAttributeModel {
    private int attributeId;
    private int productId;
    private String skinTypes;
    private String skinConcerns;
    private String ingredients;
    private String ingredientKeywords;
    private String usageInstructions;
    private String ageSuitable;
    private String brand;
    private String originCountry;
    private String productType;
    private String tags;

    public ProductAttributeModel() {
    }

    public ProductAttributeModel(int attributeId, int productId, String skinTypes, String skinConcerns,
                                 String ingredients, String ingredientKeywords, String usageInstructions,
                                 String ageSuitable, String brand, String originCountry,
                                 String productType, String tags) {
        this.attributeId = attributeId;
        this.productId = productId;
        this.skinTypes = skinTypes;
        this.skinConcerns = skinConcerns;
        this.ingredients = ingredients;
        this.ingredientKeywords = ingredientKeywords;
        this.usageInstructions = usageInstructions;
        this.ageSuitable = ageSuitable;
        this.brand = brand;
        this.originCountry = originCountry;
        this.productType = productType;
        this.tags = tags;
    }

    public ProductAttributeModel(int productId, String skinTypes, String skinConcerns,
                                 String ingredients, String ingredientKeywords, String usageInstructions,
                                 String ageSuitable, String brand, String originCountry,
                                 String productType, String tags) {
        this.productId = productId;
        this.skinTypes = skinTypes;
        this.skinConcerns = skinConcerns;
        this.ingredients = ingredients;
        this.ingredientKeywords = ingredientKeywords;
        this.usageInstructions = usageInstructions;
        this.ageSuitable = ageSuitable;
        this.brand = brand;
        this.originCountry = originCountry;
        this.productType = productType;
        this.tags = tags;
    }

    public int getAttributeId() {
        return attributeId;
    }

    public void setAttributeId(int attributeId) {
        this.attributeId = attributeId;
    }

    public int getProductId() {
        return productId;
    }

    public void setProductId(int productId) {
        this.productId = productId;
    }

    public String getSkinTypes() {
        return skinTypes;
    }

    public void setSkinTypes(String skinTypes) {
        this.skinTypes = skinTypes;
    }

    public String getSkinConcerns() {
        return skinConcerns;
    }

    public void setSkinConcerns(String skinConcerns) {
        this.skinConcerns = skinConcerns;
    }

    public String getIngredients() {
        return ingredients;
    }

    public void setIngredients(String ingredients) {
        this.ingredients = ingredients;
    }

    public String getIngredientKeywords() {
        return ingredientKeywords;
    }

    public void setIngredientKeywords(String ingredientKeywords) {
        this.ingredientKeywords = ingredientKeywords;
    }

    public String getUsageInstructions() {
        return usageInstructions;
    }

    public void setUsageInstructions(String usageInstructions) {
        this.usageInstructions = usageInstructions;
    }

    public String getAgeSuitable() {
        return ageSuitable;
    }

    public void setAgeSuitable(String ageSuitable) {
        this.ageSuitable = ageSuitable;
    }

    public String getBrand() {
        return brand;
    }

    public void setBrand(String brand) {
        this.brand = brand;
    }

    public String getOriginCountry() {
        return originCountry;
    }

    public void setOriginCountry(String originCountry) {
        this.originCountry = originCountry;
    }

    public String getProductType() {
        return productType;
    }

    public void setProductType(String productType) {
        this.productType = productType;
    }

    public String getTags() {
        return tags;
    }

    public void setTags(String tags) {
        this.tags = tags;
    }
}
