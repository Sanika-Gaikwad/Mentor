<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ include file="header.jsp" %>

<div class="container d-flex justify-content-center align-items-center" style="min-height: 80vh;">
    <div class="card shadow-lg p-4 w-100" style="max-width: 700px;">

        <h4 class="text-center text-primary mb-4">
            <i class="bi bi-person-lines-fill"></i> Mentor Details
        </h4>

        <table class="table table-striped">
            <thead class="table-primary">
                <tr>
                    <th>Mentor ID</th>
                    <th>Name</th>
                    <th>Email</th>
                    <th>Department ID</th>
                </tr>
            </thead>

           <tbody>

<c:choose>

    <c:when test="${not empty mentor}">
        <tr>
            <td>${mentor.mentorId}</td>
            <td>${mentor.name}</td>
            <td>${mentor.email}</td>
            <td>${mentor.mobile}</td>
        </tr>
    </c:when>

    <c:otherwise>
        <tr>
            <td colspan="4" class="text-center text-danger fw-bold">
                Mentor Not Available
            </td>
        </tr>
    </c:otherwise>

</c:choose>

</tbody>
        </table>

    </div>
</div>

<%@ include file="footer.jsp" %>