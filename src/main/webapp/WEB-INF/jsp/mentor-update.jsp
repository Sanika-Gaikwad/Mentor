<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ include file="header.jsp" %>

<div class="container d-flex justify-content-center align-items-center" style="min-height: 85vh;">
    <div class="row w-100 justify-content-center">
        <div class="col-md-6">

            <div class="card shadow-lg rounded-4">
                <div class="card-header bg-warning text-dark text-center rounded-top-4">
                    <h4 class="mb-0">
                        <i class="bi bi-pencil-square"></i> Update Mentor Details
                    </h4>
                </div>

                <div class="card-body p-4">
                    <form action="update-mentor" method="post">

                        <div class="mb-3">
                            <label class="form-label">Mentor ID</label>
                            <input type="number" name="mentorId"
                                   class="form-control"
                                   placeholder="Enter Mentor ID"
                                   required>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Name</label>
                            <input type="text" name="name"
                                   class="form-control"
                                   placeholder="Enter Name"
                                   required>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Email</label>
                            <input type="email" name="email"
                                   class="form-control"
                                   placeholder="Enter Email"
                                   required>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Mobile</label>
                            <input type="text" name="mobile"
                                   class="form-control"
                                   placeholder="Enter Mobile Number"
                                   required>
                        </div>

                        <div class="d-grid">
                            <button type="submit"
                                    class="btn btn-warning fw-semibold text-dark">
                                <i class="bi bi-arrow-repeat"></i> Update Mentor
                            </button>
                        </div>

                    </form>
                </div>
            </div>

        </div>
    </div>
</div>

<%@ include file="footer.jsp" %>