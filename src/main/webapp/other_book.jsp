<%@page import="com.entity.User"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<%@ page import="com.DAO.BookDAOImpl, com.DB.DBConnect, com.entity.BookDtls" %>
<%@ page isELIgnored="false" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Other Books</title>
    <%@include file="all_component/allCss.jsp" %>

    <style>
        body {
            background-color: #f4f6f9;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        .container {
            max-width: 1000px;
            margin: 50px auto;
        }

        h3 {
            text-align: center;
            font-size: 2rem;
            font-weight: bold;
            margin-bottom: 30px;
            background: linear-gradient(90deg,#0d6efd,#0b5ed7);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            background: #fff;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 6px 20px rgba(0,0,0,0.1);
        }

        thead {
            background: linear-gradient(90deg, #0d6efd, #0b5ed7);
            color: #fff;
        }

        th, td {
            padding: 15px;
            text-align: center;
            font-weight: 500;
        }

        tbody tr {
            transition: background 0.3s, transform 0.3s;
        }

        tbody tr:hover {
            background-color: #e9f2ff;
            transform: translateY(-2px);
        }

        .btn-delete {
            background-color: #dc3545;
            color: #fff;
            border: none;
            border-radius: 8px;
            padding: 6px 12px;
            font-weight: 500;
            cursor: pointer;
            transition: 0.3s;
        }

        .btn-delete:hover {
            opacity: 0.9;
            transform: translateY(-2px);
        }

        .empty-state {
            text-align: center;
            font-size: 1.2rem;
            color: #555;
            margin-top: 50px;
        }

        @media(max-width:768px){
            th, td{
                padding: 10px;
                font-size: 0.9rem;
            }
        }
    </style>

    <script>
        function confirmDelete(bookId) {
            if(confirm("Are you sure you want to delete this book?")) {
                window.location.href = "delete_other_book?id=" + bookId;
            }
        }
    </script>
</head>
<body>
    <%@include file="all_component/navbar.jsp" %>

    <div class="container">
        <h3><i class="fa-solid fa-book"></i> Other Books</h3>

        <%
            User u = (User) session.getAttribute("userobj");
            if(u == null) {
        %>
            <div class="empty-state">
                Please <a href="login.jsp">login</a> to view your books.
            </div>
        <%
            } else {
                BookDAOImpl dao = new BookDAOImpl(DBConnect.getConn());
                List<BookDtls> list = dao.getBookByOther(u.getEmail(), "Other");

                if(list == null || list.isEmpty()) {
        %>
            <div class="empty-state">
                You have not added any "Other" books yet.
            </div>
        <%
                } else {
        %>

        <table>
            <thead>
                <tr>
                    <th>Book Name</th>
                    <th>Author</th>
                    <th>Price (₹)</th>
                    <th>Category</th>
                    <th>Action</th>
                </tr>
            </thead>
            <tbody>
                <%
                    for(BookDtls b : list){
                %>
                <tr>
                    <td><%=b.getBookName()%></td>
                    <td><%=b.getAuthor()%></td>
                    <td>₹<%=b.getPrice()%></td>
                    <td><%=b.getBookCategory()%></td>
                    <td>
                        <button class="btn-delete" onclick="confirmDelete(<%=b.getBookId()%>)">
                            <i class="fa-solid fa-trash"></i> Delete
                        </button>
                    </td>
                </tr>
                <%
                    }
                %>
            </tbody>
        </table>
        <%
                }
            }
        %>
    </div>
</body>
</html>
