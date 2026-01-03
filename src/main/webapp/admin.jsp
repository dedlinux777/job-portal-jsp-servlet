<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Dashboard | Job Portal</title>

<%@include file="all_components/all_css.jsp"%>

<style>
.admin-container {
	min-height: 80vh;
	padding: 40px 0;
}

.admin-card {
	background: #ffffff;
	border-radius: 8px;
	padding: 25px;
	box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
	text-align: center;
	transition: transform 0.2s ease;
}

.admin-card:hover {
	transform: translateY(-5px);
}

.admin-card h4 {
	margin-bottom: 10px;
	color: #2f3ea8;
}
</style>

</head>
<body>

	<%@include file="all_components/navbar.jsp"%>
	<div class="container admin-container">

		<h2 class="text-center mb-4">Admin Dashboard</h2>

		<div class="row">

			<!-- Post Job -->
			<div class="col-md-4 mb-4">
				<div class="admin-card">
					<h4>Post Job</h4>
					<p>Add new job openings and manage job listings.</p>
					<a href="post_job.jsp" class="btn btn-primary"> Post Job </a>
				</div>
			</div>

			<!-- View Jobs -->
			<div class="col-md-4 mb-4">
				<div class="admin-card">
					<h4>View Jobs</h4>
					<p>View all jobs posted on the portal.</p>
					<a href="viewJobs" class="btn btn-primary"> View Jobs </a>
				</div>
			</div>

			<!-- View Applications -->
			<div class="col-md-4 mb-4">
				<div class="admin-card">
					<h4>Applications</h4>
					<p>View job applications submitted by users.</p>
					<a href="view_applications.jsp" class="btn btn-primary"> View
						Applications </a>
				</div>
			</div>

		</div>
	</div>

	<%@include file="all_components/footer.jsp"%>

</body>
</html>
