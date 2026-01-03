<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@include file="all_components/auth_check.jsp"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Post Job | Job Portal</title>

<%@include file="all_components/all_css.jsp"%>

<style>
.post-job-container {
	min-height: 80vh;
	padding: 40px 0;
}

.post-job-card {
	background: #ffffff;
	padding: 30px;
	border-radius: 8px;
	box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
}

.post-job-header {
	text-align: center;
	margin-bottom: 30px;
}

.post-job-header h3 {
	color: #28a745;
	font-weight: 600;
}
</style>

</head>
<body>

	<%@include file="all_components/navbar.jsp"%>

	<div class="container post-job-container">

		<div class="row justify-content-center">
			<div class="col-md-10">

				<div class="post-job-card">

					<!-- Header -->
					<div class="post-job-header">
						<h3>
							<i class="fas fa-users"></i> Add Jobs
						</h3>
					</div>

					<!-- Job Form -->
					<form action="postJob" method="post">

						<!-- Job Title -->
						<div class="form-group">
							<label>Enter Title</label> <input type="text" name="title"
								class="form-control" placeholder="Job title" required>
						</div>
						<div class="form-group">
							<label>Enter Company name</label> <input type="text"
								name="company" class="form-control" placeholder="company name"
								required>
						</div>

						<!-- Location, Category, Status -->
						<div class="form-row">

							<div class="form-group col-md-4">
								<label>Location</label> <select name="location"
									class="form-control" required>
									<option value="">Choose...</option>
									<option>Bangalore</option>
									<option>Hyderabad</option>
									<option>Chennai</option>
									<option>Pune</option>
									<option>Remote</option>
								</select>
							</div>

							<div class="form-group col-md-4">
								<label>Category</label> <select name="category"
									class="form-control" required>
									<option value="">Choose...</option>
									<option>IT</option>
									<option>Finance</option>
									<option>Marketing</option>
									<option>HR</option>
									<option>Sales</option>
								</select>
							</div>

							<div class="form-group col-md-4">
								<label>Status</label> <select name="status" class="form-control">
									<option value="Active">Active</option>
									<option value="Inactive">Inactive</option>
								</select>
							</div>

						</div>

						<!-- Description -->
						<div class="form-group">
							<label>Enter Description</label>
							<textarea name="description" rows="6" class="form-control"
								placeholder="Job description" required></textarea>
						</div>

						<!-- Submit -->
						<button type="submit" class="btn btn-success">Publish Job
						</button>

					</form>

				</div>
			</div>
		</div>
	</div>

	<%@include file="all_components/footer.jsp"%>

</body>
</html>
