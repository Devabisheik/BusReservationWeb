<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="BUS_RESERVATION_SYSTEM.Bus" %>
<%@ page import="BUS_RESERVATION_SYSTEM.Passenger" %>
<%@ page import="java.time.LocalDate" %>

<%
    String bookingId = (String) session.getAttribute("bookingId");
    String passengerId = (String) session.getAttribute("passengerId");
    String paymentStatus = (String) session.getAttribute("paymentStatus");
    Integer paidAmount = (Integer) session.getAttribute("paidAmount");
    Integer totalAmount = (Integer) session.getAttribute("totalAmount");
    Integer seatCount = (Integer) session.getAttribute("seatCount");
    String[] seatNumbers = (String[]) session.getAttribute("seatNumbers");
    LocalDate travelDate = (LocalDate) session.getAttribute("travelDate");

    Bus bus = (Bus) session.getAttribute("bus");
    Passenger passenger = (Passenger) session.getAttribute("passenger");

    if (bookingId == null || paymentStatus == null) {
        response.sendRedirect("passenger.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Bus Ticket</title>

<style>
body {
    margin: 0;
    padding: 0;
    background: #f1f5f9;
    font-family: system-ui, Arial, sans-serif;
}

/* ===== TICKET CARD ===== */
.ticket {
    width: 100%;
    max-width: min(960px, 95%);
    margin: auto;
    padding: clamp(1rem, 2vw, 2.5rem);
    background: #ffffff;
    border-radius: 12px;
    box-shadow: 0 12px 25px rgba(0,0,0,0.15);
    border-left: 8px solid #2563eb;
}

/* ===== HEADER ===== */
.ticket-header {
    text-align: center;
    border-bottom: 2px dashed #cbd5e1;
    padding-bottom: 12px;
    margin-bottom: 18px;
}

.ticket-header h2 {
    margin: 0;
    color: #2563eb;
}

.ticket-header p {
    margin: 4px 0 0;
    font-size: 14px;
    color: #475569;
}

/* ===== SECTIONS ===== */
.section {
    margin-bottom: 16px;
}

.section h3 {
    font-size: 15px;
    color: #0f172a;
    margin-bottom: 6px;
}

.row {
    display: flex;
    justify-content: space-between;
    font-size: 14px;
    margin: 3px 0;
}

.label {
    color: #475569;
}

.value {
    font-weight: 600;
    color: #0f172a;
}

/* ===== STATUS ===== */
.status {
    padding: 3px 10px;
    border-radius: 20px;
    background: #dcfce7;
    color: #166534;
    font-size: 13px;
    font-weight: bold;
}

/* ===== FOOTER ===== */
.footer {
    text-align: center;
    border-top: 2px dashed #cbd5e1;
    padding-top: 16px;
    margin-top: 18px;
}

/* ===== BUTTON ===== */
button {
    padding: 10px 16px;
    border-radius: 8px;
    border: none;
    background: #2563eb;
    color: white;
    font-size: 14px;
    font-weight: bold;
    cursor: pointer;
}

button:hover {
    opacity: 0.9;
}

.footer a {
    display: inline-block;
    margin-top: 10px;
    text-decoration: none;
    font-weight: bold;
    color: #2563eb;
}

/* ===== PRINT MODE ===== */
@media print {
    body {
        background: white;
    }
    button, .footer a {
        display: none;
    }
    .ticket {
        box-shadow: none;
        margin: 0;
        border: none;
    }
}
</style>
</head>

<body>

<div class="ticket">

    <!-- HEADER -->
    <div class="ticket-header">
        <h2>🎫 BUS TICKET</h2>
        <p>Booking Confirmed</p>
    </div>

    <!-- BOOKING -->
    <div class="section">
        <h3>Booking Details</h3>
        <div class="row"><span class="label">Booking ID</span><span class="value"><%= bookingId %></span></div>
        <div class="row"><span class="label">Passenger</span><span class="value"><%= passenger.getName() %></span></div>
        <div class="row"><span class="label">Passenger ID</span><span class="value"><%= passengerId %></span></div>
    </div>

    <!-- TRAVEL -->
    <div class="section">
        <h3>Travel Details</h3>
        <div class="row"><span class="label">Bus</span><span class="value"><%= bus.getBusName() %></span></div>
        <div class="row"><span class="label">Route</span><span class="value"><%= bus.getSource() %> → <%= bus.getDestination() %></span></div>
        <div class="row"><span class="label">Date</span><span class="value"><%= travelDate %></span></div>
    </div>

    <!-- SEATS -->
    <div class="section">
        <h3>Seat Details</h3>
        <div class="row"><span class="label">Seat Count</span><span class="value"><%= seatCount %></span></div>
        <div class="row">
            <span class="label">Seat Numbers</span>
            <span class="value">
                <%
                    for (int i = 0; i < seatNumbers.length; i++) {
                        out.print(seatNumbers[i]);
                        if (i < seatNumbers.length - 1) out.print(", ");
                    }
                %>
            </span>
        </div>
    </div>

    <!-- PAYMENT -->
    <div class="section">
        <h3>Payment</h3>
        <div class="row"><span class="label">Total Amount</span><span class="value">₹<%= totalAmount %></span></div>
        <div class="row"><span class="label">Paid Amount</span><span class="value">₹<%= paidAmount %></span></div>
        <div class="row"><span class="label">Status</span><span class="status"><%= paymentStatus %></span></div>
    </div>

    <!-- FOOTER -->
    <div class="footer">
        <button onclick="window.print()">🖨 Print Ticket</button><br>
        <a href="passenger.jsp">🏠 Book Another Ticket</a>
    </div>

</div>

</body>
</html>
