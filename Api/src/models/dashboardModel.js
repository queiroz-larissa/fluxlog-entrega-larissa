var database = require("../database/config");

function listarOcorrencias(idEmpresa) {

    var instrucaoSql = `
        SELECT
            o.id AS id_ocorrencia,
            e.nome_fantasia AS mercado,
            s.nome AS setor,
            se.rua,
            o.data_hora_inicio,
            o.data_hora_fim,
            o.duracao_segundos,
            o.classificacao,
            o.tempo_excedido_segundos,
            hp.tempo_prolongado_segundos AS limite_congestionamento,
            hp.tempo_prolongado_segundos - 180 AS limite_atencao,
            hp.tipo_parametro,
            hp.data_inicio_referencia,
            hp.data_fim_referencia
        FROM ocorrencia AS o
        INNER JOIN sensor AS se
            ON o.fk_sensor = se.id
        INNER JOIN setor AS s
            ON se.fk_setor = s.id
        INNER JOIN empresa AS e
            ON s.fk_empresa = e.id
        INNER JOIN historico_parametro AS hp
            ON o.fk_historico_parametro = hp.id
        WHERE e.id = ${idEmpresa}
            AND DATE(o.data_hora_fim) = CURDATE()
            AND o.status_ocorrencia = 'encerrado'
        ORDER BY o.data_hora_fim DESC;
    `;

    return database.executar(instrucaoSql);
}

function listarKpis(idEmpresa) {

    var instrucaoSql = `
        SELECT
            o.classificacao,
            COUNT(*) AS quantidade
        FROM ocorrencia AS o
        INNER JOIN sensor AS se
            ON o.fk_sensor = se.id
        INNER JOIN setor AS s
            ON se.fk_setor = s.id
        WHERE s.fk_empresa = ${idEmpresa}
            AND DATE(o.data_hora_fim) = CURDATE()
            AND o.status_ocorrencia = 'encerrado'
        GROUP BY o.classificacao;
    `;

    return database.executar(instrucaoSql);
}


function listarParametros(idEmpresa) {

    var instrucaoSql = `
        SELECT
            s.id AS id_setor,
            s.nome AS setor,
            hp.id AS id_parametro,
            hp.tempo_prolongado_segundos,
            hp.tempo_prolongado_segundos - 180 AS limite_atencao,
            hp.tipo_parametro,
            hp.data_hora_alteracao,
            hp.data_inicio_vigencia,
            hp.data_inicio_referencia,
            hp.data_fim_referencia,

            ha.tempo_prolongado_segundos AS ultimo_limite_automatico,
            ha.data_inicio_referencia AS inicio_referencia_automatica,
            ha.data_fim_referencia AS fim_referencia_automatica,

            DATE_ADD(
                CURDATE(),
                INTERVAL (
                    30 - TIMESTAMPDIFF(
                        DAY,
                        e.data_inicio_monitoramento,
                        CURDATE()
                    ) % 30
                ) DAY
            ) AS proximo_recalculo

        FROM setor AS s

        INNER JOIN historico_parametro AS hp
            ON hp.fk_setor = s.id

        INNER JOIN empresa AS e
            ON s.fk_empresa = e.id

        LEFT JOIN historico_parametro AS ha
            ON ha.id = (
                SELECT MAX(id)
                FROM historico_parametro
                WHERE fk_setor = s.id
                    AND tipo_parametro = 'automatico'
            )

        WHERE s.fk_empresa = ${idEmpresa}
            AND s.ativo = 1
            AND hp.data_fim_vigencia IS NULL
            AND hp.data_inicio_vigencia <= CURDATE()

        ORDER BY s.nome;
    `;

    return database.executar(instrucaoSql);
}

function buscarParametroVigente(idSetor, idEmpresa, diasAtras = 0) {

    var instrucaoSql = `
        SELECT hp.*,
            CASE
                WHEN hp.tipo_parametro = 'manual'
                    AND hp.data_inicio_vigencia >= DATE_SUB(
                        CURDATE(),
                        INTERVAL ${diasAtras} DAY
                    )
                THEN 1
                ELSE 0
            END AS manual_posterior_ciclo
        FROM historico_parametro AS hp
        INNER JOIN setor AS s
            ON hp.fk_setor = s.id
        WHERE hp.fk_setor = ${idSetor}
            AND s.fk_empresa = ${idEmpresa}
            AND s.ativo = 1
            AND hp.data_fim_vigencia IS NULL
            AND hp.data_inicio_vigencia <= CURDATE();
    `;

    return database.executar(instrucaoSql);
}

function cadastrarParametroManual(idSetor, novoLimite) {

    var instrucaoSql = `
        INSERT INTO historico_parametro (
            fk_setor,
            tempo_prolongado_segundos,
            tipo_parametro,
            data_hora_alteracao,
            data_inicio_vigencia
        ) VALUES (
            ${idSetor},
            ${novoLimite},
            'manual',
            NOW(),
            CURDATE()
        );
    `;

    return database.executar(instrucaoSql);
}

function encerrarParametro(idParametro) {

    var instrucaoSql = `
        UPDATE historico_parametro
        SET data_fim_vigencia = CASE

            WHEN data_inicio_vigencia = CURDATE()
                THEN CURDATE()

            ELSE DATE_SUB(CURDATE(), INTERVAL 1 DAY)

        END

        WHERE id = ${idParametro}
            AND data_fim_vigencia IS NULL;
    `;

    return database.executar(instrucaoSql);
}

function reclassificarOcorrencias(idSetor, idParametro, novoLimite) {

    var instrucaoSql = `
        UPDATE ocorrencia AS o
        INNER JOIN sensor AS se
            ON o.fk_sensor = se.id
        SET
            o.fk_historico_parametro = ${idParametro},

            o.classificacao = CASE
                WHEN o.duracao_segundos > ${novoLimite}
                    THEN 'prolongado'

                WHEN o.duracao_segundos >= ${novoLimite - 180}
                    THEN 'atencao'

                ELSE 'normal'
            END,

            o.tempo_excedido_segundos = CASE
                WHEN o.duracao_segundos > ${novoLimite}
                    THEN o.duracao_segundos - ${novoLimite}

                ELSE 0
            END

        WHERE se.fk_setor = ${idSetor}
            AND DATE(o.data_hora_fim) = CURDATE()
            AND o.status_ocorrencia = 'encerrado';
    `;

    return database.executar(instrucaoSql);
}

function listarEmpresasMonitoramento() {

    var instrucaoSql = `
        SELECT
            id,
            nome_fantasia,
            data_inicio_monitoramento,

            TIMESTAMPDIFF(
                DAY,
                data_inicio_monitoramento,
                CURDATE()
            ) AS dias_monitoramento

        FROM empresa

        WHERE data_inicio_monitoramento IS NOT NULL;
    `;

    return database.executar(instrucaoSql);
}

function listarSetoresAtivos(idEmpresa) {

    var instrucaoSql = `
        SELECT id, nome
        FROM setor
        WHERE fk_empresa = ${idEmpresa}
            AND ativo = 1;
    `;

    return database.executar(instrucaoSql);
}

function verificarCicloAutomatico(idSetor, diasAtras) {

    var instrucaoSql = `
        SELECT id
        FROM historico_parametro

        WHERE fk_setor = ${idSetor}
            AND tipo_parametro = 'automatico'

            AND data_inicio_referencia =
                DATE_SUB(
                    CURDATE(),
                    INTERVAL ${diasAtras + 30} DAY
                )

            AND data_fim_referencia =
                DATE_SUB(
                    CURDATE(),
                    INTERVAL ${diasAtras + 1} DAY
                );
    `;

    return database.executar(instrucaoSql);
}


function calcularMediaSetor(idSetor, diasAtras) {

    var instrucaoSql = `
        SELECT
            COUNT(o.id) AS quantidade_ocorrencias,

            ROUND(AVG(o.duracao_segundos))
                AS novo_limite

        FROM ocorrencia AS o

        INNER JOIN sensor AS se
            ON o.fk_sensor = se.id

        WHERE se.fk_setor = ${idSetor}

            AND DATE(o.data_hora_fim) BETWEEN

                DATE_SUB(
                    CURDATE(),
                    INTERVAL ${diasAtras + 30} DAY
                )

                AND

                DATE_SUB(
                    CURDATE(),
                    INTERVAL ${diasAtras + 1} DAY
                )

            AND o.status_ocorrencia = 'encerrado';
    `;

    return database.executar(instrucaoSql);
}


function cadastrarParametroAutomatico(
    idSetor, novoLimite, diasAtras
) {

    var instrucaoSql = `
        INSERT INTO historico_parametro (
            fk_setor,
            tempo_prolongado_segundos,
            tipo_parametro,
            data_hora_alteracao,
            data_inicio_vigencia,
            data_inicio_referencia,
            data_fim_referencia
        )

        VALUES (
            ${idSetor},
            ${novoLimite},
            'automatico',
            NOW(),
            CURDATE(),

            DATE_SUB(
                CURDATE(),
                INTERVAL ${diasAtras + 30} DAY
            ),

            DATE_SUB(
                CURDATE(),
                INTERVAL ${diasAtras + 1} DAY
            )
        );
    `;

    return database.executar(instrucaoSql);
}

module.exports = {
    listarOcorrencias,
    listarKpis,
    listarParametros,
    buscarParametroVigente,
    cadastrarParametroManual,
    encerrarParametro,
    reclassificarOcorrencias,
    listarEmpresasMonitoramento,
    listarSetoresAtivos,
    verificarCicloAutomatico,
    calcularMediaSetor,
    cadastrarParametroAutomatico
};