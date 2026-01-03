package com.jobportal.controller;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

import com.jobportal.dao.*;
import com.jobportal.model.Jobs;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/viewJobs")
public class ViewJobsServlet extends HttpServlet {

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		HttpSession session = req.getSession(false);

		//  AUTH CHECK
		if (session == null || session.getAttribute("userObj") == null) {
			resp.sendRedirect("login.jsp");
			return;
		}

		JobDao dao = new JobDaoImpl();
		List<Jobs> jobList = dao.getAllJobs();

		req.setAttribute("jobList", jobList);
		req.getRequestDispatcher("view_jobs.jsp").forward(req, resp);
	}
}
