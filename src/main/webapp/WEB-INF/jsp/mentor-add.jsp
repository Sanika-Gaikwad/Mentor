<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<%@ include file="header.jsp" %>

<div class="container d-flex justify-content-center align-items-center" style="min-height: 90vh;">
    <div class="card shadow-lg p-4 w-100" style="max-width: 450px;">


    <h4 class="text-center text-primary mb-4">
        <i class="bi bi-person-plus-fill"></i> Add Mentor
    </h4>

    <form action="add-mentor" method="post">

        <!-- Name -->
        <div class="mb-3">
            <label class="form-label">Name</label>
            <input type="text" name="name" class="form-control" placeholder="Enter Name" required>
        </div>

        <!-- Email -->
        <div class="mb-3">
            <label class="form-label">Email</label>
            <input type="email" name="email" class="form-control" placeholder="Enter Email" required>
        </div>

        <!-- Mobile -->
        <div class="mb-3">
            <label class="form-label">Mobile</label>
            <input type="text" name="mobile" class="form-control" placeholder="Enter Mobile Number" required>
        </div>

        <!-- Submit Button -->
        <button type="submit" class="btn btn-success w-100">
            <i class="bi bi-check-circle-fill"></i> Add Mentor
        </button>

    </form>

</div>


</div>

<%@ include file="footer.jsp" %>
