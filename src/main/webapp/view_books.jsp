<%@page import="com.entity.BookDtls"%>
<%@page import="com.DB.DBConnect"%>
<%@page import="com.DAO.BookDAOImpl"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Book</title>
<%@include file="all_component/allCss.jsp"%>
<style>
/* Card Styles */
.book-card {
    border-radius: 12px;
    background: #ffffff;
    box-shadow: 0 6px 18px rgba(0,0,0,0.1);
    transition: transform 0.3s, box-shadow 0.3s;
    margin-bottom: 40px;
    overflow: hidden;
}
.book-card:hover {
    transform: translateY(-5px);
    box-shadow: 0 10px 25px rgba(0,0,0,0.15);
}

/* Image */
.book-card img {
    border-radius: 10px;
    width: 100%;
    max-width: 180px;
    height: 220px;
    object-fit: cover;
}

/* Book Details */
.card-body h4 {
    font-weight: 700;
    margin-bottom: 12px;
    color: #0d6efd;
}
.card-body p {
    margin-bottom: 8px;
    color: #555;
}
.card-body h5 {
    margin-top: 15px;
    margin-bottom: 12px;
    color: #dc3545;
}

/* Icons */
.book-icons i {
    margin-right: 6px;
}
.book-icons span {
    margin-right: 20px;
    font-size: 0.9rem;
}

/* Action Buttons */
.book-actions a {
    margin-right: 10px;
}
.book-actions .btn {
    border-radius: 10px;
    padding: 8px 15px;
    font-size: 0.9rem;
}
.book-actions .btn i {
    margin-right: 5px;
}

/* Responsive */
@media(max-width:768px){
    .book-card img {
        margin: 0 auto 15px auto;
    }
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
    <h2 class="text-center mb-5 fw-bold">Book Details</h2>

    <div class="card book-card p-3">
        <div class="row g-0 align-items-center">
            <!-- Image -->
            <div class="col-md-3 text-center mb-3 mb-md-0">
                <img src="img/<%=b.getPhotoName()%>" alt="<%=b.getBookName()%>">
            </div>

            <!-- Details -->
            <div class="col-md-9">
                <div class="card-body">
                    <h4><%=b.getBookName()%></h4>
                    <p><strong>Author:</strong> <%=b.getAuthor()%></p>
                    <p><strong>Category:</strong> <%=b.getBookCategory()%></p>

                    <% if("Other".equals(b.getBookCategory())) { %>
                        <h5>Contact Seller</h5>
                        <p><i class="far fa-envelope"></i> <%=b.getEmail()%></p>
                    <% } %>

                    <!-- Features Icons -->
                    <div class="book-icons d-flex flex-wrap mb-3">
                        <i class="fas fa-money-bill-wave text-primary"></i><span>Cash On Delivery</span>
                        <i class="fas fa-undo-alt text-success"></i><span>Return Available</span>
                        <i class="fas fa-truck-moving text-danger"></i><span>Free Shipping</span>
                    </div>

                    <!-- Action Buttons -->
                    <div class="book-actions d-flex flex-wrap gap-2">
                        <% if("Other".equals(b.getBookCategory())) { %>
                            <a href="index.jsp" class="btn btn-danger d-flex align-items-center">
                                Continue Shopping
                            </a>
                            <a href="#" class="btn btn-success d-flex align-items-center">
                                <i class="fas fa-indian-rupee-sign"></i> <%=b.getPrice()%>
                            </a>
                        <% } else { %>
                            <a href="#" class="btn btn-danger d-flex align-items-center">
                                <i class="fas fa-cart-plus"></i> Add Cart
                            </a>
                            <a href="#" class="btn btn-success d-flex align-items-center">
                                <i class="fas fa-indian-rupee-sign"></i> <%=b.getPrice()%>
                            </a>
                        <% } %>
                    </div>

                </div>
            </div>
        </div>
    </div>
</div>

<%@include file="all_component/footer.jsp"%>
</body>
</html>
