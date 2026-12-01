
var dashboardModel = require("../models/dashboardModel");

function listarOcorrencias(req, res) {

    var idEmpresa = Number(req.params.idEmpresa);

    if (!idEmpresa || idEmpresa <= 0 || idEmpresa % 1 != 0) {

        res.status(400).send("ID da empresa inválido!");

    } else {

        dashboardModel.listarOcorrencias(idEmpresa)
            .then(function (resultado) {

                res.status(200).json(resultado);

            }).catch(function (erro) {

                console.log(erro);
                res.status(500).json(erro.sqlMessage);

            });
    }
}

function listarKpis(req, res) {

    var idEmpresa = Number(req.params.idEmpresa);

    if (!idEmpresa || idEmpresa <= 0 || idEmpresa % 1 != 0) {

        res.status(400).send("ID da empresa inválido!");

    } else {

        dashboardModel.listarKpis(idEmpresa)
            .then(function (resultado) {

                res.status(200).json(resultado);

            }).catch(function (erro) {

                console.log(erro);
                res.status(500).json(erro.sqlMessage);

            });
    }
}

function listarParametros(req, res) {

    var idEmpresa = Number(req.params.idEmpresa);

    if (!idEmpresa || idEmpresa <= 0 || idEmpresa % 1 != 0) {

        res.status(400).send("ID da empresa inválido!");

    } else {

        dashboardModel.listarParametros(idEmpresa)
            .then(function (resultado) {

                res.status(200).json(resultado);

            }).catch(function (erro) {

                console.log(erro);
                res.status(500).json(erro.sqlMessage);

            });
    }
}


function alterarLimite(req, res) {

    var idEmpresa = Number(req.params.idEmpresa);
    var idSetor = Number(req.body.idSetorServer);
    var novoLimite = Number(req.body.novoLimiteServer);

    if (!idEmpresa || idEmpresa <= 0 ||
        idEmpresa % 1 != 0) {

        res.status(400).send("Empresa inválida!");

    } else if (!idSetor || idSetor <= 0 ||
        idSetor % 1 != 0) {

        res.status(400).send("Setor inválido!");

    } else if (!novoLimite || novoLimite <= 0 ||
        novoLimite % 1 != 0 ||
        novoLimite > 2147483647) {

        res.status(400).send("Limite inválido!");

    } else {

        dashboardModel.buscarParametroVigente(
            idSetor, idEmpresa
        ).then(function (resultado) {

            if (resultado.length != 1) {

                res.status(400).send(
                    "Não foi encontrado um único parâmetro vigente."
                );

            } else {

                var idParametroAnterior = resultado[0].id;

                dashboardModel.cadastrarParametroManual(
                    idSetor, novoLimite
                ).then(function (resultadoCadastro) {

                    var idNovoParametro =
                        resultadoCadastro.insertId;

                    dashboardModel.encerrarParametro(
                        idParametroAnterior
                    ).then(function () {

                        dashboardModel.reclassificarOcorrencias(
                            idSetor,
                            idNovoParametro,
                            novoLimite
                        ).then(function () {

                            res.status(200).json({
                                mensagem: "Limite atualizado com sucesso!"
                            });

                        }).catch(function (erro) {

                            console.log(erro);
                            res.status(500).send(
                                "Erro ao reclassificar as ocorrências."
                            );
                        });

                    }).catch(function (erro) {

                        console.log(erro);
                        res.status(500).send(
                            "Erro ao encerrar o parâmetro anterior."
                        );
                    });

                }).catch(function (erro) {

                    console.log(erro);
                    res.status(500).send(
                        "Erro ao cadastrar o novo parâmetro."
                    );
                });
            }

        }).catch(function (erro) {

            console.log(erro);
            res.status(500).send(
                "Erro ao consultar o parâmetro vigente."
            );
        });
    }
}

function recalcularSetor(idSetor, idEmpresa, diasAtras) {

    return dashboardModel.verificarCicloAutomatico(
        idSetor, diasAtras
    ).then(function (resultadoCiclo) {

        if (resultadoCiclo.length > 0) {

            return;

        }

        return dashboardModel.buscarParametroVigente(
            idSetor, idEmpresa, diasAtras
        ).then(function (resultadoParametro) {

            if (resultadoParametro.length != 1) {

                console.log(
                    "Parâmetro vigente inconsistente no setor:",
                    idSetor
                );

                return;
            }

            var parametroAnterior = resultadoParametro[0];

            if (parametroAnterior.manual_posterior_ciclo == 1) {

                return;
            }

            return dashboardModel.calcularMediaSetor(
                idSetor, diasAtras
            ).then(function (resultadoMedia) {

                if (resultadoMedia[0].quantidade_ocorrencias == 0) {

                    return;

                }

                var novoLimite = Number(
                    resultadoMedia[0].novo_limite
                );

                return dashboardModel.cadastrarParametroAutomatico(
                    idSetor, novoLimite, diasAtras
                ).then(function (resultadoCadastro) {

                    var idNovoParametro =
                        resultadoCadastro.insertId;

                    return dashboardModel.encerrarParametro(
                        parametroAnterior.id
                    ).then(function () {

                        return dashboardModel.reclassificarOcorrencias(
                            idSetor,
                            idNovoParametro,
                            novoLimite
                        ).then(function () {

                            console.log(
                                "Limite automático atualizado. Setor:",
                                idSetor,
                                "Novo limite:",
                                novoLimite
                            );

                        });

                    });

                });

            });

        });

    }).catch(function (erro) {

        console.log(
            "Erro no recálculo automático do setor:",
            idSetor,
            erro
        );

    });
}


function recalcularEmpresa(idEmpresa, diasAtras) {

    return dashboardModel.listarSetoresAtivos(idEmpresa)
        .then(function (setores) {

            var operacoes = [];
            var contador = 0;

            while (contador < setores.length) {

                var idSetor = setores[contador].id;

                operacoes.push(
                    recalcularSetor(
                        idSetor,
                        idEmpresa,
                        diasAtras
                    )
                );

                contador++;
            }

            return Promise.all(operacoes);

        }).catch(function (erro) {

            console.log(
                "Erro no recálculo da empresa:",
                idEmpresa,
                erro
            );

        });
}

var recalculoEmAndamento = false;

function recalcularLimitesAutomaticos() {

    if (recalculoEmAndamento == true) {
        return;
    }

    recalculoEmAndamento = true;

    return dashboardModel.listarEmpresasMonitoramento()
        .then(function (empresas) {

            var operacoes = [];
            var contador = 0;

            while (contador < empresas.length) {

                var empresa = empresas[contador];

                if (empresa.dias_monitoramento >= 30) {

                    var diasAtras =
                        empresa.dias_monitoramento % 30;

                    operacoes.push(
                        recalcularEmpresa(
                            empresa.id,
                            diasAtras
                        )
                    );
                }

                contador++;
            }

            return Promise.all(operacoes);

        }).then(function () {

            recalculoEmAndamento = false;

        }).catch(function (erro) {

            console.log(
                "Erro no recálculo automático:",
                erro
            );

            recalculoEmAndamento = false;

        });
}

module.exports = {
    listarOcorrencias,
    listarKpis,
    listarParametros,
    alterarLimite,
    recalcularLimitesAutomaticos
};
