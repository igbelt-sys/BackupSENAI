import json
import os

ARQUIVO_DADOS = "contatos.json"


def menu():
    print("\n=== Menu Principal ===")
    print("1. Adicionar pessoa")
    print("2. Listar pessoas")
    print("3. Atualizar pessoa")
    print("4. Excluir pessoa")
    print("0. Sair")


def escolher_grupo():
    print("\nTipo de contato")
    print("1. Aluno")
    print("2. Professor")

    opcao = input("Escolha uma opcao: ").strip()
    if opcao == "1":
        return "alunos"
    if opcao == "2":
        return "professores"

    print("Opcao invalida!")
    return None


def estrutura_padrao():
    return {"alunos": [], "professores": []}


def carregar_dados():
    if not os.path.exists(ARQUIVO_DADOS):
        return estrutura_padrao()

    with open(ARQUIVO_DADOS, "r", encoding="utf-8") as arquivo:
        dados = json.load(arquivo)

    if not isinstance(dados, dict):
        return estrutura_padrao()

    if "alunos" not in dados or not isinstance(dados["alunos"], list):
        dados["alunos"] = []
    if "professores" not in dados or not isinstance(dados["professores"], list):
        dados["professores"] = []

    return dados


def salvar_dados(dados):
    with open(ARQUIVO_DADOS, "w", encoding="utf-8") as arquivo:
        json.dump(dados, arquivo, indent=2, ensure_ascii=False)


def adicionar():
    grupo = escolher_grupo()
    if not grupo:
        return

    nome = input("Nome: ").strip()
    telefone = input("Telefone: ").strip()

    dados = carregar_dados()
    dados[grupo].append({"nome": nome, "telefone": telefone})
    salvar_dados(dados)
    print("Contato adicionado com sucesso!")


def listar():
    grupo = escolher_grupo()
    if not grupo:
        return

    dados = carregar_dados()
    if not dados[grupo]:
        print("Nenhum contato encontrado.")
        return

    print(f"\n--- Lista de {grupo} ---")
    for i, pessoa in enumerate(dados[grupo], start=1):
        print(f"{i}. Nome: {pessoa['nome']} | Telefone: {pessoa['telefone']}")


def atualizar():
    grupo = escolher_grupo()
    if not grupo:
        return

    dados = carregar_dados()
    if not dados[grupo]:
        print("Nenhum contato encontrado.")
        return

    print(f"\n--- Lista de {grupo} ---")
    for i, pessoa in enumerate(dados[grupo], start=1):
        print(f"{i}. Nome: {pessoa['nome']} | Telefone: {pessoa['telefone']}")

    try:
        indice = int(input("Indice do contato: ").strip()) - 1
    except ValueError:
        print("Entrada invalida!")
        return

    if indice < 0 or indice >= len(dados[grupo]):
        print("Indice invalido!")
        return

    nome = input("Novo nome: ").strip()
    telefone = input("Novo telefone: ").strip()
    dados[grupo][indice] = {"nome": nome, "telefone": telefone}
    salvar_dados(dados)
    print("Contato atualizado com sucesso!")


def excluir():
    grupo = escolher_grupo()
    if not grupo:
        return

    dados = carregar_dados()
    if not dados[grupo]:
        print("Nenhum contato encontrado.")
        return

    print(f"\n--- Lista de {grupo} ---")
    for i, pessoa in enumerate(dados[grupo], start=1):
        print(f"{i}. Nome: {pessoa['nome']} | Telefone: {pessoa['telefone']}")

    try:
        indice = int(input("Indice do contato: ").strip()) - 1
    except ValueError:
        print("Entrada invalida!")
        return

    if indice < 0 or indice >= len(dados[grupo]):
        print("Indice invalido!")
        return

    removido = dados[grupo].pop(indice)
    salvar_dados(dados)
    print(f"Contato {removido['nome']} excluido com sucesso!")


def executar():
    while True:
        menu()
        opcao = input("Escolha uma opcao: ").strip()

        if opcao == "1":
            adicionar()
        elif opcao == "2":
            listar()
        elif opcao == "3":
            atualizar()
        elif opcao == "4":
            excluir()
        elif opcao == "0":
            print("Saindo...")
            break
        else:
            print("Opcao invalida!")


if __name__ == "__main__":
    executar()