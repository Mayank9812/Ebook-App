<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Order Success</title>
    <%@include file="all_component/allCss.jsp" %>
    <style>
        body {
            background: linear-gradient(135deg, #e0f2fe, #f8f9fa);
            min-height: 100vh;
            font-family: Arial, sans-serif;
        }
        .success-card {
            background: #ffffff;
            max-width: 700px;
            margin: 80px auto 40px;
            padding: 40px 30px;
            border-radius: 20px;
            box-shadow: 0 8px 25px rgba(0,0,0,0.12);
            transition: transform 0.3s, box-shadow 0.3s;
        }
        .success-card:hover {
            transform: translateY(-3px);
            box-shadow: 0 12px 30px rgba(0,0,0,0.15);
        }
        .success-card h4 {
            font-weight: 700;
            color: #28a745;
            margin-bottom: 20px;
        }
        .success-card p {
            font-size: 1.1rem;
            color: #333;
        }
        .btn-home, .btn-orders {
            margin: 10px 5px 0;
            padding: 12px 25px;
            border-radius: 12px;
            font-weight: 600;
            transition: all 0.3s ease;
        }
        .btn-home {
            background: linear-gradient(90deg, #dc3545, #c82333);
            color: #fff;
            border: none;
        }
        .btn-home:hover {
            background: linear-gradient(90deg, #c82333, #b71c1c);
            transform: translateY(-2px);
            box-shadow: 0 6px 18px rgba(0,0,0,0.2);
        }
        .btn-orders {
            background: #6c757d;
            color: #fff;
            border: none;
        }
        .btn-orders:hover {
            background: #5a6268;
            transform: translateY(-2px);
            box-shadow: 0 6px 18px rgba(0,0,0,0.2);
        }
        @media (max-width: 576px) {
            .success-card {
                padding: 30px 20px;
                margin: 60px 15px 30px;
            }
            .btn-home, .btn-orders {
                width: 100%;
            }
        }
    </style>
</head>
<body>
<%@include file="all_component/navbar.jsp" %>

<div class="success-card text-center">
    <h4><i class="fa-solid fa-check-circle"></i> Order Placed Successfully!</h4>
    <p>Thank you for shopping with us. Your order has been placed and is being processed.</p>
    <hr>
    <p>You will receive a confirmation email shortly.</p>
    
    <a href="index.jsp" class="btn btn-home">Go to Home</a>
    <a href="order.jsp" class="btn btn-orders">View My Orders</a>
</div>

</body>
</html>
