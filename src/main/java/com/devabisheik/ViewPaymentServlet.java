package com.devabisheik;


import BUS_RESERVATION_SYSTEM.Payament;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.sql.SQLException;
import java.util.Map;

@WebServlet("/viewPayment")
public class ViewPaymentServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws IOException, ServletException {

        String bookingId = req.getParameter("bookingId");
        String passengerId = req.getParameter("passengerId");

        try {
            // 🔑 Fetch payment details from DB
            Map<String, Object> paymentDetails =
                    Payament.viewPaymentDetailsWeb(bookingId, passengerId);

            req.setAttribute("payment", paymentDetails);
            req.getRequestDispatcher("paymentDetails.jsp")
               .forward(req, res);

        } catch (SQLException e) {
            req.setAttribute("error", e.getMessage());
            req.getRequestDispatcher("viewPayment.jsp")
               .forward(req, res);
        }
    }
}
