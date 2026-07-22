CREATE DATABASE  IF NOT EXISTS `faculdade` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `faculdade`;
-- MySQL dump 10.13  Distrib 8.0.38, for Win64 (x86_64)
--
-- Host: localhost    Database: faculdade
-- ------------------------------------------------------
-- Server version	8.4.6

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
-- Table structure for table `aluno`
--

DROP TABLE IF EXISTS `aluno`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `aluno` (
  `data_nascimento` date DEFAULT NULL,
  `matricula` varchar(10) NOT NULL,
  `nome` varchar(255) NOT NULL,
  `endereco` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`matricula`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `aluno`
--

LOCK TABLES `aluno` WRITE;
/*!40000 ALTER TABLE `aluno` DISABLE KEYS */;
INSERT INTO `aluno` VALUES ('1999-06-04','2022003241','Diego Martins','Santa Ruth, Rua 6,12'),('2005-03-15','2023003346','Clara Pontes','Centro, Av. João Pinheiro, 69'),('1990-10-12','2023004412','Adriana Silva','Bairro Praia, Rua 10, 45'),('2000-03-01','2024045531','Bruno Costa','Bairro Gabiroba, Rua D.João, 102');
/*!40000 ALTER TABLE `aluno` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `aluno_disc`
--

DROP TABLE IF EXISTS `aluno_disc`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `aluno_disc` (
  `matricula` varchar(10) NOT NULL,
  `nome` varchar(255) NOT NULL,
  PRIMARY KEY (`matricula`,`nome`),
  KEY `nome` (`nome`),
  CONSTRAINT `aluno_disc_ibfk_1` FOREIGN KEY (`matricula`) REFERENCES `aluno` (`matricula`),
  CONSTRAINT `aluno_disc_ibfk_2` FOREIGN KEY (`nome`) REFERENCES `disciplina` (`nome`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `aluno_disc`
--

LOCK TABLES `aluno_disc` WRITE;
/*!40000 ALTER TABLE `aluno_disc` DISABLE KEYS */;
INSERT INTO `aluno_disc` VALUES ('2023003346','Cálculo I'),('2023004412','Cálculo I'),('2022003241','Circuitos I'),('2024045531','Circuitos I'),('2022003241','Lógica de Programação'),('2023004412','Lógica de Programação'),('2024045531','Lógica de Programação');
/*!40000 ALTER TABLE `aluno_disc` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `avaliacao`
--

DROP TABLE IF EXISTS `avaliacao`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `avaliacao` (
  `data_hora` datetime NOT NULL,
  `comentario` text,
  `nota` int DEFAULT NULL,
  `cpf_prof` varchar(11) NOT NULL,
  PRIMARY KEY (`cpf_prof`,`data_hora`),
  CONSTRAINT `avaliacao_ibfk_1` FOREIGN KEY (`cpf_prof`) REFERENCES `professor` (`cpf`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `avaliacao`
--

LOCK TABLES `avaliacao` WRITE;
/*!40000 ALTER TABLE `avaliacao` DISABLE KEYS */;
INSERT INTO `avaliacao` VALUES ('2024-01-15 14:30:00','Bom desempenho',8,'12345678901'),('2024-01-20 10:00:00','Precisa melhorar',7,'12345678901'),('2024-01-18 16:45:00','Excelente aluno',9,'98765432109');
/*!40000 ALTER TABLE `avaliacao` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `contato_prof`
--

DROP TABLE IF EXISTS `contato_prof`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `contato_prof` (
  `id_contato` int NOT NULL AUTO_INCREMENT,
  `cpf_prof` varchar(11) NOT NULL,
  `contato` varchar(14) DEFAULT NULL,
  PRIMARY KEY (`id_contato`),
  UNIQUE KEY `cpf_prof` (`cpf_prof`,`contato`),
  CONSTRAINT `contato_prof_ibfk_1` FOREIGN KEY (`cpf_prof`) REFERENCES `professor` (`cpf`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contato_prof`
--

LOCK TABLES `contato_prof` WRITE;
/*!40000 ALTER TABLE `contato_prof` DISABLE KEYS */;
INSERT INTO `contato_prof` VALUES (2,'12345678901','31 3831-4748'),(1,'12345678901','31 99342-5269');
/*!40000 ALTER TABLE `contato_prof` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `departamento`
--

DROP TABLE IF EXISTS `departamento`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `departamento` (
  `id` int NOT NULL AUTO_INCREMENT,
  `local` varchar(255) DEFAULT NULL,
  `nome` varchar(255) NOT NULL,
  `cpf_prof_chef` varchar(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `cpf_prof_chef` (`cpf_prof_chef`),
  CONSTRAINT `departamento_ibfk_1` FOREIGN KEY (`cpf_prof_chef`) REFERENCES `professor` (`cpf`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `departamento`
--

LOCK TABLES `departamento` WRITE;
/*!40000 ALTER TABLE `departamento` DISABLE KEYS */;
INSERT INTO `departamento` VALUES (1,'Itabira','Instituto de Ciências Tecnológicas','12345678901');
/*!40000 ALTER TABLE `departamento` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `disciplina`
--

DROP TABLE IF EXISTS `disciplina`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `disciplina` (
  `nome` varchar(255) NOT NULL,
  `carga_horaria` int NOT NULL DEFAULT '30',
  `ementa` text,
  `pre_req_disc` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`nome`),
  KEY `pre_req_disc` (`pre_req_disc`),
  CONSTRAINT `disciplina_ibfk_1` FOREIGN KEY (`pre_req_disc`) REFERENCES `disciplina` (`nome`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `disciplina`
--

LOCK TABLES `disciplina` WRITE;
/*!40000 ALTER TABLE `disciplina` DISABLE KEYS */;
INSERT INTO `disciplina` VALUES ('Cálculo I',64,'Funções, derivadas, integrais.',NULL),('Circuitos I',64,'Leis de ohm, teorema de thevénin, teorema das malhas, circuitos RLC. ','Cálculo I'),('Lógica de Programação',64,'C++, Funções, condicional, variaveis laços.',NULL);
/*!40000 ALTER TABLE `disciplina` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prof_disc`
--

DROP TABLE IF EXISTS `prof_disc`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `prof_disc` (
  `cpf_prof` varchar(11) NOT NULL,
  `nome` varchar(255) NOT NULL,
  PRIMARY KEY (`cpf_prof`,`nome`),
  KEY `nome` (`nome`),
  CONSTRAINT `prof_disc_ibfk_1` FOREIGN KEY (`cpf_prof`) REFERENCES `professor` (`cpf`),
  CONSTRAINT `prof_disc_ibfk_2` FOREIGN KEY (`nome`) REFERENCES `disciplina` (`nome`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prof_disc`
--

LOCK TABLES `prof_disc` WRITE;
/*!40000 ALTER TABLE `prof_disc` DISABLE KEYS */;
INSERT INTO `prof_disc` VALUES ('98765432109','Cálculo I'),('12345678901','Circuitos I'),('12345678901','Lógica de Programação');
/*!40000 ALTER TABLE `prof_disc` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `professor`
--

DROP TABLE IF EXISTS `professor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `professor` (
  `inicio_contrato` date DEFAULT NULL,
  `nome` varchar(255) NOT NULL,
  `cpf` varchar(11) NOT NULL,
  `id_dep` int NOT NULL,
  PRIMARY KEY (`cpf`),
  KEY `id_dep` (`id_dep`),
  CONSTRAINT `professor_ibfk_1` FOREIGN KEY (`id_dep`) REFERENCES `departamento` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `professor`
--

LOCK TABLES `professor` WRITE;
/*!40000 ALTER TABLE `professor` DISABLE KEYS */;
INSERT INTO `professor` VALUES ('2020-01-15','Cláudio Marra','12345678901',1),('2021-03-20','Marina Sena','98765432109',1);
/*!40000 ALTER TABLE `professor` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-07-22 15:32:44
