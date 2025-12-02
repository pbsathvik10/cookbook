package com.cookbook.model;

public class Ingredient {
    private int ingredientId;
    private String name;
    public Ingredient() {}
    public Ingredient(int id, String name){ this.ingredientId = id; this.name = name; }
    public int getIngredientId(){ return ingredientId; }
    public void setIngredientId(int ingredientId){ this.ingredientId = ingredientId; }
    public String getName(){ return name; }
    public void setName(String name){ this.name = name; }
}
