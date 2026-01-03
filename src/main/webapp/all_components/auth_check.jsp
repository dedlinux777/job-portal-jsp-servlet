
<%
// AUTH CHECK
if (session == null || session.getAttribute("userObj") == null) {
	response.sendRedirect("login.jsp");
	return;
}
%>
