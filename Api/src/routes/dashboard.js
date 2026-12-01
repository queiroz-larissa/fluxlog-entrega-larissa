
var express = require("express");
var router = express.Router();

var dashboardController = require("../controllers/dashboardController");

router.get("/ocorrencias/:idEmpresa", function (req, res) {

    dashboardController.listarOcorrencias(req, res);

});

router.get("/kpis/:idEmpresa", function (req, res) {

    dashboardController.listarKpis(req, res);

});

router.get("/parametros/:idEmpresa", function (req, res) {

    dashboardController.listarParametros(req, res);

});

router.post("/alterarLimite/:idEmpresa", function (req, res) {
    dashboardController.alterarLimite(req, res);
});

module.exports = router;
