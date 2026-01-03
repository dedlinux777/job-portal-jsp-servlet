<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login | Job Portal</title>

<%@include file="all_components/all_css.jsp"%>

<style>
.login-container {
	min-height: 80vh;
	display: flex;
	align-items: center;
	justify-content: center;
}

.login-card {
	width: 100%;
	max-width: 400px;
	padding: 30px;
	border-radius: 8px;
	box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
}
</style>

</head>
<body>

	<%@include file="all_components/navbar.jsp"%>
	<%
	String succMsg = (String) session.getAttribute("succMsg");
	if (succMsg != null) {
	%>
	<div class="alert alert-success text-center">
		<strong>Success!</strong>
		<%=succMsg%>
	</div>
	<%
	session.removeAttribute("succMsg");
	}
	%>
	<%
	String errMsg = (String) session.getAttribute("errMsg");
	if (errMsg != null) {
	%>
	<div class="alert alert-danger text-center">
		<strong>Error!</strong>
		<%=errMsg%>
	</div>
	<%
	session.removeAttribute("errMsg");
	}
	%>


	<div class="container login-container">
		<div class="login-card bg-white">

			<h3 class="text-center mb-4">Login</h3>

			<!-- Login Form -->
			<form action="login" method="post">

				<div class="form-group">
					<label>Email</label> <input type="email" name="email"
						class="form-control" placeholder="Enter email" required>
				</div>

				<div class="form-group">
					<label>Password</label> <input type="password" name="password"
						class="form-control" placeholder="Enter password" required>
				</div>

				<button type="submit" class="btn btn-primary btn-block">
					Login</button>

			</form>

			<div class="text-center mt-3">
				<small> Don’t have an account? <a href="signup.jsp">Sign
						up</a>
				</small>
			</div>

		</div>
	</div>

	<%@include file="all_components/footer.jsp"%>

</body>
</html>
