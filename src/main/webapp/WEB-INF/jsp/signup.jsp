<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Sign Up - MentorNotify</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">

<style>

body{
    background: linear-gradient(135deg,#667eea,#764ba2);
}

.signup-card{
    border-radius:15px;
}

.form-control:focus,
.form-select:focus{
    box-shadow:none;
    border-color:#764ba2;
}

.btn-signup{
    background: linear-gradient(135deg,#667eea,#764ba2);
    border:none;
}

.btn-signup:hover{
    opacity:0.9;
}

</style>

</head>

<body>

<div class="container d-flex justify-content-center align-items-center" style="min-height:100vh;">

    <div class="card signup-card shadow-lg p-4 w-100" style="max-width:420px;">

        <h3 class="text-center mb-4">
            <i class="bi bi-person-plus text-primary"></i> Sign Up
        </h3>

        <form method="post" action="signup">

            <div class="mb-3">
                <label class="form-label fw-bold">Username</label>
                <input type="text" name="username" class="form-control" placeholder="Enter username" required>
            </div>

            <div class="mb-3">
                <label class="form-label fw-bold">Password</label>
                <input type="password" name="password" class="form-control" placeholder="Enter password" required>
            </div>

            <div class="mb-3">
                <label class="form-label fw-bold">Role</label>
                <select name="role" class="form-select" required>
                    <option value="">-- Select Role --</option>
                    <option value="admin">Admin</option>
                    <option value="mentor">Mentor</option>
                    <option value="student">Student</option>
                </select>
            </div>

            <div class="text-danger text-center mb-2">
                ${msg}
            </div>

            <button type="submit" class="btn btn-signup text-white w-100 mb-3">
                <i class="bi bi-person-check"></i> Create Account
            </button>

            <p class="text-center">
                Already have an account? 
                <a href="login" class="fw-bold text-primary">Login</a>
            </p>

        </form>

    </div>

</div>

</body>
</html>