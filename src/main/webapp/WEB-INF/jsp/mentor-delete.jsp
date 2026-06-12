<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ include file="header.jsp" %>

<div class="container d-flex justify-content-center align-items-center" style="min-height: 80vh;">
    <div class="card shadow-lg p-4 w-100 border-danger" style="max-width: 450px;">

        <h4 class="text-center text-danger mb-4">
            <i class="bi bi-trash-fill"></i> Delete Mentor
        </h4>

        <form action="delete-mentor" method="get">

            <!-- Mentor ID -->
            <div class="mb-3">
                <label class="form-label">Mentor ID</label>
                <input type="number" name="id" class="form-control" placeholder="Enter Mentor ID" required>
            </div>

            <!-- Delete Button -->
            <button type="submit" class="btn btn-danger w-100">
                <i class="bi bi-trash"></i> Delete Mentor
            </button>

        </form>

        <!-- Message -->
        <c:if test="${not empty msg}">
            <div class="alert alert-warning mt-3 text-center">
                ${msg}
            </div>
        </c:if>

    </div>
</div>

<%@ include file="footer.jsp" %>