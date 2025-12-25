package com.vsu.servlets.user.car;

import com.vsu.repository.CarRepository;
import com.vsu.repository.ProfileRepository;
import com.vsu.service.ProfileService;
import com.vsu.utils.URLUtils;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet("/user/car/add")
public class CarAddServlet extends HttpServlet {

    ProfileService profileService = new ProfileService(new ProfileRepository(),new CarRepository());

    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.getRequestDispatcher("/WEB-INF/user/car.jsp").forward(req, resp);
    }

    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        Long profileId = (Long) session.getAttribute("userId");

        String number = req.getParameter("number");
        int year = Integer.parseInt(req.getParameter("year"));
        String vehiclePassport = req.getParameter("vehiclePassport");
        String vehicleRegistration = req.getParameter("vehicleRegistration");

        // Проверка на пустые значения
        if (number == null || number.trim().isEmpty() ||
                vehiclePassport == null || vehiclePassport.trim().isEmpty() ||
                vehicleRegistration == null || vehicleRegistration.trim().isEmpty()) {
            req.setAttribute("error", "Пожалуйста, заполните все поля.");
            req.getRequestDispatcher("/WEB-INF/user/car.jsp").forward(req, resp);
            return;
        }

        if (profileService.addCar(profileId, number, year, vehiclePassport, vehicleRegistration)) {
            resp.sendRedirect(URLUtils.getFullUrlForRedirect(req, "/user/profile"));
        } else {
            req.setAttribute("error", "Ошибка добавления записи");
            req.getRequestDispatcher("/WEB-INF/user/car.jsp").forward(req, resp);
        }
    }
}