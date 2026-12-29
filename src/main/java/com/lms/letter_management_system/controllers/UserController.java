/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.lms.letter_management_system.controllers;

import com.lms.letter_management_system.model.User;
import com.lms.letter_management_system.service.AdminService;
import com.lms.letter_management_system.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

/**
 *
 * @author rusir
 */
@RestController
@RequestMapping("/allusers")
public class UserController {

    @Autowired
    UserService serv;

    @Autowired
    AdminService adminService;

    @GetMapping
    public Iterable<User> getAllUsers() {
        return serv.getAllUsers();
    }

//    @GetMapping
//    public List<Map<String, Object>> getAllUsers() {
//       return serv.getAllUsers();
//    }
    @GetMapping("/{id}")
    public Object getAllUsers(@PathVariable Integer id) throws Exception {
        return serv.getUserById(id);
    }

    @PostMapping("/save")
    public User saveUser(@RequestParam String username, @RequestParam String name, @RequestParam Integer utype,
            @RequestParam String email, @RequestParam String password) throws Exception {
        return adminService.saveUser(name, username, utype, email, password);
    }

}
