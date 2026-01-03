<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="BUS_RESERVATION_SYSTEM.Bus"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Search Bus</title>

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
	background: linear-gradient(120deg, #1f2933, #111827);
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
h2 {
	text-align: center;
	font-size: 1.8rem;
	margin-bottom: 1.8rem;
	color: #1f2933;
	letter-spacing: 0.5px;
}

/* ===== FORM ===== */
.form-group {
	display: flex;
	flex-direction: column;
	gap: 0.4rem;
}

label {
	font-size: 0.85rem;
	font-weight: 600;
	color: #4b5563;
}

input {
	height: 48px;
	padding: 0 14px;
	border-radius: 12px;
	border: 1px solid #d1d5db;
	font-size: 1rem;
}

input:focus {
	outline: none;
	border-color: #f59e0b;
	box-shadow: 0 0 0 4px rgba(245, 158, 11, 0.25);
}

.primary-btn {
	margin-top: 1.2rem;
	width: 100%;
	height: 48px;
	border-radius: 14px;
	border: none;
	color: #ffffff;
	    background: #ffb703;

	font-weight: 700;
	cursor: pointer;
}

.primary-btn:hover {
	transform: translateY(-1px);
	box-shadow: 0 8px 20px rgba(245, 158, 11, 0.4);
}

/* ===== INFO CARD ===== */
.info {
	margin-top: 2rem;
	background: #f9fafb;
	border-radius: 16px;
	padding: 1.5rem;
	border-left: 5px solid #f59e0b;
}

.info h3 {
	margin-bottom: 1rem;
	color: #111827;
}

.info p {
	font-size: 0.95rem;
	margin-bottom: 0.5rem;
	color: #374151;
}

.info b {
	color: #111827;
}

/* ===== NEXT BUTTON ===== */
.next-btn {
	margin-top: 1.2rem;
	width: 100%;
	height: 48px;
	border-radius: 14px;
	border: none;
	background: #111827;
	color: #ffffff;
	font-size: 1rem;
	font-weight: 700;
	cursor: pointer;
}

.next-btn:hover {
	background: #000000;
}

/* ===== MOBILE ===== */
@media ( max-width : 480px) {
	.container {
		padding: 1rem;
	}
}
</style>
</head>

<body>

	<%
	Bus bus = (Bus) session.getAttribute("bus");
	String routes = (String) session.getAttribute("routes");
	String distance = (String) session.getAttribute("distance");
	Boolean showInfo = (Boolean) session.getAttribute("showInfo");
	%>

	<div class="container">

		<h2>Search Your Route</h2>

		<!-- STEP 1: ROUTE FORM -->
		<form action="route" method="post">
			<div class="form-group">
				<label>Source</label> <input name="source"
					placeholder="Enter source city" required>
			</div>

			<div class="form-group">
				<label>Destination</label> <input name="destination"
					placeholder="Enter destination city" required>
			</div>

			<button type="submit" class="primary-btn">Proceed</button>
		</form>

		<!-- STEP 2: INFO APPEARS AFTER PROCEED -->
		<%
		if (showInfo != null && showInfo && bus != null) {
		%>
		<div class="info">
			<h3>Route Information</h3>
			<p>
				<b>Bus:</b>
				<%=bus.getBusName()%></p>
			<p>
				<b>Available Seats:</b>
				<%=bus.getAvailableSeats()%></p>
			<p>
				<b>Route:</b>
				<%=routes%></p>
			<p>
				<b>Distance:</b>
				<%=distance%></p>

			<form action="seat.jsp" method="get">
				<button type="submit" class="next-btn">Next</button>
			</form>
		</div>
		<%
		}
		session.setAttribute("showInfo" , false);
		%>

	</div>

</body>
</html>
