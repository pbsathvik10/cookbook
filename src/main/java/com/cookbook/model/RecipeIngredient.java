package com.cookbook.model;

public class RecipeIngredient {
    private int recipeId;
    private int ingredientId;
    public RecipeIngredient() {}
    public RecipeIngredient(int r, int i){ this.recipeId = r; this.ingredientId = i; }
    public int getRecipeId(){ return recipeId; }
    public void setRecipeId(int recipeId){ this.recipeId = recipeId; }
    public int getIngredientId(){ return ingredientId; }
    public void setIngredientId(int ingredientId){ this.ingredientId = ingredientId; }
}
