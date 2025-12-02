package com.cookbook.dao;
import com.cookbook.model.Chef;
import com.cookbook.util.DBConnection;
import java.sql.*;
import java.util.*;

public class ChefDAOImpl implements ChefDAO {
    @Override
    public List<Chef> findAll() throws Exception {
        List<Chef> list = new ArrayList<>();
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement("SELECT chef_id, name FROM chefs");
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) list.add(new Chef(rs.getInt("chef_id"), rs.getString("name")));
        }
        return list;
    }
}
