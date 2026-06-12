<%@ include file="header.jsp" %>

<div class="container mt-5">
<div class="card p-4 shadow" style="max-width:500px;margin:auto;">

<h4 class="text-center text-primary mb-3">Add Student</h4>

<form action="add-student" method="post">

    <input type="text" name="name" class="form-control mb-2" placeholder="Name" required>

    <input type="text" name="className" class="form-control mb-2" placeholder="Class" required>

    <input type="text" name="parentMobile" class="form-control mb-2" placeholder="Parent Mobile" required>

    <input type="number" name="mentorId" class="form-control mb-3" placeholder="Mentor ID" >

    <button class="btn btn-success w-100">Add Student</button>

</form>

</div>
</div>

<%@ include file="footer.jsp" %>