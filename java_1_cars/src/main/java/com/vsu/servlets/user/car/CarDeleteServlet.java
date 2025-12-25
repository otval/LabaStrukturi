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

import java.io.IOException;
@WebServlet("/user/car/delete")
public class CarDeleteServlet extends HttpServlet {
    ProfileService profileService = new ProfileService(new ProfileRepository(),new CarRepository());
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        Long carId = Long.parseLong(req.getParameter("id"));
        if (profileService.deleteCar(carId)) {
            resp.sendRedirect(URLUtils.getFullUrlForRedirect(req,"/user/profile"));
        } else {
            resp.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Ошибка удаления записи");
        }
    }
}