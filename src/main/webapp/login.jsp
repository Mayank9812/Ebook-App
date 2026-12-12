<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page isELIgnored="false" %>    

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>EBook: Login</title>
<%@include file="all_component/allCss.jsp" %>
<style>
    body {
        background: linear-gradient(135deg, #e0f2fe, #f8f9fa);
        min-height: 100vh;
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    }

    .login-card {
        border-radius: 20px;
        padding: 40px 35px;
        box-shadow: 0 10px 25px rgba(0,0,0,0.12);
        background-color: #ffffff;
        transition: transform 0.3s, box-shadow 0.3s;
    }

    .login-card:hover {
        transform: translateY(-5px);
        box-shadow: 0 15px 35px rgba(0,0,0,0.18);
    }

    .login-card h3 {
        text-align: center;
        font-size: 2rem;
        font-weight: bold;
        margin-bottom: 25px;
        background: linear-gradient(90deg, #dc3545, #c82333);
        -webkit-background-clip: text;
        -webkit-text-fill-color: transparent;
    }

    .form-control {
        border-radius: 12px;
        padding: 12px 15px 12px 40px;
        border: 1px solid #ccc;
        transition: all 0.3s ease;
        position: relative;
    }

    .form-control:focus {
        border-color: #dc3545;
        box-shadow: 0 0 8px rgba(220,35,51,0.3);
        outline: none;
    }

    .form-group {
        position: relative;
        margin-bottom: 18px;
    }

    .form-group i {
        position: absolute;
        top: 50%;
        left: 12px;
        transform: translateY(-50%);
        color: #dc3545;
        font-size: 1rem;
    }

    .btn-login {
        background: linear-gradient(90deg, #dc3545, #c82333);
        border: none;
        color: #fff;
        font-weight: 600;
        padding: 12px 0;
        border-radius: 12px;
        transition: all 0.3s ease;
    }

    .btn-login:hover {
        background: linear-gradient(90deg, #c82333, #b71c1c);
        transform: translateY(-2px);
        box-shadow: 0 6px 18px rgba(0,0,0,0.2);
    }

    .alert-msg {
        padding: 10px 15px;
        border-radius: 12px;
        margin-bottom: 15px;
        font-weight: 500;
        text-align: center;
    }

    .alert-success {
        background-color: #d1e7dd;
        color: #0f5132;
    }

    .alert-danger {
        background-color: #f8d7da;
        color: #842029;
    }

    .text-center a {
        text-decoration: none;
        color: #dc3545;
        font-weight: 600;
    }

    .text-center a:hover {
        text-decoration: underline;
    }

    @media (max-width: 576px) {
        .login-card {
            padding: 30px 20px;
        }
        .login-card h3 {
            font-size: 1.6rem;
        }
    }
</style>
</head>
<body>

<%@include file="all_component/navbar.jsp" %>

<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-5">
            <div class="login-card shadow rounded-4">

                <h3>Login</h3>

                <!-- Error message -->
                <c:if test="${not empty failedMsg}">
                    <div class="alert-msg alert-danger">${failedMsg}</div>
                    <%
                        session.removeAttribute("failedMsg"); 
                    %>
                </c:if>  

                <!-- Success message -->
                <c:if test="${not empty Msg}">
                    <div class="alert-msg alert-success">${Msg}</div>
                    <%
                        session.removeAttribute("Msg"); 
                    %>
                </c:if>  

                <!-- Login Form -->
                <form action="login" method="post">
                    <div class="form-group">
                        <i class="fa-solid fa-user"></i>
                        <input type="text" class="form-control" id="loginId" name="loginId" placeholder="Username or Email" required>
                    </div>

                    <div class="form-group">
                        <i class="fa-solid fa-lock"></i>
                        <input type="password" class="form-control" id="password" name="password" placeholder="Password" required>
                    </div>

                    <div class="d-grid mt-3">
                        <button type="submit" class="btn btn-login btn-lg">Login</button>
                    </div>
                </form>

                <div class="text-center mt-4">
                    <p>Don't have an account? <a href="register.jsp">Register here</a></p>
                </div>

            </div>
        </div>
    </div>
</div>
</body>
</html>
