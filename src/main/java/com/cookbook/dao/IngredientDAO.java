package com.cookbook.dao;
import com.cookbook.model.Ingredient;
import java.util.List;

public interface IngredientDAO {
    List<Ingredient> findAll() throws Exception;
}
