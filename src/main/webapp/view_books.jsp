<%@page import="com.entity.BookDtls"%>
<%@page import="com.DB.DBConnect"%>
<%@page import="com.DAO.BookDAOImpl"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Books</title>
<%@include file="all_component/allCss.jsp"%>
<style>
.book-card {
	border-radius: 10px;
	overflow: hidden;
	transition: transform 0.2s, box-shadow 0.2s;
	margin-bottom: 25px;
}

.book-card:hover {
	transform: translateY(-5px);
	box-shadow: 0 8px 20px rgba(0, 0, 0, 0.2);
}

.book-card img {
	height: 180px;
	width: 130px;
	object-fit: cover;
	border-radius: 6px;
}

.book-icons i {
	margin-right: 8px;
}

.book-icons span {
	margin-right: 20px;
	font-size: 0.9rem;
}

.book-actions a {
	margin-right: 10px;
}
</style>
</head>
<body>
	<%@include file="all_component/navbar.jsp"%>
	
	<%
	int bid = Integer.parseInt(request.getParameter("bid"));
	BookDAOImpl dao = new BookDAOImpl(DBConnect.getConn());
	BookDtls b = dao.getBookById(bid);
	%>

	<div class="container my-5">
		<h2 class="text-center mb-5 fw-bold">View Books</h2>

		<!-- Book Card -->
		<div class="card shadow-sm book-card">
			<div class="row g-0 align-items-center p-3">
				<!-- Image -->
				<div class="col-md-3 text-center">
					<img src="img/<%=b.getPhotoName() %>" class="img-fluid" alt="Book Image">
				</div>

				<!-- Details -->
				<div class="col-md-9">
					<div class="card-body">
						<h4 class="card-title fw-bold"><%=b.getBookName()%></h4>
						<p class="card-text mb-1">
							<strong>Author:</strong> <%=b.getAuthor()%>
						</p>
						<p class="card-text mb-2">
							<strong>Category:</strong> <%=b.getBookCategory()%>
						</p>
						<%
						if("Other".equals(b.getBookCategory()))
						{%>
							<h5>Contact To Seller</h5>
							<h5><i class="far fa-envelope"></i>Email: <%=b.getEmail() %></h5>
						<%}
						%>
						<!-- Icons -->
						<div class="book-icons d-flex align-items-center mb-3">
							<i class="fas fa-money-bill-wave fa-lg text-primary"></i><span>Cash
								On Delivery</span> <i class="fas fa-undo-alt fa-lg text-success"></i><span>Return
								Available</span> <i class="fas fa-truck-moving fa-lg text-danger"></i><span>Free
								Shipping</span>
						</div>
						<!-- Actions -->
						<%
							if("Other".equals(b.getBookCategory()))
							{%>
								<div class="book-actions d-flex gap-2 flex-wrap">
							<a href="index.jsp"
								class="btn btn-danger btn-sm d-flex align-items-center gap-1">
								Continue Shopping
							</a> <a href="#"
								class="btn btn-success btn-sm d-flex align-items-center gap-1">
								<i class="fas fa-indian-rupee-sign"></i> 200
							</a>
						</div>
							<%}else {%>
								<div class="book-actions d-flex gap-2 flex-wrap">
							<a href="#"
								class="btn btn-danger btn-sm d-flex align-items-center gap-1">
								<i class="fas fa-cart-plus"></i> Add Cart
							</a> <a href="#"
								class="btn btn-success btn-sm d-flex align-items-center gap-1">
								<i class="fas fa-indian-rupee-sign"></i> 200
							</a>
						</div>
							<%}
						%>
						
					</div>
				</div>
			</div>
		</div>
		</div>

		