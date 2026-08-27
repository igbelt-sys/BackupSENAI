export interface Cliente {
  id: number;
  nome: string;
  documento: string;
  email: string;
  telefone: string;
}

export interface Consultor {
  id: number;
  nome: string;
  especialidade: string;
}

export interface Agendamento {
  id: number;
  clienteId: number;
  clienteNome: string;
  consultorId: number;
  consultorNome: string;
  especialidade: string;
  data: string;
  hora: string;
  observacoes: string;
}

export interface LoginResponse {
  token: string;
  usuario: { id: number; nome: string; email: string };
}
