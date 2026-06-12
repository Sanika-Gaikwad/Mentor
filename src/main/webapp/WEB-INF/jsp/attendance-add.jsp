<%@ include file="header.jsp" %>

<div class="container mt-5">
<div class="card p-4 shadow" style="max-width:500px;margin:auto;">

<h4 class="text-center text-primary mb-3">Mark Attendance</h4>

<form action="mark-attendance" method="post">

    <input type="number" name="studentId" class="form-control mb-2"
           placeholder="Student ID" required>

    <input type="number" name="mentorId" class="form-control mb-2"
           placeholder="Mentor ID" required>

    <input type="date" name="attDate" class="form-control mb-2" required>

    <select name="status" class="form-control mb-3" required>
        <option value="">-- Select Status --</option>
        <option value="Present">Present</option>
        <option value="Absent">Absent</option>
    </select>

    <button class="btn btn-success w-100">Mark Attendance</button>

</form>

</div>
</div>

<%@ include file="footer.jsp" %>