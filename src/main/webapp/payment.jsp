<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Payment</title>

<style>
body {
    margin: 0;
    padding: 0;
    height: 100vh;
    max-height: 100%;
    background-color: navy;
    display: flex;
    justify-content: center;
    align-items: center;
}

.container {
    width: 100%;
    max-width: min(960px, 95%);
    margin: auto;
    padding: clamp(1rem, 2vw, 2.5rem);
    background: #ffffff;
    border-radius: 18px;
    box-shadow: 0 30px 60px rgba(0, 0, 0, 0.35);
    display: flex;
    flex-direction: column;
    align-items: center;
}

header {
    font-size: xx-large;
    font-family: system-ui, -apple-system, BlinkMacSystemFont;
    font-style: oblique;
    text-align: center;
    font-weight: bolder;
    margin-bottom: 1.2rem;
}

label {
    font-weight: bold;
    font-size: large;
}

input {
    height: 30px;
    width: 100%;
    text-align: center;
    font-size: small;
    font-style: italic;
    font-weight: 700;
    border-radius: 20px;
    margin: 1.2rem 0;
    padding: 5px;
}

input:focus {
    border: 4px solid navy;
    box-shadow: 0 3px 6px rgb(44, 44, 109);
    outline: none;
}

p {
    text-align: center;
    font-family: 'Lucida Sans', Geneva, Verdana, sans-serif;
}

button {
    background-color: navy;
    color: #ffffff;
    padding: 10px;
    width: 100%;
    border-radius: 20px;
    font-size: large;
    font-weight: bolder;
    border: none;
    cursor: pointer;
}

button:hover {
    background-color: rgb(24, 24, 108);
    transform: scale(0.95);
}

/* ===== ERROR ===== */
.error {
    margin-top: 1rem;
    text-align: center;
    color: red;
    font-weight: 600;
}

.summary {
    background:skyblue;
    border-radius: 14px;
    padding: 1rem;
    margin-bottom: 1.2rem;
    width: 100%;
}

.summary p {
    margin-bottom: 0.4rem;
    font-size: 0.95rem;
    color: #374151;
}

.summary b {
    color: #111827;
}
</style>
</head>

<body>

<%
    Integer totalAmount = (Integer) session.getAttribute("totalAmount");
    Integer seatCount = (Integer) session.getAttribute("seatCount");

    if (totalAmount == null || seatCount == null) {
        response.sendRedirect("seat.jsp");
        return;
    }
%>

<div class="container">

    <header>ABI UPI</header>

    <!-- PAYMENT SUMMARY -->
    <div class="summary">
        <p><b>Seats Selected:</b> <%= seatCount %></p>
        <p><b>Total Amount:</b> ₹<%= totalAmount %></p>
    </div>

    <!-- PAYMENT FORM -->
    <form action="payment" method="post" style="width:100%;">
        <label for="amount">Enter Amount</label><br>
        <input type="number" name="amount" id="amount"
               placeholder="ENTER EXACT AMOUNT" required>

        <button type="submit">Pay Now</button>
    </form>

    <!-- ERROR MESSAGE -->
    <%
        String error = (String) request.getAttribute("error");
        if (error != null) {
    %>
        <div class="error"><%= error %></div>
    <%
        }
    %>

    <p style="margin-top:1rem;">
        secure payment • No real money will be charged
    </p>

</div>

</body>
</html>
