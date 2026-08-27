import { TestBed } from '@angular/core/testing';
import { provideHttpClient } from '@angular/common/http';
import { App } from './app';

describe('App', () => {
  beforeEach(async () => {
    await TestBed.configureTestingModule({
      imports: [App],
      providers: [provideHttpClient()],
    }).compileComponents();
  });

  it('should create the app', () => {
    const fixture = TestBed.createComponent(App);
    const app = fixture.componentInstance;
    expect(app).toBeTruthy();
  });

  it('should render the login screen', async () => {
    const fixture = TestBed.createComponent(App);
    await fixture.whenStable();
    const compiled = fixture.nativeElement as HTMLElement;
    expect(compiled.querySelector('h2')?.textContent).toContain('Entrar no sistema');
    expect(compiled.querySelector('input[type="email"]')).toBeTruthy();
    expect(compiled.querySelector('input[type="password"]')).toBeTruthy();
  });

  it('should filter clients by name or document', () => {
    const fixture = TestBed.createComponent(App);
    const app = fixture.componentInstance;
    app.clientes = [
      {
        id: 1,
        nome: 'Maria Souza',
        documento: '123.456.789-00',
        email: '',
        telefone: '',
      },
      {
        id: 2,
        nome: 'João Lima',
        documento: '987.654.321-00',
        email: '',
        telefone: '',
      },
    ];

    app.buscaCliente = 'maria';
    expect(app.clientesFiltrados.map((item) => item.id)).toEqual([1]);
    app.buscaCliente = '987.654';
    expect(app.clientesFiltrados.map((item) => item.id)).toEqual([2]);
  });
});
