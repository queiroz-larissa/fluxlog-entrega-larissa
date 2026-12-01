CREATE DATABASE  IF NOT EXISTS `fluxlog` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `fluxlog`;
-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: fluxlog
-- ------------------------------------------------------
-- Server version	8.0.46

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `empresa`
--

DROP TABLE IF EXISTS `empresa`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `empresa` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nome_fantasia` varchar(70) DEFAULT NULL,
  `cnpj` char(14) DEFAULT NULL,
  `razao_social` varchar(45) DEFAULT NULL,
  `data_inicio_monitoramento` date DEFAULT NULL,
  `fk_filial` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_filial` (`fk_filial`),
  CONSTRAINT `empresa_ibfk_1` FOREIGN KEY (`fk_filial`) REFERENCES `empresa` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `empresa`
--

LOCK TABLES `empresa` WRITE;
/*!40000 ALTER TABLE `empresa` DISABLE KEYS */;
INSERT INTO `empresa` VALUES (1,'Mercado Central - Matriz','12345678000100','Mercado Central - Matriz S/A','2026-08-01',NULL),(2,'Mercado Primavera','45678901000100','Mercado Primavera S/A','2026-09-01',1),(3,'Mercado Boa Vista','23456789000100','Mercado Boa Vista S/A','2026-10-01',1),(4,'Mercado São João','34567890000100','Mercado São João S/A','2026-11-20',1),(6,'Mercado Teste FluxLog','99999999000199',NULL,NULL,1);
/*!40000 ALTER TABLE `empresa` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `endereco`
--

DROP TABLE IF EXISTS `endereco`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `endereco` (
  `id` int NOT NULL AUTO_INCREMENT,
  `logradouro` varchar(100) DEFAULT NULL,
  `cep` char(8) DEFAULT NULL,
  `fk_empresa` int NOT NULL,
  PRIMARY KEY (`fk_empresa`,`id`),
  KEY `id` (`id`),
  CONSTRAINT `endereco_ibfk_1` FOREIGN KEY (`fk_empresa`) REFERENCES `empresa` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `endereco`
--

LOCK TABLES `endereco` WRITE;
/*!40000 ALTER TABLE `endereco` DISABLE KEYS */;
INSERT INTO `endereco` VALUES (1,'Rua de Demonstração, 100','03000001',1),(2,'Rua de Demonstração, 200','03000002',2),(3,'Rua de Demonstração, 300','03000003',3),(4,'Rua de Demonstração, 400','03000004',4),(5,'Rua de Teste, 100','03000000',6);
/*!40000 ALTER TABLE `endereco` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `historico_parametro`
--

DROP TABLE IF EXISTS `historico_parametro`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `historico_parametro` (
  `id` int NOT NULL AUTO_INCREMENT,
  `fk_setor` int NOT NULL,
  `tempo_prolongado_segundos` int NOT NULL,
  `tipo_parametro` varchar(20) NOT NULL,
  `data_hora_alteracao` datetime NOT NULL,
  `data_inicio_vigencia` date NOT NULL,
  `data_fim_vigencia` date DEFAULT NULL,
  `data_inicio_referencia` date DEFAULT NULL,
  `data_fim_referencia` date DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_setor` (`fk_setor`),
  CONSTRAINT `historico_parametro_ibfk_1` FOREIGN KEY (`fk_setor`) REFERENCES `setor` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=95 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `historico_parametro`
--

LOCK TABLES `historico_parametro` WRITE;
/*!40000 ALTER TABLE `historico_parametro` DISABLE KEYS */;
INSERT INTO `historico_parametro` VALUES (1,1,300,'inicial','2026-09-01 00:00:00','2026-09-01','2026-09-30',NULL,NULL),(2,1,540,'automatico','2026-10-01 00:00:00','2026-10-01','2026-10-30','2026-09-01','2026-09-30'),(3,1,570,'automatico','2026-10-31 00:00:00','2026-10-31','2026-11-29','2026-10-01','2026-10-30'),(4,1,600,'automatico','2026-11-30 00:00:00','2026-11-30',NULL,'2026-10-31','2026-11-29'),(5,2,300,'inicial','2026-09-01 00:00:00','2026-09-01','2026-09-30',NULL,NULL),(6,2,600,'automatico','2026-10-01 00:00:00','2026-10-01','2026-10-30','2026-09-01','2026-09-30'),(7,2,630,'automatico','2026-10-31 00:00:00','2026-10-31','2026-11-29','2026-10-01','2026-10-30'),(8,2,660,'automatico','2026-11-30 00:00:00','2026-11-30',NULL,'2026-10-31','2026-11-29'),(9,3,300,'inicial','2026-09-01 00:00:00','2026-09-01','2026-09-30',NULL,NULL),(10,3,660,'automatico','2026-10-01 00:00:00','2026-10-01','2026-10-30','2026-09-01','2026-09-30'),(11,3,690,'automatico','2026-10-31 00:00:00','2026-10-31','2026-11-29','2026-10-01','2026-10-30'),(12,3,720,'automatico','2026-11-30 00:00:00','2026-11-30',NULL,'2026-10-31','2026-11-29'),(13,4,300,'inicial','2026-10-01 00:00:00','2026-10-01','2026-10-30',NULL,NULL),(14,4,720,'automatico','2026-10-31 00:00:00','2026-10-31','2026-11-29','2026-10-01','2026-10-30'),(15,4,750,'automatico','2026-11-30 00:00:00','2026-11-30',NULL,'2026-10-31','2026-11-29'),(16,5,300,'inicial','2026-10-01 00:00:00','2026-10-01','2026-10-30',NULL,NULL),(17,5,480,'automatico','2026-10-31 00:00:00','2026-10-31','2026-11-29','2026-10-01','2026-10-30'),(18,5,510,'automatico','2026-11-30 00:00:00','2026-11-30',NULL,'2026-10-31','2026-11-29'),(19,6,300,'inicial','2026-10-01 00:00:00','2026-10-01','2026-10-30',NULL,NULL),(20,6,540,'automatico','2026-10-31 00:00:00','2026-10-31','2026-11-29','2026-10-01','2026-10-30'),(21,6,570,'automatico','2026-11-30 00:00:00','2026-11-30',NULL,'2026-10-31','2026-11-29'),(22,7,300,'inicial','2026-11-20 00:00:00','2026-11-20',NULL,NULL,NULL),(23,8,300,'inicial','2026-11-20 00:00:00','2026-11-20',NULL,NULL,NULL),(24,9,300,'inicial','2026-11-20 00:00:00','2026-11-20',NULL,NULL,NULL),(25,10,300,'inicial','2026-08-01 00:00:00','2026-08-01','2026-08-30',NULL,NULL),(26,10,480,'automatico','2026-08-31 00:00:00','2026-08-31','2026-09-29','2026-08-01','2026-08-30'),(27,10,510,'automatico','2026-09-30 00:00:00','2026-09-30','2026-10-29','2026-08-31','2026-09-29'),(28,10,540,'automatico','2026-10-30 00:00:00','2026-10-30','2026-11-28','2026-09-30','2026-10-29'),(29,10,570,'automatico','2026-11-29 00:00:00','2026-11-29','2026-11-29','2026-10-30','2026-11-28'),(30,10,720,'manual','2026-11-30 00:00:00','2026-11-30','2026-11-30',NULL,NULL),(31,11,300,'inicial','2026-08-01 00:00:00','2026-08-01','2026-08-30',NULL,NULL),(32,11,540,'automatico','2026-08-31 00:00:00','2026-08-31','2026-09-29','2026-08-01','2026-08-30'),(33,11,570,'automatico','2026-09-30 00:00:00','2026-09-30','2026-10-29','2026-08-31','2026-09-29'),(34,11,600,'automatico','2026-10-30 00:00:00','2026-10-30','2026-11-28','2026-09-30','2026-10-29'),(35,11,630,'automatico','2026-11-29 00:00:00','2026-11-29',NULL,'2026-10-30','2026-11-28'),(36,12,300,'inicial','2026-08-01 00:00:00','2026-08-01','2026-08-30',NULL,NULL),(37,12,600,'automatico','2026-08-31 00:00:00','2026-08-31','2026-09-29','2026-08-01','2026-08-30'),(38,12,630,'automatico','2026-09-30 00:00:00','2026-09-30','2026-10-29','2026-08-31','2026-09-29'),(39,12,660,'automatico','2026-10-30 00:00:00','2026-10-30','2026-11-28','2026-09-30','2026-10-29'),(40,12,690,'automatico','2026-11-29 00:00:00','2026-11-29',NULL,'2026-10-30','2026-11-28'),(41,13,300,'inicial','2026-08-01 00:00:00','2026-08-01','2026-08-30',NULL,NULL),(42,13,660,'automatico','2026-08-31 00:00:00','2026-08-31','2026-09-29','2026-08-01','2026-08-30'),(43,13,690,'automatico','2026-09-30 00:00:00','2026-09-30','2026-10-29','2026-08-31','2026-09-29'),(44,13,720,'automatico','2026-10-30 00:00:00','2026-10-30','2026-11-28','2026-09-30','2026-10-29'),(45,13,750,'automatico','2026-11-29 00:00:00','2026-11-29',NULL,'2026-10-30','2026-11-28'),(46,14,300,'inicial','2026-08-01 00:00:00','2026-08-01','2026-08-30',NULL,NULL),(47,14,720,'automatico','2026-08-31 00:00:00','2026-08-31','2026-09-29','2026-08-01','2026-08-30'),(48,14,750,'automatico','2026-09-30 00:00:00','2026-09-30','2026-10-29','2026-08-31','2026-09-29'),(49,14,780,'automatico','2026-10-30 00:00:00','2026-10-30','2026-11-28','2026-09-30','2026-10-29'),(50,14,810,'automatico','2026-11-29 00:00:00','2026-11-29',NULL,'2026-10-30','2026-11-28'),(51,15,300,'inicial','2026-08-01 00:00:00','2026-08-01','2026-08-30',NULL,NULL),(52,15,480,'automatico','2026-08-31 00:00:00','2026-08-31','2026-09-29','2026-08-01','2026-08-30'),(53,15,510,'automatico','2026-09-30 00:00:00','2026-09-30','2026-10-29','2026-08-31','2026-09-29'),(54,15,540,'automatico','2026-10-30 00:00:00','2026-10-30','2026-11-28','2026-09-30','2026-10-29'),(55,15,570,'automatico','2026-11-29 00:00:00','2026-11-29',NULL,'2026-10-30','2026-11-28'),(56,16,300,'inicial','2026-08-01 00:00:00','2026-08-01','2026-08-30',NULL,NULL),(57,16,540,'automatico','2026-08-31 00:00:00','2026-08-31','2026-09-29','2026-08-01','2026-08-30'),(58,16,570,'automatico','2026-09-30 00:00:00','2026-09-30','2026-10-29','2026-08-31','2026-09-29'),(59,16,600,'automatico','2026-10-30 00:00:00','2026-10-30','2026-11-28','2026-09-30','2026-10-29'),(60,16,630,'automatico','2026-11-29 00:00:00','2026-11-29','2026-11-29','2026-10-30','2026-11-28'),(61,17,300,'inicial','2026-08-01 00:00:00','2026-08-01','2026-08-30',NULL,NULL),(62,17,600,'automatico','2026-08-31 00:00:00','2026-08-31','2026-09-29','2026-08-01','2026-08-30'),(63,17,630,'automatico','2026-09-30 00:00:00','2026-09-30','2026-10-29','2026-08-31','2026-09-29'),(64,17,660,'automatico','2026-10-30 00:00:00','2026-10-30','2026-11-28','2026-09-30','2026-10-29'),(65,17,690,'automatico','2026-11-29 00:00:00','2026-11-29',NULL,'2026-10-30','2026-11-28'),(66,18,300,'inicial','2026-08-01 00:00:00','2026-08-01','2026-08-30',NULL,NULL),(67,18,660,'automatico','2026-08-31 00:00:00','2026-08-31','2026-09-29','2026-08-01','2026-08-30'),(68,18,690,'automatico','2026-09-30 00:00:00','2026-09-30','2026-10-29','2026-08-31','2026-09-29'),(69,18,720,'automatico','2026-10-30 00:00:00','2026-10-30','2026-11-28','2026-09-30','2026-10-29'),(70,18,750,'automatico','2026-11-29 00:00:00','2026-11-29',NULL,'2026-10-30','2026-11-28'),(71,19,300,'inicial','2026-08-01 00:00:00','2026-08-01','2026-08-30',NULL,NULL),(72,19,720,'automatico','2026-08-31 00:00:00','2026-08-31','2026-09-29','2026-08-01','2026-08-30'),(73,19,750,'automatico','2026-09-30 00:00:00','2026-09-30','2026-10-29','2026-08-31','2026-09-29'),(74,19,780,'automatico','2026-10-30 00:00:00','2026-10-30','2026-11-28','2026-09-30','2026-10-29'),(75,19,810,'automatico','2026-11-29 00:00:00','2026-11-29',NULL,'2026-10-30','2026-11-28'),(76,20,300,'inicial','2026-08-01 00:00:00','2026-08-01','2026-08-30',NULL,NULL),(77,20,480,'automatico','2026-08-31 00:00:00','2026-08-31','2026-09-29','2026-08-01','2026-08-30'),(78,20,510,'automatico','2026-09-30 00:00:00','2026-09-30','2026-10-29','2026-08-31','2026-09-29'),(79,20,540,'automatico','2026-10-30 00:00:00','2026-10-30','2026-11-28','2026-09-30','2026-10-29'),(80,20,570,'automatico','2026-11-29 00:00:00','2026-11-29',NULL,'2026-10-30','2026-11-28'),(81,21,300,'inicial','2026-08-01 00:00:00','2026-08-01','2026-08-30',NULL,NULL),(82,21,540,'automatico','2026-08-31 00:00:00','2026-08-31','2026-09-29','2026-08-01','2026-08-30'),(83,21,570,'automatico','2026-09-30 00:00:00','2026-09-30','2026-10-29','2026-08-31','2026-09-29'),(84,21,600,'automatico','2026-10-30 00:00:00','2026-10-30','2026-11-28','2026-09-30','2026-10-29'),(85,21,630,'automatico','2026-11-29 00:00:00','2026-11-29',NULL,'2026-10-30','2026-11-28'),(86,22,300,'inicial','2026-08-01 00:00:00','2026-08-01','2026-08-30',NULL,NULL),(87,22,600,'automatico','2026-08-31 00:00:00','2026-08-31','2026-09-29','2026-08-01','2026-08-30'),(88,22,630,'automatico','2026-09-30 00:00:00','2026-09-30','2026-10-29','2026-08-31','2026-09-29'),(89,22,660,'automatico','2026-10-30 00:00:00','2026-10-30','2026-11-28','2026-09-30','2026-10-29'),(90,22,690,'automatico','2026-11-29 00:00:00','2026-11-29',NULL,'2026-10-30','2026-11-28'),(91,16,900,'manual','2026-11-30 13:40:47','2026-11-30',NULL,NULL,NULL),(92,10,900,'manual','2026-11-30 13:41:26','2026-11-30',NULL,NULL,NULL);
/*!40000 ALTER TABLE `historico_parametro` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ocorrencia`
--

DROP TABLE IF EXISTS `ocorrencia`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ocorrencia` (
  `id` int NOT NULL AUTO_INCREMENT,
  `data_hora_inicio` datetime DEFAULT NULL,
  `data_hora_fim` datetime DEFAULT NULL,
  `duracao_segundos` int NOT NULL,
  `classificacao` varchar(20) DEFAULT NULL,
  `tempo_excedido_segundos` int DEFAULT NULL,
  `status_ocorrencia` varchar(20) DEFAULT NULL,
  `fk_sensor` int NOT NULL,
  `fk_historico_parametro` int NOT NULL,
  PRIMARY KEY (`fk_sensor`,`id`),
  KEY `fk_historico_parametro` (`fk_historico_parametro`),
  KEY `id` (`id`),
  CONSTRAINT `ocorrencia_ibfk_1` FOREIGN KEY (`fk_historico_parametro`) REFERENCES `historico_parametro` (`id`),
  CONSTRAINT `ocorrencia_ibfk_2` FOREIGN KEY (`fk_sensor`) REFERENCES `sensor` (`id`),
  CONSTRAINT `chkDuracao` CHECK ((`duracao_segundos` > 120))
) ENGINE=InnoDB AUTO_INCREMENT=206 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ocorrencia`
--

LOCK TABLES `ocorrencia` WRITE;
/*!40000 ALTER TABLE `ocorrencia` DISABLE KEYS */;
INSERT INTO `ocorrencia` VALUES (1,'2026-09-06 09:52:00','2026-09-06 10:00:00',480,'prolongado',180,'encerrado',1,1),(2,'2026-09-21 09:50:00','2026-09-21 10:00:00',600,'prolongado',300,'encerrado',1,1),(3,'2026-10-06 09:51:30','2026-10-06 10:00:00',510,'atencao',0,'encerrado',1,2),(4,'2026-10-21 09:49:30','2026-10-21 10:00:00',630,'prolongado',90,'encerrado',1,2),(5,'2026-11-05 09:51:00','2026-11-05 10:00:00',540,'atencao',0,'encerrado',1,3),(6,'2026-11-20 09:49:00','2026-11-20 10:00:00',660,'prolongado',90,'encerrado',1,3),(150,'2026-11-30 00:04:00','2026-11-30 00:15:00',660,'prolongado',60,'encerrado',1,4),(199,'2026-12-01 18:07:11','2026-12-01 18:21:11',840,'prolongado',240,'encerrado',1,4),(7,'2026-09-06 09:51:00','2026-09-06 10:00:00',540,'prolongado',240,'encerrado',2,5),(8,'2026-09-21 09:49:00','2026-09-21 10:00:00',660,'prolongado',360,'encerrado',2,5),(9,'2026-10-06 09:50:30','2026-10-06 10:00:00',570,'atencao',0,'encerrado',2,6),(10,'2026-10-21 09:48:30','2026-10-21 10:00:00',690,'prolongado',90,'encerrado',2,6),(11,'2026-11-05 09:50:00','2026-11-05 10:00:00',600,'atencao',0,'encerrado',2,7),(12,'2026-11-20 09:48:00','2026-11-20 10:00:00',720,'prolongado',90,'encerrado',2,7),(151,'2026-11-30 00:04:00','2026-11-30 00:15:00',660,'atencao',0,'encerrado',2,8),(200,'2026-12-01 18:07:11','2026-12-01 18:22:11',900,'prolongado',240,'encerrado',2,8),(13,'2026-09-06 09:50:00','2026-09-06 10:00:00',600,'prolongado',300,'encerrado',3,9),(14,'2026-09-21 09:48:00','2026-09-21 10:00:00',720,'prolongado',420,'encerrado',3,9),(15,'2026-10-06 09:49:30','2026-10-06 10:00:00',630,'atencao',0,'encerrado',3,10),(16,'2026-10-21 09:47:30','2026-10-21 10:00:00',750,'prolongado',90,'encerrado',3,10),(17,'2026-11-05 09:49:00','2026-11-05 10:00:00',660,'atencao',0,'encerrado',3,11),(18,'2026-11-20 09:47:00','2026-11-20 10:00:00',780,'prolongado',90,'encerrado',3,11),(152,'2026-11-30 00:07:00','2026-11-30 00:15:00',480,'normal',0,'encerrado',3,12),(201,'2026-12-01 18:12:11','2026-12-01 18:23:11',660,'atencao',0,'encerrado',3,12),(19,'2026-10-06 09:49:00','2026-10-06 10:00:00',660,'prolongado',360,'encerrado',4,13),(20,'2026-10-21 09:47:00','2026-10-21 10:00:00',780,'prolongado',480,'encerrado',4,13),(21,'2026-11-05 09:48:30','2026-11-05 10:00:00',690,'atencao',0,'encerrado',4,14),(22,'2026-11-20 09:46:30','2026-11-20 10:00:00',810,'prolongado',90,'encerrado',4,14),(153,'2026-11-30 00:01:30','2026-11-30 00:15:00',810,'prolongado',60,'encerrado',4,15),(202,'2026-12-01 18:12:11','2026-12-01 18:24:11',720,'atencao',0,'encerrado',4,15),(23,'2026-10-06 09:53:00','2026-10-06 10:00:00',420,'prolongado',120,'encerrado',5,16),(24,'2026-10-21 09:51:00','2026-10-21 10:00:00',540,'prolongado',240,'encerrado',5,16),(25,'2026-11-05 09:52:30','2026-11-05 10:00:00',450,'atencao',0,'encerrado',5,17),(26,'2026-11-20 09:50:30','2026-11-20 10:00:00',570,'prolongado',90,'encerrado',5,17),(154,'2026-11-30 00:06:30','2026-11-30 00:15:00',510,'atencao',0,'encerrado',5,18),(203,'2026-12-01 18:17:11','2026-12-01 18:25:11',480,'atencao',0,'encerrado',5,18),(27,'2026-10-06 09:52:00','2026-10-06 10:00:00',480,'prolongado',180,'encerrado',6,19),(28,'2026-10-21 09:50:00','2026-10-21 10:00:00',600,'prolongado',300,'encerrado',6,19),(29,'2026-11-05 09:51:30','2026-11-05 10:00:00',510,'atencao',0,'encerrado',6,20),(30,'2026-11-20 09:49:30','2026-11-20 10:00:00',630,'prolongado',90,'encerrado',6,20),(155,'2026-11-30 00:09:30','2026-11-30 00:15:00',330,'normal',0,'encerrado',6,21),(204,'2026-12-01 18:22:11','2026-12-01 18:26:11',240,'normal',0,'encerrado',6,21),(31,'2026-11-20 09:56:00','2026-11-20 10:00:00',240,'atencao',0,'encerrado',7,22),(156,'2026-11-30 00:09:00','2026-11-30 00:15:00',360,'prolongado',60,'encerrado',7,22),(205,'2026-12-01 18:23:11','2026-12-01 18:27:11',240,'atencao',0,'encerrado',7,22),(32,'2026-11-20 09:56:00','2026-11-20 10:00:00',240,'atencao',0,'encerrado',8,23),(157,'2026-11-30 00:10:00','2026-11-30 00:15:00',300,'atencao',0,'encerrado',8,23),(33,'2026-11-20 09:56:00','2026-11-20 10:00:00',240,'atencao',0,'encerrado',9,24),(158,'2026-11-30 00:12:59','2026-11-30 00:15:00',121,'atencao',0,'encerrado',9,24),(34,'2026-08-06 09:53:00','2026-08-06 10:00:00',420,'prolongado',120,'encerrado',10,25),(35,'2026-08-21 09:51:00','2026-08-21 10:00:00',540,'prolongado',240,'encerrado',10,25),(36,'2026-09-05 09:52:30','2026-09-05 10:00:00',450,'atencao',0,'encerrado',10,26),(37,'2026-09-20 09:50:30','2026-09-20 10:00:00',570,'prolongado',90,'encerrado',10,26),(38,'2026-10-05 09:52:00','2026-10-05 10:00:00',480,'atencao',0,'encerrado',10,27),(39,'2026-10-20 09:50:00','2026-10-20 10:00:00',600,'prolongado',90,'encerrado',10,27),(40,'2026-11-04 09:51:30','2026-11-04 10:00:00',510,'atencao',0,'encerrado',10,28),(41,'2026-11-19 09:49:30','2026-11-19 10:00:00',630,'prolongado',90,'encerrado',10,28),(159,'2026-11-30 00:02:00','2026-11-30 00:15:00',780,'atencao',0,'encerrado',10,92),(172,'2026-11-29 23:57:00','2026-11-30 00:01:00',240,'normal',0,'encerrado',10,92),(173,'2026-11-30 00:21:00','2026-11-30 00:30:00',540,'normal',0,'encerrado',10,92),(174,'2026-11-30 00:47:00','2026-11-30 01:00:00',780,'atencao',0,'encerrado',10,92),(181,'2026-12-01 17:45:11','2026-12-01 18:03:11',1080,'prolongado',180,'encerrado',10,92),(194,'2026-12-01 18:10:11','2026-12-01 18:16:11',360,'normal',0,'encerrado',10,92),(42,'2026-08-06 09:52:00','2026-08-06 10:00:00',480,'prolongado',180,'encerrado',11,31),(43,'2026-08-21 09:50:00','2026-08-21 10:00:00',600,'prolongado',300,'encerrado',11,31),(44,'2026-09-05 09:51:30','2026-09-05 10:00:00',510,'atencao',0,'encerrado',11,32),(45,'2026-09-20 09:49:30','2026-09-20 10:00:00',630,'prolongado',90,'encerrado',11,32),(46,'2026-10-05 09:51:00','2026-10-05 10:00:00',540,'atencao',0,'encerrado',11,33),(47,'2026-10-20 09:49:00','2026-10-20 10:00:00',660,'prolongado',90,'encerrado',11,33),(48,'2026-11-04 09:50:30','2026-11-04 10:00:00',570,'atencao',0,'encerrado',11,34),(49,'2026-11-19 09:48:30','2026-11-19 10:00:00',690,'prolongado',90,'encerrado',11,34),(50,'2026-11-29 09:56:00','2026-11-29 10:00:00',240,'normal',0,'encerrado',11,35),(160,'2026-11-30 00:04:30','2026-11-30 00:15:00',630,'atencao',0,'encerrado',11,35),(182,'2026-12-01 17:51:11','2026-12-01 18:04:11',780,'prolongado',150,'encerrado',11,35),(195,'2026-12-01 18:12:11','2026-12-01 18:17:11',300,'normal',0,'encerrado',11,35),(51,'2026-08-06 09:51:00','2026-08-06 10:00:00',540,'prolongado',240,'encerrado',12,36),(52,'2026-08-21 09:49:00','2026-08-21 10:00:00',660,'prolongado',360,'encerrado',12,36),(53,'2026-09-05 09:50:30','2026-09-05 10:00:00',570,'atencao',0,'encerrado',12,37),(54,'2026-09-20 09:48:30','2026-09-20 10:00:00',690,'prolongado',90,'encerrado',12,37),(55,'2026-10-05 09:50:00','2026-10-05 10:00:00',600,'atencao',0,'encerrado',12,38),(56,'2026-10-20 09:48:00','2026-10-20 10:00:00',720,'prolongado',90,'encerrado',12,38),(57,'2026-11-04 09:49:30','2026-11-04 10:00:00',630,'atencao',0,'encerrado',12,39),(58,'2026-11-19 09:47:30','2026-11-19 10:00:00',750,'prolongado',90,'encerrado',12,39),(59,'2026-11-29 09:56:00','2026-11-29 10:00:00',240,'normal',0,'encerrado',12,40),(161,'2026-11-30 00:07:30','2026-11-30 00:15:00',450,'normal',0,'encerrado',12,40),(183,'2026-12-01 17:50:11','2026-12-01 18:05:11',900,'prolongado',210,'encerrado',12,40),(196,'2026-12-01 18:12:11','2026-12-01 18:18:11',360,'normal',0,'encerrado',12,40),(60,'2026-08-06 09:50:00','2026-08-06 10:00:00',600,'prolongado',300,'encerrado',13,41),(61,'2026-08-21 09:48:00','2026-08-21 10:00:00',720,'prolongado',420,'encerrado',13,41),(62,'2026-09-05 09:49:30','2026-09-05 10:00:00',630,'atencao',0,'encerrado',13,42),(63,'2026-09-20 09:47:30','2026-09-20 10:00:00',750,'prolongado',90,'encerrado',13,42),(64,'2026-10-05 09:49:00','2026-10-05 10:00:00',660,'atencao',0,'encerrado',13,43),(65,'2026-10-20 09:47:00','2026-10-20 10:00:00',780,'prolongado',90,'encerrado',13,43),(66,'2026-11-04 09:48:30','2026-11-04 10:00:00',690,'atencao',0,'encerrado',13,44),(67,'2026-11-19 09:46:30','2026-11-19 10:00:00',810,'prolongado',90,'encerrado',13,44),(68,'2026-11-29 09:56:00','2026-11-29 10:00:00',240,'normal',0,'encerrado',13,45),(162,'2026-11-30 00:01:30','2026-11-30 00:15:00',810,'prolongado',60,'encerrado',13,45),(184,'2026-12-01 17:50:11','2026-12-01 18:06:11',960,'prolongado',210,'encerrado',13,45),(197,'2026-12-01 18:12:11','2026-12-01 18:19:11',420,'normal',0,'encerrado',13,45),(69,'2026-08-06 09:49:00','2026-08-06 10:00:00',660,'prolongado',360,'encerrado',14,46),(70,'2026-08-21 09:47:00','2026-08-21 10:00:00',780,'prolongado',480,'encerrado',14,46),(71,'2026-09-05 09:48:30','2026-09-05 10:00:00',690,'atencao',0,'encerrado',14,47),(72,'2026-09-20 09:46:30','2026-09-20 10:00:00',810,'prolongado',90,'encerrado',14,47),(73,'2026-10-05 09:48:00','2026-10-05 10:00:00',720,'atencao',0,'encerrado',14,48),(74,'2026-10-20 09:46:00','2026-10-20 10:00:00',840,'prolongado',90,'encerrado',14,48),(75,'2026-11-04 09:47:30','2026-11-04 10:00:00',750,'atencao',0,'encerrado',14,49),(76,'2026-11-19 09:45:30','2026-11-19 10:00:00',870,'prolongado',90,'encerrado',14,49),(77,'2026-11-29 09:56:00','2026-11-29 10:00:00',240,'normal',0,'encerrado',14,50),(163,'2026-11-30 00:01:30','2026-11-30 00:15:00',810,'atencao',0,'encerrado',14,50),(185,'2026-12-01 17:50:11','2026-12-01 18:07:11',1020,'prolongado',210,'encerrado',14,50),(78,'2026-08-06 09:53:00','2026-08-06 10:00:00',420,'prolongado',120,'encerrado',15,51),(79,'2026-08-21 09:51:00','2026-08-21 10:00:00',540,'prolongado',240,'encerrado',15,51),(80,'2026-09-05 09:52:30','2026-09-05 10:00:00',450,'atencao',0,'encerrado',15,52),(81,'2026-09-20 09:50:30','2026-09-20 10:00:00',570,'prolongado',90,'encerrado',15,52),(82,'2026-10-05 09:52:00','2026-10-05 10:00:00',480,'atencao',0,'encerrado',15,53),(83,'2026-10-20 09:50:00','2026-10-20 10:00:00',600,'prolongado',90,'encerrado',15,53),(84,'2026-11-04 09:51:30','2026-11-04 10:00:00',510,'atencao',0,'encerrado',15,54),(85,'2026-11-19 09:49:30','2026-11-19 10:00:00',630,'prolongado',90,'encerrado',15,54),(86,'2026-11-29 09:56:00','2026-11-29 10:00:00',240,'normal',0,'encerrado',15,55),(164,'2026-11-30 00:09:30','2026-11-30 00:15:00',330,'normal',0,'encerrado',15,55),(186,'2026-12-01 17:56:11','2026-12-01 18:08:11',720,'prolongado',150,'encerrado',15,55),(87,'2026-08-06 09:52:00','2026-08-06 10:00:00',480,'prolongado',180,'encerrado',16,56),(88,'2026-08-21 09:50:00','2026-08-21 10:00:00',600,'prolongado',300,'encerrado',16,56),(89,'2026-09-05 09:51:30','2026-09-05 10:00:00',510,'atencao',0,'encerrado',16,57),(90,'2026-09-20 09:49:30','2026-09-20 10:00:00',630,'prolongado',90,'encerrado',16,57),(91,'2026-10-05 09:51:00','2026-10-05 10:00:00',540,'atencao',0,'encerrado',16,58),(92,'2026-10-20 09:49:00','2026-10-20 10:00:00',660,'prolongado',90,'encerrado',16,58),(93,'2026-11-04 09:50:30','2026-11-04 10:00:00',570,'atencao',0,'encerrado',16,59),(94,'2026-11-19 09:48:30','2026-11-19 10:00:00',690,'prolongado',90,'encerrado',16,59),(95,'2026-11-29 09:56:00','2026-11-29 10:00:00',240,'normal',0,'encerrado',16,60),(165,'2026-11-30 00:03:30','2026-11-30 00:15:00',690,'normal',0,'encerrado',16,91),(187,'2026-12-01 17:49:11','2026-12-01 18:09:11',1200,'prolongado',300,'encerrado',16,91),(198,'2026-12-01 18:12:11','2026-12-01 18:20:11',480,'normal',0,'encerrado',16,91),(96,'2026-08-06 09:51:00','2026-08-06 10:00:00',540,'prolongado',240,'encerrado',17,61),(97,'2026-08-21 09:49:00','2026-08-21 10:00:00',660,'prolongado',360,'encerrado',17,61),(98,'2026-09-05 09:50:30','2026-09-05 10:00:00',570,'atencao',0,'encerrado',17,62),(99,'2026-09-20 09:48:30','2026-09-20 10:00:00',690,'prolongado',90,'encerrado',17,62),(100,'2026-10-05 09:50:00','2026-10-05 10:00:00',600,'atencao',0,'encerrado',17,63),(101,'2026-10-20 09:48:00','2026-10-20 10:00:00',720,'prolongado',90,'encerrado',17,63),(102,'2026-11-04 09:49:30','2026-11-04 10:00:00',630,'atencao',0,'encerrado',17,64),(103,'2026-11-19 09:47:30','2026-11-19 10:00:00',750,'prolongado',90,'encerrado',17,64),(104,'2026-11-29 09:56:00','2026-11-29 10:00:00',240,'normal',0,'encerrado',17,65),(166,'2026-11-30 00:03:30','2026-11-30 00:15:00',690,'atencao',0,'encerrado',17,65),(188,'2026-12-01 17:59:11','2026-12-01 18:10:11',660,'atencao',0,'encerrado',17,65),(105,'2026-08-06 09:50:00','2026-08-06 10:00:00',600,'prolongado',300,'encerrado',18,66),(106,'2026-08-21 09:48:00','2026-08-21 10:00:00',720,'prolongado',420,'encerrado',18,66),(107,'2026-09-05 09:49:30','2026-09-05 10:00:00',630,'atencao',0,'encerrado',18,67),(108,'2026-09-20 09:47:30','2026-09-20 10:00:00',750,'prolongado',90,'encerrado',18,67),(109,'2026-10-05 09:49:00','2026-10-05 10:00:00',660,'atencao',0,'encerrado',18,68),(110,'2026-10-20 09:47:00','2026-10-20 10:00:00',780,'prolongado',90,'encerrado',18,68),(111,'2026-11-04 09:48:30','2026-11-04 10:00:00',690,'atencao',0,'encerrado',18,69),(112,'2026-11-19 09:46:30','2026-11-19 10:00:00',810,'prolongado',90,'encerrado',18,69),(113,'2026-11-29 09:56:00','2026-11-29 10:00:00',240,'normal',0,'encerrado',18,70),(167,'2026-11-30 00:06:30','2026-11-30 00:15:00',510,'normal',0,'encerrado',18,70),(189,'2026-12-01 17:59:11','2026-12-01 18:11:11',720,'atencao',0,'encerrado',18,70),(114,'2026-08-06 09:49:00','2026-08-06 10:00:00',660,'prolongado',360,'encerrado',19,71),(115,'2026-08-21 09:47:00','2026-08-21 10:00:00',780,'prolongado',480,'encerrado',19,71),(116,'2026-09-05 09:48:30','2026-09-05 10:00:00',690,'atencao',0,'encerrado',19,72),(117,'2026-09-20 09:46:30','2026-09-20 10:00:00',810,'prolongado',90,'encerrado',19,72),(118,'2026-10-05 09:48:00','2026-10-05 10:00:00',720,'atencao',0,'encerrado',19,73),(119,'2026-10-20 09:46:00','2026-10-20 10:00:00',840,'prolongado',90,'encerrado',19,73),(120,'2026-11-04 09:47:30','2026-11-04 10:00:00',750,'atencao',0,'encerrado',19,74),(121,'2026-11-19 09:45:30','2026-11-19 10:00:00',870,'prolongado',90,'encerrado',19,74),(122,'2026-11-29 09:56:00','2026-11-29 10:00:00',240,'normal',0,'encerrado',19,75),(168,'2026-11-30 00:00:30','2026-11-30 00:15:00',870,'prolongado',60,'encerrado',19,75),(190,'2026-12-01 17:59:11','2026-12-01 18:12:11',780,'atencao',0,'encerrado',19,75),(123,'2026-08-06 09:53:00','2026-08-06 10:00:00',420,'prolongado',120,'encerrado',20,76),(124,'2026-08-21 09:51:00','2026-08-21 10:00:00',540,'prolongado',240,'encerrado',20,76),(125,'2026-09-05 09:52:30','2026-09-05 10:00:00',450,'atencao',0,'encerrado',20,77),(126,'2026-09-20 09:50:30','2026-09-20 10:00:00',570,'prolongado',90,'encerrado',20,77),(127,'2026-10-05 09:52:00','2026-10-05 10:00:00',480,'atencao',0,'encerrado',20,78),(128,'2026-10-20 09:50:00','2026-10-20 10:00:00',600,'prolongado',90,'encerrado',20,78),(129,'2026-11-04 09:51:30','2026-11-04 10:00:00',510,'atencao',0,'encerrado',20,79),(130,'2026-11-19 09:49:30','2026-11-19 10:00:00',630,'prolongado',90,'encerrado',20,79),(131,'2026-11-29 09:56:00','2026-11-29 10:00:00',240,'normal',0,'encerrado',20,80),(169,'2026-11-30 00:05:30','2026-11-30 00:15:00',570,'atencao',0,'encerrado',20,80),(191,'2026-12-01 18:04:11','2026-12-01 18:13:11',540,'atencao',0,'encerrado',20,80),(132,'2026-08-06 09:52:00','2026-08-06 10:00:00',480,'prolongado',180,'encerrado',21,81),(133,'2026-08-21 09:50:00','2026-08-21 10:00:00',600,'prolongado',300,'encerrado',21,81),(134,'2026-09-05 09:51:30','2026-09-05 10:00:00',510,'atencao',0,'encerrado',21,82),(135,'2026-09-20 09:49:30','2026-09-20 10:00:00',630,'prolongado',90,'encerrado',21,82),(136,'2026-10-05 09:51:00','2026-10-05 10:00:00',540,'atencao',0,'encerrado',21,83),(137,'2026-10-20 09:49:00','2026-10-20 10:00:00',660,'prolongado',90,'encerrado',21,83),(138,'2026-11-04 09:50:30','2026-11-04 10:00:00',570,'atencao',0,'encerrado',21,84),(139,'2026-11-19 09:48:30','2026-11-19 10:00:00',690,'prolongado',90,'encerrado',21,84),(140,'2026-11-29 09:56:00','2026-11-29 10:00:00',240,'normal',0,'encerrado',21,85),(170,'2026-11-30 00:08:30','2026-11-30 00:15:00',390,'normal',0,'encerrado',21,85),(192,'2026-12-01 18:04:11','2026-12-01 18:14:11',600,'atencao',0,'encerrado',21,85),(141,'2026-08-06 09:51:00','2026-08-06 10:00:00',540,'prolongado',240,'encerrado',22,86),(142,'2026-08-21 09:49:00','2026-08-21 10:00:00',660,'prolongado',360,'encerrado',22,86),(143,'2026-09-05 09:50:30','2026-09-05 10:00:00',570,'atencao',0,'encerrado',22,87),(144,'2026-09-20 09:48:30','2026-09-20 10:00:00',690,'prolongado',90,'encerrado',22,87),(145,'2026-10-05 09:50:00','2026-10-05 10:00:00',600,'atencao',0,'encerrado',22,88),(146,'2026-10-20 09:48:00','2026-10-20 10:00:00',720,'prolongado',90,'encerrado',22,88),(147,'2026-11-04 09:49:30','2026-11-04 10:00:00',630,'atencao',0,'encerrado',22,89),(148,'2026-11-19 09:47:30','2026-11-19 10:00:00',750,'prolongado',90,'encerrado',22,89),(149,'2026-11-29 09:56:00','2026-11-29 10:00:00',240,'normal',0,'encerrado',22,90),(171,'2026-11-30 00:02:30','2026-11-30 00:15:00',750,'prolongado',60,'encerrado',22,90),(193,'2026-12-01 18:04:11','2026-12-01 18:15:11',660,'atencao',0,'encerrado',22,90);
/*!40000 ALTER TABLE `ocorrencia` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sensor`
--

DROP TABLE IF EXISTS `sensor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sensor` (
  `id` int NOT NULL AUTO_INCREMENT,
  `status_sensor` varchar(20) DEFAULT NULL,
  `data_instalacao` datetime DEFAULT NULL,
  `data_manutencao` datetime DEFAULT NULL,
  `rua` varchar(60) NOT NULL,
  `fk_setor` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_setor` (`fk_setor`),
  CONSTRAINT `sensor_ibfk_1` FOREIGN KEY (`fk_setor`) REFERENCES `setor` (`id`),
  CONSTRAINT `chkStatusSensor` CHECK ((`status_sensor` in (_utf8mb4'ativo',_utf8mb4'inativo',_utf8mb4'manutenção')))
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sensor`
--

LOCK TABLES `sensor` WRITE;
/*!40000 ALTER TABLE `sensor` DISABLE KEYS */;
INSERT INTO `sensor` VALUES (1,'ativo','2026-09-01 00:00:00',NULL,'Rua 01',1),(2,'ativo','2026-09-01 00:00:00',NULL,'Rua 01',2),(3,'ativo','2026-09-01 00:00:00',NULL,'Rua 01',3),(4,'ativo','2026-10-01 00:00:00',NULL,'Rua 01',4),(5,'ativo','2026-10-01 00:00:00',NULL,'Rua 01',5),(6,'ativo','2026-10-01 00:00:00',NULL,'Rua 01',6),(7,'ativo','2026-11-20 00:00:00',NULL,'Rua 01',7),(8,'ativo','2026-11-20 00:00:00',NULL,'Rua 01',8),(9,'ativo','2026-11-20 00:00:00',NULL,'Rua 01',9),(10,'ativo','2026-08-01 00:00:00',NULL,'Rua 01',10),(11,'ativo','2026-08-01 00:00:00',NULL,'Rua 01',11),(12,'ativo','2026-08-01 00:00:00',NULL,'Rua 01',12),(13,'ativo','2026-08-01 00:00:00',NULL,'Rua 01',13),(14,'ativo','2026-08-01 00:00:00',NULL,'Rua 01',14),(15,'ativo','2026-08-01 00:00:00',NULL,'Rua 01',15),(16,'ativo','2026-08-01 00:00:00',NULL,'Rua 01',16),(17,'ativo','2026-08-01 00:00:00',NULL,'Rua 01',17),(18,'ativo','2026-08-01 00:00:00',NULL,'Rua 01',18),(19,'ativo','2026-08-01 00:00:00',NULL,'Rua 01',19),(20,'ativo','2026-08-01 00:00:00',NULL,'Rua 01',20),(21,'ativo','2026-08-01 00:00:00',NULL,'Rua 01',21),(22,'ativo','2026-08-01 00:00:00',NULL,'Rua 01',22);
/*!40000 ALTER TABLE `sensor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `setor`
--

DROP TABLE IF EXISTS `setor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `setor` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(70) DEFAULT NULL,
  `descricao` varchar(255) DEFAULT NULL,
  `ativo` tinyint DEFAULT '1',
  `fk_empresa` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_empresa` (`fk_empresa`),
  CONSTRAINT `setor_ibfk_1` FOREIGN KEY (`fk_empresa`) REFERENCES `empresa` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `setor`
--

LOCK TABLES `setor` WRITE;
/*!40000 ALTER TABLE `setor` DISABLE KEYS */;
INSERT INTO `setor` VALUES (1,'Bebidas','Setor de bebidas gerais',1,2),(2,'Alimentos','Setor de alimentos não perecíveis',1,2),(3,'Limpeza','Setor de produtos de limpeza',1,2),(4,'Bebidas','Setor de bebidas gerais',1,3),(5,'Alimentos','Setor de alimentos não perecíveis',1,3),(6,'Limpeza','Setor de produtos de limpeza',1,3),(7,'Bebidas','Setor de bebidas gerais',1,4),(8,'Alimentos','Setor de alimentos não perecíveis',1,4),(9,'Limpeza','Setor de produtos de limpeza',1,4),(10,'Retirada','Setor de logística',1,1),(11,'Confeitaria','Setor de padaria',1,1),(12,'Peixaria','Setor de peixe fresco',1,1),(13,'Mercearia','Setor geral',1,1),(14,'Recebidos','Setor de recebimento',1,1),(15,'Expedição','Setor de expedição',1,1),(16,'Açougue','Setor de carnes',1,1),(17,'Petshop','Setor de produtos para pets',1,1),(18,'Doces','Setor de doces',1,1),(19,'Vestuário','Setor de roupas',1,1),(20,'Eletroeletrônicos','Setor de eletrônicos',1,1),(21,'Rotisseria','Setor de pratos prontos',1,1),(22,'Bazar','Setor de variedades',1,1),(25,'Bebidas',NULL,1,6),(26,'Higiene',NULL,1,6),(27,'Mercearia',NULL,1,6);
/*!40000 ALTER TABLE `setor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuario`
--

DROP TABLE IF EXISTS `usuario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuario` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(70) DEFAULT NULL,
  `email` varchar(70) DEFAULT NULL,
  `senha` varchar(45) DEFAULT NULL,
  `tipo_usuario` varchar(45) DEFAULT NULL,
  `fk_empresa` int NOT NULL,
  PRIMARY KEY (`fk_empresa`,`id`),
  UNIQUE KEY `email` (`email`),
  KEY `id` (`id`),
  CONSTRAINT `usuario_ibfk_1` FOREIGN KEY (`fk_empresa`) REFERENCES `empresa` (`id`),
  CONSTRAINT `chTipo_usuario` CHECK ((`tipo_usuario` in (_utf8mb4'adm',_utf8mb4'comum')))
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuario`
--

LOCK TABLES `usuario` WRITE;
/*!40000 ALTER TABLE `usuario` DISABLE KEYS */;
INSERT INTO `usuario` VALUES (1,'Ademir Golçalves','adm@fluxlog.com','Admfluxlog@1','adm',1),(5,'Gerente Teste','gerente.teste@fluxlog.com','Gerente@123','adm',1),(2,'Raphael Siqueira','gestor1@fluxlog.com','Gestorfluxlog@1','comum',2),(3,'Miguel Silva','gestor2@fluxlog.com','Gestorfluxlog@2','comum',3),(4,'Lucas Oliveira','gestor3@fluxlog.com','Gestorfluxlog@3','comum',4),(6,'Gestor Teste','gestor.teste@fluxlog.com','Gestor@123','comum',6);
/*!40000 ALTER TABLE `usuario` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-01 18:37:42
