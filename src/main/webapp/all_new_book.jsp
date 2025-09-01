<%@page import="com.entity.User"%>
<%@page import="com.entity.BookDtls"%>
<%@page import="java.util.List"%>
<%@page import="com.DB.DBConnect"%>
<%@page import="com.DAO.BookDAOImpl"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page isELIgnored="false" %>  
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>All New Books</title>
<%@include file="all_component/allCss.jsp" %>
<style>
.crd-ho {
    border-radius: 10px;
    transition: transform 0.3s, box-shadow 0.3s;
    box-shadow: 0 4px 8px rgba(0,0,0,0.1);
    margin-bottom: 20px;
}
.crd-ho:hover {
    transform: translateY(-5px);
    box-shadow: 0 8px 20px rgba(0,0,0,0.2);
}
.img-thumbnail {
    border-radius: 8px;
    object-fit: cover;
    height: 200px;
    width: 150px;
}
.btn-sm {
    font-weight: 500;
    padding: 0.375rem 0.75rem;
}
.price-text {
    font-weight: 600;
    font-size: 1.1rem;
}
.badge-category {
    font-size: 0.9rem;
}

#toast {
	min-width: 300px;
	position: fixed;
	bottom: 30px;
	left: 50%;
	margin-left: -150px;
	background: #333;
	padding: 10px;
	color: white;
	text-align: center;
	z-index: 1055;
	font-size: 16px;
	visibility: hidden;
	box-shadow: 0px 0px 20px #000;
	border-radius: 5px;
}

#toast.display {
	visibility: visible;
	animation: fadeIn 0.5s, fadeOut 0.5s 2.5s;
}

@keyframes fadeIn {from { bottom:0; opacity: 0; } to { bottom: 30px; opacity: 1; }}
@keyframes fadeOut {from { bottom:30px; opacity: 1; } to { bottom: 0; opacity: 0; }}
</style>
</head>
<body>

<c:if test="${not empty addCart }">
	<div id="toast"> ${addCart} </div>
<script type="text/javascript">
		const toast = document.getElementById('toast');
		toast.classList.add("display");
		setTimeout(() => { toast.classList.remove("display"); }, 2000);
</script>
<c:remove var="addCart" scope="session"/>
</c:if>

<%
	User u = (User) session.getAttribute("userobj");
%>

<%@include file="all_component/navbar.jsp" %>

<div class="container my-5">
    <h2 class="text-center mb-5 fw-bold">New Books</h2>
    <div class="row">
        <%
        BookDAOImpl dao = new BookDAOImpl(DBConnect.getConn());
        List<BookDtls> list = dao.getNewBooks();
        for (BookDtls b : list) {
        %>
        <div class="col-md-6 col-lg-4">
            <div class="card crd-ho">
                <div class="row g-0 align-items-center p-3">
                    <!-- Image -->
                    <div class="col-12 text-center mb-2">
                        <img src="img/<%=b.getPhotoName()%>" class="img-thumbnail" alt="<%=b.getBookName()%>">
                    </div>

                    <!-- Details -->
                    <div class="col-12">
                        <div class="card-body">
                            <h5 class="card-title fw-bold"><%=b.getBookName()%></h5>
                            <p class="card-text mb-1"><strong>Author:</strong> <%=b.getAuthor()%></p>
                            <p class="card-text mb-1">
                                <strong>Category:</strong> 
                                <span class="badge bg-info text-dark badge-category"><%=b.getBookCategory()%></span>
                            </p>
                            <p class="card-text text-danger price-text">
                                <i class="fa-solid fa-indian-rupee-sign"></i> <%=b.getPrice()%>
                            </p>
                            <div class="d-flex flex-wrap gap-2 mt-2">
                                <%
                                if (u == null) {
                                %>
                                    <a href="login.jsp" class="btn btn-danger btn-sm"><i class="fa-solid fa-cart-plus"></i> Add Cart</a>
                                <%
                                } else {
                                %>
                                    <a href="cart?bid=<%=b.getBookId()%>&uid=<%=u.getId()%>" class="btn btn-danger btn-sm"><i class="fa-solid fa-cart-plus"></i> Add Cart</a>
                                <%
                                }
                                %>
                                <a href="view_books.jsp?bid=<%=b.getBookId()%>" class="btn btn-success btn-sm">
                                    <i class="fa-solid fa-eye"></i> View Details
                                </a>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <% } %>
    </div>
</div>

<%@include file="all_component/footer.jsp" %>
</body>
</html>
