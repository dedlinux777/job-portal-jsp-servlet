package com.jobportal.controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.jobportal.dao.JobDao;
import com.jobportal.dao.JobDaoImpl;
import com.jobportal.model.Jobs;

@WebServlet("/editJob")
public class UpdateJobServlet extends HttpServlet {

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String jobId = req.getParameter("id");
		JobDao dao = new JobDaoImpl();
		Jobs job = dao.getJobById(jobId);
		HttpSession session = req.getSession();
		req.setAttribute("job", job);
		req.getRequestDispatcher("edit_job.jsp").forward(req, resp);
	}

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String id = req.getParameter("id");
		String title = req.getParameter("title");
		String company = req.getParameter("company");
		String location = req.getParameter("location");
		String category = req.getParameter("category");
		String status = req.getParameter("status");
		String description = req.getParameter("description");
		Jobs job = new Jobs();
		int jobId = Integer.parseInt(id);
		job.setId(jobId);
		job.setTitle(title);
		job.setCompany(company);
		job.setLocation(location);
		job.setCategory(category);
		job.setStatus(status);
		job.setDescription(description);

		JobDao dao = new JobDaoImpl();
		boolean success = dao.updateJob(job);
		HttpSession session = req.getSession();

		if (success) {
			session.setAttribute("succMsg", "Job updated successfully!");
		} else {
			session.setAttribute("errMsg", "Something went wrong. Please try again.");
		}

		resp.sendRedirect("viewJobs");
	}

}
