<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ include file="header.jsp" %>

<div class="container mt-5">
    <div class="text-center mb-4">
        <h3 class="text-primary">
            <i class="bi bi-mortarboard-fill"></i> Student Management Dashboard
        </h3>
        <p class="text-muted">Manage student operations easily</p>
    </div>

    <div class="row g-4 justify-content-center">

        <div class="col-md-4">
            <a href="student-add-form" class="text-decoration-none">
                <div class="card shadow text-center p-4 h-100">
                    <i class="bi bi-person-plus-fill text-success fs-1"></i>
                    <h5 class="mt-3">Add Student</h5>
                </div>
            </a>
        </div>

        <div class="col-md-4">
            <a href="student-update-form" class="text-decoration-none">
                <div class="card shadow text-center p-4 h-100">
                    <i class="bi bi-pencil-square text-warning fs-1"></i>
                    <h5 class="mt-3">Update Student</h5>
                </div>
            </a>
        </div>

        <div class="col-md-4">
            <a href="student-delete-form" class="text-decoration-none">
                <div class="card shadow text-center p-4 h-100">
                    <i class="bi bi-trash-fill text-danger fs-1"></i>
                    <h5 class="mt-3">Delete Student</h5>
                </div>
            </a>
        </div>

        <div class="col-md-4">
            <a href="student-getbyid-form" class="text-decoration-none">
                <div class="card shadow text-center p-4 h-100">
                    <i class="bi bi-search text-primary fs-1"></i>
                    <h5 class="mt-3">Get Student By ID</h5>
                </div>
            </a>
        </div>

        <div class="col-md-4">
            <a href="students" class="text-decoration-none">
                <div class="card shadow text-center p-4 h-100">
                    <i class="bi bi-list-ul text-info fs-1"></i>
                    <h5 class="mt-3">View All Students</h5>
                </div>
            </a>
        </div>

    </div>
</div>

<%@ include file="footer.jsp" %>