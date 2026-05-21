import json
import os

ARQUIVO_DADOS = "dados.json"


def carregar_dados():
    # Se o arquivo nao existir, retorna uma lista vazia.
    if not os.path.exists(ARQUIVO_DADOS):
        return []

    with open(ARQUIVO_DADOS, "r", encoding="utf-8") as arquivo:
        return json.load(arquivo)


def salvar_dados(dados):
    with open(ARQUIVO_DADOS, "w", encoding="utf-8") as arquivo:
        json.dump(dados, arquivo, indent=4, ensure_ascii=False)


def criar_pessoa(nome, idade):
    dados = carregar_dados()

    novo_id = 1
    if dados:
        novo_id = dados[-1]["id"] + 1

    pessoa = {"id": novo_id, "nome": nome, "idade": idade}
    dados.append(pessoa)
    salvar_dados(dados)
    print("Pessoa cadastrada com sucesso!")


def listar_pessoas():
    dados = carregar_dados()

    if not dados:
        print("Nenhum registro encontrado!")
        return

    for pessoa in dados:
        print(f"ID: {pessoa['id']} | Nome: {pessoa['nome']} | Idade: {pessoa['idade']}")


def atualizar_pessoa(id_pessoa, novo_nome, nova_idade):
    dados = carregar_dados()

    for pessoa in dados:
        if pessoa["id"] == id_pessoa:
            pessoa["nome"] = novo_nome
            pessoa["idade"] = nova_idade
            salvar_dados(dados)
            print("Pessoa atualizada com sucesso!")
            return

    print("ID nao encontrado!")


def deletar_pessoa(id_pessoa):
    dados = carregar_dados()
    tamanho_original = len(dados)

    dados = [pessoa for pessoa in dados if pessoa["id"] != id_pessoa]

    if len(dados) == tamanho_original:
        print("ID nao encontrado!")
        return

    salvar_dados(dados)
    print("Pessoa deletada com sucesso!")


def menu():
    while True:
        print("\nMenu:")
        print("1. Criar Pessoa")
        print("2. Listar Pessoas")
        print("3. Atualizar Pessoa")
        print("4. Deletar Pessoa")
        print("0. Sair")

        escolha = input("Escolha uma opcao: ").strip()

        if escolha == "1":
            nome = input("Digite o nome: ").strip()
            idade = int(input("Digite a idade: ").strip())
            criar_pessoa(nome, idade)

        elif escolha == "2":
            listar_pessoas()

        elif escolha == "3":
            id_pessoa = int(input("Digite o ID da pessoa a ser atualizada: ").strip())
            novo_nome = input("Digite o novo nome: ").strip()
            nova_idade = int(input("Digite a nova idade: ").strip())
            atualizar_pessoa(id_pessoa, novo_nome, nova_idade)

        elif escolha == "4":
            id_pessoa = int(input("Digite o ID da pessoa a ser deletada: ").strip())
            deletar_pessoa(id_pessoa)

        elif escolha == "0":
            print("Saindo...")
            break

        else:
            print("Opcao invalida! Tente novamente.")


if __name__ == "__main__":
    menu()
