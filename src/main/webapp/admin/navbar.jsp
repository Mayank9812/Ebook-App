<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@page isELIgnored="false"%>
<!-- Top thin bar -->
<div class="container-fluid" style="height: 6px; background: linear-gradient(90deg, #00c6ff, #0072ff);"></div>

<!-- Header with logo and user info -->
<div class="container-fluid p-3 bg-white shadow-sm border-bottom">
    <div class="row align-items-center">
        <div class="col-md-3">
            <h3 class="fw-bold text-teal">
                <i class="fa-solid fa-book"></i> EBook
            </h3>
        </div>
        <div class="col-md-3 ms-auto d-flex justify-content-end gap-2">
            <!-- User logged in -->
            <c:if test="${not empty userobj}">
                <a class="btn btn-outline-teal d-flex align-items-center gap-1" href="#"><i class="fa-solid fa-user-tie"></i> ${userobj.name}</a>
                <a data-bs-toggle="modal" data-bs-target="#logoutModal" class="btn btn-outline-teal d-flex align-items-center gap-1"><i class="fa-solid fa-right-to-bracket"></i> Logout</a>
            </c:if>
            <!-- User not logged in -->
            <c:if test="${empty userobj}">
                <a href="login.jsp" class="btn btn-outline-teal d-flex align-items-center gap-1"><i class="fa-solid fa-right-to-bracket"></i> Login</a>
                <a href="register.jsp" class="btn btn-outline-teal d-flex align-items-center gap-1"><i class="fa-solid fa-user-plus"></i> Register</a>
            </c:if>
        </div>
    </div>
</div>

<!-- Logout Modal -->
<div class="modal fade" id="logoutModal" tabindex="-1" aria-labelledby="logoutModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content border-teal">
            <div class="modal-header bg-teal text-white">
                <h5 class="modal-title" id="logoutModalLabel"><i class="fa-solid fa-right-from-bracket"></i> Logout</h5>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body text-center">
                Do you want to logout?
            </div>
            <div class="modal-footer justify-content-center">
                <button type="button" class="btn btn-outline-secondary" data-bs-dismiss="modal">No</button>
                <a href="../logout" class="btn btn-teal text-white">Yes</a>
            </div>
        </div>
    </div>
</div>

<!-- Main Navbar -->
<nav class="navbar navbar-expand-lg navbar-teal shadow-sm">
    <div class="container-fluid">
        <a class="navbar-brand text-white" href="admin.jsp"><i class="fa-regular fa-house"></i> Home</a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarContent" 
            aria-controls="navbarContent" aria-expanded="false" aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
        </button>
    </div>
</nav>

<style>
    :root {
        --teal: #00796b;
        --teal-light: #00c6ff;
    }
    .text-teal { color: var(--teal) !important; }
    .border-teal { border-color: var(--teal) !important; }
    .btn-teal { background-color: var(--teal); border-color: var(--teal); }
    .btn-teal:hover { background-color: #004d40; border-color: #004d40; }
    .btn-outline-teal { color: var(--teal); border-color: var(--teal); }
    .btn-outline-teal:hover { background-color: var(--teal); color: #fff; }
    .navbar-teal { background: linear-gradient(90deg, var(--teal-light), var(--teal)); }
</style>
