var express = require("express");
var router = express.Router();

var empresaController = require("../controllers/empresaController");

//Recebendo os dados do html e direcionando para a função cadastrar de usuarioController.js
router.post("/cadastrar", function (req, res) {
    empresaController.cadastrar(req, res);
})

router.get("/buscar", function (req, res) {
    empresaController.buscarPorCnpj(req, res);
});

router.get("/buscar/:id", function (req, res) {
  empresaController.buscarPorId(req, res);
});

router.get("/listar", function (req, res) {
  empresaController.listar(req, res);
});

router.get("/mercados/:idEmpresa", function (req, res) {
    empresaController.listarMercados(req, res);
});

router.get("/usuarios/:idEmpresa", function (req, res) {
    empresaController.listarUsuariosMercado(req, res);
});

// CADASTRAR MERCADO VINCULADO À MATRIZ

router.post("/cadastrarMercado/:idEmpresa", function (req, res) {
    empresaController.cadastrarMercado(req, res);
});

module.exports = router;