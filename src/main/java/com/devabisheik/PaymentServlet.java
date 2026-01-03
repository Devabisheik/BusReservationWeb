package com.devabisheik;

import BUS_RESERVATION_SYSTEM.*;
import jakarta.servlet.ServletContext;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.sql.SQLException;
import java.time.LocalDate;

@WebServlet("/payment")
public class PaymentServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse res) throws IOException, ServletException {

		HttpSession session = req.getSession();

		// ===== READ FROM SESSION (LOCAL VARIABLES ONLY) =====
		Bus bus = (Bus) session.getAttribute("bus");
		Passenger passenger = (Passenger) session.getAttribute("passenger");
		String passengerId = (String) session.getAttribute("passengerId");

		String[] seatNumbers = (String[]) session.getAttribute("seatNumbers");
		int seatCount = (Integer) session.getAttribute("seatCount");
		int totalAmount = (Integer) session.getAttribute("totalAmount");
		LocalDate travelDate = (LocalDate) session.getAttribute("travelDate");
		System.out.println(travelDate);

		int paidAmount = Integer.parseInt(req.getParameter("amount"));

		try {
			// ===== PAYMENT VALIDATION =====
			if (paidAmount < totalAmount) {
				throw new PaymentException("Insufficient payment");
			}

			// ===== CREATE BOOKING =====
			Booking booking = new Booking(passenger, bus, new int[seatCount], seatCount, travelDate);

			String bookingId = booking.generateBookingId();
			System.out.print("pass booking 1");
			// ===== INSERT BOOKING =====
			BookingDBMS.insertBookingDetails(bookingId, passengerId, bus.getBusName(), seatCount, totalAmount,
					travelDate, bus.getSource(), bus.getDestination(), paidAmount, passenger.getEmail());
			System.out.print("pass booking");
			// ===== INSERT PAYMENT =====
			Payament.addPaymentDetails(bookingId, passengerId, paidAmount, totalAmount, "SUCCESS");
			System.out.print("pass payments");
			// ===== SEAT ALLOCATION =====
			for (String s : seatNumbers) {
				int seatNo = Integer.parseInt(s.trim());
				boolean ok = BusDBMS.allocateSeat(seatNo, bus.getBusName(), passengerId, bookingId);
				if (!ok) {
					throw new RuntimeException("Seat " + seatNo + " already booked");
				}
			}
			System.out.print("pass allocateseats");

			// ===== STORE FOR FUTURE (TICKET / CANCEL) =====
			session.setAttribute("bookingId", bookingId);
			// ===== STORE PAYMENT SUCCESS DETAILS =====
			session.setAttribute("paymentStatus", "SUCCESS");
			session.setAttribute("paidAmount", paidAmount);
			session.setAttribute("seatNumbers", seatNumbers);
			// bookingId already stored
			String seats = String.join(",", seatNumbers);
	        ServletContext context = getServletContext();
	        String imagePath = context.getRealPath("bus_ticket.png");

			String pdfPath = TicketPDF.generateTicket(bookingId, passenger.getName(),passenger.getPassengerID(), bus.getBusName(),
					bus.getSource() + " → " + bus.getDestination(), travelDate.toString(),
					String.join(",", seatNumbers), paidAmount,imagePath);

			// Send email with ONLY pdf
			  new Thread(() -> { SendEmail.sendTicketByEmail(passenger.getEmail(),
			  pdfPath); }).start();
			 
			// Store PDF path (optional)
			session.setAttribute("ticketPdfPath", pdfPath);

			res.sendRedirect("paymentSucces.jsp");
			return;

		} catch (Exception e) {
			req.setAttribute("error", e.getMessage());
			req.getRequestDispatcher("payment.jsp").forward(req, res);
		}
	}
}
