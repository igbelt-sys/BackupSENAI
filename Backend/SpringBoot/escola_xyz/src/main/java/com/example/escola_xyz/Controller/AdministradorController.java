  package com.example.escola_xyz.Controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;

import com.example.escola_xyz.Model.Administrador;
import com.example.escola_xyz.Repository.AdministradorRepository;
import com.example.escola_xyz.Repository.VerificaCadastroAdmRepository;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.ModelAndView;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import org.springframework.web.bind.annotation.PostMapping;

@Controller
public class AdministradorController {

    @Autowired
    AdministradorRepository ar;

    @Autowired
    VerificaCadastroAdmRepository vcar;

    boolean acessoAdm = false;

    @GetMapping("/cadastrar-adm")
    public String acessoCadastroAdmPage() {
        return "cadastro/cadastrar-adm";
    }

    @PostMapping("/cadastrar-adm")
    public ModelAndView cadastrarAdmBD(Administrador adm, RedirectAttributes attributes) {
        boolean verificarCpf = vcar.existsById(adm.getCpf());
        ModelAndView mv = new ModelAndView("redirect:/login-adm");
        if (verificarCpf) {
            ar.save(adm);
            String mensagem = "Cadastro Realizado com Sucesso";
            System.out.println(mensagem);
            attributes.addFlashAttribute("msg", mensagem);
            attributes.addFlashAttribute("classe", "verde");
        } else {
            String mensagem = "Cadastro não Permitido";
            System.out.println(mensagem);
            attributes.addFlashAttribute("msg", mensagem);
            attributes.addFlashAttribute("classe", "vermelho");
        }
        return mv;
    }

    @GetMapping("/login-adm")
    public String acessoLoginPageAdm() {
        return "login/login-adm";
    }

    @PostMapping("/acesso-adm")
    public ModelAndView acessoAdm(@RequestParam String cpf, @RequestParam String senha, RedirectAttributes attributes) {
        boolean verificaCpf = ar.existsById(cpf);
        boolean verificaSenha = false;
        if (verificaCpf) {
            verificaSenha = ar.findByCpf(cpf).getSenha().equals(senha);
        }
        ModelAndView mv = new ModelAndView();
        if (verificaCpf && verificaSenha) {
            acessoAdm = true;
            mv.setViewName("redirect:/interna-adm");
        } else {
            String mensagem = "CPF ou Senha Incorreto";
            System.out.println(mensagem);
            attributes.addFlashAttribute("msg", mensagem);
            attributes.addFlashAttribute("classe", "vermelho");
            mv.setViewName("redirect:/login-adm");
        }
        return mv;
    }

    // acessar a pagina interna
    @GetMapping("/interna-adm")
    public ModelAndView acessoInternaPageAdm (RedirectAttributes attributes) {
        String vaiPara  = ""; 
        if (acessoAdm) { 
            vaiPara = "/interna/interna-adm"; 
        }else{
            String mensagem = "Acesso nao Permitido";
            System.out.println(mensagem);
            attributes.addFlashAttribute("msg",mensagem);
            attributes.addFlashAttribute("classe", "vermelha");
            vaiPara = "redirect:/login-adm";
        }
        ModelAndView mv = new ModelAndView(vaiPara); // model and view , vai direcionar a navegacao
        return mv;
    }
    // rota para voltar / logout
    @GetMapping("/voltar")
    public String voltar() {
        acessoAdm = false;
        return "redirect:/login-adm";
    }}
