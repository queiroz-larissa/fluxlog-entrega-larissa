// sessão
// VALIDAR SESSÃO

function validarSessao() {

    var email = sessionStorage.EMAIL_USUARIO;
    var nome = sessionStorage.NOME_USUARIO;
    var idUsuario = Number(sessionStorage.ID_USUARIO);
    var idEmpresa = Number(sessionStorage.ID_EMPRESA);
    var tipoUsuario = sessionStorage.TIPO_USUARIO;

    if (email == null ||
        email == "" ||
        nome == null ||
        nome == "" ||
        !(idUsuario > 0) ||
        idUsuario % 1 != 0 ||
        !(idEmpresa > 0) ||
        idEmpresa % 1 != 0 ||
        (tipoUsuario != "adm" && tipoUsuario != "comum")) {

        limparSessao();

        return false;
    }

    return true;
}

// ENCERRAR SESSÃO

function limparSessao() {

    sessionStorage.clear();

    window.location = "/login.html";
}

function finalizarAguardar(texto) {
    var divAguardar = document.getElementById("div_aguardar");
    divAguardar.style.display = "none";

    var divErrosLogin = document.getElementById("div_erros_login");
    if (texto) {
        divErrosLogin.style.display = "flex";
        divErrosLogin.innerHTML = texto;
    }
}

