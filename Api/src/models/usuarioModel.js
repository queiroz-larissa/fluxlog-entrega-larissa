var database = require("../database/config")

function autenticar(email, senha) {

    var instrucaoSql = `
        SELECT
            id,
            nome,
            email,
            tipo_usuario,
            fk_empresa AS empresaId
        FROM usuario
        WHERE email = '${email}'
            AND senha = '${senha}';
    `;

    return database.executar(instrucaoSql);
}

// Coloque os mesmos parâmetros aqui. Vá para a var instrucaoSql
function cadastrar(nome, email, senha, fkEmpresa) {
    console.log("ACESSEI O USUARIO MODEL \n \n\t\t >> Se aqui der erro de 'Error: connect ECONNREFUSED',\n \t\t >> verifique suas credenciais de acesso ao banco\n \t\t >> e se o servidor de seu BD está rodando corretamente. \n\n function cadastrar():", nome, email, senha, fkEmpresa);

    // Insira exatamente a query do banco aqui, lembrando da nomenclatura exata nos valores
    //  e na ordem de inserção dos dados.
    var instrucaoSql = `
        INSERT INTO usuario (nome, email, senha, fk_empresa) VALUES ('${nome}', '${email}', '${senha}', '${fkEmpresa}');
    `;


    console.log("Executando a instrução SQL: \n" + instrucaoSql);
    return database.executar(instrucaoSql);
}

function listarUsuariosMercado(idEmpresa) {
    var instrucaoSql = `
        SELECT
            u.id,
            u.nome,
            u.email,
            u.tipo_usuario,
            e.nome_fantasia AS mercado
        FROM usuario AS u
        INNER JOIN empresa AS e
            ON u.fk_empresa = e.id
        WHERE u.fk_empresa = ${idEmpresa}
        ORDER BY u.nome;
    `;

    return database.executar(instrucaoSql);
}

function buscarEmail(email) {
    var instrucaoSql = `
        SELECT id
        FROM usuario
        WHERE email = '${email}';
    `;

    return database.executar(instrucaoSql);
}

function validarMercadoFuncionario(idEmpresa, idMercado) {
    var instrucaoSql = `
        SELECT id
        FROM empresa
        WHERE id = ${idMercado}
        AND (
            id = ${idEmpresa}
            OR fk_filial = ${idEmpresa}
        );
    `;

    return database.executar(instrucaoSql);
}

function cadastrarFuncionario(nome, email, senha, cargo, idMercado) {
    var instrucaoSql = `
        INSERT INTO usuario (
            nome,
            email,
            senha,
            tipo_usuario,
            fk_empresa
        ) VALUES (
            '${nome}',
            '${email}',
            '${senha}',
            '${cargo}',
            ${idMercado}
        );
    `;

    return database.executar(instrucaoSql);
}

module.exports = {
    autenticar,
    cadastrar,
    listarUsuariosMercado,
    buscarEmail,
    validarMercadoFuncionario,
    cadastrarFuncionario
};