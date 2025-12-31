package com.devabisheik;
import BUS_RESERVATION_SYSTEM.*;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Map;

import BUS_RESERVATION_SYSTEM.Bus;
import BUS_RESERVATION_SYSTEM.BusDBMS;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/route")
public class RouteServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
    	System.out.println("hello from route servlet");
        String source = req.getParameter("source");
        String dest = req.getParameter("destination");

        try {
            Bus bus = BusDBMS.searchBuses(source, dest);
            if (bus == null) throw new RuntimeException("No bus available");

            HttpSession session = req.getSession();
            session.setAttribute("bus", bus);
            session.setAttribute("source", source);
            session.setAttribute("destination", dest);
            Map<String,String> result = ShortestPathService.displayRoute(source, dest);
            if(result == null)
            {
            	System.out.println("result is null");
            	req.setAttribute("error","No routes are found");
            }
            else
            {
                session.setAttribute("routes", result.get("route"));
                session.setAttribute("distance", result.get("distance"));
            }
            ArrayList<Integer> bookedSeats =  PassengerDBMS.bookedSeats(bus.getBusName());
            session.setAttribute("totalSeats", bus.getTotalSeats());
            session.setAttribute("bookedSeats", bookedSeats); // from DB using bus name
            session.setAttribute("showInfo", true);
            res.sendRedirect("route.jsp");
            
        } catch (Exception e) {
        	System.out.println(e.getMessage());

            req.setAttribute("error", e.getMessage());
            req.getRequestDispatcher("route.jsp").forward(req, res);
        }
    }
}
