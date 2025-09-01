<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page isELIgnored="false" %>  

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard</title>
    <%@include file="allCss.jsp" %>
    <style>
        body {
            background-color: #f8f9fa;
        }
        .card {
            border-radius: 15px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.1);
            transition: transform 0.2s, box-shadow 0.2s;
        }
        .card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 25px rgba(0,0,0,0.15);
        }
        .card i {
            transition: transform 0.2s, color 0.2s;
        }
        .card:hover i {
            transform: scale(1.2);
        }
        .card-title {
            margin-top: 10px;
            font-weight: 600;
        }
        .card-text {
            font-size: 0.9rem;
            color: #555;
        }
        .modal-footer a.btn {
            min-width: 80px;
        }
    </style>
</head>
<body>
<%@include file= "navbar.jsp" %>
<c:if test="${empty userobj }">
    <c:redirect url="../Login.jsp"></c:redirect>
</c:if>

<div class="container mt-5">
    <h2 class="text-center mb-4 fw-bold">📚 Admin Dashboard</h2>
    <div class="row g-4">

        <div class="col-md-3">
            <a href="add_books.jsp" class="text-decoration-none text-dark">
                <div class="card text-center p-3 h-100">
                    <div class="card-body">
                        <i class="fa-solid fa-square-plus fa-5x text-primary"></i>
                        <h5 class="card-title">Add Book</h5>
                        <p class="card-text">Add new books to the store</p>
                    </div>
                </div>
            </a>
        </div>

        <div class="col-md-3">
            <a href="all_books.jsp" class="text-decoration-none text-dark">
                <div class="card text-center p-3 h-100">
                    <div class="card-body">
                        <i class="fa-solid fa-book-open fa-5x text-success"></i>
                        <h5 class="card-title">All Books</h5>
                        <p class="card-text">View and manage all books</p>
                    </div>
                </div>
            </a>
        </div>

        <div class="col-md-3">
            <a href="orders.jsp" class="text-decoration-none text-dark">
                <div class="card text-center p-3 h-100">
                    <div class="card-body">
                        <i class="fa-solid fa-box-open fa-5x text-warning"></i>
                        <h5 class="card-title">Orders</h5>
                        <p class="card-text">Check customer orders</p>
                    </div>
                </div>
            </a>
        </div>

        <div class="col-md-3">
            <a href="#" data-bs-toggle="modal" data-bs-target="#logoutModal" class="text-decoration-none text-dark">
                <div class="card text-center p-3 h-100">
                    <div class="card-body">
                        <i class="fa-solid fa-right-from-bracket fa-5x text-danger"></i>
                        <h5 class="card-title">Logout</h5>
                        <p class="card-text">Exit from admin panel</p>
                    </div>
                </div>
            </a>
        </div>

    </div>
</div>

<!-- Logout Modal -->
<div class="modal fade" id="logoutModal" tabindex="-1" aria-labelledby="logoutModalLabel" aria-hidden="true">
  <div class="modal-dialog modal-dialog-centered">
    <div class="modal-content">

      <div class="modal-header">
        <h5 class="modal-title" id="logoutModalLabel">Logout Confirmation</h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
      </div>

      <div class="modal-body text-center">
        Are you sure you want to logout?
      </div>

      <div class="modal-footer justify-content-center">
        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">No</button>
        <a href="../logout" class="btn btn-primary">Yes</a>
      </div>

    </div>
  </div>
</div>

</body>
</html>
