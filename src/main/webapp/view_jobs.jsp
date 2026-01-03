<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Jobs | Job Portal</title>

<%@include file="all_components/all_css.jsp"%>

<style>
.view-job-container {
	min-height: 80vh;
	padding: 40px 0;
}

.job-card {
	background: #ffffff;
	border-radius: 8px;
	padding: 25px;
	margin-bottom: 20px;
	box-shadow: 0 4px 10px rgba(0, 0, 0, 0.08);
}

.job-title {
	font-size: 20px;
	font-weight: 600;
}

.job-desc {
	color: #555;
	margin-top: 5px;
}

.job-meta {
	margin-top: 15px;
}

.job-meta span {
	display: inline-block;
	background: #f1f3f5;
	padding: 6px 12px;
	border-radius: 5px;
	margin-right: 10px;
	font-size: 14px;
}

.job-actions {
	margin-top: 15px;
}
</style>

</head>
<body>

	<%@include file="all_components/navbar.jsp"%>

	<div class="container view-job-container">
		<%-- ================= SCRIPTLET FLASH MESSAGE LOGIC ================= --%>
		<%
		String succMsg = (String) session.getAttribute("succMsg");
		String errMsg = (String) session.getAttribute("errMsg");

		if (succMsg != null) {
		%>
		<div class="alert alert-success text-center">
			<strong>Success!</strong>
			<%=succMsg%>
		</div>
		<%
		session.removeAttribute("succMsg");
		}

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
		<%-- =================View All Jobs Dynamically========================= --%>

		<h3 class="text-center mb-4 text-primary">All Jobs</h3>

		<c:forEach var="job" items="${jobList}">
			<div class="job-card">

				<div class="row">
					<div class="col-md-10">

						<div class="job-title">${job.title}</div>

						<div class="job-desc">${job.description}</div>

						<div class="job-meta">
							<span>Location: ${job.location}</span> <span>Category:
								${job.category}</span> <span>Status: ${job.status}</span>
						</div>

						<p class="mt-2">
							<strong>Publish Date:</strong> ${job.publishDate}
						</p>

					</div>

					<div class="col-md-2 text-center">
						<i class="fas fa-clipboard-list fa-2x text-primary mb-3"></i>

						<div class="job-actions">
							<a href="editJob?id=${job.id}" class="btn btn-success btn-sm">Edit</a>
							<a href="deleteJob?id=${job.id}" class="btn btn-danger btn-sm">Delete</a>
						</div>
					</div>
				</div>

			</div>
		</c:forEach>

	</div>

	<%@include file="all_components/footer.jsp"%>

</body>
</html>
