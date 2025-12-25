package com.vsu.servlets.user.car;


import com.vsu.Entity.Car;
import com.vsu.repository.CarRepository;
import com.vsu.repository.ProfileRepository;
import com.vsu.service.ProfileService;
import com.vsu.utils.URLUtils;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/user/car/edit")
public class CarEditServlet extends HttpServlet {
    private final ProfileService profileService = new ProfileService(new ProfileRepository(),new CarRepository());

    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        Long carId = Long.parseLong(req.getParameter("id"));
        Car car = profileService.getCarById(carId);

        if (car != null) {
            req.setAttribute("car", car);
            req.getRequestDispatcher("/WEB-INF/user/car.jsp").forward(req, resp);
        } else {
            resp.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        long carId =Long.parseLong(req.getParameter("id"));
        String number = req.getParameter("number");
        int year = Integer.parseInt(req.getParameter("year"));
        String vehiclePassport = req.getParameter("vehiclePassport");
        String vehicleRegistration = req.getParameter("vehicleRegistration");
        try {
            if (profileService.updateRecord(carId,number,year,vehiclePassport,vehicleRegistration)) {
                resp.sendRedirect(URLUtils.getFullUrlForRedirect(req, "/user/profile"));
            } else {
                req.setAttribute("error", "Ошибка изменения записи");
                req.getRequestDispatcher("/WEB-INF/user/car.jsp").forward(req, resp);
            }
        } catch (Exception e) {
            throw new RuntimeException(e);
        }
    }
}
