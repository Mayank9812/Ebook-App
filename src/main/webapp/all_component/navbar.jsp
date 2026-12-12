<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@page isELIgnored="false"%>

<!-- Top thin bar -->
<div class="container-fluid"
	style="height: 6px; background: linear-gradient(90deg, #00c6ff, #0072ff);"></div>

<!-- Header with logo, search, and user info -->
<div class="container-fluid p-3 bg-white shadow-sm border-bottom">
	<div class="row align-items-center">
		<!-- Logo -->
		<div class="col-md-3 text-center text-md-start">
			<h3 class="fw-bold text-teal mb-0">
				<i class="fa-solid fa-book"></i> EBook
			</h3>
		</div>

		<!-- Search -->
		<div class="col-md-6 my-2 my-md-0">
			<form class="d-flex" role="search" action="search.jsp" method="post">
				<input class="form-control me-2 border-teal" type="search" name="ch"
					placeholder="Search books..." aria-label="Search">
				<button class="btn btn-teal text-white" type="submit">
					<i class="fa-solid fa-magnifying-glass"></i> Search
				</button>
			</form>
		</div>

		<!-- User info -->
		<div class="col-md-3 text-center text-md-end">
			<c:if test="${not empty userobj}">
				<!-- Cart Icon with Badge -->
				<a href="checkout.jsp"
					class="position-relative me-3 text-decoration-none text-teal fs-5">
					<i class="fas fa-cart-plus"></i> <span
					class="position-absolute top-0 start-100 translate-middle badge rounded-pill bg-danger">
						<c:choose>
							<c:when test="${not empty sessionScope.cartCount}">
								<c:out value="${sessionScope.cartCount}" />
							</c:when>
							<c:otherwise>
                0
            </c:otherwise>
						</c:choose> <span class="visually-hidden">cart items</span>
				</span>
				</a>


				<!-- User Name & Logout -->
				<a class="btn btn-outline-teal me-2" href="#"><i
					class="fa-solid fa-user-tie"></i> ${userobj.name}</a>
				<a data-bs-toggle="modal" data-bs-target="#logoutModal"
					class="btn btn-outline-teal"><i
					class="fa-solid fa-right-to-bracket"></i> Logout</a>
			</c:if>

			<c:if test="${empty userobj}">
				<a href="login.jsp" class="btn btn-outline-teal me-2"><i
					class="fa-solid fa-right-to-bracket"></i> Login</a>
				<a href="register.jsp" class="btn btn-outline-teal"><i
					class="fa-solid fa-user-plus"></i> Register</a>
			</c:if>
		</div>
	</div>
</div>

<!-- Logout Modal -->
<div class="modal fade" id="logoutModal" tabindex="-1"
	aria-labelledby="logoutModalLabel" aria-hidden="true">
	<div class="modal-dialog modal-dialog-centered">
		<div class="modal-content border-teal">
			<div class="modal-header bg-teal text-white">
				<h5 class="modal-title" id="logoutModalLabel">
					<i class="fa-solid fa-right-from-bracket"></i> Logout
				</h5>
				<button type="button" class="btn-close btn-close-white"
					data-bs-dismiss="modal" aria-label="Close"></button>
			</div>
			<div class="modal-body text-center">Are you sure you want to
				logout?</div>
			<div class="modal-footer justify-content-center">
				<button type="button" class="btn btn-outline-secondary"
					data-bs-dismiss="modal">No</button>
				<a href="logout" class="btn btn-teal text-white">Yes</a>
			</div>
		</div>
	</div>
</div>

<!-- Main Navbar -->
<nav class="navbar navbar-expand-lg navbar-teal shadow-sm">
	<div class="container-fluid">
		<a class="navbar-brand text-white" href="index.jsp"><i
			class="fa-regular fa-house"></i> Home</a>
		<button class="navbar-toggler" type="button" data-bs-toggle="collapse"
			data-bs-target="#navbarContent" aria-controls="navbarContent"
			aria-expanded="false" aria-label="Toggle navigation">
			<span class="navbar-toggler-icon"></span>
		</button>

		<div class="collapse navbar-collapse" id="navbarContent">
			<!-- Left Links -->
			<ul class="navbar-nav me-auto mb-2 mb-lg-0">
				<li class="nav-item"><a class="nav-link text-white"
					href="all_recent_book.jsp"><i class="fa-solid fa-book-open"></i>
						Recent Book</a></li>
				<li class="nav-item"><a class="nav-link text-white"
					href="all_new_book.jsp"><i class="fa-solid fa-book-open"></i>
						New Book</a></li>
				<li class="nav-item"><a class="nav-link text-white"
					href="all_other_book.jsp"><i class="fa-solid fa-book-open"></i>
						Other Book</a></li>
			</ul>

			<!-- Right Buttons -->
			<form class="d-flex">
				<a href="setting.jsp" class="btn btn-outline-light m-1"><i
					class="fa-solid fa-gear"></i> Settings</a> <a href="#"
					class="btn btn-outline-light m-1"><i
					class="fa-solid fa-headset"></i> Contact Us</a>
			</form>
		</div>
	</div>
</nav>

<!-- Custom CSS -->
<style>
/* Color Definitions */
:root {
	--teal: #00796b;
	--teal-light: #00c6ff;
}

.text-teal {
	color: var(--teal) !important;
}

.border-teal {
	border-color: var(--teal) !important;
}

.btn-teal {
	background-color: var(--teal);
	border-color: var(--teal);
}

.btn-teal:hover {
	background-color: #004d40;
	border-color: #004d40;
}

.btn-outline-teal {
	color: var(--teal);
	border-color: var(--teal);
}

.btn-outline-teal:hover {
	background-color: var(--teal);
	color: #fff;
}

.navbar-teal {
	background: linear-gradient(90deg, var(--teal-light), var(--teal));
}

/* Cart Icon Hover Effect */
.fa-cart-plus {
	transition: transform 0.3s, color 0.3s;
}

.fa-cart-plus:hover {
	transform: scale(1.2);
	color: #ffc107;
}

/* Navbar link hover */
.navbar-nav .nav-link:hover {
	background-color: rgba(255, 255, 255, 0.2);
	border-radius: 5px;
}

/* Badge Styling */
.badge {
	font-size: 0.7rem;
	font-weight: bold;
}
</style>
