package com.vsu.servlets.user;

import com.vsu.Entity.Car;
import com.vsu.Entity.Profile;
import com.vsu.repository.CarRepository;
import com.vsu.repository.ProfileRepository;
import com.vsu.service.ProfileService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.List;
import java.util.stream.Collectors;

@WebServlet("/user/profile")
public class ProfileServlet extends HttpServlet {

    private final ProfileService profileService = new ProfileService(new ProfileRepository(), new CarRepository());

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        Profile profile = (Profile) session.getAttribute("profile");

        // Получаем параметр поиска
        String searchQuery = req.getParameter("search");

        List<Car> allCars = profileService.getAllCars(profile.getId());
        List<Car> carsToShow;

        // Фильтрация записей по поисковому запросу
        if (searchQuery != null && !searchQuery.isEmpty()) {
            String searchLower = searchQuery.toLowerCase();
            carsToShow = allCars.stream()
                    .filter(car ->
                            car.getNumber().toLowerCase().contains(searchLower))
                    .collect(Collectors.toList());
        } else {
            carsToShow = allCars;
        }


        req.setAttribute("profileName", profile.getLogin());
        req.setAttribute("searchQuery", searchQuery);
        req.setAttribute("cars", carsToShow);

        req.getRequestDispatcher("/WEB-INF/user/profile.jsp").forward(req, resp);
    }
}