package com.devabisheik;

import BUS_RESERVATION_SYSTEM.Bus;
import BUS_RESERVATION_SYSTEM.ShortestPathService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.time.LocalDate;

@WebServlet("/seatValidate")
public class SeatValidateServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws IOException, ServletException {

        System.out.println("====== SEAT VALIDATE SERVLET HIT ======");

        HttpSession session = req.getSession();
        Bus bus = (Bus) session.getAttribute("bus");

        if (bus == null) {
            res.sendRedirect("route.jsp");
            return;
        }

        // 🔹 NEW PARAMETERS (from seat.jsp UI)
        String seatInput = req.getParameter("selectedSeats"); // "1,2,3"
        String travelDateStr = req.getParameter("travelDate");

        if (seatInput == null || seatInput.isEmpty()) {
            req.setAttribute("error", "Please select seats");
            req.getRequestDispatcher("seat.jsp").forward(req, res);
            return;
        }

        LocalDate travelDate = LocalDate.parse(travelDateStr);
        session.setAttribute("travelDate", travelDate);

        // split seats
        String[] seatArray = seatInput.split(",");

        int count = seatArray.length;

        // validate numbers
        for (String s : seatArray) {
            try {
                Integer.parseInt(s.trim());
            } catch (NumberFormatException e) {
                req.setAttribute("error", "Invalid seat number");
                req.getRequestDispatcher("seat.jsp").forward(req, res);
                return;
            }
        }

        // store in session
        session.setAttribute("seatCount", count);
        session.setAttribute("seatNumbers", seatArray);

        // cost calculation
        String source = (String) session.getAttribute("source");
        String destination = (String) session.getAttribute("destination");

        int costPerSeat = ShortestPathService.calculateCost(source, destination);
        int totalAmount = costPerSeat * count;

        session.setAttribute("totalAmount", totalAmount);

        System.out.println("Seats selected = " + seatInput);
        System.out.println("Seat count = " + count);
        System.out.println("Total amount = " + totalAmount);

        res.sendRedirect("payment.jsp");
    }
}
