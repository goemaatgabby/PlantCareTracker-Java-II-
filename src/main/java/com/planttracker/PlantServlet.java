package com.planttracker;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/plant")
public class PlantServlet extends HttpServlet {

    // Show the entire list of plants saved in the current HTTP session.
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        List<Plant> plants = getPlants(session);
        request.setAttribute("plants", plants);
        request.getRequestDispatcher("/WEB-INF/views/plant-result.jsp")
                .forward(request, response);
    }

    @SuppressWarnings("unchecked")
    private List<Plant> getPlants(HttpSession session) {
        if (session == null) return new ArrayList<>();
        Object stored = session.getAttribute("plants");
        if (stored instanceof List<?>) {
            return (List<Plant>) stored;
        }
        return new ArrayList<>();
    }

    // POST saves another plant, or clears the plant list and ends the session.
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        if ("clear".equals(request.getParameter("action"))) {
            HttpSession session = request.getSession(false);
            if (session != null) session.invalidate();
            response.sendRedirect(request.getContextPath() + "/plant");
            return;
        }

        String plantName = request.getParameter("plantName");
        String wateringText = request.getParameter("wateringDays");
        String sunlight = request.getParameter("sunlight");

        if (plantName == null || !plantName.trim().matches("[A-Za-z][A-Za-z '-]{0,49}")) {
            request.setAttribute("error", "Enter a valid plant name (1–50 characters).");
            request.getRequestDispatcher("/index.jsp").forward(request, response);
            return;
        }

        int wateringDays;
        try {
            wateringDays = Integer.parseInt(wateringText);
            if (wateringDays < 1 || wateringDays > 30) throw new NumberFormatException();
        } catch (NumberFormatException ex) {
            request.setAttribute("error", "Enter a watering interval from 1 to 30 days.");
            request.getRequestDispatcher("/index.jsp").forward(request, response);
            return;
        }

        if (!"Direct sunlight".equals(sunlight) && !"Bright indirect light".equals(sunlight)
                && !"Low light".equals(sunlight)) {
            request.setAttribute("error", "Choose a valid sunlight preference.");
            request.getRequestDispatcher("/index.jsp").forward(request, response);
            return;
        }

        HttpSession session = request.getSession();
        // Save a new list instead of replacing the previous plant.
        List<Plant> plants = new ArrayList<>(getPlants(session));
        plants.add(new Plant(plantName.trim(), wateringDays, sunlight));
        session.setAttribute("plants", plants);

        response.sendRedirect(request.getContextPath() + "/plant");
    }
}
