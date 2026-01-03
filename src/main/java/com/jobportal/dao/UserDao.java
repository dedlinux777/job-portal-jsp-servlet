package com.jobportal.dao;

import com.jobportal.model.User;

public interface UserDao {

	User login(String email, String password);
	boolean addUser(User user);
}
