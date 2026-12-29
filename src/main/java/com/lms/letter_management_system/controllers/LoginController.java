package com.lms.letter_management_system.controllers;

import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import com.lms.letter_management_system.model.User;
import com.lms.letter_management_system.service.LoginService;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;

@RestController
public class LoginController {

    private final LoginService loginService;

    public LoginController(LoginService loginService) {
        this.loginService = loginService;
    }

    @PostMapping("/login")
    public String checkLogin(@RequestParam String username, @RequestParam String password,
            HttpServletRequest request) {
        User user = loginService.checkLogin(username, password);
        if (user == null) {
            return "error";
        }

        HttpSession previous = request.getSession(false);
        if (previous != null) {
            previous.invalidate();
        }
        HttpSession session = request.getSession(true);
        session.setAttribute("uid", user.getId());
        session.setAttribute("username", user.getUsername());
        session.setAttribute("name", user.getFull_name());
        session.setAttribute("user_type", user.getUserType());
        session.setAttribute("passwordHash", user.getPasswordHash());
        return "ok";
    }
}
