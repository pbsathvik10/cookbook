package com.cookbook.dao;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import com.cookbook.model.Ingredient;
import com.cookbook.model.Recipe;
import com.cookbook.util.DBConnection;

public class RecipeDAOImpl implements RecipeDAO {
    @Override
    public List<Recipe> findAll() throws Exception {
        List<Recipe> list = new ArrayList<>();
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement("SELECT * from recipes;");
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Recipe r = new Recipe();
                r.setRecipeId(rs.getInt("recipe_id"));
                r.setTitle(rs.getString("title"));
                r.setCookTime(rs.getInt("cook_time"));
                r.setTotalCalories(rs.getInt("total_calories"));
                r.setChefId(rs.getInt("chef_id"));
                list.add(r);
            }
        }
        return list;
    }

    @Override
    public Recipe findById(int id) throws Exception {
        Recipe r = null;
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement("SELECT * FROM recipes WHERE recipe_id = ?")) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    r = new Recipe();
                    r.setRecipeId(rs.getInt("recipe_id"));
                    r.setTitle(rs.getString("title"));
                    r.setInstructions(rs.getString("instructions"));
                    r.setCookTime(rs.getInt("cook_time"));
                    r.setTotalCalories(rs.getInt("total_calories"));
                    r.setChefId(rs.getInt("chef_id"));
                    // load ingredients (minimal)
                    try (PreparedStatement ps2 = c.prepareStatement("SELECT i.ingredient_id, i.name FROM ingredients i JOIN recipe_ingredients ri ON i.ingredient_id=ri.ingredient_id WHERE ri.recipe_id=?")) {
                        ps2.setInt(1, id);
                        try (ResultSet rs2 = ps2.executeQuery()) {
                            List<Ingredient> ing = new ArrayList<>();
                            while (rs2.next()) {
                                ing.add(new Ingredient(rs2.getInt("ingredient_id"), rs2.getString("name")));
                            }
                            r.setIngredients(ing);
                        }
                    }
                }
            }
        }
        return r;
    }

    public  boolean addRecipe(Recipe recipe) {
        Connection conn = null;
        PreparedStatement psRecipe = null;
        PreparedStatement psFindIng = null;
        PreparedStatement psAddIng = null;
        PreparedStatement psLink = null;
        ResultSet rs = null;

        try {
            conn = DBConnection.getConnection();
            conn.setAutoCommit(false);

            // 1️⃣ INSERT RECIPE
            String sql = "INSERT INTO recipes(title, instructions, cook_time, total_calories, chef_id) "
                       + "VALUES (?,?,?,?,?)";

            psRecipe = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);
            psRecipe.setString(1, recipe.getTitle());
            psRecipe.setString(2, recipe.getInstructions());
            psRecipe.setInt(3, recipe.getCookTime());
            psRecipe.setInt(4, recipe.getTotalCalories());
            psRecipe.setInt(5, recipe.getChefId());

            int rows = psRecipe.executeUpdate();
            if (rows == 0) {
                conn.rollback();
                return false;
            }

            rs = psRecipe.getGeneratedKeys();
            int recipeId = 0;
            if (rs.next()) recipeId = rs.getInt(1);
            rs.close();

            // 2️⃣ INGREDIENT HELPERS
            psFindIng = conn.prepareStatement("SELECT ingredient_id FROM ingredients WHERE name=?");
            psAddIng = conn.prepareStatement("INSERT INTO ingredients(name) VALUES(?)", Statement.RETURN_GENERATED_KEYS);
            psLink = conn.prepareStatement("INSERT INTO recipe_ingredients(recipe_id, ingredient_id) VALUES(?,?)");

            // 3️⃣ LOOP INGREDIENTS
            for (Ingredient ing : recipe.getIngredients()) {

                int ingId = 0;

                // Check if exists
                psFindIng.setString(1, ing.getName());
                ResultSet rs2 = psFindIng.executeQuery();

                if (rs2.next()) {
                    ingId = rs2.getInt("ingredient_id");
                } else {
                    // Insert new ingredient
                    psAddIng.setString(1, ing.getName());
                    psAddIng.executeUpdate();

                    ResultSet rs3 = psAddIng.getGeneratedKeys();
                    if (rs3.next()) ingId = rs3.getInt(1);
                    rs3.close();
                }
                rs2.close();

                // 4️⃣ LINK RECIPE ↔ INGREDIENT
                psLink.setInt(1, recipeId);
                psLink.setInt(2, ingId);
                psLink.executeUpdate();
            }

            conn.commit();
            return true;

        } catch (Exception e) {
            try { if (conn != null) conn.rollback(); } catch (Exception ignored) {}
            e.printStackTrace();
            return false;

        } finally {
            try { if (rs != null) rs.close(); } catch (Exception ignored) {}
            try { if (psRecipe != null) psRecipe.close(); } catch (Exception ignored) {}
            try { if (psFindIng != null) psFindIng.close(); } catch (Exception ignored) {}
            try { if (psAddIng != null) psAddIng.close(); } catch (Exception ignored) {}
            try { if (psLink != null) psLink.close(); } catch (Exception ignored) {}
            try { if (conn != null) conn.close(); } catch (Exception ignored) {}
        }
    }
    
    @Override
    public boolean updateRecipe(Recipe recipe) throws Exception {

        String updateSql = "UPDATE recipes SET title=?, instructions=?, cook_time=?, total_calories=?, chef_id=? WHERE recipe_id=?";
        String deleteLinksSql = "DELETE FROM recipe_ingredients WHERE recipe_id=?";
        String insertIngredientSql = "INSERT INTO ingredients(name) VALUES (?)";
        String findIngredientSql = "SELECT ingredient_id FROM ingredients WHERE name=?";
        String insertLinkSql = "INSERT INTO recipe_ingredients(recipe_id, ingredient_id) VALUES(?, ?)";

        Connection con = DBConnection.getConnection();
        con.setAutoCommit(false);

        try {
            // 1. UPDATE MAIN RECIPE
            PreparedStatement ps = con.prepareStatement(updateSql);
            ps.setString(1, recipe.getTitle());
            ps.setString(2, recipe.getInstructions());
            ps.setInt(3, recipe.getCookTime());
            ps.setInt(4, recipe.getTotalCalories());
            ps.setInt(5, recipe.getChefId());
            ps.setInt(6, recipe.getRecipeId());
            ps.executeUpdate();

            // 2. DELETE OLD INGREDIENT LINKS
            PreparedStatement del = con.prepareStatement(deleteLinksSql);
            del.setInt(1, recipe.getRecipeId());
            del.executeUpdate();

            // 3. RE-INSERT INGREDIENTS + LINKS
            for (Ingredient ing : recipe.getIngredients()) {

                int ingredientId = -1;

                // check if ingredient exists
                PreparedStatement find = con.prepareStatement(findIngredientSql);
                find.setString(1, ing.getName());
                ResultSet rs = find.executeQuery();

                if (rs.next()) {
                    ingredientId = rs.getInt(1);
                } else {
                    // insert new ingredient
                    PreparedStatement insIng = con.prepareStatement(insertIngredientSql, Statement.RETURN_GENERATED_KEYS);
                    insIng.setString(1, ing.getName());
                    insIng.executeUpdate();

                    ResultSet gen = insIng.getGeneratedKeys();
                    if (gen.next()) ingredientId = gen.getInt(1);
                }

                // insert link into recipe_ingredients
                PreparedStatement link = con.prepareStatement(insertLinkSql);
                link.setInt(1, recipe.getRecipeId());
                link.setInt(2, ingredientId);
                link.executeUpdate();
            }

            con.commit();
            return true;

        } catch (Exception e) {
            con.rollback();
            e.printStackTrace();
            return false;

        } finally {
            con.setAutoCommit(true);
            con.close();
        }
    }



}
