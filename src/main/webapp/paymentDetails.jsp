<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.Map" %>

<%
    Map<String, Object> payment =
        (Map<String, Object>) request.getAttribute("payment");

    if (payment == null) {
        response.sendRedirect("viewPayment.jsp");
        return;
    }

    String status = String.valueOf(payment.get("status"));
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Payment Receipt</title>

<style>
    body {
        margin: 0;
        padding: 0;
        background-color: #FFFDF2;
        font-family: "Segoe UI", Tahoma, Arial, sans-serif;
    }

    .container {
        width: 500px;
        margin: 80px auto;
        background-color: #F9F6DC;
        padding: 35px;
        border-radius: 16px;
        box-shadow: 0 10px 25px rgba(0,0,0,0.15);
    }

    h2 {
        text-align: center;
        margin-bottom: 25px;
        color: #2E2E2E;
        letter-spacing: 1px;
    }

    .receipt {
        border-top: 2px dashed #d6d29a;
        border-bottom: 2px dashed #d6d29a;
        padding: 20px 0;
        margin-bottom: 25px;
    }

    .row {
        display: flex;
        justify-content: space-between;
        padding: 10px 0;
        font-size: 15px;
    }

    .label {
        font-weight: 600;
        color: #444;
    }

    .value {
        font-weight: 500;
        color: #000;
    }

    .amount {
        font-size: 18px;
        font-weight: bold;
        color: #1B5E20;
    }

    .status {
        padding: 6px 14px;
        border-radius: 18px;
        font-size: 13px;
        font-weight: bold;
        text-transform: uppercase;
    }

    .SUCCESS {
        background-color: #C8E6C9;
        color: #1B5E20;
    }

    .REFUNDED {
        background-color: #FFE0B2;
        color: #E65100;
    }

    .FAILED {
        background-color: #FFCDD2;
        color: #B71C1C;
    }

    .footer {
        text-align: center;
        margin-top: 20px;
    }

    .back-btn {
        display: inline-block;
        padding: 12px 26px;
        background-color: #FFC107;
        color: #000;
        text-decoration: none;
        border-radius: 12px;
        font-weight: bold;
        transition: 0.3s;
    }

    .back-btn:hover {
        background-color: #FFB300;
        transform: translateY(-2px);
    }

    .note {
        text-align: center;
        font-size: 13px;
        color: #555;
        margin-top: 15px;
    }
</style>

</head>
<body>

<div class="container">
    <h2>Payment Receipt</h2>

    <div class="receipt">

        <div class="row">
            <span class="label">Booking ID</span>
            <span class="value"><%= payment.get("bookingId") %></span>
        </div>

        <div class="row">
            <span class="label">Passenger ID</span>
            <span class="value"><%= payment.get("passengerId") %></span>
        </div>

        <div class="row">
            <span class="label">Payment ID</span>
            <span class="value"><%= payment.get("paymentId") %></span>
        </div>

        <div class="row">
            <span class="label">Payment Date</span>
            <span class="value"><%= payment.get("paymentDate") %></span>
        </div>

        <div class="row">
            <span class="label">Amount Paid</span>
            <span class="value amount">₹ <%= payment.get("amountPaid") %></span>
        </div>

        <div class="row">
            <span class="label">Status</span>
            <span class="status <%= status %>"><%= status %></span>
        </div>

    </div>

    <div class="footer">
        <a href="viewPayment.jsp" class="back-btn">⬅ Back</a>
        <div class="note">
            This receipt is our assumption. no real money charged
        </div>
    </div>
</div>

</body>
</html>
