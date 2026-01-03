package com.devabisheik;



import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.*;
import java.net.*;

@WebServlet("/location")
public class LocationServlet extends HttpServlet {

    private static final String API_KEY = "cf7ace65246942febea982ea2e75842f";

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        String lat = req.getParameter("lat");
        String lon = req.getParameter("lon");

        String apiUrl =
            "https://api.opencagedata.com/geocode/v1/json?q="
            + lat + "+" + lon + "&key=" + API_KEY;

        URL url = new URL(apiUrl);
        HttpURLConnection con = (HttpURLConnection) url.openConnection();
        con.setRequestMethod("GET");

        BufferedReader br = new BufferedReader(
                new InputStreamReader(con.getInputStream()));

        String line;
        StringBuilder json = new StringBuilder();
        while ((line = br.readLine()) != null) {
            json.append(line);
        }
        br.close();

        // VERY SIMPLE PARSING (Beginner Friendly)
        String address = extract(json.toString(), "\"formatted\":\"");
       
//        address.split(address, ',');

        req.setAttribute("latitude", lat);
        req.setAttribute("longitude", lon);
        req.setAttribute("address", address);

        req.getRequestDispatcher("locationResult.jsp")
           .forward(req, res);
    }

    private String extract(String json, String key) {
        if (!json.contains(key)) return "Unknown";
        return json.split(key)[1].split("\"")[0];
    }
}
