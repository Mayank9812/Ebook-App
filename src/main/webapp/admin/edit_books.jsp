<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page import="com.DAO.BookDAOImpl,com.DB.DBConnect,com.entity.BookDtls" %>
<%@page isELIgnored="false" %>  

<%
    int id = Integer.parseInt(request.getParameter("id"));
    BookDAOImpl dao = new BookDAOImpl(DBConnect.getConn());
    BookDtls b = dao.getBookById(id);    
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Edit Book</title>
    <%@include file="allCss.jsp" %>
    <style>
        body { background-color: #f8f9fa; }
        .card { border-radius: 20px; box-shadow: 0 8px 25px rgba(0,0,0,0.12); }
        .btn { min-width: 140px; font-weight: 500; }
        .alert { font-size: 0.95rem; border-radius: 12px; padding: 10px 15px; }
        .form-label { font-weight: 500; }
    </style>
</head>
<body>
<%@include file="navbar.jsp" %>

<div class="container mt-5 mb-5">
    <div class="row justify-content-center">
        <div class="col-md-6">
            <div class="card p-4">
                <h3 class="text-center mb-4 fw-bold text-primary">✏️ Edit Book</h3>

                <!-- Success / Error Messages -->
                <c:if test="${not empty sessionScope.successMsg}">
                    <div class="alert alert-success text-center">${sessionScope.successMsg}</div>
                    <c:remove var="successMsg" scope="session"/>
                </c:if>
                <c:if test="${not empty sessionScope.errorMsg}">
                    <div class="alert alert-danger text-center">${sessionScope.errorMsg}</div>
                    <c:remove var="errorMsg" scope="session"/>
                </c:if>

                <!-- Edit Book Form -->
                <form action="<%=request.getContextPath()%>/edit_books" method="post">
                    <input type="hidden" name="id" value="<%= b.getBookId() %>">

                    <div class="mb-3">
                        <label class="form-label">Book Title</label>
                        <input type="text" name="title" class="form-control" value="<%= b.getBookName() %>" required>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Author</label>
                        <input type="text" name="author" class="form-control" value="<%= b.getAuthor() %>" required>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Category</label>
                        <select name="category" class="form-select" required>
                            <option value="New" <%= b.getBookCategory().equals("New")?"selected":"" %>>New</option>
                            <option value="Novel" <%= b.getBookCategory().equals("Novel")?"selected":"" %>>Novel</option>
                            <option value="Science" <%= b.getBookCategory().equals("Science")?"selected":"" %>>Science</option>
                            <option value="Technology" <%= b.getBookCategory().equals("Technology")?"selected":"" %>>Technology</option>
                            <option value="Education" <%= b.getBookCategory().equals("Education")?"selected":"" %>>Education</option>
                            <option value="Other" <%= b.getBookCategory().equals("Other")?"selected":"" %>>Other</option>
                        </select>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Price (₹)</label>
                        <input type="number" name="price" step="0.01" class="form-control" value="<%=b.getPrice() %>" required>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Book Status</label>
                        <select name="status" class="form-select" required>
                            <option value="Available" <%= b.getStatus().equals("Available")?"selected":"" %>>Available</option>
                            <option value="Out of Stock" <%= b.getStatus().equals("Out of Stock")?"selected":"" %>>Out of Stock</option>
                        </select>
                    </div>

                    <div class="d-grid">
                        <button type="submit" class="btn btn-success">Update Book</button>
                    </div>
                </form>

                <div class="mt-3 text-center">
                    <a href="all_books.jsp" class="btn btn-secondary btn-sm">⬅ Back to All Books</a>
                </div>
            </div>
        </div>
    </div>
</div>

<%@include file="footer.jsp" %>
</body>
</html>
