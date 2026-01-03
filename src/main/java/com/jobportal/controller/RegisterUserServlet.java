package com.jobportal.controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.jobportal.model.User;
import com.jobportal.dao.*;

@WebServlet("/register")
public class RegisterUserServlet extends HttpServlet {

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String name = req.getParameter("name");
		String email = req.getParameter("email");
		String password = req.getParameter("password");
		String qualification = req.getParameter("qualification");
		User user = new User();
		user.setName(name);
		user.setEmail(email);
		user.setPassword(password);
		user.setQualification(qualification);
		user.setRole("user");

		UserDao dao = new UserDaoImpl();
		boolean success = dao.addUser(user);
		HttpSession session = req.getSession();

		if (success) {
			session.setAttribute("succMsg", "User registered successfully!");
		} else {
			session.setAttribute("errMsg", "Something went wrong. Please try again.");
		}
		resp.sendRedirect("user.jsp");
	}

}
