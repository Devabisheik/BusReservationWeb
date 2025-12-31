<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.*"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Seat Selection</title>

<style>
/* -------- RESET -------- */
* {
    box-sizing: border-box;
    margin: 0;
    padding: 0;
    font-family: system-ui, -apple-system, BlinkMacSystemFont, sans-serif;
}

/* -------- PAGE -------- */
body {
    min-height: 100vh;
    background: linear-gradient(120deg, #111827, #1f2933);
    display: flex;
    justify-content: center;
    align-items: center;
    padding: 1rem;
}

/* -------- CARD -------- */
.container {
    width: 100%;
    max-width: 560px;
    background: #ffffff;
    border-radius: 20px;
    padding: 2rem;
    box-shadow: 0 30px 60px rgba(0,0,0,0.35);
}

/* -------- HEADER -------- */
h2 {
    text-align: center;
    margin-bottom: 1.2rem;
    color: #111827;
}

/* -------- SEAT GRID -------- */
.seat-grid {
    display: grid;
    grid-template-columns: repeat(4, 1fr);
    gap: 12px;
    margin: 1.5rem 0;
}

.seat {
    height: 48px;
    border-radius: 10px;
    border: none;
    font-weight: 700;
    cursor: pointer;
}

/* seat states */
.available {
    background: #e5e7eb;
}

.available:hover {
    background: #d1d5db;
}

.selected {
    background: #22c55e;
    color: #ffffff;
}

.booked {
    background: #ef4444;
    color: #ffffff;
    cursor: not-allowed;
}

/* -------- FORM -------- */
label {
    font-size: 0.9rem;
    font-weight: 600;
    color: #374151;
}

input[type="date"] {
    width: 100%;
    height: 46px;
    padding: 0 14px;
    border-radius: 10px;
    border: 1px solid #d1d5db;
}

/* -------- BUTTON -------- */
button.submit-btn {
    width: 100%;
    height: 50px;
    margin-top: 1rem;
    border-radius: 14px;
    border: none;
    background: linear-gradient(135deg, #f59e0b, #fbbf24);
    font-size: 1rem;
    font-weight: 700;
    cursor: pointer;
}

button.submit-btn:hover {
    background: #f59e0b;
}

/* -------- ERROR -------- */
.error {
    margin-top: 1rem;
    color: red;
    text-align: center;
    font-weight: 600;
}
</style>
</head>

<body>

<%
    Integer totalSeats = (Integer) session.getAttribute("totalSeats");
    List<Integer> bookedSeats = (List<Integer>) session.getAttribute("bookedSeats");
    if (totalSeats == null) {
        response.sendRedirect("route.jsp");
        return;
    }
%>

<div class="container">

    <h2>Select Your Seats</h2>

    <form action="seatValidate" method="post" onsubmit="return validateSeats()">

        <!-- SEAT GRID -->
        <div class="seat-grid">
        <%
            for (int i = 1; i <= totalSeats; i++) {
                boolean isBooked = bookedSeats != null && bookedSeats.contains(i);
        %>
            <button type="button"
                class="seat <%= isBooked ? "booked" : "available" %>"
                <%= isBooked ? "disabled" : "" %>
                onclick="toggleSeat(this, <%= i %>)">
                <%= i %>
            </button>
        <%
            }
        %>
        </div>

        <input type="hidden" name="selectedSeats" id="selectedSeats">

        <label>Travel Date</label>
        <input type="date" name="travelDate" required>

        <button class="submit-btn" type="submit">Proceed</button>
    </form>

    <%
        String error = (String) request.getAttribute("error");
        if (error != null) {
    %>
        <div class="error"><%= error %></div>
    <%
        }
    %>

</div>

<script>
let selectedSeats = [];

function toggleSeat(btn, seatNo) {

    if (btn.classList.contains("selected")) {
        btn.classList.remove("selected");
        selectedSeats = selectedSeats.filter(s => s !== seatNo);
    } else {
        btn.classList.add("selected");
        selectedSeats.push(seatNo);
    }

    document.getElementById("selectedSeats").value = selectedSeats.join(",");
}

function validateSeats() {
    if (selectedSeats.length === 0) {
        alert("Please select at least one seat");
        return false;
    }
    return true;
}
</script>

</body>
</html>
