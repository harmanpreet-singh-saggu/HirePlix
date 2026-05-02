
package com.example.placementcell.demo.controllers;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class my_controllers {
    
    @GetMapping("/")
    String indexpage()
    {
        return "index.jsp";
    }
}
