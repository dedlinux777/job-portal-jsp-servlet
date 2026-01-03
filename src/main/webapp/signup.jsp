<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Signup | Job Portal</title>

<%@include file="all_components/all_css.jsp"%>

<style>
.signup-container {
	min-height: 80vh;
	display: flex;
	align-items: center;
	justify-content: center;
}

.signup-card {
	width: 100%;
	max-width: 450px;
	padding: 30px;
	border-radius: 8px;
	box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
}
</style>

</head>
<body>

	<%@include file="all_components/navbar.jsp"%>

	<div class="container signup-container">
		<div class="signup-card bg-white">

			<h3 class="text-center mb-4">Create Account</h3>

			<!-- Signup Form -->
			<form action="register" method="post">

				<div class="form-group">
					<label>Full Name</label> <input type="text" name="name"
						class="form-control" placeholder="Enter full name" required>
				</div>

				<div class="form-group">
					<label>Email</label> <input type="email" name="email"
						class="form-control" placeholder="Enter email" required>
				</div>

				<div class="form-group">
					<label>Password</label> <input type="password" name="password"
						class="form-control" placeholder="Create password" required>
				</div>
				<!-- Qualification Dropdown -->
				<div class="form-group">
					<label for="qualification">Highest Qualification:</label> <select
						name="qualification" id="qualification" class="form-control"
						required>
						<option value="" disabled selected>-- Select
							Qualification --</option>
						<option value="Diploma">Diploma</option>
						<option value="Bachelor's Degree">Bachelor's Degree
							(B.E/B.Tech/B.Sc/B.A)</option>
						<option value="Master's Degree">Master's Degree
							(M.E/M.Tech/MBA/M.Sc)</option>
						<option value="PhD">PhD / Doctorate</option>
					</select>
				</div>

				<button type="submit" class="btn btn-primary btn-block">
					Sign Up</button>

			</form>

			<div class="text-center mt-3">
				<small> Already have an account? <a href="login.jsp">Login</a>
				</small>
			</div>

		</div>
	</div>

	<%@include file="all_components/footer.jsp"%>

</body>
</html>
