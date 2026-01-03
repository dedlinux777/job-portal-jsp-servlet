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

@WebServlet("/deleteJob")
public class DeleteJobServlet extends HttpServlet {

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String id = req.getParameter("id");
		int jobId = Integer.parseInt(id);
		JobDao dao = new JobDaoImpl();
		Boolean success = dao.deleteJobById(jobId);
		HttpSession session = req.getSession();
		if (success) {
			session.setAttribute("succMsg", "Job deleted successfully!");
		} else {
			session.setAttribute("errMsg", "Something went wrong. Please try again.");
		}
		resp.sendRedirect("viewJobs");
	}

}
