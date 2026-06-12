<%@ include file="header.jsp" %>

<div class="container mt-5">
    <h3 class="text-center text-primary mb-4">Student Dashboard</h3>


<!-- Welcome Row -->
<div class="row text-center">
    <div class="col-md-12">
        <div class="card bg-info text-white p-3 mb-4">
            <h4>Welcome, ${user.username}!</h4>
        </div>
    </div>
</div>

<!-- Modules Row -->
<div class="row text-center">

    <!-- Student Module -->
    <div class="col-md-6">
        <a href="studenthome" class="text-decoration-none">
            <div class="card shadow p-4">
                <i class="bi bi-mortarboard-fill text-primary fs-1"></i>
                <h5 class="mt-3">Student Module</h5>
                <p class="text-muted">Manage students</p>
            </div>
        </a>
    </div>

    <!-- Attendance Report -->
    <div class="col-md-6">
        <a href="attendance-report" class="text-decoration-none">
            <div class="card shadow p-4">
                <i class="bi bi-file-earmark-text-fill text-warning fs-1"></i>
                <h5 class="mt-3">Attendance Report</h5>
                <p class="text-muted">View attendance records</p>
            </div>
        </a>
    </div>

</div>


</div>

<%@ include file="footer.jsp" %>
