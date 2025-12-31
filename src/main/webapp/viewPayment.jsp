<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Cancel Booking</title>

<style>
body {
	margin: 0;
	padding: 0;
	background-color: #FFFDF2;
	font-family: "Segoe UI", Tahoma, Arial, sans-serif;
}

.container {
	width: 450px;
	margin: 100px auto;
	background-color: #F9F6DC;
	padding: 35px;
	border-radius: 14px;
	box-shadow: 0 8px 20px rgba(0, 0, 0, 0.15);
	text-align: center;
}

h2 {
	margin-bottom: 25px;
	color: #2E2E2E;
	letter-spacing: 1px;
}

label {
	display: block;
	text-align: left;
	font-weight: 600;
	margin-bottom: 8px;
	color: #333;
}

input {
	width: 100%;
	padding: 14px;
	font-size: 16px;
	border-radius: 10px;
	border: 2px solid #FFD966;
	outline: none;
	transition: 0.3s;
}

input:focus {
	border-color: #FFC107;
	box-shadow: 0 0 6px rgba(255, 193, 7, 0.5);
}

button {
	margin-top: 25px;
	background-color: #FFC107;
	color: #000;
	border: none;
	padding: 14px 30px;
	font-size: 16px;
	font-weight: bold;
	border-radius: 12px;
	cursor: pointer;
	transition: 0.3s;
}

button:hover {
	background-color: #FFB300;
	transform: translateY(-2px);
}

.error {
	color: #C62828;
	margin-top: 15px;
	font-weight: 600;
}

.back-link {
	display: inline-block;
	margin-top: 20px;
	text-decoration: none;
	color: #444;
	font-weight: 600;
}

.back-link:hover {
	color: #000;
	text-decoration: underline;
}
</style>

</head>
<body>

	<div class="container">
		<h2>View Payment Details</h2>

		<form action="viewPayment" method="post">
			<label>Enter Booking ID:</label> <input type="text" placeholder="Enter a Exact Booking ID" name="bookingId"
				required> <br> <label>Enter Passenger ID:</label> <input
				type="text" placeholder="Enter a Exact passenger ID" name="passengerId" required> <br> <br>

			<button type="submit">View Payment</button>
		</form>

		<%
		String error = (String) request.getAttribute("error");
		if (error != null) {
		%>
		<p class="error"><%=error%></p>
		<%
		}
		%>
		<a href="passenger.jsp" class="back-link">⬅ Back to Home</a>
	</div>

</body>
</html>
