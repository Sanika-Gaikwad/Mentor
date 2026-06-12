<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ include file="header.jsp" %>

<div class="container mt-5">

    <h4 class="text-center text-success mb-4">
        📊 Student Attendance Report
    </h4>

    <!-- ===== Summary Badges ===== -->
    <c:if test="${not empty list}">
        <div class="row mb-3 justify-content-center">
            <div class="col-md-6 text-center">
                <span class="badge bg-success fs-6 me-2">
                    Present: ${totalPresent}
                </span>
                <span class="badge bg-danger fs-6">
                    Absent: ${totalAbsent}
                </span>
            </div>
        </div>
    </c:if>

    <!-- ===== Attendance Table ===== -->
    <table class="table table-bordered table-striped table-hover">
        <thead class="table-dark">
            <tr>
                <th>Attendance ID</th>
                <th>Student ID</th>
                <th>Date</th>
                <th>Status</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="a" items="${list}">
                <tr>
                    <td>${a.attendanceId}</td>
                    <td>${a.studentId}</td>
                    <td>${a.attDate}</td>
                    <td>
                        <span class="badge bg-${a.status == 'Present' ? 'success' : 'danger'}">
                            ${a.status}
                        </span>
                    </td>
                </tr>
            </c:forEach>
        </tbody>
    </table>

    <!-- ===== No Records ===== -->
    <c:if test="${empty list}">
        <div class="alert alert-warning text-center">
            ⚠️ No Attendance Records Found
        </div>
    </c:if>

</div>

<%@ include file="footer.jsp" %>