<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ include file="header.jsp" %>

<div class="container d-flex justify-content-center align-items-center" style="min-height: 80vh;">
    <div class="card shadow-lg p-4 text-center w-100" style="max-width: 500px;">

        <i class="bi bi-check-circle-fill text-success fs-1 mb-3"></i>

        <h4 class="mb-3">${msg}</h4>

        <div class="d-flex justify-content-center gap-2 mt-3">
            <a href="mentorhome" class="btn btn-primary">
                <i class="bi bi-house-door"></i> Home
            </a>

            <a href="javascript:history.back()" class="btn btn-outline-secondary">
                <i class="bi bi-arrow-left"></i> Back
            </a>
        </div>

    </div>
</div>

<%@ include file="footer.jsp" %>