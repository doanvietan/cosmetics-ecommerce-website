package com.javaweb.model;

import java.sql.Timestamp;

public class SkinProfileModel {
    private int profileId;
    private int userId;
    private String skinType;
    private String skinConcerns;
    private String ageRange;
    private String budgetRange;
    private String allergies;
    private String preferences;
    private Timestamp createdAt;
    private Timestamp updatedAt;

    public SkinProfileModel() {
    }

    public SkinProfileModel(int profileId, int userId, String skinType, String skinConcerns,
                            String ageRange, String budgetRange, String allergies,
                            String preferences, Timestamp createdAt, Timestamp updatedAt) {
        this.profileId = profileId;
        this.userId = userId;
        this.skinType = skinType;
        this.skinConcerns = skinConcerns;
        this.ageRange = ageRange;
        this.budgetRange = budgetRange;
        this.allergies = allergies;
        this.preferences = preferences;
        this.createdAt = createdAt;
        this.updatedAt = updatedAt;
    }

    public SkinProfileModel(int userId, String skinType, String skinConcerns,
                            String ageRange, String budgetRange, String allergies,
                            String preferences) {
        this.userId = userId;
        this.skinType = skinType;
        this.skinConcerns = skinConcerns;
        this.ageRange = ageRange;
        this.budgetRange = budgetRange;
        this.allergies = allergies;
        this.preferences = preferences;
    }

    public int getProfileId() {
        return profileId;
    }

    public void setProfileId(int profileId) {
        this.profileId = profileId;
    }

    public int getUserId() {
        return userId;
    }

    public void setUserId(int userId) {
        this.userId = userId;
    }

    public String getSkinType() {
        return skinType;
    }

    public void setSkinType(String skinType) {
        this.skinType = skinType;
    }

    public String getSkinConcerns() {
        return skinConcerns;
    }

    public void setSkinConcerns(String skinConcerns) {
        this.skinConcerns = skinConcerns;
    }

    public String getAgeRange() {
        return ageRange;
    }

    public void setAgeRange(String ageRange) {
        this.ageRange = ageRange;
    }

    public String getBudgetRange() {
        return budgetRange;
    }

    public void setBudgetRange(String budgetRange) {
        this.budgetRange = budgetRange;
    }

    public String getAllergies() {
        return allergies;
    }

    public void setAllergies(String allergies) {
        this.allergies = allergies;
    }

    public String getPreferences() {
        return preferences;
    }

    public void setPreferences(String preferences) {
        this.preferences = preferences;
    }

    public Timestamp getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(Timestamp createdAt) {
        this.createdAt = createdAt;
    }

    public Timestamp getUpdatedAt() {
        return updatedAt;
    }

    public void setUpdatedAt(Timestamp updatedAt) {
        this.updatedAt = updatedAt;
    }
}
