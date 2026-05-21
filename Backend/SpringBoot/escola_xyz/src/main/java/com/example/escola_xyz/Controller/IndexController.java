package com.example.escola_xyz.Controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

// anotação de Classe Controller ( interagir view e model)
@Controller
public class IndexController {
    
    // mostra a página inicial 
    @GetMapping({"/","/home"})
    public String inicio() {
        return "index"; // renderiza index.html
    }
}
