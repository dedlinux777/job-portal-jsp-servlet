package com.jobportal.controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.jobportal.dao.UserDao;
import com.jobportal.dao.UserDaoImpl;
import com.jobportal.model.User;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		String email = req.getParameter("email");
		String password = req.getParameter("password");

		UserDao dao = new UserDaoImpl();
		User user = dao.login(email, password);

		HttpSession session = req.getSession();

		if (user != null) {
			session.setAttribute("userObj", user);

			if ("admin".equals(user.getRole())) {
				resp.sendRedirect("admin.jsp");
			} else {
				resp.sendRedirect("user.jsp");
			}

		} else {
			session.setAttribute("errMsg", "Invalid email or password");
			resp.sendRedirect("login.jsp");
		}
	}
}
