package com.devabisheik;

import BUS_RESERVATION_SYSTEM.BookingDBMS;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

@WebServlet("/cancelBooking")
public class CancelBookingServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse res) throws IOException, ServletException {

		String bookingId = req.getParameter("bookingId");

		try {
			String status = BookingDBMS.cancelBooking(bookingId);

			if ("CANCELLED".equals(status)) {
				req.setAttribute("error", "Booking already cancelled!");
			} else {
				req.setAttribute("msg", "Booking cancelled successfully!");
			}

			req.getRequestDispatcher("cancelBooking.jsp").forward(req, res);

		} catch (Exception e) {

			req.setAttribute("error", e.getMessage());
			req.getRequestDispatcher("cancelBooking.jsp").forward(req, res);
		}
	}
}
