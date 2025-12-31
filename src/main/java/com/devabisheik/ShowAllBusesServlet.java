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
import java.util.List;

@WebServlet("/ShowAllBuses")
public class ShowAllBusesServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            List<Bus> buses = BusDBMS.getAllBuses();
            request.setAttribute("buses", buses);

            request.getRequestDispatcher("ShowAllBuses.jsp")
                   .forward(request, response);

        } catch (SQLException e) {
            throw new ServletException("Unable to fetch buses", e);
        }
    }
}
