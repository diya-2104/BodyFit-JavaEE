<%-- 
    Document   : payment
    Created on : Apr 24, 2026, 11:10:44 AM
    Author     : Kp computer
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    String orderId = (String) request.getAttribute("orderId");
    int amount = (int) request.getAttribute("amount");
    String plan = (String) request.getAttribute("plan");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Payment | FitTrack</title>

    <!-- Razorpay Checkout -->
    <script src="https://checkout.razorpay.com/v1/checkout.js"></script>

    <style>
        body {
            font-family: Arial;
            background: #f5f5f5;
            text-align: center;
            padding-top: 100px;
        }

        .card {
            background: white;
            padding: 30px;
            border-radius: 12px;
            display: inline-block;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        }

        h2 {
            margin-bottom: 20px;
        }

        button {
            background: #3B82F6;
            color: white;
            padding: 12px 25px;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            cursor: pointer;
        }

        button:hover {
            background: #2563eb;
        }
    </style>
</head>

<body>

<div class="card">
    <h2>💳 Complete Your Payment</h2>

    <p><b>Plan:</b> <%= plan %></p>
    <p><b>Amount:</b> ₹<%= amount / 100 %></p>

    <button onclick="payNow()">Pay Now</button>
</div>

<script>
function payNow() {

    var options = {
        "key": "rzp_test_ShYxHHizyMjCDB", // 🔐 replace with your key
        "amount": "<%= amount %>",
        "currency": "INR",
        "name": "FitTrack",
        "description": "<%= plan %> Plan",
        "order_id": "<%= orderId %>",

        "handler": function (response) {

            // ✅ SEND ALL DATA TO SERVER (IMPORTANT)
            var url = "paymentSuccess?"
                + "payment_id=" + response.razorpay_payment_id
                + "&order_id=" + response.razorpay_order_id
                + "&signature=" + response.razorpay_signature
                + "&plan=<%= plan %>"
                + "&amount=<%= amount %>";

            window.location.href = url;
        },

        "theme": {
            "color": "#3B82F6"
        }
    };

    var rzp = new Razorpay(options);
    rzp.open();
}
</script>

</body>
</html>