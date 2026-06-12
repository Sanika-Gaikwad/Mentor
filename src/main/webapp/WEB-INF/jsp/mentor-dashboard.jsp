<%@ include file="header.jsp" %>

<div class="container mt-5">
    <h3 class="text-center text-success mb-4">Mentor Dashboard</h3>


<!-- Top Statistics -->
<div class="row text-center">
    <div class="col-md-4">
        <div class="card bg-info text-white p-3 mb-3">
            My Students
            <h4>${myStudents}</h4>
        </div>
    </div>

    <div class="col-md-4">
        <div class="card bg-primary text-white p-3 mb-3">
            Present Today
            <h4>${presentToday}</h4>
        </div>
    </div>

    <div class="col-md-4">
        <div class="card bg-danger text-white p-3 mb-3">
            Absent Today
            <h4>${absentToday}</h4>
        </div>
    </div>
</div>

<hr>

<!-- Modules Row -->
<div class="row text-center">

    <!-- Mentor Module -->
    <div class="col-md-4">
        <a href="mentorhome" class="text-decoration-none">
            <div class="card shadow p-4">
                <i class="bi bi-person-check-fill text-success fs-1"></i>
                <h5 class="mt-3">Mentor Module</h5>
                <p class="text-muted">Manage mentors</p>
            </div>
        </a>
    </div>

    <!-- Attendance Report -->
    <div class="col-md-4">
        <a href="attendance-report" class="text-decoration-none">
            <div class="card shadow p-4">
                <i class="bi bi-file-earmark-text-fill text-warning fs-1"></i>
                <h5 class="mt-3">Attendance Report</h5>
                <p class="text-muted">View attendance records</p>
            </div>
        </a>
    </div>

    <!-- Attendance Module -->
    <div class="col-md-4">
        <a href="attendance-form" class="text-decoration-none">
            <div class="card shadow p-4">
                <i class="bi bi-calendar-check-fill text-danger fs-1"></i>
                <h5 class="mt-3">Attendance Module</h5>
                <p class="text-muted">Mark daily attendance</p>
            </div>
        </a>
    </div>

</div>


</div>

<%@ include file="footer.jsp" %>
