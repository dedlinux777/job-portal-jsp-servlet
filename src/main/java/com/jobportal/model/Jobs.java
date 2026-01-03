package com.jobportal.model;

import java.sql.Timestamp;

public class Jobs {
	private int id;
	private String title;
	private String company;
	private String location;
	private String description;
	private String category;
	private String status;
	private Timestamp publishDate;

	public Jobs(String title, String company, String location, String description, String category,
			Timestamp publishDate, String status) {
		super();
		this.title = title;
		this.company = company;
		this.location = location;
		this.description = description;
		this.category = category;
		this.publishDate = publishDate;
		this.status = status;
	}

	public Jobs() {
		super();
		// TODO Auto-generated constructor stub
	}

	public int getId() {
		return id;
	}

	public void setId(int id) {
		this.id = id;
	}

	public String getTitle() {
		return title;
	}

	public void setTitle(String title) {
		this.title = title;
	}

	public String getCompany() {
		return company;
	}

	public void setCompany(String company) {
		this.company = company;
	}

	public String getLocation() {
		return location;
	}

	public void setLocation(String location) {
		this.location = location;
	}

	public String getDescription() {
		return description;
	}

	public void setDescription(String description) {
		this.description = description;
	}

	public String getCategory() {
		return category;
	}

	public void setCategory(String category) {
		this.category = category;
	}

	public Timestamp getPublishDate() {
		return publishDate;
	}

	public void setPublishDate(Timestamp publishDate) {
		this.publishDate = publishDate;
	}

	public String getStatus() {
		return status;
	}

	public void setStatus(String status) {
		this.status = status;
	}

}
