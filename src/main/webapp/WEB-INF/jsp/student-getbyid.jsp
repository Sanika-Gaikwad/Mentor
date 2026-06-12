<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ include file="header.jsp" %>

<div class="container d-flex justify-content-center align-items-center" style="min-height: 80vh;">
    <div class="card shadow-lg p-4 w-100" style="max-width: 450px;">

        <h4 class="text-center text-primary mb-4">
            <i class="bi bi-search"></i> Get Student By ID
        </h4>

        <form action="get-student" method="get">
            <div class="mb-3">
                <label class="form-label">Student ID</label>
                <input type="number" name="id" class="form-control" placeholder="Enter Student ID" required>
            </div>

            <div class="d-grid">
                <button type="submit" class="btn btn-primary">
                    <i class="bi bi-search"></i> Get Student
                </button>
            </div>
        </form>

    </div>
</div>

<%@ include file="footer.jsp" %>