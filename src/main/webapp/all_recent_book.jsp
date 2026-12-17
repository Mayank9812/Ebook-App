<%@page import="com.entity.User"%>
<%@page import="com.entity.BookDtls"%>
<%@page import="java.util.List"%>
<%@page import="com.DB.DBConnect"%>
<%@page import="com.DAO.BookDAOImpl"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%
User u = (User) session.getAttribute("userobj");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>All Recent Books</title>
<%@include file="all_component/allCss.jsp"%>

<style>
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

/* ===== Responsive ===== */
@media (max-width: 768px) {
    .card-body img { width: 120px; height: 160px; }
}
</style>
</head>
<body>

<%@include file="all_component/navbar.jsp"%>

<div class="container py-4">
    <h3 class="text-center section-title">All Recent Books</h3>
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
                    <p><span class="badge bg-info text-dark"><%=b.getBookCategory()%></span></p>
                    <div class="d-flex justify-content-center gap-2 flex-wrap mt-2">
                        <a href="view_books.jsp?bid=<%=b.getBookId()%>" class="btn btn-success btn-sm">View</a>
                        <%
                        String addCartUrl = (u==null) ? "login.jsp" : "cart?bid="+b.getBookId()+"&uid="+u.getId();
                        %>
                        <a href="<%=addCartUrl%>" class="btn btn-danger btn-sm"><i class="fa-solid fa-cart-plus"></i> Add Cart</a>
                        <span class="btn btn-sm price-btn text-white" style="cursor: default;"><i class="fa-solid fa-indian-rupee-sign"></i> <%=b.getPrice()%></span>
                    </div>
                </div>
            </div>
        </div>
        <% } %>
    </div>
</div>

<%@include file="all_component/footer.jsp"%>
</body>
</html>
