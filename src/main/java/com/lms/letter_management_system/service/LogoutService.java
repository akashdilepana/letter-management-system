package com.lms.letter_management_system.service;

import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Service;

@Service
public class LogoutService {

    public void logout(HttpSession session, HttpServletResponse resp) {
        try {
            if (session != null) {
                session.invalidate();
            }
            resp.sendRedirect(resp.encodeRedirectURL("login"));
        } catch (Exception e) {
        }

    }
}
