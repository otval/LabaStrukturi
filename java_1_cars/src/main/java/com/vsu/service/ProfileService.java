package com.vsu.service;

import com.vsu.Entity.Car;
import com.vsu.Entity.Profile;
import com.vsu.exception.DBException;
import com.vsu.repository.CarRepository;
import com.vsu.repository.ProfileRepository;
import com.vsu.utils.PasswordHasher;

import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;

public class ProfileService {
    private final ProfileRepository profileRepository;
    private final CarRepository carRepository;

    private static final Logger LOGGER = Logger.getLogger(ProfileService.class.getName());

    public ProfileService(ProfileRepository profileRepository, CarRepository carRepository) {
        this.profileRepository = profileRepository;
        this.carRepository = carRepository;
    }

    public boolean doLogin(String login, String password) {
        Profile profile = profileRepository.findByLogin(login);
        if (profile == null) return false;

        return PasswordHasher.verifyPassword(
                password,
                profile.getSalt(),
                profile.getPassword()
        );
    }

    public boolean isValidPassword(String password) {
        return password != null && password.length() > 6;
    }

    public boolean registerUser(String login, String password) {
        if (!isValidLogin(login)) {
            return false;
        }

        if (!isValidPassword(password)) {
            return false;
        }

        String salt = PasswordHasher.generateSalt();
        String hashedPassword = PasswordHasher.hashPassword(password, salt);

        Profile profile = new Profile();
        profile.setLogin(login);
        profile.setPassword(hashedPassword);
        profile.setSalt(salt);

        try {
            return profileRepository.save(profile);
        } catch (DBException e) {
            LOGGER.log(Level.INFO, "Ошибка при регистрации пользователя: " + e.getMessage());
            return false;
        }
    }

    public boolean isValidLogin(String login) {
        if (login == null || login.length() <= 4) {
            return false;
        }

        try {
            return profileRepository.findByLogin(login) == null;
        } catch (DBException e) {
            LOGGER.log(Level.INFO, "Ошибка при проверке логина: " + e.getMessage());
            return false;
        }
    }

    public Profile getProfileByLogin(String login) {
        return profileRepository.findByLogin(login);
    }
    public boolean addCar(Long profileId, String number, int year, String vehiclePassport,String vehicleRegistration) {
        try {
            Profile profile = profileRepository.findById(profileId);
            if (profile == null) return false;


            Car car = new Car();
            car.setProfileId(profileId);
            car.setNumber(number);
            car.setYear(year);
            car.setVehiclePassport(vehiclePassport);
            car.setVehicleRegistration(vehicleRegistration);

            return carRepository.save(car);
        } catch (Exception e) {
            LOGGER.log(Level.INFO, e.getMessage());
            return false;
        }
    }

    public List<Car> getAllCars(Long profileId) {
        return carRepository.getCarsByProfileId(profileId);
    }


    public boolean updateRecord(Long carId, String number, int year, String vehiclePassport,String vehicleRegistration) throws Exception {
        Car car = carRepository.findById(carId);
        if (car == null) return false;

        car.setNumber(number);
        car.setYear(year);
        car.setVehiclePassport(vehiclePassport);
        car.setVehicleRegistration(vehicleRegistration);

        return carRepository.update(car);
    }

    public boolean deleteCar(Long carId) {
        return carRepository.delete(carId);
    }

    public Car getCarById(Long carId) {
        return carRepository.findById(carId);
    }
}