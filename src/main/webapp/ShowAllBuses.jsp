<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.*, BUS_RESERVATION_SYSTEM.Bus" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Available Buses</title>

<style>
/* ---------- RESET ---------- */
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: system-ui, sans-serif;
}

body {
    min-height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
    padding: 1rem;
    background:
                linear-gradient(rgba(49, 73, 35, 0.55), rgba(27, 168, 27, 0.764))
}

/* ---------- CARD ---------- */
.container {
    max-width: 100%;
    width:100vw;
    background: rgba(255,255,255,0.1);
    backdrop-filter: blur(14px);
    border-radius: 20px;
    padding: 1rem;
    box-shadow: 0 30px 70px rgba(0,0,0,0.45);
        background:
        linear-gradient(rgba(0,0,0,0.6), rgba(0,0,0,0.6)),
        url("<%= request.getContextPath() %>/bus_image.webp")
        center / cover no-repeat;
}

/* ---------- HEADER ---------- */
h2 {
    text-align: center;
    color: #ffb703;
    font-size: clamp(1.6rem, 3vw, 2.2rem);
    margin-bottom: 1.2rem;
}

/* ---------- TABLE WRAPPER ---------- */
.table-wrapper {
    overflow-x: auto;
}

/* ---------- TABLE ---------- */
table {
    width: 100%;
    border-collapse: collapse;
    min-width: 00px;
    background: rgba(255,255,255,0.12);
    border-radius: 14px;
    overflow: hidden;
}

/* ---------- HEADER ---------- */
thead {
    background: rgba(0,0,0,0.6);
}

th {
    padding: 0.9rem;
    color: #ffb703;
    font-weight: 700;
    text-align: center;
    font-size: 0.95rem;
}

/* ---------- BODY ---------- */
td {
    padding: 0.8rem;
    color: #fff;
    text-align: center;
    font-size: 0.9rem;
}

/* ---------- ROW EFFECT ---------- */
tbody tr {
    transition: background 0.2s ease;
}

tbody tr:hover {
    background: rgba(255,255,255,0.15);
}

/* ---------- EMPTY MESSAGE ---------- */
.empty {
    text-align: center;
    color: #fff;
    padding: 1rem;
}

/* ---------- MOBILE ---------- */
@media (max-width: 768px) {
    table {
        min-width: 700px;
    }
}
</style>
</head>

<body>

<%
    if (request.getAttribute("buses") == null) {
        response.sendRedirect("ShowAllBuses");
        return;
    }
%>

<div class="container">

    <h2>Available Buses</h2>

    <div class="table-wrapper">
        <table>
            <thead>
                <tr>
                    <th>Bus ID</th>
                    <th>Bus Name</th>
                    <th>Bus Number</th>
                    <th>Source</th>
                    <th>Destination</th>
                    <th>Total Seats</th>
                    <th>Available Seats</th>
                </tr>
            </thead>

            <tbody>
            <%
                List<Bus> buses = (List<Bus>) request.getAttribute("buses");

                if (buses != null && !buses.isEmpty()) {
                    for (Bus bus : buses) {
            %>
                <tr>
                    <td><%= bus.getBusId() %></td>
                    <td><%= bus.getBusName() %></td>
                    <td><%= bus.getBusNumber() %></td>
                    <td><%= bus.getSource() %></td>
                    <td><%= bus.getDestination() %></td>
                    <td><%= bus.getTotalSeats() %></td>
                    <td><%= bus.getAvailableSeats() %></td>
                </tr>
            <%
                    }
                } else {
            %>
                <tr>
                    <td class="empty" colspan="7">No buses available</td>
                </tr>
            <%
                }
            %>
            </tbody>
        </table>
    </div>

</div>

</body>
</html>
