<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page isELIgnored="false" %>  

<!-- Top thin bar -->
<div class="container-fluid" style="height: 10px; background-color: #303f9f;"></div>

<!-- Header with logo and user info -->
<div class="container-fluid p-3 bg-light shadow-sm">
    <div class="row align-items-center">
        <div class="col-md-3">
            <h3 class="fw-bold text-primary"><i class="fa-solid fa-book"></i> EBook</h3>
        </div>

        <div class="col-md-3 ms-auto d-flex justify-content-end gap-2">
            <!-- User logged in -->
            <c:if test="${not empty userobj}">
                <a class="btn btn-success" href="#"><i class="fa-solid fa-user-tie"></i> ${userobj.name}</a>
                <a data-bs-toggle="modal" data-bs-target="#logoutModal" class="btn btn-primary">
                    <i class="fa-solid fa-right-to-bracket"></i> Logout
                </a>
            </c:if>

            <!-- User not logged in -->
            <c:if test="${empty userobj}">
                <a href="login.jsp" class="btn btn-success"><i class="fa-solid fa-right-to-bracket"></i> Login</a>
                <a href="register.jsp" class="btn btn-primary"><i class="fa-solid fa-user-plus"></i> Register</a>
            </c:if>
        </div>
    </div>
</div>

<!-- Logout Modal -->
<div class="modal fade" id="logoutModal" tabindex="-1" aria-labelledby="logoutModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="logoutModalLabel">Logout</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                Do you want to logout?
            </div>
            <div class="modal-footer justify-content-center">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">No</button>
                <a href="../logout" class="btn btn-primary">Yes</a>
            </div>
        </div>
    </div>
</div>

<!-- Main Navbar -->
<nav class="navbar navbar-expand-lg navbar-dark bg-primary">
    <div class="container-fluid">
        <a class="navbar-brand" href=""><i class="fa-regular fa-house"></i> Home</a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" 
                data-bs-target="#navbarContent" aria-controls="navbarContent" 
                aria-expanded="false" aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
        </button>
    </div>
</nav>
