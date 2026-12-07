package com.javaweb.dao;

import com.javaweb.model.SkinProfileModel;

public interface ISkinProfileDAO {
    SkinProfileModel findByUserId(int userId);
    void insert(SkinProfileModel profile);
    void update(SkinProfileModel profile);
}
