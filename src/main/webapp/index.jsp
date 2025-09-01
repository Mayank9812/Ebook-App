<%@page import="com.entity.User"%>
<%@page import="com.entity.BookDtls"%>
<%@page import="java.util.List"%>
<%@page import="com.DAO.BookDAOImpl"%>
<%@page import="java.sql.Connection"%>
<%@page import="com.DB.DBConnect"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>E-book</title>
<%@include file="all_component/allCss.jsp"%>
<style type="text/css">
/* Banner */
.back-img {
	background: linear-gradient(rgba(0, 0, 0, 0.6), rgba(0, 0, 0, 0.6)),
		url("img/book.webp") center/cover no-repeat;
	height: 60vh;
	display: flex;
	align-items: center;
	justify-content: center;
	border-radius: 8px;
}
.back-img h2 {
	font-size: 3rem;
	font-weight: 700;
	text-shadow: 2px 2px 8px rgba(0, 0, 0, 0.7);
}

/* Section Title */
.section-title {
	margin: 40px 0 25px;
	font-weight: bold;
	text-transform: uppercase;
	color: #222;
	border-bottom: 3px solid #dc3545;
	display: inline-block;
	padding-bottom: 6px;
	letter-spacing: 1px;
}

/* Card Design */
.crd-ho {
	transition: all 0.3s ease-in-out;
	border-radius: 12px;
	box-shadow: 0 4px 10px rgba(0, 0, 0, 0.12);
	overflow: hidden;
}
.crd-ho:hover {
	transform: translateY(-8px);
	box-shadow: 0 8px 18px rgba(0, 0, 0, 0.25);
}
.card-body img {
	border-radius: 8px;
	margin-bottom: 12px;
	object-fit: cover;
	width: 150px;
	height: 200px;
}

/* Price Button */
.price-btn {
	font-weight: bold;
	background: #dc3545;
	border: none;
	transition: background 0.3s ease-in-out;
}
.price-btn:hover {
	background: #c82333;
}

/* Responsive Fix */
@media (max-width: 768px) {
	.back-img {
		height: 40vh;
	}
	.back-img h2 {
		font-size: 2rem;
	}
	.card-body img {
		width: 120px;
		height: 160px;
	}
}
</style>
</head>
<body>
	<%
	User u = (User) session.getAttribute("userobj");
	%>
	<%@include file="all_component/navbar.jsp"%>

	<!-- Banner -->
	<div class="container-fluid back-img">
		<h2 class="text-center text-white">
			<i class="fa-solid fa-book"></i> EBook Management
		</h2>
	</div>

	<!-- Recent Book Section -->
	<div class="container py-4">
		<h3 class="text-center section-title">Recent Books</h3>
		<div class="row g-4">
			<%
			BookDAOImpl dao2 = new BookDAOImpl(DBConnect.getConn());
			List<BookDtls> list2 = dao2.getRecentBooks();
			for (BookDtls b : list2) {
			%>
			<div class="col-md-3 col-sm-6">
				<div class="card crd-ho h-100">
					<div class="card-body text-center">
						<img alt="" src="img/<%=b.getPhotoName()%>">
						<h5 class="mt-2"><%=b.getBookName()%></h5>
						<p class="text-muted"><%=b.getAuthor()%></p>
						<p><span class="badge bg-secondary"><%=b.getBookCategory()%></span></p>
						<div class="d-flex justify-content-center gap-2">
							<a href="view_books.jsp?bid=<%=b.getBookId()%>"
								class="btn btn-success btn-sm">View</a> 
								
							<%
							if (!b.getBookCategory().equals("Other")) {
							%>
							<%
							if (u == null) {
							%>
							<a href="login.jsp" class="btn btn-danger btn-sm"><i class="fa-solid fa-cart-plus"></i> Add Cart</a>
							<%
							} else {
							%>
							<a href="cart?bid=<%=b.getBookId()%>&uid=<%=u.getId()%>"
								class="btn btn-danger btn-sm"><i class="fa-solid fa-cart-plus"></i> Add Cart</a>
							<%
							}
							%>
							<%
							}
							%>
							<a href="#" class="btn btn-sm price-btn text-white"> 
								<i class="fa-solid fa-indian-rupee-sign"></i> <%=b.getPrice()%>
							</a>
						</div>
					</div>
				</div>
			</div>
			<%
			}
			%>
		</div>
		<div class="text-center mt-4">
			<a href="all_recent_book.jsp" class="btn btn-danger btn-lg text-white">View All</a>
		</div>
	</div>

	<hr>

	<!-- New Book Section -->
	<div class="container py-4">
		<h3 class="text-center section-title">New Books</h3>
		<div class="row g-4">
			<%
			BookDAOImpl dao = new BookDAOImpl(DBConnect.getConn());
			List<BookDtls> list = dao.getNewBooks();
			for (BookDtls b : list) {
			%>
			<div class="col-md-3 col-sm-6">
				<div class="card crd-ho h-100">
					<div class="card-body text-center">
						<img alt="" src="img/<%=b.getPhotoName()%>">
						<h5 class="mt-2"><%=b.getBookName()%></h5>
						<p class="text-muted"><%=b.getAuthor()%></p>
						<p><span class="badge bg-info text-dark"><%=b.getBookCategory()%></span></p>
						<div class="d-flex justify-content-center gap-2">
							<%
							if (u == null) {
							%>
							<a href="login.jsp" class="btn btn-danger btn-sm"><i class="fa-solid fa-cart-plus"></i> Add Cart</a>
							<%
							} else {
							%>
							<a href="cart?bid=<%=b.getBookId()%>&uid=<%=u.getId()%>"
								class="btn btn-danger btn-sm"><i class="fa-solid fa-cart-plus"></i> Add Cart</a>
							<%
							}
							%>
							<a href="view_books.jsp?bid=<%=b.getBookId()%>"
								class="btn btn-success btn-sm">View</a>
							<a href="#" class="btn btn-sm price-btn text-white"> 
								<i class="fa-solid fa-indian-rupee-sign"></i> <%=b.getPrice()%>
							</a>
						</div>
					</div>
				</div>
			</div>
			<%
			}
			%>
		</div>
		<div class="text-center mt-4">
			<a href="all_new_book.jsp" class="btn btn-danger btn-lg text-white">View All</a>
		</div>
	</div>

	<hr>

	<!-- Other Book Section -->
	<div class="container py-4">
		<h3 class="text-center section-title">Other Books</h3>
		<div class="row g-4">
			<%
			BookDAOImpl dao3 = new BookDAOImpl(DBConnect.getConn());
			List<BookDtls> list3 = dao3.getOtherBooks();
			for (BookDtls b : list3) {
			%>
			<div class="col-md-3 col-sm-6">
				<div class="card crd-ho h-100">
					<div class="card-body text-center">
						<img alt="" src="img/<%=b.getPhotoName()%>">
						<h5 class="mt-2"><%=b.getBookName()%></h5>
						<p class="text-muted"><%=b.getAuthor()%></p>
						<p><span class="badge bg-warning text-dark"><%=b.getBookCategory()%></span></p>
						<div class="d-flex justify-content-center gap-2">
							<a href="view_books.jsp?bid=<%=b.getBookId()%>"
								class="btn btn-success btn-sm">View</a>
							<a href="#" class="btn btn-sm price-btn text-white"> 
								<i class="fa-solid fa-indian-rupee-sign"></i> <%=b.getPrice()%>
							</a>
						</div>
					</div>
				</div>
			</div>
			<%
			}
			%>
		</div>
		<div class="text-center mt-4">
			<a href="all_other_book.jsp" class="btn btn-danger btn-lg text-white">View All</a>
		</div>
	</div>

	<%@include file="all_component/footer.jsp"%>
</body>
</html>
