package com.devabisheik;
import java.io.IOException;

import BUS_RESERVATION_SYSTEM.*;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
@WebServlet("/passenger")
public class PassengerServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
    	System.out.print("hello world");
        String name = req.getParameter("name");
        int age = Integer.parseInt(req.getParameter("age"));
        String gender = req.getParameter("gender");
        String email = req.getParameter("email");

        try {
            Bus_reservation_system.validatePassengerDetails(age, gender, email);

            Passenger p = new Passenger(name, age, gender, email);
            String pid = PassengerDBMS.insertPassengerDetails(
                    p.getPassengerID(), name, age, gender, email
            );

            HttpSession session = req.getSession();
            session.setAttribute("passenger", p);
            session.setAttribute("passengerId", pid);
            
            res.sendRedirect("route.jsp");

        } catch (Exception e) {
            req.setAttribute("error", e.getMessage());
            req.getRequestDispatcher("passenger.jsp").forward(req, res);
        }
    }
}
