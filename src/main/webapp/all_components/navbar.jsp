<%@ page isELIgnored="false"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>


<nav class="navbar navbar-expand-lg navbar-dark"
	style="background-color: #2f3ea8;">

	<!-- Brand -->
	<a class="navbar-brand font-weight-bold" href="index.jsp"> Job
		Portal </a>

	<button class="navbar-toggler" type="button" data-toggle="collapse"
		data-target="#navbarContent" aria-controls="navbarContent"
		aria-expanded="false" aria-label="Toggle navigation">
		<span class="navbar-toggler-icon"></span>
	</button>

	<div class="collapse navbar-collapse" id="navbarContent">

		<!-- Left Menu -->
		<ul class="navbar-nav mr-auto">

			<li class="nav-item mr-2"><a class="nav-link nav-btn"
				href="index.jsp">Home</a></li>

			<!-- ✅ SHOW ONLY IF ADMIN -->
			<c:if
				test="${not empty sessionScope.userObj 
                         and sessionScope.userObj.role eq 'admin'}">
				<li class="nav-item mr-2"><a class="nav-link nav-btn"
					href="post_job.jsp"> Post Job </a></li>
			</c:if>

			<li class="nav-item"><a class="nav-link nav-btn" href="viewJobs">
					View Job </a></li>

		</ul>

		<!-- Right Menu -->
		<ul class="navbar-nav ml-auto">

			<!-- If user NOT logged in -->
			<c:if test="${empty sessionScope.userObj}">
				<li class="nav-item mr-2"><a
					class="btn btn-outline-light btn-sm" href="login.jsp"> Login </a></li>

				<li class="nav-item"><a class="btn btn-outline-light btn-sm"
					href="signup.jsp"> Signup </a></li>
			</c:if>

			<!-- If user logged in -->
			<c:if test="${not empty sessionScope.userObj}">
				<li class="nav-item"><a class="btn btn-outline-light btn-sm"
					href="logout"> Logout </a></li>
			</c:if>

		</ul>
	</div>
</nav>
