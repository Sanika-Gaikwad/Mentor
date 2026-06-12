<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ include file="header.jsp" %>

<div class="container mt-5">
<div class="card p-4 shadow">

<h4 class="text-center text-primary mb-3">
    <i class="bi bi-person-lines-fill"></i> Student Details
</h4>

<!-- ✅ NOT FOUND MESSAGE -->
<c:if test="${empty s}">
    <div class="alert alert-danger text-center">
        Student Not Available ❌
    </div>
</c:if>

<!-- ✅ DATA FOUND -->
<c:if test="${not empty s}">
    <table class="table table-striped">
        <tr><th>ID</th><td>${s.studentId}</td></tr>
        <tr><th>Name</th><td>${s.name}</td></tr>
        <tr><th>Class</th><td>${s.className}</td></tr>
        <tr><th>Parent Mobile</th><td>${s.parentMobile}</td></tr>
        <tr><th>Mentor ID</th><td>${s.mentorId}</td></tr>
    </table>
</c:if>

</div>
</div>

<%@ include file="footer.jsp" %>