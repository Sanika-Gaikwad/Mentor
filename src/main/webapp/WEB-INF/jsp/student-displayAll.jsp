<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ include file="header.jsp" %>

<div class="container mt-5">
<div class="card p-4 shadow">

<h4 class="text-center text-primary mb-3">Student List</h4>

<table class="table table-striped table-hover">
<thead class="table-primary">
<tr>
<th>ID</th>
<th>Name</th>
<th>Class</th>
<th>Parent Mobile</th>
<th>Mentor ID</th>
</tr>
</thead>

<tbody>
<c:forEach var="s" items="${list}">
<tr>
<td>${s.studentId}</td>
<td>${s.name}</td>
<td>${s.className}</td>
<td>${s.parentMobile}</td>
<td>${s.mentorId}</td>
</tr>
</c:forEach>
</tbody>

</table>

</div>
</div>

<%@ include file="footer.jsp" %>