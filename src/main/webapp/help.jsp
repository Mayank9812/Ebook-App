<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" isELIgnored="false"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Help & Support</title>
    <%@ include file="all_component/allCss.jsp" %>

    <style>
        body {
            background: linear-gradient(135deg, #e0f2fe, #f8f9fa);
            min-height: 100vh;
            margin: 0;
            font-family: Arial, sans-serif;
        }

        .help-container {
            max-width: 900px;
            margin: 30px auto;
            padding: 20px;
        }

        .help-container h2 {
            text-align: center;
            font-size: 2rem;
            font-weight: bold;
            margin-bottom: 30px;
            background: linear-gradient(90deg, #dc3545, #c82333);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        /* Cards */
        .faq-card, .contact-card {
            background: #fff;
            border-radius: 15px;
            box-shadow: 0 8px 25px rgba(0,0,0,0.12);
            padding: 20px;
            margin-bottom: 25px;
            transition: transform 0.3s, box-shadow 0.3s;
        }
        .faq-card:hover, .contact-card:hover {
            transform: translateY(-3px);
            box-shadow: 0 10px 30px rgba(0,0,0,0.15);
        }

        /* FAQ */
        .faq-question {
            font-weight: 600;
            cursor: pointer;
            margin-bottom: 10px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .faq-answer {
            display: none;
            margin-bottom: 15px;
            color: #555;
        }

        /* Contact Form */
        .contact-form .form-group {
            margin-bottom: 15px;
        }
        .form-label {
            font-weight: 600;
            margin-bottom: 5px;
            display: block;
        }
        .form-control {
            width: 100%;
            padding: 10px 15px;
            border-radius: 10px;
            border: 1px solid #ccc;
            transition: all 0.3s ease;
        }
        .form-control:focus {
            border-color: #dc3545;
            box-shadow: 0 0 6px rgba(220,53,69,0.4);
            outline: none;
        }

        .btn-submit {
            padding: 12px 20px;
            border: none;
            border-radius: 12px;
            background: linear-gradient(90deg, #dc3545, #c82333);
            color: #fff;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
        }
        .btn-submit:hover {
            background: linear-gradient(90deg, #c82333, #b71c1c);
            transform: translateY(-2px);
            box-shadow: 0 6px 18px rgba(0,0,0,0.2);
        }

        @media (max-width: 576px) {
            .faq-card, .contact-card {
                padding: 15px;
            }
        }
    </style>

    <script>
        function toggleAnswer(id) {
            const answer = document.getElementById(id);
            answer.style.display = (answer.style.display === "block") ? "none" : "block";
        }
    </script>
</head>
<body>

<%@ include file="all_component/navbar.jsp" %>

<div class="help-container">
    <h2><i class="fa-solid fa-circle-question"></i> Help & Support</h2>

    <!-- FAQ Section -->
    <div class="faq-card">
        <div class="faq-question" onclick="toggleAnswer('ans1')">
            How can I sell a book? <i class="fa-solid fa-chevron-down"></i>
        </div>
        <div class="faq-answer" id="ans1">
            Go to the "Sell Book" section, fill in the book details, upload a photo, and submit.
        </div>

        <div class="faq-question" onclick="toggleAnswer('ans2')">
            How do I track my orders? <i class="fa-solid fa-chevron-down"></i>
        </div>
        <div class="faq-answer" id="ans2">
            Visit "My Orders" page to see the current status of your purchases.
        </div>

        <div class="faq-question" onclick="toggleAnswer('ans3')">
            How can I update my profile? <i class="fa-solid fa-chevron-down"></i>
        </div>
        <div class="faq-answer" id="ans3">
            Go to "Edit Profile" section and update your personal details.
        </div>
    </div>

    <!-- Contact Form -->
    <div class="contact-card">
        <h4>Contact Support</h4>
        <form action="send_query" method="post" class="contact-form">
            <div class="form-group">
                <label class="form-label" for="name">Name</label>
                <input type="text" name="name" id="name" class="form-control" required>
            </div>

            <div class="form-group">
                <label class="form-label" for="email">Email</label>
                <input type="email" name="email" id="email" class="form-control" required>
            </div>

            <div class="form-group">
                <label class="form-label" for="message">Message</label>
                <textarea name="message" id="message" rows="5" class="form-control" required></textarea>
            </div>

            <button type="submit" class="btn-submit"><i class="fa-solid fa-paper-plane"></i> Send</button>
        </form>
    </div>
</div>

</body>
</html>
