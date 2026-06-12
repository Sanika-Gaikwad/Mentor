<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ include file="header.jsp" %>

<div class="container d-flex justify-content-center align-items-center" style="min-height: 90vh;">
    <div class="card shadow-lg p-4 text-center w-100" style="max-width: 400px;">

        <h4 class="text-primary mb-3">
            <i class="bi bi-box-arrow-in-right"></i> Welcome to MentorNotify
        </h4>

        <p class="text-muted mb-4">
            Please login or sign up to continue
        </p>

        <!-- Login Button -->
        <a href="login" class="btn btn-success w-100 mb-2">
            <i class="bi bi-person-check-fill"></i> Go to Login Page
        </a>

        <!-- Signup Button -->
        <a href="signup" class="btn btn-primary w-100">
            <i class="bi bi-person-plus-fill"></i> New User? Sign Up
        </a>

    </div>
</div>

<%@ include file="footer.jsp" %>