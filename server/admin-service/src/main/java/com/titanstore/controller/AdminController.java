package com.titanstore.controller;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

@RestController
@RequestMapping("api/v1/admin/files")
public class AdminController {
    @GetMapping("/status")
    public String status() {
        return "Admin Service is running.";
    }
}