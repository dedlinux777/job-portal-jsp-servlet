package com.jobportal.dao;

import com.jobportal.util.DBConnection;
import java.sql.Connection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import com.jobportal.model.Jobs;

public class JobDaoImpl implements JobDao {
	@Override
	public boolean addJob(Jobs job) {

		boolean f = false;
		Connection conn = null;

		try {
			conn = DBConnection.getConn();
			String q = "INSERT INTO JOBS(title,company,location,category,status,description) VALUES(?,?,?,?,?,?)";
			PreparedStatement ps = conn.prepareStatement(q);
			ps.setString(1, job.getTitle());
			ps.setString(2, job.getCompany());
			ps.setString(3, job.getLocation());
			ps.setString(4, job.getCategory());
			ps.setString(5, job.getStatus());
			ps.setString(6, job.getDescription());
			ps.executeUpdate();
			System.out.println("Job added to DataBase successfully");
			return true;
		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			try {
				if (conn != null)
					conn.close();
			} catch (Exception e) {
				e.printStackTrace();
			}
		}

		return f;
	}

	@Override
	public List<Jobs> getAllJobs() {

		List<Jobs> l = new ArrayList<>();
		Connection conn = null;

		try {
			conn = DBConnection.getConn();
			String q = "SELECT * FROM JOBS";
			Statement s = conn.createStatement();
			ResultSet rs = s.executeQuery(q);

			while (rs.next()) {
				Jobs job = new Jobs();
				job.setId(rs.getInt("id"));
				job.setTitle(rs.getString("title"));
				job.setCompany(rs.getString("company"));
				job.setCategory(rs.getString("category"));
				job.setLocation(rs.getString("location"));
				job.setStatus(rs.getString("status"));
				job.setPublishDate(rs.getTimestamp("publish_date"));
				job.setDescription(rs.getString("description"));
				l.add(job);
			}
		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			try {
				if (conn != null)
					conn.close();
			} catch (Exception e) {
				e.printStackTrace();
			}
		}
		return l;
	}

	@Override
	public Jobs getJobById(String jobId) {
		Jobs job = new Jobs();
		Connection conn = null;
		try {
			conn = DBConnection.getConn();
			String q = "SELECT * FROM JOBS WHERE id=?";
			PreparedStatement ps = conn.prepareStatement(q);
			int id = Integer.parseInt(jobId);
			ps.setInt(1, id);
			ResultSet rs = ps.executeQuery();
			while (rs.next()) {
				job.setId(rs.getInt("id"));
				job.setTitle(rs.getString("title"));
				job.setCompany(rs.getString("company"));
				job.setCategory(rs.getString("category"));
				job.setLocation(rs.getString("location"));
				job.setStatus(rs.getString("status"));
				job.setPublishDate(rs.getTimestamp("publish_date"));
				job.setDescription(rs.getString("description"));
			}
		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			try {
				if (conn != null)
					conn.close();
			} catch (Exception e) {
				e.printStackTrace();
			}
		}
		return job;
	}

	@Override
	public boolean updateJob(Jobs job) {
		boolean f = false;
		Connection conn = null;
		try {
			conn = DBConnection.getConn();
			String q = "UPDATE jobs  SET title=?, company=?, location=?, category=?, status=?, description=?  WHERE id=? ";
			PreparedStatement ps = conn.prepareStatement(q);
			ps.setString(1, job.getTitle());
			ps.setString(2, job.getCompany());
			ps.setString(3, job.getLocation());
			ps.setString(4, job.getCategory());
			ps.setString(5, job.getStatus());
			ps.setString(6, job.getDescription());
			ps.setInt(7, job.getId());
			ps.executeUpdate();
			System.out.println("Job" + job.getTitle() + " Updated to DataBase successfully");
			int i = ps.executeUpdate();
			if (i == 1) {
			    return true;
			}else {
				return f;
			}
		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			try {
				if (conn != null)
					conn.close();
			} catch (Exception e) {
				e.printStackTrace();
			}
		}
		return f;
	}

	@Override
	public Boolean deleteJobById(int jobId) {
		Jobs job = new Jobs();
		Connection conn = null;
		try {
			conn = DBConnection.getConn();
			String q = "DELETE FROM JOBS WHERE id=?";
			PreparedStatement ps = conn.prepareStatement(q);
			ps.setInt(1, jobId);
			int rowsAffected = ps.executeUpdate();
			if(rowsAffected>0) {
				return true;
			}else {
				return false;
			}
		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			try {
				if (conn != null)
					conn.close();
			} catch (Exception e) {
				e.printStackTrace();
			}
		}
		return false;
	}
}
