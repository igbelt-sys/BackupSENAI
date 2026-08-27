# Casos de teste de software

| ID   | Cenário                        | Procedimento                                            | Resultado esperado                                                        |
| ---- | ------------------------------ | ------------------------------------------------------- | ------------------------------------------------------------------------- |
| CT01 | Login válido                   | Informar `admin@beltramo.com.br` e `admin123`           | A interface principal é exibida com o nome do usuário.                    |
| CT02 | Login inválido                 | Informar senha incorreta                                | A tela permanece no login e informa que e-mail ou senha estão incorretos. |
| CT03 | Cadastrar cliente              | Preencher nome e documento válidos e salvar             | O cliente é persistido e aparece na tabela.                               |
| CT04 | Campos obrigatórios            | Tentar cadastrar um cliente sem nome ou documento       | Os campos inválidos são destacados e nada é enviado.                      |
| CT05 | Buscar cliente                 | Digitar parte do nome ou documento na busca             | Somente registros compatíveis permanecem visíveis.                        |
| CT06 | Editar cliente                 | Selecionar Editar, alterar um dado e salvar             | A API persiste a alteração e a tabela é atualizada.                       |
| CT07 | Excluir cliente livre          | Excluir um cliente sem agendamentos                     | O cliente é removido após confirmação.                                    |
| CT08 | Excluir cliente vinculado      | Excluir cliente que possui agendamento                  | A API bloqueia a exclusão e explica o vínculo.                            |
| CT09 | Criar agendamento              | Escolher cliente, área, consultor, data e hora livres   | O registro é persistido e aparece no histórico.                           |
| CT10 | Bloquear conflito              | Repetir consultor, data e hora de um registro existente | A API retorna HTTP 409 e o Angular exibe o alerta de conflito.            |
| CT11 | Mesmo horário, outro consultor | Usar a mesma data e hora com outro consultor            | O agendamento é aceito.                                                   |
| CT12 | Editar agendamento             | Alterar o horário para um intervalo livre               | A alteração é persistida.                                                 |
| CT13 | Excluir agendamento            | Excluir um registro após confirmação                    | O registro deixa de aparecer no histórico.                                |
| CT14 | Responsividade                 | Abrir em largura menor que 600 px                       | Navegação, formulários e tabelas continuam acessíveis.                    |
