<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>${pageTitle}</title>

<!-- Bootstrap + Icons -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">

<style>

body{
    background:#f4f8fb;
    font-family:'Poppins',sans-serif;
}

/* 🔷 Navbar Gradient */
.navbar{
    background: linear-gradient(135deg,#0f2027,#2c5364,#00b4db);
    padding:12px 20px;
}

/* Logo */
.navbar-brand{
    font-size:20px;
    letter-spacing:1px;
}

/* Buttons */
.navbar .btn{
    border-radius:25px;
    padding:6px 16px;
    font-size:14px;
    transition:0.3s;
}

/* Hover effect */
.navbar .btn:hover{
    transform:translateY(-2px);
}

/* Card Style */
.card{
    border:none;
    border-radius:15px;
    box-shadow:0 8px 25px rgba(0,0,0,0.1);
}

</style>
</head>

<body>

<!-- 🔷 COMMON NAVBAR -->
<nav class="navbar navbar-expand-lg navbar-dark shadow">

<div class="container-fluid">

    <!-- Logo -->
    <a class="navbar-brand fw-bold" href="mentorhome">
        <i class="bi bi-bell-fill"></i> MentorNotify
    </a>

    <!-- Buttons -->
    <div class="d-flex">

        <!-- Login -->
        <a href="login" class="btn btn-light btn-sm me-2">
            <i class="bi bi-house-door"></i> Login
        </a>

        <!-- Back -->
        <a href="javascript:history.back()" class="btn btn-light btn-sm me-2">
            <i class="bi bi-arrow-left-circle"></i> Back
        </a>

        <!-- Logout -->
        <a href="logout" class="btn btn-warning btn-sm">
            <i class="bi bi-box-arrow-right"></i> Logout
        </a>

    </div>

</div>

</nav>