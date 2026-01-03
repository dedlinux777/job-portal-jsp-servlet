package com.jobportal.model;

public class User {

	private int id;
	private String name;
	private String email;
	private String password;
	private String role;
	private String qualification;
	
	
	
	public User(String name, String email, String password, String role, String qualification) {
		super();
		this.name = name;
		this.email = email;
		this.password = password;
		this.role = role;
		this.qualification = qualification;
	}

	public User() {
		super();
		// TODO Auto-generated constructor stub
	}

	public int getId() {
		return id;
	}

	public void setId(int id) {
		this.id = id;
	}

	public String getName() {
		return name;
	}

	public void setName(String name) {
		this.name = name;
	}

	public String getEmail() {
		return email;
	}

	public void setEmail(String email) {
		this.email = email;
	}

	public String getPassword() {
		return password;
	}

	public void setPassword(String password) {
		this.password = password;
	}

	public String getRole() {
		return role;
	}

	public void setRole(String role) {
		this.role = role;
	}

	public String getQualification() {
		return qualification;
	}

	public void setQualification(String qualification) {
		this.qualification = qualification;
	}

}
