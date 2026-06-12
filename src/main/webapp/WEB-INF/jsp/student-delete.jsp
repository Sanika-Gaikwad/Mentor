<%@ include file="header.jsp" %>

<div class="container mt-5">
<div class="card p-4 shadow" style="max-width:400px;margin:auto;">

<h4 class="text-center text-danger mb-3">Delete Student</h4>

<form action="delete-student" method="get">

    <input type="number" name="id" class="form-control mb-3" placeholder="Student ID" required>

    <button class="btn btn-danger w-100">Delete</button>

</form>

</div>
</div>

<%@ include file="footer.jsp" %>