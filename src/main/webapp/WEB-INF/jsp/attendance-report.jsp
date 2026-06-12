<%@ include file="header.jsp" %>

<div class="container mt-5">
<div class="card p-4 shadow" style="max-width:500px;margin:auto;">

<h4 class="text-center text-primary mb-3">
    <i class="bi bi-search"></i> Attendance Report
</h4>
 <!-- ===== Student Specific Report Form ===== -->
<form action="attendance-report" method="get">

    <input type="number" name="studentId"
           class="form-control mb-3"
           placeholder="Enter Student ID" required>

    <button class="btn btn-dark w-100">
        <i class="bi bi-bar-chart"></i> View Report
    </button>

</form>

<hr>
 <!-- ===== All Students Report Link ===== -->
        <div class="text-center mt-3">
            <a href="attendance-report" class="btn btn-primary w-100">
                <i class="bi bi-people-fill"></i> View All Students Attendance
            </a>
        </div>
        
        <div class="row mb-2">
    <div class="col">
        <input type="date" name="fromDate" class="form-control" required>
    </div>
    <div class="col">
        <input type="date" name="toDate" class="form-control" required>
    </div>
</div>

</div>
</div>

<%@ include file="footer.jsp" %>