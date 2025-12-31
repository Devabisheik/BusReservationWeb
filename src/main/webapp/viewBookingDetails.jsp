<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.Map"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Booking Details</title>

<style>
    body {
        margin: 0;
        padding: 0;
        background-color: #FFFDF2;
        font-family: "Segoe UI", Tahoma, Arial, sans-serif;
    }

    .container {
        width: 520px;
        margin: 80px auto;
        background-color: #F9F6DC;
        padding: 35px;
        border-radius: 16px;
        box-shadow: 0 10px 25px rgba(0,0,0,0.15);
    }

    h2 {
        text-align: center;
        margin-bottom: 30px;
        color: #2E2E2E;
        letter-spacing: 1px;
    }

    .row {
        display: flex;
        justify-content: space-between;
        padding: 12px 0;
        border-bottom: 1px solid #e0ddb8;
        font-size: 16px;
    }

    .row:last-child {
        border-bottom: none;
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
        font-weight: bold;
        color: #1b5e20;
    }

    .status {
        padding: 6px 14px;
        border-radius: 20px;
        font-size: 14px;
        font-weight: bold;
        text-transform: uppercase;
    }

    .BOOKED{
        background-color: #C8E6C9;
        color: #1B5E20;
    }

    .CANCELLED {
        background-color: #FFCDD2;
        color: #B71C1C;
    }

    .REFUNDED {
        background-color: #FFE0B2;
        color: #E65100;
    }

    .back-btn {
        display: block;
        margin: 30px auto 0;
        width: fit-content;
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
</style>

</head>
<body>

<%
    Map<String, Object> booking =
        (Map<String, Object>) request.getAttribute("booking");

    String status = String.valueOf(booking.get("status"));
%>

<div class="container">
    <h2>Booking Details</h2>

    <div class="row">
        <span class="label">Booking ID</span>
        <span class="value"><%= booking.get("bookingId") %></span>
    </div>

    <div class="row">
        <span class="label">Passenger ID</span>
        <span class="value"><%= booking.get("passengerId") %></span>
    </div>

    <div class="row">
        <span class="label">Bus Name</span>
        <span class="value"><%= booking.get("busName") %></span>
    </div>

    <div class="row">
        <span class="label">Seats</span>
        <span class="value"><%= booking.get("noSeats") %></span>
    </div>

    <div class="row">
        <span class="label">Total Amount</span>
        <span class="value amount">₹ <%= booking.get("totalAmount") %></span>
    </div>

    <div class="row">
        <span class="label">Paid Amount</span>
        <span class="value amount">₹ <%= booking.get("amountPaid") %></span>
    </div>

    <div class="row">
        <span class="label">Status</span>
        <span class="status <%= status %>"><%= status %></span>
    </div>

    <a href="passenger.jsp" class="back-btn">⬅ Back to Home</a>
</div>

</body>
</html>
