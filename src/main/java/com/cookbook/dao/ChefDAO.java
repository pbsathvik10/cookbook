package com.cookbook.dao;
import com.cookbook.model.Chef;
import java.util.List;

public interface ChefDAO {
    List<Chef> findAll() throws Exception;
}
