package com.javaweb.service.ai;

import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.util.List;

import org.junit.jupiter.api.Test;

import com.javaweb.model.ProductAttributeModel;

class RagAllergySafetyTest {

    private ProductAttributeModel attrWithIngredients(String ingredients) {
        ProductAttributeModel attr = new ProductAttributeModel();
        attr.setIngredients(ingredients);
        return attr;
    }

    @Test
    void dryingAlcoholIsBlockedWhileFattyAlcoholAndAlcoholFreeAreAllowed() {
        List<String> allergies = List.of("Cồn khô");

        assertFalse(RagRetrievalService.isSafeFromAllergies(
                attrWithIngredients("Aqua, Alcohol Denat., Glycerin, Niacinamide"), allergies));
        assertFalse(RagRetrievalService.isSafeFromAllergies(
                attrWithIngredients("Water, Ethanol, Salicylic Acid"), allergies));

        // Cồn béo dưỡng ẩm an toàn không bị chặn nhầm
        assertTrue(RagRetrievalService.isSafeFromAllergies(
                attrWithIngredients("Water, Glycerin, Cetearyl Alcohol, Cetyl Alcohol, Stearyl Alcohol, Panthenol"), allergies));
        assertTrue(RagRetrievalService.isSafeFromAllergies(
                attrWithIngredients("Water, Hyaluronic Acid, công thức không cồn dịu nhẹ"), allergies));
    }

    @Test
    void fragranceSulfateParabenAndMineralOilFiltersWorkAccurately() {
        assertFalse(RagRetrievalService.isSafeFromAllergies(
                attrWithIngredients("Aqua, Sodium Laureth Sulfate, Salicylic Acid"), List.of("Sulfate")));
        assertTrue(RagRetrievalService.isSafeFromAllergies(
                attrWithIngredients("Water, Glycerin, Sodium Cocoyl Glycinate"), List.of("Sulfate")));

        assertFalse(RagRetrievalService.isSafeFromAllergies(
                attrWithIngredients("Aqua, Glycerin, Parfum, Tocopherol"), List.of("Hương liệu")));
        assertTrue(RagRetrievalService.isSafeFromAllergies(
                attrWithIngredients("Aqua, Panthenol, Madecassoside, không hương liệu"), List.of("Hương liệu")));

        assertFalse(RagRetrievalService.isSafeFromAllergies(
                attrWithIngredients("Water, Glycerin, Methylparaben"), List.of("Paraben")));
        assertFalse(RagRetrievalService.isSafeFromAllergies(
                attrWithIngredients("Paraffinum Liquidum, Cera Alba"), List.of("Dầu khoáng")));
    }
}
