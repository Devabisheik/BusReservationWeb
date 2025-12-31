package com.devabisheik;


import BUS_RESERVATION_SYSTEM.BookingDBMS;
import BUS_RESERVATION_SYSTEM.Payament;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.sql.SQLException;
import java.util.Map;

@WebServlet("/viewBookings")
public class BookingServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws IOException, ServletException {

        String bookingId = req.getParameter("bookingId");

        try {
            Map<String, Object> booking =
                    BookingDBMS.getBookingDetailsById(bookingId);

            if (booking == null) {
                req.setAttribute("error", "No booking found");
                req.getRequestDispatcher("viewBookings.jsp").forward(req, res);
                return;
            }

            req.setAttribute("booking", booking);
            req.getRequestDispatcher("viewBookingDetails.jsp").forward(req, res);

        } catch (SQLException e) {
            req.setAttribute("error", e.getMessage());
            req.getRequestDispatcher("viewBookings.jsp").forward(req, res);
        }
    }
}

