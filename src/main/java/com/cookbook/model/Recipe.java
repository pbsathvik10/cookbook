package com.cookbook.model;

import java.util.List;

public class Recipe {
    private int recipeId;
    private String title;
    private String instructions;
    private int cookTime;
    private int totalCalories;
    private int chefId;
    private List<Ingredient> ingredients;
    
    
    
    

    public Recipe(String title, String instructions, int cookTime, int totalCalories, int chefId) {
		super();
		this.title = title;
		this.instructions = instructions;
		this.cookTime = cookTime;
		this.totalCalories = totalCalories;
		this.chefId = chefId;
	}
	public Recipe() {}
    public Recipe(int recipeId, String title){ this.recipeId = recipeId; this.title = title; }
    
	public int getRecipeId(){ return recipeId; }
    public void setRecipeId(int recipeId){ this.recipeId = recipeId; }
    public String getTitle(){ return title; }
    public void setTitle(String title){ this.title = title; }
    public String getInstructions(){ return instructions; }
    public void setInstructions(String instructions){ this.instructions = instructions; }
    public int getCookTime(){ return cookTime; }
    public void setCookTime(int cookTime){ this.cookTime = cookTime; }
    public int getTotalCalories(){ return totalCalories; }
    public void setTotalCalories(int totalCalories){ this.totalCalories = totalCalories; }
    public int getChefId(){ return chefId; }
    public void setChefId(int chefId){ this.chefId = chefId; }
    public List<Ingredient> getIngredients(){ return ingredients; }
    public void setIngredients(List<Ingredient> ingredients){ this.ingredients = ingredients; }
}
