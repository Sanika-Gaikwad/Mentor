<%@ include file="header.jsp" %>

<div class="container mt-5">
    <h3 class="text-center text-primary mb-4">Admin Dashboard</h3>

    <!-- Top Statistics -->
    <div class="row text-center">
        <div class="col-md-3">
            <div class="card bg-info text-white p-3 mb-3">
                Total Students
                <h4>${totalStudents}</h4>
            </div>
        </div>

        <div class="col-md-3">
            <div class="card bg-success text-white p-3 mb-3">
                Total Mentors
                <h4>${totalMentors}</h4>
            </div>
        </div>

        <div class="col-md-3">
            <div class="card bg-primary text-white p-3 mb-3">
                Present Today
                <h4>${presentToday}</h4>
            </div>
        </div>

        <div class="col-md-3">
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

        <!-- Student Module -->
        <div class="col-md-4">
            <a href="studenthome" class="text-decoration-none">
                <div class="card shadow p-4">
                    <i class="bi bi-mortarboard-fill text-primary fs-1"></i>
                    <h5 class="mt-3">Student Module</h5>
                    <p class="text-muted">Manage students</p>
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

    </div>

</div>

<%@ include file="footer.jsp" %>