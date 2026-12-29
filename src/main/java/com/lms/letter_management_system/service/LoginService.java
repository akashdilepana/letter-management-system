package com.lms.letter_management_system.service;

import java.nio.charset.StandardCharsets;
import java.util.UUID;

import org.springframework.http.HttpStatus;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.web.server.ResponseStatusException;

import com.lms.letter_management_system.model.User;
import com.lms.letter_management_system.repository.UserRepo;
import com.lms.letter_management_system.repository.UserTypeRepo;

@Service
public class LoginService {

    private final UserRepo users;
    private final UserTypeRepo userTypes;
    private final PasswordEncoder passwordEncoder;
    private final String unavailableAccountHash;

    public LoginService(UserRepo users, UserTypeRepo userTypes, PasswordEncoder passwordEncoder) {
        this.users = users;
        this.userTypes = userTypes;
        this.passwordEncoder = passwordEncoder;
        this.unavailableAccountHash = passwordEncoder.encode(UUID.randomUUID().toString());
    }

    public User checkLogin(String username, String password) {
        if (username.length() > 100 || !isValidPassword(password)) {
            return null;
        }

        User user = users.findByUsername(username).orElse(null);
        String hash = user == null ? null : user.getPasswordHash();
        if (!passwordEncoder.matches(password, hash == null ? unavailableAccountHash : hash)
                || hash == null || !"active".equals(user.getStatus()) || user.getUserType() == null) {
            return null;
        }

        return userTypes.findById(user.getUserType().getId())
                .filter(type -> "active".equals(type.getStatus()))
                .map(type -> user)
                .orElse(null);
    }

    public String hashPassword(String password) {
        if (!isValidPassword(password)) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST,
                    "Use at least 12 characters and at most 72 UTF-8 bytes for the password.");
        }
        return passwordEncoder.encode(password);
    }

    private boolean isValidPassword(String password) {
        return password != null && !password.isBlank() && password.length() >= 12
                && password.getBytes(StandardCharsets.UTF_8).length <= 72;
    }
}
