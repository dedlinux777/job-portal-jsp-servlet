<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@include file="all_components/auth_check.jsp"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Job | Job Portal</title>

<%@include file="all_components/all_css.jsp"%>

<style>
.edit-job-container {
	min-height: 80vh;
	padding: 40px 0;
}

.edit-job-card {
	background: #ffffff;
	padding: 30px;
	border-radius: 8px;
	box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
}

.edit-job-header {
	text-align: center;
	margin-bottom: 30px;
}

.edit-job-header h3 {
	color: #007bff;
	font-weight: 600;
}
</style>

</head>
<body>

	<%@include file="all_components/navbar.jsp"%>

	<div class="container edit-job-container">

		<div class="row justify-content-center">
			<div class="col-md-10">

				<div class="edit-job-card">

					<!-- Header -->
					<div class="edit-job-header">
						<h3>
							<i class="fas fa-edit"></i> Edit Job
						</h3>
					</div>

					<!-- Edit Job Form -->
					<form action="editJob" method="post">

						<!-- Hidden Job ID -->
						<input type="hidden" name="id" value="${job.id}" />

						<!-- Job Title -->
						<div class="form-group">
							<label>Job Title</label> <input type="text" name="title"
								class="form-control" value="${job.title}" required>
						</div>

						<!-- Company -->
						<div class="form-group">
							<label>Company</label> <input type="text" name="company"
								class="form-control" value="${job.company}" required>
						</div>

						<!-- Location, Category, Status -->
						<div class="form-row">

							<div class="form-group col-md-4">
								<label>Location</label> <select name="location"
									class="form-control" required>
									<option ${job.location=='Bangalore'?'selected':''}>Bangalore</option>
									<option ${job.location=='Hyderabad'?'selected':''}>Hyderabad</option>
									<option ${job.location=='Chennai'?'selected':''}>Chennai</option>
									<option ${job.location=='Pune'?'selected':''}>Pune</option>
									<option ${job.location=='Remote'?'selected':''}>Remote</option>
								</select>
							</div>

							<div class="form-group col-md-4">
								<label>Category</label> <select name="category"
									class="form-control" required>
									<option ${job.category=='IT'?'selected':''}>IT</option>
									<option ${job.category=='Finance'?'selected':''}>Finance</option>
									<option ${job.category=='Marketing'?'selected':''}>Marketing</option>
									<option ${job.category=='HR'?'selected':''}>HR</option>
									<option ${job.category=='Sales'?'selected':''}>Sales</option>
								</select>
							</div>

							<div class="form-group col-md-4">
								<label>Status</label> <select name="status" class="form-control">
									<option value="Active" ${job.status=='Active'?'selected':''}>Active</option>
									<option value="Inactive"
										${job.status=='Inactive'?'selected':''}>Inactive</option>
								</select>
							</div>

						</div>

						<!-- Description -->
						<div class="form-group">
							<label>Description</label>
							<textarea name="description" rows="6" class="form-control"
								required>${job.description}</textarea>
						</div>

						<!-- Submit -->
						<div class="text-center">
							<button type="submit" class="btn btn-primary">Update Job
							</button>
							<a href="viewJobs" class="btn btn-secondary ml-2"> Cancel </a>
						</div>

					</form>

				</div>
			</div>
		</div>
	</div>

	<%@include file="all_components/footer.jsp"%>

</body>
</html>
