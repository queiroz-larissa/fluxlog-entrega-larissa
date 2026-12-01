var usuarioModel = require("../models/usuarioModel");
var aquarioModel = require("../models/aquarioModel");

function autenticar(req, res) {

    var email = req.body.emailServer;
    var senha = req.body.senhaServer;

    if (email == undefined || email == "") {

        res.status(400).send("Informe seu email!");

    } else if (senha == undefined || senha == "") {

        res.status(400).send("Informe sua senha!");

    } else {

        usuarioModel.autenticar(email, senha)
            .then(function (resultadoAutenticar) {

                console.log(`Resultados encontrados: ${resultadoAutenticar.length}`);

                if (resultadoAutenticar.length == 1) {

                    res.json({
                        id: resultadoAutenticar[0].id,
                        email: resultadoAutenticar[0].email,
                        nome: resultadoAutenticar[0].nome,
                        tipo_usuario: resultadoAutenticar[0].tipo_usuario,
                        empresaId: resultadoAutenticar[0].empresaId
                    });

                } else if (resultadoAutenticar.length == 0) {

                    res.status(403).send("Email e/ou senha inválido(s)");

                } else {

                    res.status(403).send("Mais de um usuário com o mesmo login e senha!");

                }

            }).catch(function (erro) {

                console.log(erro);
                res.status(500).json(erro.sqlMessage);

            });
    }
}

function cadastrar(req, res) {
    // Crie uma variável que vá recuperar os valores do arquivo cadastro.html
    var nome = req.body.nomeServer;
    var email = req.body.emailServer;
    var senha = req.body.senhaServer;
    var fkEmpresa = req.body.idEmpresaVincularServer;

    // Faça as validações dos valores
    if (nome == undefined) {
        res.status(400).send("Seu nome está undefined!");
    } else if (email == undefined) {
        res.status(400).send("Seu email está undefined!");
    } else if (senha == undefined) {
        res.status(400).send("Sua senha está undefined!");
    } else if (fkEmpresa == undefined) {
        res.status(400).send("Sua empresa a vincular está undefined!");
    } else {

        // Passe os valores como parâmetro e vá para o arquivo usuarioModel.js
        usuarioModel.cadastrar(nome, email, senha, fkEmpresa)
            .then(
                function (resultado) {
                    res.json(resultado);
                }
            ).catch(
                function (erro) {
                    console.log(erro);
                    console.log(
                        "\nHouve um erro ao realizar o cadastro! Erro: ",
                        erro.sqlMessage
                    );
                    res.status(500).json(erro.sqlMessage);
                }
            );
    }
}

function cadastrarFuncionario(req, res) {

    var nome = req.body.nomeServer;
    var email = req.body.emailServer;
    var senha = req.body.senhaServer;
    var cargo = req.body.cargoServer;
    var idMercado = Number(req.body.idMercadoServer);
    var idEmpresa = Number(req.body.idEmpresaServer);

    if (
        nome == undefined ||
        email == undefined ||
        senha == undefined ||
        cargo == undefined
    ) {
        res.status(400).json({
            mensagem: "Preencha todos os campos."
        });
        return;
    }

    var simbolos = "!@#$%&*_-./";
    var senhaValida = false;
    var cont = 0;

    while (cont < simbolos.length) {

        if (senha.includes(simbolos[cont])) {
            senhaValida = true;
        }

        cont++;
    }

    if (
        nome.trim() == "" ||
        nome.length > 70 ||
        !email.includes("@") ||
        email.length > 70 ||
        senha.length < 8 ||
        senha.length > 45 ||
        !senhaValida ||
        !Number.isInteger(idMercado) ||
        !Number.isInteger(idEmpresa) ||
        idMercado <= 0 ||
        idEmpresa <= 0
    ) {
        res.status(400).json({
            mensagem: "Dados de cadastro inválidos."
        });
        return;
    }

    if (cargo != "adm" && cargo != "comum") {
        res.status(400).json({
            mensagem: "Cargo inválido."
        });
        return;
    }

    if (cargo == "adm" && idMercado != idEmpresa) {
        res.status(400).json({
            mensagem: "Gerentes devem ser vinculados à matriz."
        });
        return;
    }

    usuarioModel.validarMercadoFuncionario(idEmpresa, idMercado)
        .then(function (mercados) {

            if (mercados.length == 0) {

                res.status(400).json({
                    mensagem: "O mercado não pertence à rede."
                });

            } else {

                return usuarioModel.buscarEmail(email)
                    .then(function (usuarios) {

                        if (usuarios.length > 0) {

                            res.status(409).json({
                                mensagem: "Este e-mail já está cadastrado."
                            });

                        } else {

                            return usuarioModel.cadastrarFuncionario(
                                nome,
                                email,
                                senha,
                                cargo,
                                idMercado
                            ).then(function (resultado) {

                                res.status(201).json({
                                    mensagem: "Funcionário cadastrado com sucesso!"
                                });

                            });
                        }

                    });
            }

        }).catch(function (erro) {

            console.log(erro);

            res.status(500).json({
                mensagem: "Erro ao cadastrar funcionário."
            });

        });
}

module.exports = {
    autenticar,
    cadastrar,
    cadastrarFuncionario
};