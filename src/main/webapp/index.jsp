<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Bus Reservation System</title>

    <style>
        /* ---------- RESET ---------- */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: system-ui, sans-serif;
        }

        html, body {
            height: 100%;
        }

        /* ---------- BACKGROUND ---------- */
        body {
            background:
                linear-gradient(rgba(0,0,0,0.55), rgba(0,0,0,0.55)),
                url("<%= request.getContextPath() %>/road_image.jpg")
                center / cover no-repeat;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 1rem;
        }

        /* ---------- GLASS CONTAINER ---------- */
        .container {
            width: 100%;
            max-width: 900px;
            display: flex;
            gap: 1.5rem;
            padding: 1.5rem;
            border-radius: 24px;
            background: rgba(255,255,255,0.08);
            backdrop-filter: blur(12px);
            box-shadow: 0 25px 60px rgba(0,0,0,0.4);
        }

        /* ---------- BUS IMAGE ---------- */
        .bus-image {
            flex: 1;
            border-radius: 18px;
            background:
                url("<%= request.getContextPath() %>/bus_image.webp")
                center / cover no-repeat;
            min-height: 320px;
        }

        /* ---------- CONTENT ---------- */
        .content {
            flex: 1;
            display: flex;
            flex-direction: column;
        }

        /* ---------- HEADER ---------- */
        header {
            text-align: center;
            color: #ffb703;
            font-size: clamp(1.6rem, 3.5vw, 2.4rem);
            font-weight: 800;
            margin-bottom: 1.2rem;
        }

        /* ---------- MENU ---------- */
        .menu {
            display: flex;
            flex-direction: column;
            gap: 0.8rem;
        }

        /* ---------- BUTTON LINKS ---------- */
        .menu a {
            text-decoration: none;
            padding: 0.85rem;
            border-radius: 14px;
            font-size: 1rem;
            font-weight: 600;
            text-align: center;
            background: linear-gradient(135deg, #ffb703, #fb8500);
            color: #000;
            transition: all 0.2s ease;
        }

        .menu a:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(0,0,0,0.3);
        }

        /* ---------- MOBILE ---------- */
        @media (max-width: 768px) {
            .container {
                flex-direction: column;
            }

            .bus-image {
                min-height: 200px;
            }
        }
    </style>
</head>

<body>

<div class="container">

    <div class="bus-image"></div>

    <div class="content">
        <header>BUS RESERVATION SYSTEM</header>

        <div class="menu">
            <a href="<%= request.getContextPath() %>/ShowAllBuses">SHOW ALL BUSES</a>
            <a href="<%= request.getContextPath() %>/searchBus.jsp">SEARCH BUSES</a>
            <a href="<%= request.getContextPath() %>/passenger.jsp">CREATE BOOKINGS</a>
            <a href="<%= request.getContextPath() %>/cancelBooking.jsp">CANCEL BOOKINGS</a>
            <a href="<%= request.getContextPath() %>/viewBookings.jsp">SHOW ALL BOOKINGS</a>
            <a href="<%= request.getContextPath() %>/viewPayment.jsp">VIEW PAYMENT DETAILS</a>
        </div>
    </div>

</div>

</body>
</html>