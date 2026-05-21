package com.example.test_tymeleaf;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.ModelAndView;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;



@Controller
public class indexController {
    // metodo de requisição do tipo GET
    @RequestMapping(value = "/", method = RequestMethod.GET)
    public ModelAndView abrirIndex() {
        ModelAndView mv = new ModelAndView("Index");
        String mensagem = "Olá,Visitante!";
        mv.addObject("msg", mensagem);
        return mv;
    }

    // criacao de rotas de navegacao
    @GetMapping("/sobre")
    public String abrirSobre() {
        return "Sobre";
    }

    @GetMapping("/contato")
    public String abrirContato() {
        return "contato";
    }

    @GetMapping("/produtos")
    public String abrirProdutos() {
        return "produtos";
    }
    
    // Enviar o formulario com o nome de usuario do usuario
    @PostMapping("/home")
    public ModelAndView postHome(@RequestParam ("nome")String nome) {
        ModelAndView mv  =  new ModelAndView("index");
            String mensagem = "Olá "+nome +"!!";
            mv.addObject("msg", mensagem);
            mv.addObject("nome","");
        return mv;
    }
    
}
