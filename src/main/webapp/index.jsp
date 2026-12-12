<%@page import="com.entity.User"%>
<%@page import="com.entity.BookDtls"%>
<%@page import="java.util.List"%>
<%@page import="com.DAO.BookDAOImpl"%>
<%@page import="java.sql.Connection"%>
<%@page import="com.DB.DBConnect"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page isELIgnored="false" %> 

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>E-book</title>

<%@include file="all_component/allCss.jsp"%>

<style>
/* ===== Hero Banner ===== */
.back-img {
    background: linear-gradient(rgba(0,0,0,0.6), rgba(0,0,0,0.6)), url("img/book.webp") center/cover no-repeat;
    height: 60vh;
    display: flex;
    align-items: center;
    justify-content: center;
    border-radius: 10px;
    transition: transform 0.5s ease;
}
.back-img:hover { transform: scale(1.02); }
.back-img h2 {
    font-size: 3rem;
    font-weight: 700;
    text-shadow: 2px 2px 12px rgba(0,0,0,0.7);
    color: #fff;
}

/* ===== Section Titles ===== */
.section-title {
    margin: 40px 0 25px;
    font-weight: 700;
    text-transform: uppercase;
    color: #222;
    border-bottom: 3px solid #dc3545;
    display: inline-block;
    padding-bottom: 6px;
    letter-spacing: 1px;
}

/* ===== Cards ===== */
.crd-ho {
    transition: all 0.3s ease-in-out;
    border-radius: 12px;
    box-shadow: 0 4px 12px rgba(0,0,0,0.12);
    overflow: hidden;
    background: #fff;
}
.crd-ho:hover {
    transform: translateY(-6px);
    box-shadow: 0 10px 22px rgba(0,0,0,0.25);
}
.card-body img {
    border-radius: 10px;
    margin-bottom: 12px;
    object-fit: cover;
    width: 150px;
    height: 200px;
    transition: transform 0.3s ease;
}
.card-body img:hover { transform: scale(1.05); }

/* ===== Buttons ===== */
.btn-sm {
    font-weight: 500;
    padding: 0.375rem 0.75rem;
    border-radius: 6px;
    transition: all 0.3s ease;
}
.btn-sm:hover { transform: scale(1.05); }

.price-btn {
    font-weight: 600;
    background: #dc3545;
    border: none;
    transition: background 0.3s ease, transform 0.3s ease;
}
.price-btn:hover {
    background: #c82333;
    transform: scale(1.05);
}

/* ===== Badges ===== */
.badge {
    font-size: 0.9rem;
    padding: 0.35em 0.55em;
    border-radius: 6px;
}

/* ===== Toast ===== */
#toast {
    min-width: 300px;
    position: fixed;
    bottom: 30px;
    left: 50%;
    margin-left: -150px;
    background: #333;
    padding: 12px;
    color: white;
    text-align: center;
    z-index: 1055;
    font-size: 16px;
    visibility: hidden;
    border-radius: 6px;
    box-shadow: 0 0 20px #000;
}
#toast.display {
    visibility: visible;
    animation: fadeIn 0.5s, fadeOut 0.5s 2.5s;
}
@keyframes fadeIn { from { bottom:0; opacity:0; } to { bottom:30px; opacity:1; } }
@keyframes fadeOut { from { bottom:30px; opacity:1; } to { bottom:0; opacity:0; } }

/* ===== Responsive ===== */
@media (max-width: 768px) {
    .back-img { height: 40vh; }
    .back-img h2 { font-size: 2rem; }
    .card-body img { width: 120px; height: 160px; }
}
</style>

</head>
<body>

<%
User u = (User) session.getAttribute("userobj");
%>

<!-- Navbar -->
<%@include file="all_component/navbar.jsp"%>

<!-- Hero Banner -->
<div class="container-fluid back-img mb-4">
    <h2 class="text-center"><i class="fa-solid fa-book"></i> EBook Management</h2>
</div>

<!-- Toast Notification -->
<c:if test="${not empty addCart }">
	<div id="toast"> ${addCart} </div>
	<script type="text/javascript">
		const toast = document.getElementById('toast');
		toast.classList.add("display");
		setTimeout(() => { toast.classList.remove("display"); }, 2000);
	</script>
	<c:remove var="addCart" scope="session"/>
</c:if>

<!-- ===== Recent Books ===== -->
<div class="container py-4">
    <h3 class="text-center section-title">Recent Books</h3>
    <div class="row g-4">
        <%
        BookDAOImpl dao2 = new BookDAOImpl(DBConnect.getConn());
        List<BookDtls> list2 = dao2.getRecentBooks();
        for (BookDtls b : list2) {
        %>
        <div class="col-md-3 col-sm-6">
            <div class="card crd-ho h-100 text-center">
                <div class="card-body">
                    <img src="img/<%=b.getPhotoName()%>" alt="<%=b.getBookName()%>">
                    <h5 class="mt-2"><%=b.getBookName()%></h5>
                    <p class="text-muted"><%=b.getAuthor()%></p>
                    <p><span class="badge bg-secondary"><%=b.getBookCategory()%></span></p>
                    <div class="d-flex justify-content-center gap-2 flex-wrap mt-2">
                        <a href="view_books.jsp?bid=<%=b.getBookId()%>" class="btn btn-success btn-sm">View</a>
                        <%
                        if (!b.getBookCategory().equals("Other")) {
                            String addCartUrl = (u==null) ? "login.jsp" : "cart?bid="+b.getBookId()+"&uid="+u.getId();
                        %>
                        <a href="<%=addCartUrl%>" class="btn btn-danger btn-sm"><i class="fa-solid fa-cart-plus"></i> Add Cart</a>
                        <% } %>
                        <a href="#" class="btn btn-sm price-btn text-white"><i class="fa-solid fa-indian-rupee-sign"></i> <%=b.getPrice()%></a>
                    </div>
                </div>
            </div>
        </div>
        <% } %>
    </div>
    <div class="text-center mt-4">
        <a href="all_recent_book.jsp" class="btn btn-danger btn-lg text-white">View All</a>
    </div>
</div>

<!-- ===== New Books ===== -->
<div class="container py-4">
    <h3 class="text-center section-title">New Books</h3>
    <div class="row g-4">
        <%
        BookDAOImpl dao = new BookDAOImpl(DBConnect.getConn());
        List<BookDtls> list = dao.getNewBooks();
        for (BookDtls b : list) {
        %>
        <div class="col-md-3 col-sm-6">
            <div class="card crd-ho h-100 text-center">
                <div class="card-body">
                    <img src="img/<%=b.getPhotoName()%>" alt="<%=b.getBookName()%>">
                    <h5 class="mt-2"><%=b.getBookName()%></h5>
                    <p class="text-muted"><%=b.getAuthor()%></p>
                    <p><span class="badge bg-info text-dark"><%=b.getBookCategory()%></span></p>
                    <div class="d-flex justify-content-center gap-2 flex-wrap mt-2">
                        <%
                        String addCartUrl = (u==null) ? "login.jsp" : "cart?bid="+b.getBookId()+"&uid="+u.getId();
                        %>
                        <a href="<%=addCartUrl%>" class="btn btn-danger btn-sm"><i class="fa-solid fa-cart-plus"></i> Add Cart</a>
                        <a href="view_books.jsp?bid=<%=b.getBookId()%>" class="btn btn-success btn-sm">View</a>
                        <a href="#" class="btn btn-sm price-btn text-white"><i class="fa-solid fa-indian-rupee-sign"></i> <%=b.getPrice()%></a>
                    </div>
                </div>
            </div>
        </div>
        <% } %>
    </div>
    <div class="text-center mt-4">
        <a href="all_new_book.jsp" class="btn btn-danger btn-lg text-white">View All</a>
    </div>
</div>

<!-- ===== Other Books ===== -->
<div class="container py-4">
    <h3 class="text-center section-title">Other Books</h3>
    <div class="row g-4">
        <%
        BookDAOImpl dao3 = new BookDAOImpl(DBConnect.getConn());
        List<BookDtls> list3 = dao3.getOtherBooks();
        for (BookDtls b : list3) {
        %>
        <div class="col-md-3 col-sm-6">
            <div class="card crd-ho h-100 text-center">
                <div class="card-body">
                    <img src="img/<%=b.getPhotoName()%>" alt="<%=b.getBookName()%>">
                    <h5 class="mt-2"><%=b.getBookName()%></h5>
                    <p class="text-muted"><%=b.getAuthor()%></p>
                    <p><span class="badge bg-warning text-dark"><%=b.getBookCategory()%></span></p>
                    <div class="d-flex justify-content-center gap-2 flex-wrap mt-2">
                        <a href="view_books.jsp?bid=<%=b.getBookId()%>" class="btn btn-success btn-sm">View</a>
                        <a href="#" class="btn btn-sm price-btn text-white"><i class="fa-solid fa-indian-rupee-sign"></i> <%=b.getPrice()%></a>
                    </div>
                </div>
            </div>
        </div>
        <% } %>
    </div>
    <div class="text-center mt-4">
        <a href="all_other_book.jsp" class="btn btn-danger btn-lg text-white">View All</a>
    </div>
</div>

<!-- Footer -->
<%@include file="all_component/footer.jsp"%>

</body>
</html>
