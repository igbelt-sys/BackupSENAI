package com.example.rh2.Controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;

import com.example.rh2.Repository.FuncionarioRepository;
import org.springframework.web.bind.annotation.GetMapping;


@Controller
public class indexController {
    // atributo
    @Autowired
    FuncionarioRepository fr;

    @GetMapping("/")
    public String abrirIndex() {
        //será criado futuramente a menssagem de saudação 
        return "index";
    }

}
