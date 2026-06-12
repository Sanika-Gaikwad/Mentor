<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ include file="header.jsp" %>

<div class="container mt-5">
    <div class="text-center mb-4">
        <h3 class="text-primary">
            <i class="bi bi-people-fill"></i> Mentor Management Dashboard
        </h3>
        <p class="text-muted">Manage mentor operations easily</p>
    </div>

    <div class="row g-4 justify-content-center">

        <div class="col-md-4">
            <a href="mentor-add-form" class="text-decoration-none">
                <div class="card shadow text-center p-4 h-100">
                    <i class="bi bi-person-plus-fill text-success fs-1"></i>
                    <h5 class="mt-3">Add Mentor</h5>
                    <p class="text-muted">Register new mentor</p>
                </div>
            </a>
        </div>

        <div class="col-md-4">
            <a href="mentor-update-form" class="text-decoration-none">
                <div class="card shadow text-center p-4 h-100">
                    <i class="bi bi-pencil-square text-warning fs-1"></i>
                    <h5 class="mt-3">Update Mentor</h5>
                    <p class="text-muted">Modify mentor information</p>
                </div>
            </a>
        </div>

        <div class="col-md-4">
            <a href="mentor-delete-form" class="text-decoration-none">
                <div class="card shadow text-center p-4 h-100">
                    <i class="bi bi-trash-fill text-danger fs-1"></i>
                    <h5 class="mt-3">Delete Mentor</h5>
                    <p class="text-muted">Remove mentor record</p>
                </div>
            </a>
        </div>

        <div class="col-md-4">
            <a href="mentor-getbyid-form" class="text-decoration-none">
                <div class="card shadow text-center p-4 h-100">
                    <i class="bi bi-search text-primary fs-1"></i>
                    <h5 class="mt-3">Get Mentor By ID</h5>
                    <p class="text-muted">View specific mentor details</p>
                </div>
            </a>
        </div>

        <div class="col-md-4">
            <a href="mentors" class="text-decoration-none">
                <div class="card shadow text-center p-4 h-100">
                    <i class="bi bi-list-ul text-info fs-1"></i>
                    <h5 class="mt-3">View All Mentors</h5>
                    <p class="text-muted">List of all mentors</p>
                </div>
            </a>
        </div>

    </div>
</div>

<%@ include file="footer.jsp" %>