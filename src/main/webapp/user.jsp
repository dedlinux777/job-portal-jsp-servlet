<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@include file="all_components/auth_check.jsp"%>

<%
    // Role check: only normal users allowed
    com.jobportal.model.User u =
            (com.jobportal.model.User) session.getAttribute("userObj");

    if (!"user".equals(u.getRole())) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User Dashboard | Job Portal</title>

<%@include file="all_components/all_css.jsp"%>

<style>
.user-dashboard {
    min-height: 80vh;
    padding: 40px 0;
    background-color: #f8f9fa;
}

.user-card {
    background: #ffffff;
    padding: 25px;
    border-radius: 8px;
    box-shadow: 0 4px 10px rgba(0,0,0,0.1);
    text-align: center;
}

.user-card h4 {
    color: #2f3ea8;
    margin-bottom: 10px;
}

.user-card p {
    color: #555;
}

.user-card .btn {
    margin-top: 15px;
}
</style>

</head>
<body>

<%@include file="all_components/navbar.jsp"%>

<div class="container user-dashboard">

    <h3 class="text-center mb-4 text-primary">User Dashboard</h3>

    <div class="row justify-content-center">

        <!-- View Jobs -->
        <div class="col-md-4 mb-4">
            <div class="user-card">
                <h4>View Jobs</h4>
                <p>Browse and search available job opportunities.</p>
                <a href="viewJobs" class="btn btn-primary btn-sm">
                    View Jobs
                </a>
            </div>
        </div>

        <!-- Profile -->
        <div class="col-md-4 mb-4">
            <div class="user-card">
                <h4>My Profile</h4>
                <p>View your profile details and qualifications.</p>
                <a href="#" class="btn btn-info btn-sm">
                    View Profile
                </a>
            </div>
        </div>

        <!-- Applications (future) -->
        <div class="col-md-4 mb-4">
            <div class="user-card">
                <h4>My Applications</h4>
                <p>Track jobs you have applied for.</p>
                <a href="#" class="btn btn-success btn-sm disabled">
                    Coming Soon
                </a>
            </div>
        </div>

    </div>
</div>

<%@include file="all_components/footer.jsp"%>

</body>
</html>
