import { CommonModule, isPlatformBrowser } from '@angular/common';
import { Component, OnInit, PLATFORM_ID, inject } from '@angular/core';
import { FormsModule, NgForm } from '@angular/forms';
import { firstValueFrom } from 'rxjs';

import { ApiService } from './api.service';
import { Agendamento, Cliente, Consultor } from './models';

type View = 'agenda' | 'clientes';
type ToastKind = 'success' | 'error';

@Component({
  imports: [CommonModule, FormsModule],
  selector: 'app-root',
  styleUrl: './app.css',
  templateUrl: './app.html',
})
export class App implements OnInit {
  private readonly api = inject(ApiService);
  private readonly platformId = inject(PLATFORM_ID);
  private toastTimer?: ReturnType<typeof setTimeout>;

  loggedIn = false;
  loading = false;
  view: View = 'agenda';
  userName = 'Administrador';
  loginData = { email: 'admin@beltramo.com.br', senha: 'admin123' };
  loginError = '';
  pageError = '';
  toast = { visible: false, kind: 'success' as ToastKind, message: '' };

  clientes: Cliente[] = [];
  consultores: Consultor[] = [];
  agendamentos: Agendamento[] = [];
  buscaCliente = '';

  clienteForm: Partial<Cliente> = this.emptyCliente();
  agendamentoForm: Partial<Agendamento> & { area?: string } = this.emptyAgendamento();

  ngOnInit(): void {
    if (isPlatformBrowser(this.platformId)) {
      const session = sessionStorage.getItem('beltramo-session');
      if (session) {
        try {
          const parsed = JSON.parse(session) as { token: string; nome: string };
          this.api.setToken(parsed.token);
          this.userName = parsed.nome;
          this.loggedIn = true;
          void this.loadAll();
        } catch {
          sessionStorage.removeItem('beltramo-session');
        }
      }
    }
  }

  async login(form: NgForm): Promise<void> {
    this.loginError = '';
    if (form.invalid) {
      form.control.markAllAsTouched();
      this.loginError = 'Informe o e-mail e a senha.';
      return;
    }

    this.loading = true;
    try {
      const result = await firstValueFrom(this.api.login(this.loginData));
      this.api.setToken(result.token);
      this.userName = result.usuario.nome;
      this.loggedIn = true;
      if (isPlatformBrowser(this.platformId)) {
        sessionStorage.setItem(
          'beltramo-session',
          JSON.stringify({ token: result.token, nome: result.usuario.nome }),
        );
      }
      void this.loadAll();
    } catch (error) {
      this.loginError = this.api.errorMessage(error);
    } finally {
      this.loading = false;
    }
  }

  logout(): void {
    this.loggedIn = false;
    this.api.setToken('');
    this.loginError = '';
    if (isPlatformBrowser(this.platformId)) {
      sessionStorage.removeItem('beltramo-session');
    }
  }

  async loadAll(): Promise<void> {
    this.loading = true;
    this.pageError = '';
    try {
      const [clientes, consultores, agendamentos] = await Promise.all([
        firstValueFrom(this.api.listarClientes()),
        firstValueFrom(this.api.listarConsultores()),
        firstValueFrom(this.api.listarAgendamentos()),
      ]);
      this.clientes = clientes;
      this.consultores = consultores;
      this.agendamentos = agendamentos;
    } catch (error) {
      this.pageError = this.api.errorMessage(error);
    } finally {
      this.loading = false;
    }
  }

  changeView(view: View): void {
    this.view = view;
    this.pageError = '';
    if (view === 'clientes') this.cancelarCliente();
    if (view === 'agenda') this.cancelarAgendamento();
  }

  get areas(): string[] {
    return [...new Set(this.consultores.map((item) => item.especialidade))];
  }

  get consultoresFiltrados(): Consultor[] {
    const area = this.agendamentoForm.area;
    return area ? this.consultores.filter((item) => item.especialidade === area) : [];
  }

  get clientesFiltrados(): Cliente[] {
    const termo = this.buscaCliente.trim().toLocaleLowerCase('pt-BR');
    if (!termo) return this.clientes;
    return this.clientes.filter(
      (cliente) =>
        cliente.nome.toLocaleLowerCase('pt-BR').includes(termo) ||
        cliente.documento.toLocaleLowerCase('pt-BR').includes(termo),
    );
  }

  get agendamentosOrdenados(): Agendamento[] {
    return [...this.agendamentos].sort((a, b) =>
      `${a.data}-${a.hora}`.localeCompare(`${b.data}-${b.hora}`),
    );
  }

  async salvarCliente(form: NgForm): Promise<void> {
    if (form.invalid) {
      form.control.markAllAsTouched();
      return;
    }
    this.loading = true;
    try {
      const payload = {
        nome: this.clienteForm.nome!.trim(),
        documento: this.clienteForm.documento!.trim(),
        email: this.clienteForm.email?.trim() || '',
        telefone: this.clienteForm.telefone?.trim() || '',
      };
      if (this.clienteForm.id) {
        await firstValueFrom(this.api.atualizarCliente(this.clienteForm.id, payload));
        this.notify('success', 'Cliente atualizado com sucesso.');
      } else {
        await firstValueFrom(this.api.criarCliente(payload));
        this.notify('success', 'Cliente cadastrado com sucesso.');
      }
      this.cancelarCliente();
      this.clientes = await firstValueFrom(this.api.listarClientes());
    } catch (error) {
      this.notify('error', this.api.errorMessage(error));
    } finally {
      this.loading = false;
    }
  }

  editarCliente(cliente: Cliente): void {
    this.clienteForm = { ...cliente };
  }

  cancelarCliente(): void {
    this.clienteForm = this.emptyCliente();
  }

  async excluirCliente(cliente: Cliente): Promise<void> {
    if (isPlatformBrowser(this.platformId) && !confirm(`Excluir o cliente ${cliente.nome}?`)) {
      return;
    }
    try {
      await firstValueFrom(this.api.excluirCliente(cliente.id));
      this.clientes = this.clientes.filter((item) => item.id !== cliente.id);
      this.notify('success', 'Cliente excluído.');
    } catch (error) {
      this.notify('error', this.api.errorMessage(error));
    }
  }

  areaChanged(): void {
    this.agendamentoForm.consultorId = undefined;
  }

  async salvarAgendamento(form: NgForm): Promise<void> {
    if (form.invalid) {
      form.control.markAllAsTouched();
      this.notify('error', 'Preencha todos os campos obrigatórios.');
      return;
    }
    this.loading = true;
    try {
      const payload = {
        clienteId: Number(this.agendamentoForm.clienteId),
        consultorId: Number(this.agendamentoForm.consultorId),
        data: this.agendamentoForm.data!,
        hora: this.agendamentoForm.hora!,
        observacoes: this.agendamentoForm.observacoes?.trim() || '',
      };
      if (this.agendamentoForm.id) {
        await firstValueFrom(this.api.atualizarAgendamento(this.agendamentoForm.id, payload));
        this.notify('success', 'Agendamento atualizado com sucesso.');
      } else {
        await firstValueFrom(this.api.criarAgendamento(payload));
        this.notify('success', 'Reunião incluída na agenda.');
      }
      this.cancelarAgendamento();
      this.agendamentos = await firstValueFrom(this.api.listarAgendamentos());
    } catch (error) {
      this.notify('error', this.api.errorMessage(error));
    } finally {
      this.loading = false;
    }
  }

  editarAgendamento(item: Agendamento): void {
    this.agendamentoForm = {
      ...item,
      area: item.especialidade,
      hora: item.hora.slice(0, 5),
    };
  }

  cancelarAgendamento(): void {
    this.agendamentoForm = this.emptyAgendamento();
  }

  async excluirAgendamento(item: Agendamento): Promise<void> {
    if (
      isPlatformBrowser(this.platformId) &&
      !confirm(`Excluir o agendamento de ${item.clienteNome}?`)
    ) {
      return;
    }
    try {
      await firstValueFrom(this.api.excluirAgendamento(item.id));
      this.agendamentos = this.agendamentos.filter((agendamento) => agendamento.id !== item.id);
      this.notify('success', 'Agendamento excluído.');
    } catch (error) {
      this.notify('error', this.api.errorMessage(error));
    }
  }

  formatDate(date: string): string {
    const [year, month, day] = date.slice(0, 10).split('-');
    return `${day}/${month}/${year}`;
  }

  initials(name: string): string {
    return name
      .split(' ')
      .slice(0, 2)
      .map((part) => part[0])
      .join('')
      .toUpperCase();
  }

  private emptyCliente(): Partial<Cliente> {
    return { nome: '', documento: '', email: '', telefone: '' };
  }

  private emptyAgendamento(): Partial<Agendamento> & { area?: string } {
    return {
      clienteId: undefined,
      consultorId: undefined,
      area: '',
      data: '',
      hora: '',
      observacoes: '',
    };
  }

  private notify(kind: ToastKind, message: string): void {
    if (this.toastTimer) clearTimeout(this.toastTimer);
    this.toast = { visible: true, kind, message };
    this.toastTimer = setTimeout(() => {
      this.toast = { ...this.toast, visible: false };
    }, 4500);
  }
}
