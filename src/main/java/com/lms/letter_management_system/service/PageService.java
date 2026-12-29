/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.lms.letter_management_system.service;

import com.lms.letter_management_system.repository.PageRepo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

/**
 *
 * @author rusir
 */
@Service
public class PageService {

    @Autowired
    PageRepo repo;

    public String getPagesForUser(Integer userId) {
        return repo.getAllPages(userId);
    }
}
