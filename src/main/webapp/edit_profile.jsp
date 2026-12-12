<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page isELIgnored="false" %> 
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Edit Profile</title>
    <%@include file="all_component/allCss.jsp" %>

    <style>
        /* Container */
        .profile-container {
            background: #fff;
            padding: 40px 35px;
            border-radius: 15px;
            box-shadow: 0 8px 25px rgba(0,0,0,0.12);
            max-width: 750px;
            margin: 30px auto;
            transition: transform 0.3s, box-shadow 0.3s;
        }
        .profile-container:hover {
            transform: translateY(-3px);
            box-shadow: 0 10px 30px rgba(0,0,0,0.15);
        }

        /* Heading */
        .profile-container h2 {
            text-align: center;
            margin-bottom: 30px;
            font-weight: bold;
            font-size: 2rem;
            background: linear-gradient(90deg, #dc3545, #c82333);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        /* Form Inputs */
        .form-group {
            margin-bottom: 20px;
            position: relative;
        }
        .form-label {
            font-weight: 600;
            margin-bottom: 8px;
            display: block;
            color: #333;
        }
        .form-control {
            border-radius: 10px;
            padding: 12px 15px;
            border: 1px solid #ccc;
            width: 100%;
            transition: all 0.3s ease;
        }
        .form-control:focus {
            border-color: #dc3545;
            box-shadow: 0 0 6px rgba(220,53,69,0.4);
            outline: none;
        }

        /* Save Button */
        .btn-save {
            width: 100%;
            padding: 12px;
            border: none;
            border-radius: 12px;
            background: linear-gradient(90deg, #dc3545, #c82333);
            color: #fff;
            font-size: 1.1rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
        }
        .btn-save:hover {
            background: linear-gradient(90deg, #c82333, #b71c1c);
            transform: translateY(-2px);
            box-shadow: 0 6px 18px rgba(0,0,0,0.2);
        }

        /* Alerts */
        .alert-msg {
            text-align: center;
            font-weight: 600;
            margin-bottom: 15px;
        }

        /* Responsive */
        @media (max-width: 576px) {
            .profile-container {
                padding: 30px 20px;
            }
        }
    </style>
</head>
<body>

<%@include file="all_component/navbar.jsp" %>

<%
    com.entity.User userobj = (com.entity.User) session.getAttribute("userobj");
    if (userobj == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<div class="profile-container">
    <h2><i class="fa-solid fa-user-pen"></i> Edit Profile</h2>
    
    <!-- Display Messages -->
    <c:if test="${not empty failedMsg}">
        <div class="alert-msg text-danger">${failedMsg}</div>
        <% session.removeAttribute("failedMsg"); %>
    </c:if>

    <c:if test="${not empty succMsg}">
        <div class="alert-msg text-success">${succMsg}</div>
        <% session.removeAttribute("succMsg"); %>
    </c:if>

    <form action="update_profile" method="post">
        <input type="hidden" name="id" value="${userobj.id}">

        <div class="form-group">
            <label class="form-label" for="name">Full Name</label>
            <input type="text" name="name" id="name" class="form-control" value="${userobj.name}" required>
        </div>

        <div class="form-group">
            <label class="form-label" for="email">Email</label>
            <input type="email" name="email" id="email" class="form-control" value="${userobj.email}" required>
        </div>

        <div class="form-group">
            <label class="form-label" for="phno">Mobile</label>
            <input type="tel" name="phno" id="phno" class="form-control" value="${userobj.phno}" required>
        </div>

        <div class="form-group">
            <label class="form-label" for="password">Password</label>
            <input type="password" name="password" id="password" class="form-control" required>
        </div>

        <button type="submit" class="btn-save">
            <i class="fa-solid fa-floppy-disk"></i> Save Changes
        </button>
    </form>
</div>

</body>
</html>
