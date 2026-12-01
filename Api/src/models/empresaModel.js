var database = require("../database/config");

function buscarPorId(id) {
    var instrucaoSql = `SELECT * FROM empresa WHERE id = '${id}'`;

    return database.executar(instrucaoSql);
}

function listar() {
  var instrucaoSql = `
    SELECT
        id,
        razao_social,
        cnpj,
        nome_fantasia
    FROM empresa;
  `;

  return database.executar(instrucaoSql);
}

function buscarPorCnpj(cnpj) {
    var instrucaoSql = `SELECT * FROM empresa WHERE cnpj = '${cnpj}'`;

    return database.executar(instrucaoSql);
}

function cadastrar(razaoSocial, cnpj, nomeFantasia) {
    var instrucaoSql = `INSERT INTO empresa (razao_social, cnpj, nome_fantasia) VALUES ('${razaoSocial}', '${cnpj}', '${nomeFantasia}')`;

    return database.executar(instrucaoSql);
}

function listarMercados(idEmpresa) {
    var instrucaoSql = `
        SELECT
            e.id,
            e.nome_fantasia AS nome,
            e.cnpj,
            e.data_inicio_monitoramento,
            en.logradouro AS endereco,
            en.cep,

            COUNT(DISTINCT s.id) AS qtdSetores,

            COUNT(DISTINCT CASE
                WHEN o.classificacao = 'prolongado'
                THEN s.id
            END) AS setoresProlongados,

            COUNT(DISTINCT CASE
                WHEN o.classificacao = 'atencao'
                THEN s.id
            END) AS setoresAtencao,

            COUNT(DISTINCT u.id) AS qtdFuncionarios

        FROM empresa AS e

        LEFT JOIN endereco AS en
            ON en.fk_empresa = e.id

        LEFT JOIN setor AS s
            ON s.fk_empresa = e.id

        LEFT JOIN sensor AS se
            ON se.fk_setor = s.id

        LEFT JOIN ocorrencia AS o
            ON o.fk_sensor = se.id
            AND DATE(o.data_hora_fim) = CURDATE()
            AND o.status_ocorrencia = 'encerrado'

        LEFT JOIN usuario AS u
            ON u.fk_empresa = e.id

        WHERE e.id = ${idEmpresa}
            OR e.fk_filial = ${idEmpresa}

        GROUP BY
            e.id,
            e.nome_fantasia,
            e.cnpj,
            e.data_inicio_monitoramento,
            en.logradouro,
            en.cep

        ORDER BY e.id;
    `;

    return database.executar(instrucaoSql);
}

// CADASTRAR MERCADO VINCULADO À MATRIZ

function cadastrarMercado(nome, cnpj, idEmpresa) {

    var instrucaoSql = `
        INSERT INTO empresa (
            nome_fantasia,
            cnpj,
            fk_filial,
            data_inicio_monitoramento
        ) VALUES (
            '${nome}',
            '${cnpj}',
            ${idEmpresa},
            NULL
        );
    `;

    return database.executar(instrucaoSql);
}

// CADASTRAR ENDEREÇO DO MERCADO

function cadastrarEnderecoMercado(endereco, cep, idMercado) {

    var instrucaoSql = `
        INSERT INTO endereco (
            logradouro,
            cep,
            fk_empresa
        ) VALUES (
            '${endereco}',
            '${cep}',
            ${idMercado}
        );
    `;

    return database.executar(instrucaoSql);
}

// CADASTRAR SETOR DO MERCADO

function cadastrarSetorMercado(nomeSetor, idMercado) {

    var instrucaoSql = `
        INSERT INTO setor (
            nome,
            ativo,
            fk_empresa
        ) VALUES (
            '${nomeSetor}',
            1,
            ${idMercado}
        );
    `;

    return database.executar(instrucaoSql);
}

module.exports = {
    buscarPorCnpj,
    buscarPorId,
    cadastrar,
    listar,
    listarMercados,
    cadastrarMercado,
    cadastrarEnderecoMercado,
    cadastrarSetorMercado
};
