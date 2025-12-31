package com.devabisheik;

import BUS_RESERVATION_SYSTEM.Bus;
import BUS_RESERVATION_SYSTEM.BusDBMS;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.SQLException;

@WebServlet("/searchBus")
public class SearchBusServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String source = request.getParameter("source");
        String destination = request.getParameter("destination");

        try {
            Bus bus = BusDBMS.searchBuses(source, destination);

            if (bus != null) {
                request.setAttribute("bus", bus);
            } else {
                request.setAttribute("error", "No bus found for this route");
            }
            request.getRequestDispatcher("searchBus.jsp")
            .forward(request, response);

        } catch (SQLException e) {
            throw new ServletException("Database error", e);
        }
    }
}
