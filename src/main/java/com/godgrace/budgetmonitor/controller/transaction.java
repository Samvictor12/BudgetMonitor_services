package com.godgrace.budgetmonitor.controller;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
public class transaction {
    
    @GetMapping("/ping")
    public String getdata(){
        return "Hi! welcome to the world of coding!!!";
    }
}
