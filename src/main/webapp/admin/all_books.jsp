<%@page import="java.util.List"%>
<%@page import="com.DAO.BookDAOImpl"%>
<%@page import="com.DB.DBConnect"%>
<%@page import="com.entity.BookDtls"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page isELIgnored="false" %>  

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>All Books</title>
    <%@include file="allCss.jsp" %>
    <style>
        body { background-color: #f8f9fa; }
        .card { border-radius: 20px; box-shadow: 0 8px 25px rgba(0,0,0,0.12); }
        table th, table td { vertical-align: middle; }
        img { border-radius: 8px; object-fit: cover; }
        .table-hover tbody tr:hover { background-color: rgba(0, 0, 0, 0.03); }
        .badge { font-size: 0.85rem; font-weight: 500; }
        .btn { font-weight: 500; }
        .alert { border-radius: 12px; padding: 10px 15px; }
    </style>
</head>
<body>
<%@include file= "navbar.jsp" %>
<c:if test="${empty userobj}">
    <c:redirect url="../login.jsp"></c:redirect>
</c:if>

<div class="container mt-5">
    <div class="card p-4">
        <h3 class="text-center mb-4 fw-bold text-primary">📚 All Books</h3>

        <!-- Success / Error Messages -->
        <c:if test="${not empty sessionScope.successMsg}">
            <div class="alert alert-success text-center">${sessionScope.successMsg}</div>
            <c:remove var="successMsg" scope="session"/>
        </c:if>
        <c:if test="${not empty sessionScope.errorMsg}">
            <div class="alert alert-danger text-center">${sessionScope.errorMsg}</div>
            <c:remove var="errorMsg" scope="session"/>
        </c:if>

        <div class="table-responsive">
            <table class="table table-bordered table-striped table-hover text-center align-middle">
                <thead class="table-dark">
                    <tr>
                        <th>ID</th>
                        <th>Image</th>
                        <th>Title</th>
                        <th>Author</th>
                        <th>Category</th>
                        <th>Price (₹)</th>
                        <th>Status</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                <%
                    BookDAOImpl dao = new BookDAOImpl(DBConnect.getConn());
                    List<BookDtls> list = dao.getAllBooks();
                    for(BookDtls b : list) {
                %>
                    <tr>
                        <td><%= b.getBookId() %></td>
                        <td>
                            <img src="../img/<%= b.getPhotoName() %>" width="60" height="80" alt="Book Image">
                        </td>
                        <td><%= b.getBookName() %></td>
                        <td><%= b.getAuthor() %></td>
                        <td><%= b.getBookCategory() %></td>
                        <td><%= b.getPrice() %></td>
                        <td>
                            <%
                                if("Available".equals(b.getStatus())) {
                            %>
                                <span class="badge bg-success">Available</span>
                            <%
                                } else {
                            %>
                                <span class="badge bg-danger">Out of Stock</span>
                            <%
                                }
                            %>
                        </td>
                        <td>
                            <a href="edit_books.jsp?id=<%= b.getBookId() %>" class="btn btn-sm btn-warning mb-1">
                                <i class="fa-solid fa-pen-to-square"></i> Edit
                            </a>
                            <a href="../delete?id=<%= b.getBookId() %>" class="btn btn-sm btn-danger mb-1"
                               onclick="return confirm('Are you sure you want to delete this book?');">
                               <i class="fa-solid fa-trash"></i> Delete
                            </a>
                        </td>
                    </tr>
                <%
                    }
                %>
                </tbody>
            </table>
        </div>

        <div class="text-center mt-3">
            <a href="admin.jsp" class="btn btn-secondary">⬅ Back to Dashboard</a>
        </div>
    </div>
</div>

<%@include file="footer.jsp" %>
</body>
</html>
