<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ include file="header.jsp" %>

<div class="container d-flex justify-content-center align-items-center" style="min-height: 80vh;">
    <div class="card shadow-lg p-4 w-100" style="max-width: 900px;">

        <h4 class="text-center text-primary mb-4">
            <i class="bi bi-people-fill"></i> Mentor List
        </h4>

        <table class="table table-striped table-hover">
            <thead class="table-primary">
                <tr>
                    <th>Mentor ID</th>
                    <th>Name</th>
                    <th>Email</th>
                    <th>Mobile</th>
                </tr>
            </thead>

            <tbody>

                <c:choose>

                    <c:when test="${not empty list}">
                        <c:forEach var="m" items="${list}">
                            <tr>
                                <td>${m.mentorId}</td>
                                <td>${m.name}</td>
                                <td>${m.email}</td>
                                <td>${m.mobile}</td>
                            </tr>
                        </c:forEach>
                    </c:when>

                    <c:otherwise>
                        <tr>
                            <td colspan="4" class="text-center text-danger fw-bold">
                                No Mentor Records Found
                            </td>
                        </tr>
                    </c:otherwise>

                </c:choose>

            </tbody>
        </table>

    </div>
</div>

<%@ include file="footer.jsp" %>