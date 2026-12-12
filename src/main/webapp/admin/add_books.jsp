<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page isELIgnored="false" %>  

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Add New Book</title>
    <%@include file="allCss.jsp" %>
    <style>
        body {
            background: linear-gradient(135deg, #e0f2fe, #f8f9fa);
            min-height: 100vh;
        }
        .card {
            border-radius: 20px;
            box-shadow: 0 8px 25px rgba(0,0,0,0.12);
            transition: transform 0.3s, box-shadow 0.3s;
        }
        .card:hover {
            transform: translateY(-5px);
            box-shadow: 0 12px 30px rgba(0,0,0,0.18);
        }
        .btn-primary {
            background: linear-gradient(90deg, #00796b, #00c6ff);
            border: none;
            font-weight: 600;
            transition: transform 0.2s, box-shadow 0.2s;
        }
        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 18px rgba(0,0,0,0.2);
        }
        .btn-secondary {
            background-color: #6c757d;
            border: none;
        }
        .btn-secondary:hover {
            background-color: #5a6268;
        }
        .form-label {
            font-weight: 600;
        }
        .alert {
            border-radius: 12px;
            padding: 10px 15px;
        }
    </style>
</head>
<body>
<%@include file= "navbar.jsp" %>

<c:if test="${empty userobj}">
    <c:redirect url="../login.jsp"></c:redirect>
</c:if>

<div class="container mt-5 mb-5">
    <div class="row justify-content-center">
        <div class="col-md-6">
            <div class="card p-4">
                <h3 class="text-center mb-4 fw-bold text-primary">📖 Add New Book</h3>

                <!-- Success / Error Messages -->
                <c:if test="${not empty sessionScope.successMsg}">
                    <div class="alert alert-success text-center">${sessionScope.successMsg}</div>
                    <c:remove var="successMsg" scope="session"/>
                </c:if>
                <c:if test="${not empty sessionScope.errorMsg}">
                    <div class="alert alert-danger text-center">${sessionScope.errorMsg}</div>
                    <c:remove var="errorMsg" scope="session"/>
                </c:if>

                <!-- Book Form -->
                <form action="<%=request.getContextPath()%>/add_books" method="post" enctype="multipart/form-data">
                    <div class="mb-3">
                        <label class="form-label">Book Title</label>
                        <input type="text" name="title" class="form-control" placeholder="Enter book title" required>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Author</label>
                        <input type="text" name="author" class="form-control" placeholder="Enter author name" required>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Category</label>
                        <select name="category" class="form-select" required>
                            <option value="">-- Select Category --</option>
                            <option value="New">New</option>
                            <option value="Novel">Novel</option>
                            <option value="Science">Science</option>
                            <option value="Technology">Technology</option>
                            <option value="Education">Education</option>
                            <option value="Other">Other</option>
                        </select>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Price (₹)</label>
                        <input type="number" name="price" step="0.01" class="form-control" placeholder="Enter price" required>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Book Status</label>
                        <select name="status" class="form-select" required>
                            <option value="Available">Available</option>
                            <option value="Out of Stock">Out of Stock</option>
                        </select>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Upload Photo</label>
                        <input type="file" name="bimg" class="form-control" accept="image/*">
                    </div>

                    <div class="d-grid mb-3">
                        <button type="submit" class="btn btn-primary">Add Book</button>
                    </div>
                </form>

                <div class="text-center">
                    <a href="admin.jsp" class="btn btn-secondary btn-sm">⬅ Back to Dashboard</a>
                </div>
            </div>
        </div>
    </div>
</div>

<%@include file="footer.jsp" %>
</body>
</html>
