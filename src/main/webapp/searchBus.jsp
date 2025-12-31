<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="BUS_RESERVATION_SYSTEM.Bus" %>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Search Bus</title>

<style>
/* ---------- RESET ---------- */
* {
    box-sizing: border-box;
    margin: 0;
    padding: 0;
    font-family: system-ui, -apple-system, BlinkMacSystemFont, sans-serif;
}

/* ---------- PAGE ---------- */
body {
    min-height: 100vh;
    background: #f4f6f8;
    display: flex;
    justify-content: center;
    align-items: center;
    padding: 1rem;
                background:
                linear-gradient(rgba(0, 0, 0, 0.6), rgba(0, 0, 0, 0.6)),
                url("search_bus.png") center / cover no-repeat;
}

/* ---------- CARD ---------- */
.container {
    width: 100%;
    max-width: 480px;
    background: beige;
    border-radius: 16px;
    padding: 2rem;
    box-shadow: 0 20px 40px rgba(0,0,0,0.08);
}

/* ---------- HEADER ---------- */
h2 {
    text-align: center;
    font-size: 1.8rem;
    margin-bottom: 1.5rem;
    color: #222;
}

/* ---------- FORM ---------- */
form {
    display: flex;
    flex-direction: column;
    gap: 1rem;
}

label {
    font-size: 0.9rem;
    font-weight: bolder;
    color: #444;
}

input {
    height: 48px;
    padding: 0 1rem;
    border-radius: 10px;
    border: 1px solid #ccc;
    font-size: 1rem;
}

input:focus {
    outline: none;
    border-color: #ffb703;
    box-shadow: 0 0 0 3px rgba(255,183,3,0.2);
}

/* ---------- BUTTON ---------- */
button {
    height: 50px;
    margin-top: 0.5rem;
    border-radius: 12px;
    border: none;
    background: #ffb703;
    font-size: 1rem;
    font-weight: 700;
    cursor: pointer;
    transition: background 0.2s ease;
}

button:hover {
    background: #f1a800;
}

/* ---------- DIVIDER ---------- */
hr {
    margin: 2rem 0 1.5rem;
    border: none;
    border-top: 1px solid #eee;
}

/* ---------- RESULT ---------- */
.result {
    background: #f9fafb;
    padding: 1rem;
    border-radius: 12px;
}

.result h3 {
    margin-bottom: 0.8rem;
    color: #222;
}

.result p {
    margin-bottom: 0.4rem;
    color: #333;
    font-size: 0.95rem;
}

/* ---------- ERROR ---------- */
.error {
    color: #d90429;
    font-weight: 600;
    text-align: center;
}

/* ---------- MOBILE ---------- */
@media (max-width: 480px) {
    .container {
        padding: 1.5rem;
    }
}
</style>
</head>

<body>

<div class="container">

    <h2>SEARCH BUS</h2>

    <form action="searchBus" method="post">
        <label>Source</label>
        <input type="text" name="source" placeholder="Enter source" required>

        <label>Destination</label>
        <input type="text" name="destination" placeholder="Enter destination" required>

        <button type="submit">Search Bus</button>
    </form>

    <hr>

    <%
        Bus bus = (Bus) request.getAttribute("bus");
        String error = (String) request.getAttribute("error");

        if (bus != null) {
    %>
        <div class="result">
            <h3>Bus Found</h3>
            <p><b>Bus Name:</b> <%= bus.getBusName() %></p>
            <p><b>Bus Number:</b> <%= bus.getBusNumber() %></p>
            <p><b>Per Seat Amount:</b> ₹<%= bus.getPerSeatAmount() %></p>
            <p><b>Available Seats:</b> <%= bus.getAvailableSeats() %></p>
        </div>
    <%
        } else if (error != null) {
    %>
        <p class="error"><%= error %></p>
    <%
        }
    %>

</div>

</body>
</html>
