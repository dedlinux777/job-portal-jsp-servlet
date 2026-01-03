<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Job Portal | Home</title>

<%@include file="all_components/all_css.jsp"%>

<style>
/* Hero section */
.hero {
	background: linear-gradient(to right, #2f3ea8, #4b5bdc);
	color: white;
	padding: 80px 20px;
	text-align: center;
}

.hero h1 {
	font-size: 48px;
	font-weight: bold;
}

.hero p {
	font-size: 18px;
	margin-top: 15px;
}

/* Buttons */
.hero .btn {
	margin: 10px;
	padding: 10px 25px;
	font-size: 16px;
}

/* Features section */
.features {
	padding: 60px 20px;
	background-color: #f8f9fa;
}

.feature-card {
	background: white;
	padding: 25px;
	border-radius: 8px;
	box-shadow: 0 4px 10px rgba(0, 0, 0, 0.08);
	text-align: center;
	height: 100%;
}

.feature-card h4 {
	margin-bottom: 10px;
	color: #2f3ea8;
}
</style>

</head>
<body>

	<%@include file="all_components/navbar.jsp"%>

	<!-- HERO SECTION -->
	<section class="hero">
		<h1>Welcome to Job Portal</h1>
		<p>Your one-stop platform to find jobs and hire talent</p>

		<a href="viewJobs" class="btn btn-light"> View Jobs </a>
	</section>

	<!-- FEATURES SECTION -->
	<section class="features">
		<div class="container">
			<div class="row">

				<div class="col-md-4 mb-4">
					<div class="feature-card">
						<h4>Search Jobs</h4>
						<p>Browse jobs by company, location, and role. Find the right
							opportunity for your career.</p>
					</div>
				</div>

				<div class="col-md-4 mb-4">
					<div class="feature-card">
						<h4>Post Jobs</h4>
						<p>Recruiters can easily post job openings and reach the right
							candidates quickly.</p>
					</div>
				</div>

				<div class="col-md-4 mb-4">
					<div class="feature-card">
						<h4>Apply Online</h4>
						<p>Apply for jobs directly through the portal with a simple
							and fast process.</p>
					</div>
				</div>

			</div>
		</div>
	</section>

</body>
</html>
