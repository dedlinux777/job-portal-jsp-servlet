package com.jobportal.controller;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.jobportal.dao.JobDao;
import com.jobportal.dao.JobDaoImpl;
import com.jobportal.model.Jobs;

import java.io.IOException;

@WebServlet("/postJob")
public class JobPostServlet extends HttpServlet {

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse res) throws IOException {

		String title = req.getParameter("title");
		String company = req.getParameter("company");
		String location = req.getParameter("location");
		String category = req.getParameter("category");
		String status = req.getParameter("status");
		String description = req.getParameter("description");

		Jobs job = new Jobs();
		job.setTitle(title);
		job.setCompany(company);
		job.setLocation(location);
		job.setCategory(category);
		job.setStatus(status);
		job.setDescription(description);

		JobDao dao = new JobDaoImpl();
		boolean success = dao.addJob(job);

		HttpSession session = req.getSession();

		if (success) {
			session.setAttribute("succMsg", "Job added successfully!");
		} else {
			session.setAttribute("errMsg", "Something went wrong. Please try again.");
		}

		res.sendRedirect("viewJobs");
	}
}
