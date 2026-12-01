var empresaModel = require("../models/empresaModel");
var usuarioModel = require("../models/usuarioModel");
var enderecoModel = require("../models/enderecoModel");

function buscarPorCnpj(req, res) {
  var cnpj = req.query.cnpj;

  empresaModel.buscarPorCnpj(cnpj).then((resultado) => {
    res.status(200).json(resultado);
  });
}

function listar(req, res) {
  empresaModel.listar().then((resultado) => {
    res.status(200).json(resultado);
  });
}

function buscarPorId(req, res) {
  var id = req.params.id;

  empresaModel.buscarPorId(id).then((resultado) => {
    res.status(200).json(resultado);
  });
}

function cadastrar(req, res) {
  var cnpj = req.body.cnpjServer;
  var razaoSocial = req.body.razaoSocialServer;
  var nomeFantasia = req.body.nomeFantasiaServer;
  var nome = req.body.nomeServer;
  var email = req.body.emailServer;
  var senha = req.body.senhaServer;
  var logradouro = req.body.logradouroServer;
  var cep = req.body.cepServer;


  empresaModel.buscarPorCnpj(cnpj).then((resultado) => {
    if (resultado.length > 0) {
      res
        .status(401)
        .json({ mensagem: `a empresa com o cnpj ${cnpj} já existe` });
    } else {
      empresaModel.cadastrar(razaoSocial, cnpj, nomeFantasia).then((resultado) => {
        var fk_empresa = resultado.insertId 
        usuarioModel.cadastrar(nome, email, senha, fk_empresa)
        enderecoModel.cadastrar(logradouro, cep, fk_empresa)
        res.status(201).json(resultado);
      });
    }
  });
}

function listarMercados(req, res) {
    var idEmpresa = Number(req.params.idEmpresa);

    if (!Number.isInteger(idEmpresa) || idEmpresa <= 0) {
        res.status(400).json({
            mensagem: "ID da empresa inválido."
        });
    } else {
        empresaModel.listarMercados(idEmpresa)
            .then((resultado) => {
                res.status(200).json(resultado);
            })
            .catch((erro) => {
                console.log(erro);
                res.status(500).json({
                    mensagem: "Erro ao listar os mercados."
                });
            });
    }
}

function listarUsuariosMercado(req, res) {
    var idEmpresa = Number(req.params.idEmpresa);

    if (!Number.isInteger(idEmpresa) || idEmpresa <= 0) {
        res.status(400).json({
            mensagem: "ID da empresa inválido."
        });
    } else {
        usuarioModel.listarUsuariosMercado(idEmpresa)
            .then((resultado) => {
                res.status(200).json(resultado);
            })
            .catch((erro) => {
                console.log(erro);
                res.status(500).json({
                    mensagem: "Erro ao listar os usuários."
                });
            });
    }
}

// CADASTRAR MERCADO, ENDEREÇO E SETORES

function cadastrarMercado(req, res) {

    var idEmpresa = Number(req.params.idEmpresa);
    var nome = req.body.nomeServer;
    var cnpj = req.body.cnpjServer;
    var endereco = req.body.enderecoServer;
    var cep = req.body.cepServer;
    var setores = req.body.setoresServer;

    // VALIDAR ID DA MATRIZ

    if (!Number.isInteger(idEmpresa) || idEmpresa <= 0) {
        res.status(400).json({
            mensagem: "ID da matriz inválido."
        });
        return;
    }

    // VALIDAR CAMPOS OBRIGATÓRIOS

    if (!nome || !cnpj || !endereco || !cep || !setores) {
        res.status(400).json({
            mensagem: "Preencha todos os campos obrigatórios."
        });
        return;
    }

    // VALIDAR TAMANHO DOS CAMPOS

    if (nome.length > 70 || endereco.length > 100) {
        res.status(400).json({
            mensagem: "Nome ou endereço excede o tamanho permitido."
        });
        return;
    }

    // VALIDAR CNPJ

    if (cnpj.length != 14) {
        res.status(400).json({
            mensagem: "O CNPJ deve possuir 14 números."
        });
        return;
    }

    // VALIDAR CEP

    if (cep.length != 8) {
        res.status(400).json({
            mensagem: "O CEP deve possuir 8 números."
        });
        return;
    }

    // VALIDAR SE EXISTE PELO MENOS UM SETOR

    if (setores.length == 0) {
        res.status(400).json({
            mensagem: "Cadastre pelo menos um setor."
        });
        return;
    }

    // VALIDAR NOMES DOS SETORES

    var contador = 0;

    while (contador < setores.length) {

        if (setores[contador].trim() == "" ||
            setores[contador].length > 70) {

            res.status(400).json({
                mensagem: "Nome de setor inválido."
            });
            return;
        }

        var comparador = contador + 1;

        while (comparador < setores.length) {

            if (setores[contador].trim().toLowerCase() ==
                setores[comparador].trim().toLowerCase()) {

                res.status(400).json({
                    mensagem: "Não é permitido cadastrar setores com nomes iguais."
                });
                return;
            }

            comparador++;
        }

        contador++;
    }

    // VERIFICAR SE O CNPJ JÁ ESTÁ CADASTRADO

    empresaModel.buscarPorCnpj(cnpj)
        .then((resultado) => {

            if (resultado.length > 0) {

                res.status(409).json({
                    mensagem: "Este CNPJ já está cadastrado."
                });

            } else {

                // CADASTRAR EMPRESA

                return empresaModel.cadastrarMercado(
                    nome, cnpj, idEmpresa
                ).then((resultado) => {

                    var idMercado = resultado.insertId;

                    // CADASTRAR ENDEREÇO

                    return empresaModel.cadastrarEnderecoMercado(
                        endereco, cep, idMercado
                    ).then(() => {

                        // CADASTRAR SETORES

                        var cadastrosSetores = [];
                        var contador = 0;

                        while (contador < setores.length) {

                            cadastrosSetores.push(
                                empresaModel.cadastrarSetorMercado(
                                    setores[contador].trim(),
                                    idMercado
                                )
                            );

                            contador++;
                        }

                        return Promise.all(cadastrosSetores)
                            .then(() => {

                                res.status(201).json({
                                    mensagem: "Mercado cadastrado com sucesso!",
                                    idMercado: idMercado
                                });

                            });
                    });
                });
            }
        })
        .catch((erro) => {

            console.log(erro);

            res.status(500).json({
                mensagem: "Erro ao cadastrar o mercado."
            });

        });
}

module.exports = {
    buscarPorCnpj,
    buscarPorId,
    cadastrar,
    listar,
    listarMercados,
    listarUsuariosMercado,
    cadastrarMercado
};

