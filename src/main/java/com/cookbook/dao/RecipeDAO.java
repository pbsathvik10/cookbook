package com.cookbook.dao;
import com.cookbook.model.Recipe;
import java.util.List;

public interface RecipeDAO {
    List<Recipe> findAll() throws Exception;
    Recipe findById(int id) throws Exception;
    public  boolean addRecipe(Recipe recipe) throws Exception;
	boolean updateRecipe(Recipe recipe) throws Exception;
}
