<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ include file="header.jsp" %>

<style>
body{
    background: linear-gradient(135deg,#667eea,#764ba2);
}

.login-card{
    border-radius:15px;
    backdrop-filter: blur(10px);
}

.form-control:focus{
    box-shadow:none;
    border-color:#764ba2;
}

.btn-login{
    background: linear-gradient(135deg,#667eea,#764ba2);
    border:none;
}

.btn-login:hover{
    opacity:0.9;
}
</style>

<div class="container d-flex justify-content-center align-items-center" style="min-height: 90vh;">

    <div class="card login-card shadow-lg p-4 w-100 bg-white" style="max-width: 420px;">

        <h3 class="text-center text-dark mb-4">
            <i class="bi bi-person-circle text-primary"></i> Login
        </h3>

        <form action="login" method="post">

            <div class="mb-3">
                <label class="form-label fw-bold">Username</label>
                <input type="text" name="username" class="form-control"
                       placeholder="Enter username" required>
            </div>

            <div class="mb-3">
                <label class="form-label fw-bold">Password</label>
                <input type="password" name="password" class="form-control"
                       placeholder="Enter password" required>
            </div>

            <div class="mb-3">
                <label class="form-label fw-bold">Role</label>
                <select name="role" class="form-select" required>
                    <option value="">-- Select Role --</option>
                    <option value="admin">Admin</option>
                    <option value="mentor">Mentor</option>
                    <option value="student">Student</option>
                </select>
            </div>

            <button type="submit" class="btn btn-login text-white w-100 mb-3">
                <i class="bi bi-box-arrow-in-right"></i> Login
            </button>

        </form>

        <div class="text-center">
            <span class="text-muted">New User?</span>
        </div>

        <a href="signup" class="btn btn-outline-primary w-100 mt-2">
            <i class="bi bi-person-plus"></i> Register Here
        </a>

        <!-- Error / Message -->
        <c:if test="${not empty msg}">
            <div class="alert alert-danger mt-3 text-center">
                ${msg}
            </div>
        </c:if>

    </div>

</div>

<%@ include file="footer.jsp" %>