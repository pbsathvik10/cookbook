package com.cookbook.dao;
import com.cookbook.model.Ingredient;
import com.cookbook.util.DBConnection;
import java.sql.*;
import java.util.*;

public class IngredientDAOImpl implements IngredientDAO {
    @Override
    public List<Ingredient> findAll() throws Exception {
        List<Ingredient> list = new ArrayList<>();
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement("SELECT ingredient_id, name FROM ingredients");
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) list.add(new Ingredient(rs.getInt("ingredient_id"), rs.getString("name")));
        }
        return list;
    }
}
