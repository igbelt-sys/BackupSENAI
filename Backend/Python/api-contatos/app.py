from __future__ import annotations

import json
from pathlib import Path

from flask import Flask, jsonify, request


app = Flask(__name__)

BASE_DIR = Path(__file__).resolve().parent
ARQUIVO = BASE_DIR.parent / "contatos.json"
GRUPOS_VALIDOS = {"alunos", "professores"}


def estrutura_padrao() -> dict[str, list[dict[str, str]]]:
    return {"alunos": [], "professores": []}


def ler_dados() -> dict[str, list[dict[str, str]]]:
    if not ARQUIVO.exists():
        return estrutura_padrao()

    with ARQUIVO.open("r", encoding="utf-8") as arquivo:
        dados = json.load(arquivo)

    if not isinstance(dados, dict):
        return estrutura_padrao()

    for grupo in GRUPOS_VALIDOS:
        if grupo not in dados or not isinstance(dados[grupo], list):
            dados[grupo] = []

    return dados


def salvar_dados(dados: dict[str, list[dict[str, str]]]) -> None:
    with ARQUIVO.open("w", encoding="utf-8") as arquivo:
        json.dump(dados, arquivo, ensure_ascii=False, indent=2)


def validar_grupo(grupo: str) -> bool:
    return grupo in GRUPOS_VALIDOS


def validar_corpo() -> tuple[str | None, str | None]:
    corpo = request.get_json(silent=True)
    if not isinstance(corpo, dict):
        return None, None

    nome = str(corpo.get("nome", "")).strip()
    telefone = str(corpo.get("telefone", "")).strip()

    if not nome or not telefone:
        return None, None

    return nome, telefone


@app.route("/contatos/<grupo>", methods=["GET"])
def listar_contatos(grupo: str):
    if not validar_grupo(grupo):
        return jsonify({"erro": "Grupo nao encontrado"}), 404

    dados = ler_dados()
    return jsonify(dados[grupo]), 200


@app.route("/contatos/<grupo>", methods=["POST"])
def adicionar_contato(grupo: str):
    if not validar_grupo(grupo):
        return jsonify({"erro": "Grupo nao encontrado"}), 404

    nome, telefone = validar_corpo()
    if not nome or not telefone:
        return jsonify({"erro": "Dados invalidos"}), 400

    dados = ler_dados()
    novo_contato = {"nome": nome, "telefone": telefone}
    dados[grupo].append(novo_contato)
    salvar_dados(dados)

    return jsonify(
        {"mensagem": "Contato adicionado com sucesso", "contato": novo_contato}
    ), 201


@app.route("/contatos/<grupo>/<int:indice>", methods=["PUT"])
def atualizar_contato(grupo: str, indice: int):
    if not validar_grupo(grupo):
        return jsonify({"erro": "Grupo nao encontrado"}), 404

    dados = ler_dados()
    if indice < 0 or indice >= len(dados[grupo]):
        return jsonify({"erro": "Indice invalido"}), 404

    nome, telefone = validar_corpo()
    if not nome or not telefone:
        return jsonify({"erro": "Dados invalidos"}), 400

    dados[grupo][indice] = {"nome": nome, "telefone": telefone}
    salvar_dados(dados)

    return jsonify(
        {"mensagem": "Contato atualizado com sucesso", "contato": dados[grupo][indice]}
    ), 200


@app.route("/contatos/<grupo>/<int:indice>", methods=["DELETE"])
def deletar_contato(grupo: str, indice: int):
    if not validar_grupo(grupo):
        return jsonify({"erro": "Grupo nao encontrado"}), 404

    dados = ler_dados()
    if indice < 0 or indice >= len(dados[grupo]):
        return jsonify({"erro": "Indice invalido"}), 404

    contato_removido = dados[grupo].pop(indice)
    salvar_dados(dados)
    return jsonify({"mensagem": "Contato removido", "contato": contato_removido}), 200


if __name__ == "__main__":
    print("API rodando em http://127.0.0.1:3000/contatos/alunos")
    app.run(host="0.0.0.0", port=3000, debug=True)  
