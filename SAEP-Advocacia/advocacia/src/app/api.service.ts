import { HttpClient, HttpErrorResponse, HttpHeaders } from '@angular/common/http';
import { Injectable, inject } from '@angular/core';
import { TimeoutError } from 'rxjs';

import { Agendamento, Cliente, Consultor, LoginResponse } from './models';

type ClientePayload = Omit<Cliente, 'id'>;
type AgendamentoPayload = Pick<
  Agendamento,
  'clienteId' | 'consultorId' | 'data' | 'hora' | 'observacoes'
>;

@Injectable({ providedIn: 'root' })
export class ApiService {
  private readonly http = inject(HttpClient);
  private token = '';

  setToken(token: string): void {
    this.token = token;
  }

  login(payload: { email: string; senha: string }) {
    return this.http.post<LoginResponse>('/api/auth/login', payload);
  }

  listarClientes() {
    return this.http.get<Cliente[]>('/api/clientes', this.options());
  }

  criarCliente(payload: ClientePayload) {
    return this.http.post<Cliente>('/api/clientes', payload, this.options());
  }

  atualizarCliente(id: number, payload: ClientePayload) {
    return this.http.put<Cliente>(`/api/clientes/${id}`, payload, this.options());
  }

  excluirCliente(id: number) {
    return this.http.delete<void>(`/api/clientes/${id}`, this.options());
  }

  listarConsultores() {
    return this.http.get<Consultor[]>('/api/consultores', this.options());
  }

  listarAgendamentos() {
    return this.http.get<Agendamento[]>('/api/agendamentos', this.options());
  }

  criarAgendamento(payload: AgendamentoPayload) {
    return this.http.post<Agendamento>('/api/agendamentos', payload, this.options());
  }

  atualizarAgendamento(id: number, payload: AgendamentoPayload) {
    return this.http.put<Agendamento>(`/api/agendamentos/${id}`, payload, this.options());
  }

  excluirAgendamento(id: number) {
    return this.http.delete<void>(`/api/agendamentos/${id}`, this.options());
  }

  errorMessage(error: unknown): string {
    if (error instanceof TimeoutError) {
      return 'A API demorou para responder. Confirme que o sistema está aberto em http://localhost:4000.';
    }
    if (error instanceof HttpErrorResponse) {
      return (
        error.error?.message ||
        (error.status === 0
          ? 'Não foi possível conectar à API.'
          : 'Não foi possível concluir a operação.')
      );
    }
    return 'Ocorreu um erro inesperado.';
  }

  private options(): { headers: HttpHeaders } {
    return {
      headers: new HttpHeaders({ Authorization: `Bearer ${this.token}` }),
    };
  }
}
