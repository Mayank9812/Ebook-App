<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page isELIgnored="false" %>  
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Sell Old Book</title>
    <%@include file="all_component/allCss.jsp" %>

    <style>
        /* Remove body gap completely */
        body {
            background: linear-gradient(135deg, #e0f2fe, #f8f9fa);
            min-height: 100vh;
            padding: 0;
            margin: 0;
            font-family: Arial, sans-serif;
        }

        /* Container for the sell form */
        .sell-container {
            background: #ffffff;
            padding: 40px 35px;
            border-radius: 20px;
            box-shadow: 0 8px 25px rgba(0,0,0,0.12);
            max-width: 750px;
            width: 100%;
            margin: 20px auto; /* small top margin to separate from navbar */
        }

        .sell-container h2 {
            text-align: center;
            margin-bottom: 30px;
            font-weight: bold;
            font-size: 2rem;
            background: linear-gradient(90deg, #0d6efd, #0b5ed7);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        .form-group {
            margin-bottom: 22px;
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
            padding: 12px 45px 12px 15px; /* leave space on right for icon */
            border: 1px solid #ccc;
            width: 100%;
            transition: all 0.3s ease;
        }

        .form-control:focus {
            border-color: #0d6efd;
            box-shadow: 0 0 6px rgba(13,110,253,0.4);
            outline: none;
        }

        /* Perfectly aligned icons inside inputs */
        .form-group i {
            position: absolute;
            right: 12px;     /* space from right edge */
            top: 0;
            bottom: 0;
            margin: auto;    /* vertical center */
            height: 20px;
            color: #0d6efd;
            font-size: 1.2rem;
            pointer-events: none; /* click passes through to input */
        }

        .btn-sell {
            width: 100%;
            padding: 12px;
            border: none;
            border-radius: 12px;
            background: linear-gradient(90deg, #0d6efd, #0b5ed7);
            color: #fff;
            font-size: 1.1rem;
            font-weight: 600;
            cursor: pointer;
            transition: 0.3s ease;
        }

        .btn-sell:hover {
            background: linear-gradient(90deg, #0b5ed7, #0a58ca);
            transform: translateY(-2px);
            box-shadow: 0 6px 18px rgba(0,0,0,0.2);
        }

        /* Responsive adjustments for mobile */
        @media (max-width: 576px) {
            .sell-container {
                padding: 30px 20px;
            }
            .form-group i {
                font-size: 1rem;
            }
        }
    </style>
</head>
<body>

<%@include file="all_component/navbar.jsp" %>

<div class="sell-container">
    <h2><i class="fa-solid fa-book"></i> Sell Other Book</h2>
	
	<c:if test="${not empty sessionScope.successMsg}">
                    <div class="alert alert-success text-center">${sessionScope.successMsg}</div>
                    <c:remove var="successMsg" scope="session"/>
                </c:if>
                <c:if test="${not empty sessionScope.errorMsg}">
                    <div class="alert alert-danger text-center">${sessionScope.errorMsg}</div>
                    <c:remove var="errorMsg" scope="session"/>
                </c:if>
	
	
	
    <form action="sell_book" method="post" enctype="multipart/form-data">
		<input type="hidden" value="${userobj.email} " name="user">
        <div class="form-group">
            <label class="form-label" for="bookName">Book Name</label>
            <input type="text" name="title" id="title" class="form-control" required>
        </div>

        <div class="form-group">
            <label class="form-label" for="authorName">Author Name</label>
            <input type="text" name="author" id="author" class="form-control" required>
        </div>

        <div class="form-group">
            <label class="form-label" for="price">Price (₹)</label>
            <input type="number" name="price" id="price" class="form-control" min="0" required>
        </div>

        <div class="form-group">
            <label class="form-label" for="photo">Upload Photo</label>
            <input type="file" name="bimg" id="bimg" class="form-control" accept="image/*" required>
        </div>

        <button type="submit" class="btn-sell">
            <i class="fa-solid fa-cart-plus"></i> Sell Book
        </button>

    </form>
</div>

</body>
</html>
