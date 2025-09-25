unlock tables;
drop database  if exists academia10;
CREATE DATABASE  IF NOT EXISTS `academia10` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `academia10`;
-- MySQL dump 10.13  Distrib 8.0.31, for Win64 (x86_64)
--
-- Host: localhost    Database: academia10
-- ------------------------------------------------------
-- Server version	8.0.31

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
-- Table structure for table `administrador`
--

DROP TABLE IF EXISTS `administrador`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `administrador` (
  `usuario` varchar(50) DEFAULT NULL,
  `senha` varchar(50) DEFAULT NULL,
  `idfuncionario` int NOT NULL,
  PRIMARY KEY  `idfuncionario` (`idfuncionario`),
  CONSTRAINT `administrador_ibfk_1` FOREIGN KEY (`idfuncionario`) REFERENCES `funcionario` (`IdFuncionario`) on delete cascade
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `administrador`
--

LOCK TABLES `administrador` WRITE;
/*!40000 ALTER TABLE `administrador` DISABLE KEYS */;
INSERT INTO `administrador` VALUES ('junialemos','cachorro2',1),('junialemos','cachorro2',2);
/*!40000 ALTER TABLE `administrador` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cliente`
--

DROP TABLE IF EXISTS `cliente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cliente` (
  `IdCliente` int NOT NULL AUTO_INCREMENT,
  `Nome` varchar(50) DEFAULT NULL,
  `Telefone` varchar(50) DEFAULT NULL,
  `Mensalidade` int DEFAULT NULL,
  PRIMARY KEY (`IdCliente`) 
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cliente`
--

LOCK TABLES `cliente` WRITE;
/*!40000 ALTER TABLE `cliente` DISABLE KEYS */;
INSERT INTO `cliente` VALUES (1,'Ricardo Sales','+5533988987654',70),(2,'Bananinha2','+5533988342376',12),(3,'Geralt De Rivia','+5533988094587',60),(4,'Lionel Messi','+55339657567',55),(5,'Penaldo','+5533988128745',70),(6,'Neymar Jr','+5533988090945',70),(7,'Ciro Gomes','+5533988152676',55),(8,'Tico Santa Cruz','+5533988185643',45),(9,'Edu Jr','+5533988143267',70),(10,'Luiz Suarez','+5533988126487',55),(11,'Andres Iniesta','+5533988237648',55),(12,'Karim Benzema','+5533988127634',70),(13,'Arturo Vidal','+5533988098743',70),(14,'Ter Stegen','+5533988163478',70),(15,'Daniel Alves','+5533988347512',70),(16,'Felipe Luiz','+5533988235432',65),(17,'Mohamed Salah','+5533988239876',45),(18,'Rivaldo','+5533988232578',75),(19,'Tostão','+5533988231542',55),(20,'Gerrard Pique','+5533988238643',60);
/*!40000 ALTER TABLE `cliente` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `conjunto_equipamento`
--

DROP TABLE IF EXISTS `conjunto_equipamento`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `conjunto_equipamento` (
  `idconjunto_equipamento` int NOT NULL AUTO_INCREMENT,
  `idEquipamento` int NOT NULL,
  `series` int NOT NULL,
  `repeticoes` int NOT NULL,
  PRIMARY KEY (`idconjunto_equipamento`),
  KEY `idEquipamento` (`idEquipamento`),
  CONSTRAINT `conjunto_equipamento_ibfk_1` FOREIGN KEY (`idEquipamento`) REFERENCES `equipamento` (`IdEquipamento`) on delete cascade
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `conjunto_equipamento`
--

LOCK TABLES `conjunto_equipamento` WRITE;
/*!40000 ALTER TABLE `conjunto_equipamento` DISABLE KEYS */;
INSERT INTO `conjunto_equipamento` VALUES (1,1,3,10),(2,2,4,15),(3,3,3,12),(4,4,4,16),(5,5,3,15),(6,6,3,6),(7,7,3,8),(8,8,4,8),(9,9,3,12),(10,10,4,15),(11,11,4,12),(12,12,4,16),(13,13,4,12),(14,14,3,15),(15,15,4,12),(16,16,3,12),(17,17,4,10),(18,18,3,15),(19,19,4,12),(20,20,3,10),(21,21,10,13),(22,30,22,22),(24,22,12,12);
/*!40000 ALTER TABLE `conjunto_equipamento` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `equipamento`
--

DROP TABLE IF EXISTS `equipamento`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `equipamento` (
  `IdEquipamento` int NOT NULL AUTO_INCREMENT,
  `Quantidade` int DEFAULT NULL,
  `Nome` varchar(100) DEFAULT NULL,
  `Peso` double DEFAULT NULL,
  PRIMARY KEY (`IdEquipamento`)
) ENGINE=InnoDB AUTO_INCREMENT=35 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `equipamento`
--

LOCK TABLES `equipamento` WRITE;
/*!40000 ALTER TABLE `equipamento` DISABLE KEYS */;
INSERT INTO `equipamento` VALUES (1,4,'Peck-Deck',150),(2,2,'Leg-Press',15),(3,8,'Esteira',22),(4,3,'Maquina Agachamento',15),(5,15,'Remada Sentado',22),(6,3,'Biceps Tronco',54),(7,4,'Supino Sentado',12),(8,4,'Supino Declinado',15),(9,8,'Bicicleta',10),(10,2,'Maquina Extensora',34),(11,2,'Flexora',7),(12,3,'Panturrilha',151),(13,3,'Cros-Over',34),(14,2,'Scott Biceps',34),(15,4,'Maquina de corda',13),(16,3,'Scott Ombros',15),(17,3,'Maquina Cruxifixo',14),(18,1,'Scott Testa',16),(19,4,'Maquina flexão',33),(20,6,'Remador',150),(21,30,'Natan',10),(22,10,'Natan',65),(30,555,'gsrhbsr',55);
/*!40000 ALTER TABLE `equipamento` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fichadetreino`
--

DROP TABLE IF EXISTS `fichadetreino`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fichadetreino` (
  `TipoDeTreino` varchar(30) DEFAULT NULL,
  `IdFicha` int NOT NULL AUTO_INCREMENT,
  `IdFuncionario` int NOT NULL,
  `IdCliente` int NOT NULL,
  `idconjunto_equipamento` int NOT NULL,
  `IdModalidade` int NOT NULL,
  PRIMARY KEY (`IdFicha`),
  KEY `IdCliente` (`IdCliente`),
  KEY `IdFuncionario` (`IdFuncionario`),
  KEY `idconjunto_equipamento` (`idconjunto_equipamento`),
  KEY `IdModalidade` (`IdModalidade`),
  CONSTRAINT `fichadetreino_ibfk_1` FOREIGN KEY (`IdCliente`) REFERENCES `cliente` (`IdCliente`) on delete cascade,
  CONSTRAINT `fichadetreino_ibfk_2` FOREIGN KEY (`IdFuncionario`) REFERENCES `funcionario` (`IdFuncionario`) on delete cascade,
  CONSTRAINT `fichadetreino_ibfk_3` FOREIGN KEY (`idconjunto_equipamento`) REFERENCES `conjunto_equipamento` (`idconjunto_equipamento`)on delete cascade,
  CONSTRAINT `fichadetreino_ibfk_4` FOREIGN KEY (`IdModalidade`) REFERENCES `modalidade` (`IdModalidade`) on delete cascade
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fichadetreino`
--

LOCK TABLES `fichadetreino` WRITE;
/*!40000 ALTER TABLE `fichadetreino` DISABLE KEYS */;
INSERT INTO `fichadetreino` VALUES ('FORÇA',1,1,1,1,1),('Frvieo',2,1,1,1,1),('fegvgf',3,2,2,2,2),('erfggrnt',4,1,1,1,1),('erwger',5,1,1,1,1),('eefbbvdf',6,1,1,1,1);
/*!40000 ALTER TABLE `fichadetreino` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `funcionario`
--

DROP TABLE IF EXISTS `funcionario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `funcionario` (
  `IdFuncionario` int NOT NULL AUTO_INCREMENT,
  `Nome` varchar(100) DEFAULT NULL,
  `Salario` int DEFAULT NULL,
  `HorasSemanais` varchar(5) DEFAULT NULL,
  `NumAlunos` int DEFAULT NULL,
  PRIMARY KEY (`IdFuncionario`)
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `funcionario`
--

LOCK TABLES `funcionario` WRITE;
/*!40000 ALTER TABLE `funcionario` DISABLE KEYS */;
INSERT INTO `funcionario` VALUES (1,'Nikolas Ferreira',1550,'45',60),(2,'Eduardo Bolsonaro',1130,'45',70),(3,'Felipe Moura',1243,'45',30),(4,'Daniel Alves',2346,'45',45),(5,'Romeu Lukaku',6432,'45',65),(6,'Alex Sanchez',1234,'45',34),(7,'Lautaro Martins',1643,'45',44),(8,'Marcos Assunção',1112,'45',62),(9,'Mané Garrincha',5432,'45',20),(10,'Ronaldo Fenomeno',4321,'45',32),(11,'Luiz Figo',5456,'45',43),(12,'Zinedine Zidane',3214,'45',14),(13,'Kaká',5432,'45',43),(14,'Robinho',1500,'45',10),(15,'Kyllian Mbappe',1500,'45',15),(16,'Donaruma',1500,'45',43),(17,'Courtuais',1500,'45',54),(18,'Mertens',4321,'45',41),(19,'Florentino Perez',2342,'45',10),(20,'Luiz Henrique',1543,'45',54),(21,'Natan',50,'10',NULL),(22,'Cristiano Penaldo',10,'40',NULL);
/*!40000 ALTER TABLE `funcionario` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `modalidade`
--

DROP TABLE IF EXISTS `modalidade`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
	CREATE TABLE `modalidade` (
	  `IdModalidade` int NOT NULL AUTO_INCREMENT,
	  `NomeDaModalidade` varchar(30) DEFAULT NULL,
	  `Tipo` varchar(30) DEFAULT NULL,
	  `QTDdias` int DEFAULT NULL,
	  `NmrAlunos` int DEFAULT NULL,
	  PRIMARY KEY (`IdModalidade`)
	) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `modalidade`
--

LOCK TABLES `modalidade` WRITE;
/*!40000 ALTER TABLE `modalidade` DISABLE KEYS */;
INSERT INTO `modalidade` VALUES (1,'Boxe','arte marcial',3,3),(2,'Jiu Jitsu','arte marcial',3,5),(3,'Judo','arte marcial',3,5),(4,'Karatê','arte rucial',3,20),(5,'UFC','arte marcial',3,5),(6,'Muay Thay','arte marcial',3,8),(7,'Zumba','dança',3,9),(8,'Forró','dança',3,11),(9,'Funk','dança',3,8),(10,'FitDance','dança',3,10),(11,'Futebol','Esporte competitivo',3,11),(12,'Basquete','Esporte competitivo',3,11),(13,'Queimada','Esporte competitivo',3,13),(14,'Natação','Esporte competitivo',3,15),(15,'Volei','Esporte competitivo',3,7),(16,'Randball','Esporte competitivo',3,3),(17,'Corrida','Esporte competitivo',3,7),(18,'Salto em altura','Esporte competitivo',3,8),(19,'Ciclismo','Esporte competitivo',3,9),(20,'Tênis','Esporte competitivo',3,10);
/*!40000 ALTER TABLE `modalidade` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `modalidade_info`
--

DROP TABLE IF EXISTS `modalidade_info`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `modalidade_info` (
  `idmodalidade_info` int NOT NULL AUTO_INCREMENT,
  `idmodalidade` int NOT NULL,
  `idcliente` int NOT NULL,
  `idFuncionario` int NOT NULL,
  PRIMARY KEY (`idmodalidade_info`),
  KEY `idcliente` (`idcliente`),
  KEY `idFuncionario` (`idFuncionario`),
  KEY `idmodalidade` (`idmodalidade`),
  CONSTRAINT `modalidade_info_ibfk_1` FOREIGN KEY (`idcliente`) REFERENCES `cliente` (`IdCliente`) on delete cascade,
  CONSTRAINT `modalidade_info_ibfk_2` FOREIGN KEY (`idFuncionario`) REFERENCES `funcionario` (`IdFuncionario`) on delete cascade,
  CONSTRAINT `modalidade_info_ibfk_3` FOREIGN KEY (`idmodalidade`) REFERENCES `modalidade` (`IdModalidade`) on delete cascade
) ENGINE=InnoDB AUTO_INCREMENT=41 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

CREATE TABLE produto (
  idproduto integer auto_increment primary key,
  nome varchar(100),
  descricao varchar(100),
  preco decimal (10,2),
  quantidade integer
);

INSERT INTO produto (nome, descricao, preco, quantidade)
VALUES
    ('Esteira Ergométrica', 'Equipamento para cardio, ideal para aquecimento e queima de calorias', 1500.00, 10),
    ('Bicicleta Ergométrica', 'Equipamento para cardio, baixo impacto nas articulações, ajuda no condicionamento', 1200.00, 8),
    ('Barra de Peso', 'Equipamento para treino de levantamento de peso e hipertrofia', 80.00, 20),
    ('Bola de Exercício', 'Utilizada para melhorar o equilíbrio, flexibilidade e fortalecer o core', 25.00, 30),
    ('Whey Protein', 'Suplemento proteico para recuperação muscular, sabor baunilha', 80.00, 50),
    ('BCAA', 'Suplemento de aminoácidos de cadeia ramificada para redução de fadiga', 45.00, 40);

CREATE TABLE venda (
	idvenda integer auto_increment primary key,
	situacao boolean,
	datavenda datetime,
	totalvenda decimal (10,2),
	IdFuncionario integer,
	Idcliente integer,
	constraint FK_Clienteee FOREIGN KEY (idCliente) REFERENCES cliente(IdCliente) on delete cascade,
    constraint FK_Funcionariooo FOREIGN KEY (IdFuncionario) REFERENCES funcionario(IdFuncionario) on delete cascade
);
CREATE TABLE itemvenda (
	iditemVenda integer auto_increment primary key,
	vendaid integer,
	produtoid integer,
	quantidade integer,
	subtotal decimal (10,2),
    constraint FK_VendaasID FOREIGN KEY (vendaid) REFERENCES venda(idvenda) on delete cascade,
    constraint FK_ProdutssItemVendaa FOREIGN KEY (produtoid) REFERENCES produto(idproduto) on delete cascade
); 
--
-- Dumping data for table `modalidade_info`
--

LOCK TABLES `modalidade_info` WRITE;
/*!40000 ALTER TABLE `modalidade_info` DISABLE KEYS */;
INSERT INTO `modalidade_info` VALUES (1,20,15,3),(2,19,10,2),(3,18,12,1),(4,17,2,20),(5,16,3,19),(6,15,5,18),(7,14,7,17),(8,13,9,10),(9,12,20,9),(10,11,13,8),(11,10,14,4),(12,9,17,5),(13,8,19,6),(14,7,8,11),(15,6,1,12),(16,5,11,13),(17,4,18,14),(18,3,4,16),(19,2,6,15),(20,1,16,7),(21,20,15,3),(22,19,10,2),(23,18,12,1),(24,17,2,20),(25,16,3,19),(26,15,5,18),(27,14,7,17),(28,13,9,10),(29,12,20,9),(30,11,13,8),(31,10,14,4),(32,9,17,5),(33,8,19,6),(34,7,8,11),(35,6,1,12),(36,5,11,13),(37,4,18,14),(38,3,4,16),(39,2,6,15),(40,1,16,7);
/*!40000 ALTER TABLE `modalidade_info` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;



-- Dump completed on 2022-12-09 21:47:31
--

create table usuario(
id integer auto_increment primary key,
nome varchar(50) not null,
senha varchar(50) not null
);

insert into usuario values (null, 'admin', 'admin');

-- Dumping data for table `modalidade_info`
--
DELIMITER $$

CREATE PROCEDURE `inserir`(IN produto_id INT, IN venda_id INT, IN quantidade INT)
BEGIN
    DECLARE produto_preco DECIMAL(10, 2);
    DECLARE produto_subtotal DECIMAL(10, 2);
    DECLARE venda_total DECIMAL(10, 2);

    SELECT preco INTO produto_preco FROM produto WHERE idproduto = produto_id;
    SET produto_subtotal = quantidade * produto_preco;
    SELECT totalvenda INTO venda_total FROM venda WHERE idvenda = venda_id;
    IF produto_id IN (SELECT produtoid FROM itemvenda WHERE vendaid = venda_id) THEN
        UPDATE itemvenda iv
        SET iv.quantidade = iv.quantidade + quantidade,
            iv.subtotal = iv.subtotal + produto_subtotal
        WHERE iv.produtoid = produto_id AND iv.vendaid = venda_id;
    ELSE
        INSERT INTO itemvenda (vendaid, produtoid, quantidade, subtotal)
        VALUES (venda_id, produto_id, quantidade, produto_subtotal);
        
		UPDATE venda
        SET totalvenda = totalvenda + produto_subtotal
        WHERE idvenda = venda_id;
    END IF;
END $$

DELIMITER ;

-- Dump completed on 2022-12-09 21:47:31
select * from academia10.produto;
