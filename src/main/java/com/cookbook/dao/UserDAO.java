package com.cookbook.dao;
import com.cookbook.model.User;

public interface UserDAO {
    User findByUsernameAndPassword(String username, String password) throws Exception;
}
