<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="BUS_RESERVATION_SYSTEM.Bus"%>
<%@ page import="BUS_RESERVATION_SYSTEM.Passenger"%>
<%@ page import="java.time.LocalDate"%>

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
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Payment Success</title>

<style>
/* ===== RESET ===== */
* {
	box-sizing: border-box;
	margin: 0;
	padding: 0;
	font-family: system-ui, -apple-system, BlinkMacSystemFont, sans-serif;
}

/* ===== PAGE ===== */
body {
	min-height: 100vh;
	background: linear-gradient(120deg, #111827, #1f2933);
	display: flex;
	justify-content: center;
	align-items: center;
	padding: 1rem;
}

/* ===== CARD ===== */
.container {
    width: 100%;
    max-width: min(960px, 95%);
    margin: auto;
    padding: clamp(1rem, 2vw, 2.5rem);
	background: #ffffff;
	border-radius: 20px;
	box-shadow: 0 30px 60px rgba(0, 0, 0, 0.35);
}

/* ===== HEADER ===== */
.header {
	text-align: center;
	margin-bottom: 1.8rem;
}

.header h2 {
	color: #16a34a;
	font-size: 1.8rem;
	margin-bottom: 0.4rem;
}

.header p {
	color: #374151;
	font-size: 0.95rem;
}

/* ===== SECTION ===== */
.section {
	margin-bottom: 1.5rem;
}

.section h3 {
	font-size: 1.1rem;
	margin-bottom: 0.8rem;
	color: #111827;
	border-left: 4px solid #22c55e;
	padding-left: 0.6rem;
}

.section p {
	font-size: 0.95rem;
	margin-bottom: 0.4rem;
	color: #374151;
}

.section b {
	color: #111827;
}

/* ===== STATUS ===== */
.status {
	display: inline-block;
	padding: 0.3rem 0.8rem;
	border-radius: 999px;
	background: #dcfce7;
	color: #166534;
	font-weight: 700;
	font-size: 0.85rem;
}

/* ===== ACTIONS ===== */
.actions {
	display: flex;
	gap: 1rem;
	margin-top: 1.8rem;
}

.actions a {
	flex: 1;
	text-align: center;
	padding: 0.8rem;
	border-radius: 14px;
	text-decoration: none;
	font-weight: 700;
	font-size: 0.95rem;
}

.primary {
	background: #22c55e;
	color: #ffffff;
}

.secondary {
	background: #e5e7eb;
	color: #111827;
}

.danger {
	background: #ef4444;
	color: #ffffff;
}

.actions a:hover {
	opacity: 0.9;
}

.print-btn {
	background: aliceblue;
	color: black;
	text-align: center;
	padding: 0.8rem;
	border-radius: 14px;
	text-decoration: none;
	font-weight: 700;
	font-size: 0.95rem;
}

/* ===== MOBILE ===== */
@media ( max-width : 480px) {
	.container {
		padding: 1.5rem;
	}
	.actions {
		flex-direction: column;
	}
}
</style>
</head>

<body>

	<div class="container">

		<!-- HEADER -->
		<div class="header">
			<h2>✅ Payment Successful</h2>
			<p>Your booking has been confirmed</p>
		</div>

		<!-- BOOKING DETAILS -->
		<div class="section">
			<h3>Booking Details</h3>
			<p>
				<b>Booking ID:</b>
				<%=bookingId%></p>
			<p>
				<b>Passenger Name:</b>
				<%=passenger.getName()%></p>
			<p>
				<b>Passenger ID:</b>
				<%=passengerId%></p>
		</div>

		<!-- BUS & ROUTE -->
		<div class="section">
			<h3>Bus & Route</h3>
			<p>
				<b>Bus Name:</b>
				<%=bus.getBusName()%></p>
			<p>
				<b>Route:</b>
				<%=bus.getSource()%>
				→
				<%=bus.getDestination()%></p>
			<p>
				<b>Travel Date:</b>
				<%=travelDate%></p>
		</div>

		<!-- SEAT DETAILS -->
		<div class="section">
			<h3>Seat Details</h3>
			<p>
				<b>Total Seats:</b>
				<%=seatCount%></p>
			<p>
				<b>Seat Numbers:</b>
				<%
				for (int i = 0; i < seatNumbers.length; i++) {
					out.print(seatNumbers[i]);
					if (i < seatNumbers.length - 1)
						out.print(", ");
				}
				%>
			</p>
		</div>

		<!-- PAYMENT DETAILS -->
		<div class="section">
			<h3>Payment Details</h3>
			<p>
				<b>Total Amount:</b> ₹<%=totalAmount%></p>
			<p>
				<b>Paid Amount:</b> ₹<%=paidAmount%></p>
			<p>
				<b>Status:</b> <span class="status"><%=paymentStatus%></span>
			</p>
		</div>
		<button class="print-btn" onclick="window.print()">🖨 Print
			Ticket</button>
		<br>
		<!-- ACTIONS -->
		<div class="actions">
			<a href="ticket.jsp" class="primary">🎫 View Ticket</a> <a
				href="passenger.jsp" class="secondary">🏠 New Booking</a> <a
				href="cancelBooking.jsp" class="danger">❌ Cancel</a>
		</div>

	</div>

</body>
</html>
