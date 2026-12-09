package com.planttracker;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/plant")
public class PlantServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect(request.getContextPath() + "/index.jsp");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String plantName = request.getParameter("plantName");
        String wateringText = request.getParameter("wateringDays");
        String sunlight = request.getParameter("sunlight");

        if (plantName == null || !plantName.trim().matches("[A-Za-z][A-Za-z '-]{0,49}")) {
            request.setAttribute("error", "Enter a plant name (1–50 letters, spaces, apostrophes, or hyphens).");
            request.getRequestDispatcher("/index.jsp").forward(request, response);
            return;
        }
        int wateringDays;
        try {
            wateringDays = Integer.parseInt(wateringText);
            if (wateringDays < 1 || wateringDays > 30) {
                throw new NumberFormatException();
            }
        } catch (NumberFormatException ex) {
            request.setAttribute("error", "Enter a watering interval between 1 and 30 days.");
            request.getRequestDispatcher("/index.jsp").forward(request, response);
            return;
        }
        if (!"Direct sunlight".equals(sunlight) && !"Bright indirect light".equals(sunlight)
                && !"Low light".equals(sunlight)) {
            request.setAttribute("error", "Choose a valid sunlight preference.");
            request.getRequestDispatcher("/index.jsp").forward(request, response);
            return;
        }

        request.setAttribute("plantName", plantName.trim());
        request.setAttribute("wateringDays", wateringDays);
        request.setAttribute("sunlight", sunlight);
        request.getRequestDispatcher("/WEB-INF/views/plant-result.jsp").forward(request, response);
    }
}
