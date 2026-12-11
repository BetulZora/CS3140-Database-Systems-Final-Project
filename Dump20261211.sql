CREATE DATABASE  IF NOT EXISTS `backyardia` /*!40100 DEFAULT CHARACTER SET utf8mb3 */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `backyardia`;
-- MySQL dump 10.13  Distrib 8.0.45, for Win64 (x86_64)
--
-- Host: localhost    Database: backyardia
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
-- Table structure for table `customer`
--

DROP TABLE IF EXISTS `customer`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customer` (
  `phone_number` char(10) NOT NULL,
  `email` varchar(45) NOT NULL,
  `personalnote` varchar(200) NOT NULL,
  `firstcontact` date NOT NULL,
  `wayfound` varchar(45) NOT NULL,
  `people_idpeople` int unsigned NOT NULL,
  `contact_employee` int unsigned DEFAULT NULL,
  `lastorderdate` date DEFAULT NULL,
  PRIMARY KEY (`people_idpeople`),
  KEY `fk_customer_employee1_idx` (`contact_employee`),
  CONSTRAINT `fk_customer_employee1` FOREIGN KEY (`contact_employee`) REFERENCES `employee` (`people_idpeople`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_customer_people` FOREIGN KEY (`people_idpeople`) REFERENCES `people` (`idpeople`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customer`
--

LOCK TABLES `customer` WRITE;
/*!40000 ALTER TABLE `customer` DISABLE KEYS */;
INSERT INTO `customer` VALUES ('3195257628','OwenWilson@giggles.com','brought their daughter','2021-09-11','instagram',13,2,'2023-07-06'),('3191966688','EllaRichardson@giggles.com','was just starting with a garden','2018-10-03','facebook',14,6,'2023-06-07'),('3191589406','AidenJimenez@giggles.com','looking for specific lillies for professional garden','2025-07-06','instagram',15,6,NULL),('3198137373','CamilaSmith@giggles.com','brought their daughter','2021-04-02','google',16,4,'2023-03-11'),('3192913385','EllaMorgan@giggles.com','brought their daughter','2018-09-13','word of mouth',17,4,'2025-11-26'),('3194494121','JohnWilson@giggles.com','looking for specific lillies for professional garden','2025-03-19','instagram',18,3,NULL),('3196267569','SofiaNelson@giggles.com','looking for specific lillies for professional garden','2021-01-20','google',19,5,'2023-12-08'),('3197241173','AnthonyWilliams@giggles.com','was just starting with a garden','2021-11-07','google',20,4,NULL),('3198842629','PaisleyEvans@giggles.com','brought their daughter','2024-10-07','facebook',21,2,'2025-04-01'),('3192670974','LincolnRobinson@giggles.com','was just starting with a garden','2018-08-08','facebook',22,6,'2024-11-14'),('3190472622','NovaRoberts@giggles.com','great person','2021-06-07','facebook',23,5,NULL),('3199384125','PaisleyAdams@giggles.com','brought their daughter','2022-02-13','instagram',24,1,'2024-06-20'),('3191923425','HarperWilliams@giggles.com','looking for specific lillies for professional garden','2019-12-20','facebook',25,5,'2022-03-26'),('3192268452','ThomasSanders@giggles.com','looking for specific lillies for professional garden','2024-08-23','facebook',26,4,'2025-03-08'),('3194387003','DylanEvans@giggles.com','brought their daughter','2018-06-11','word of mouth',27,4,'2021-12-17'),('3194050664','LiamMartin@giggles.com','brought their daughter','2018-05-15','word of mouth',28,1,'2025-11-26'),('3199471064','HarperGarcia@giggles.com','looking for specific lillies for professional garden','2021-10-24','word of mouth',29,3,'2024-10-26'),('3194060434','AmeliaHoward@giggles.com','brought their daughter','2025-10-06','facebook',30,5,'2025-12-10'),('3196503035','CharlotteTorres@giggles.com','was just starting with a garden','2018-09-14','instagram',31,2,'2023-09-07'),('3190872424','ElijahGray@giggles.com','brought their daughter','2020-02-25','instagram',32,6,'2025-09-07'),('3190674634','EmilyMartin@giggles.com','great person','2023-10-24','word of mouth',33,1,'2024-06-13'),('3198047831','AudreyOrtiz@giggles.com','brought their daughter','2019-10-03','word of mouth',34,4,'2025-09-19'),('3197936983','AudreyMendoza@giggles.com','was just starting with a garden','2020-05-22','word of mouth',35,6,'2023-11-28'),('3193938339','SkylarWhite@giggles.com','great person','2022-08-15','word of mouth',36,4,'2025-06-07'),('3199425522','EverlyJones@giggles.com','looking for specific lillies for professional garden','2024-10-10','word of mouth',37,6,'2025-03-09'),('3195851063','JoshuaCox@giggles.com','was just starting with a garden','2024-10-24','facebook',38,6,'2025-12-10'),('3197137474','MayaCarter@giggles.com','looking for specific lillies for professional garden','2025-06-09','word of mouth',39,4,'2025-12-20'),('3192280315','KennedyRogers@giggles.com','looking for specific lillies for professional garden','2020-05-14','word of mouth',40,3,NULL),('3190074912','WyattPhillips@giggles.com','looking for specific lillies for professional garden','2024-08-15','google',41,2,NULL),('3193941172','MadisonCruz@giggles.com','brought their daughter','2018-03-12','instagram',42,5,'2025-08-28'),('3196623051','MilaCox@giggles.com','looking for specific lillies for professional garden','2019-12-18','word of mouth',43,2,'2024-11-20'),('3191441656','GraysonThomas@giggles.com','was just starting with a garden','2022-07-19','instagram',44,5,NULL),('3192083781','GiannaYoung@giggles.com','great person','2024-03-20','google',45,1,'2025-12-09'),('3198291866','EliRamirez@giggles.com','looking for specific lillies for professional garden','2018-08-02','instagram',46,3,NULL),('3198652142','CalebJohnson@giggles.com','great person','2020-06-04','instagram',47,3,NULL),('3194554856','CamilaWilliams@giggles.com','brought their daughter','2025-09-07','facebook',48,1,NULL),('3190142648','JaydenWhite@giggles.com','brought their daughter','2025-12-23','instagram',49,6,NULL),('3194432228','AidenJones@giggles.com','great person','2023-11-03','google',50,4,'2025-08-08'),('3193030789','GenesisRodriguez@giggles.com','great person','2019-12-05','google',51,5,NULL),('3197881497','LincolnClark@giggles.com','looking for specific lillies for professional garden','2023-06-22','google',52,1,'2024-03-19'),('3197814951','NovaJames@giggles.com','great person','2024-03-21','facebook',53,2,'2025-02-28'),('3197280954','RyanMiller@giggles.com','was just starting with a garden','2021-08-23','facebook',54,5,'2025-12-04'),('3192536437','IsabellaGonzalez@giggles.com','looking for specific lillies for professional garden','2024-11-20','word of mouth',55,3,NULL),('3197511446','JoshuaLewis@giggles.com','was just starting with a garden','2022-12-17','facebook',56,5,'2025-09-16'),('3193667164','GraysonJones@giggles.com','looking for specific lillies for professional garden','2025-06-21','word of mouth',57,2,NULL),('3194993394','KennedyGutierrez@giggles.com','brought their daughter','2024-07-06','instagram',58,6,'2025-04-27'),('3191767351','GabrielDiaz@giggles.com','was just starting with a garden','2022-09-04','facebook',59,5,'2025-12-22'),('3191963413','SkylarMorales@giggles.com','looking for specific lillies for professional garden','2018-04-01','word of mouth',60,2,NULL),('3196748838','ScarlettDavis@giggles.com','brought their daughter','2024-05-04','facebook',61,1,NULL),('3190201878','SebastianAllen@giggles.com','looking for specific lillies for professional garden','2020-02-08','google',62,2,NULL),('3194926323','DylanJames@giggles.com','brought their daughter','2018-07-23','word of mouth',63,4,NULL),('3199506624','EmilyDiaz@giggles.com','looking for specific lillies for professional garden','2024-08-26','word of mouth',64,3,'2025-11-14'),('3192363492','CalebMorris@giggles.com','looking for specific lillies for professional garden','2020-07-01','google',65,3,'2025-09-25'),('3199610544','AdrianOrtiz@giggles.com','looking for specific lillies for professional garden','2023-07-13','instagram',66,3,'2025-03-26'),('3190904660','JacobRichardson@giggles.com','great person','2022-09-13','instagram',67,4,NULL),('3197745629','EleanorAnderson@giggles.com','looking for specific lillies for professional garden','2022-12-02','facebook',68,4,NULL),('3190120345','CharlotteJackson@giggles.com','was just starting with a garden','2020-09-23','google',69,6,NULL),('3196836528','AbigailKing@giggles.com','great person','2018-01-16','google',70,6,'2019-05-28'),('3192889718','KennedyLong@giggles.com','brought their daughter','2024-04-01','google',71,2,'2025-07-23'),('3192684688','OliverJackson@giggles.com','great person','2018-01-06','facebook',72,3,NULL),('3193372914','PaisleyCollins@giggles.com','brought their daughter','2020-05-18','google',73,2,'2020-09-02'),('3197289976','AaronHill@giggles.com','brought their daughter','2019-09-25','word of mouth',74,6,NULL),('3195224454','JaydenEvans@giggles.com','looking for specific lillies for professional garden','2018-11-21','google',75,1,'2019-05-16'),('3190042011','JacobPeterson@giggles.com','great person','2024-03-23','facebook',76,6,NULL),('3190305503','LeviMoore@giggles.com','looking for specific lillies for professional garden','2025-01-23','instagram',77,1,'2025-05-14'),('3192455518','TheodoreCook@giggles.com','great person','2024-10-05','word of mouth',78,2,'2025-11-07'),('3191708388','WillowRoss@giggles.com','great person','2020-12-14','word of mouth',79,1,'2025-08-25'),('3199488107','LunaCollins@giggles.com','brought their daughter','2018-09-01','instagram',80,1,'2024-10-05'),('3196469904','ChloeRogers@giggles.com','was just starting with a garden','2025-06-06','word of mouth',81,6,'2025-11-13'),('3196678386','GabrielBrown@giggles.com','brought their daughter','2024-05-25','word of mouth',82,1,NULL),('3194236132','JacksonRamirez@giggles.com','was just starting with a garden','2024-07-25','word of mouth',83,4,NULL),('3196988877','EliChavez@giggles.com','looking for specific lillies for professional garden','2024-03-11','instagram',84,5,'2024-11-04'),('3195607416','ThomasWilliams@giggles.com','looking for specific lillies for professional garden','2021-11-26','google',85,3,NULL),('3196637630','PaisleyAlvarez@giggles.com','was just starting with a garden','2019-11-27','google',86,3,'2023-03-06'),('3195509056','HazelEdwards@giggles.com','great person','2019-01-04','facebook',87,4,'2025-04-22'),('3192847373','DanielOrtiz@giggles.com','brought their daughter','2025-10-13','facebook',88,2,'2025-11-03'),('3199640570','CharlotteKelly@giggles.com','looking for specific lillies for professional garden','2019-05-09','word of mouth',89,6,'2019-09-05'),('3196377126','AuroraWard@giggles.com','was just starting with a garden','2021-10-13','google',90,1,NULL),('3191313131','AdrianLewis@giggles.com','looking for specific lillies for professional garden','2018-11-09','google',91,1,'2022-03-27'),('3196256741','NaomiWard@giggles.com','was just starting with a garden','2022-04-23','facebook',92,2,NULL),('3194696248','OwenReyes@giggles.com','looking for specific lillies for professional garden','2023-10-08','google',93,1,NULL),('3194550477','GabrielPhillips@giggles.com','was just starting with a garden','2023-03-25','facebook',94,5,'2025-01-16'),('3198059473','LucyPrice@giggles.com','looking for specific lillies for professional garden','2023-05-14','google',95,2,'2023-09-04'),('3196839394','TheodoreBrown@giggles.com','great person','2022-06-08','word of mouth',96,5,'2025-09-21'),('3191542454','GraceGreen@giggles.com','brought their daughter','2020-01-14','instagram',97,2,'2024-06-04'),('3190812080','OliviaFlores@giggles.com','looking for specific lillies for professional garden','2019-02-24','facebook',98,6,NULL),('3191610474','LucasGomez@giggles.com','was just starting with a garden','2023-08-23','word of mouth',99,3,'2025-06-18'),('3198641284','KennedyNguyen@giggles.com','was just starting with a garden','2020-04-20','instagram',100,2,NULL),('3196266339','NovaAdams@giggles.com','great person','2020-12-18','instagram',101,3,'2022-06-25'),('3192710693','NoraJimenez@giggles.com','brought their daughter','2021-02-01','instagram',102,1,NULL),('3195647346','GenesisChavez@giggles.com','great person','2025-06-25','google',103,6,'2025-12-17'),('3193873176','HenryCox@giggles.com','brought their daughter','2019-03-11','facebook',104,6,'2025-10-25'),('3198963923','ElijahKim@giggles.com','brought their daughter','2018-02-14','instagram',105,4,'2022-05-10'),('3197897295','EthanTorres@giggles.com','great person','2018-04-25','word of mouth',106,5,'2022-05-19'),('3191393690','GraysonSanchez@giggles.com','looking for specific lillies for professional garden','2022-09-17','instagram',107,2,NULL),('3198026381','MichaelGonzalez@giggles.com','was just starting with a garden','2022-03-05','google',108,3,'2024-07-02'),('3194751204','CharlesRamos@giggles.com','was just starting with a garden','2021-12-18','facebook',109,3,NULL),('3192316191','EvelynMurphy@giggles.com','was just starting with a garden','2021-02-17','google',110,4,NULL),('3192632464','IsaacGonzalez@giggles.com','was just starting with a garden','2022-07-06','google',111,6,NULL),('3197468304','GabrielJohnson@giggles.com','brought their daughter','2023-12-17','word of mouth',112,1,'2025-06-15'),('3193937309','MichaelRogers@giggles.com','brought their daughter','2018-07-10','google',113,6,'2020-03-08'),('3198303399','stuff@stuff.com','Dad\'s best friend','2026-12-10','facebook',122,3,NULL);
/*!40000 ALTER TABLE `customer` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `employee`
--

DROP TABLE IF EXISTS `employee`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `employee` (
  `people_idpeople` int unsigned NOT NULL,
  `isFamily` tinyint NOT NULL DEFAULT '1',
  `isCurrent` tinyint NOT NULL DEFAULT '1',
  PRIMARY KEY (`people_idpeople`),
  CONSTRAINT `fk_employee_people1` FOREIGN KEY (`people_idpeople`) REFERENCES `people` (`idpeople`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `employee`
--

LOCK TABLES `employee` WRITE;
/*!40000 ALTER TABLE `employee` DISABLE KEYS */;
INSERT INTO `employee` VALUES (1,1,1),(2,1,1),(3,1,1),(4,1,1),(5,0,1),(6,0,1),(7,0,0),(8,0,0),(9,0,0),(10,0,0),(11,0,0);
/*!40000 ALTER TABLE `employee` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order`
--

DROP TABLE IF EXISTS `order`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order` (
  `idorder` int unsigned NOT NULL AUTO_INCREMENT,
  `orderdate` date NOT NULL,
  `fullfilleddate` date DEFAULT NULL,
  `exchange` varchar(45) DEFAULT NULL,
  `customer_people_idpeople` int unsigned NOT NULL,
  PRIMARY KEY (`idorder`,`customer_people_idpeople`),
  KEY `fk_order_customer1_idx` (`customer_people_idpeople`),
  CONSTRAINT `fk_order_customer1` FOREIGN KEY (`customer_people_idpeople`) REFERENCES `customer` (`people_idpeople`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=115 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order`
--

LOCK TABLES `order` WRITE;
/*!40000 ALTER TABLE `order` DISABLE KEYS */;
INSERT INTO `order` VALUES (1,'2025-10-27','2025-10-27','new minerals',71),(2,'2025-08-28','2025-08-28','shallots',42),(3,'2025-10-13','2025-10-13','seeds',38),(4,'2025-11-26','2025-11-26','new pestcontrol oil',28),(5,'2024-11-07','2024-11-07','new minerals',64),(6,'2023-11-28','2023-11-28','baked goods',35),(7,'2025-03-08','2025-03-08','berry shoots',26),(8,'2022-01-08','2022-01-08','dozen corn ears',106),(9,'2023-12-14','2023-12-14','dozen corn ears',94),(10,'2022-09-22','2022-09-22','berry shoots',36),(11,'2019-05-28','2019-05-28','ginger',70),(12,'2019-05-16','2019-05-16','berry shoots',75),(13,'2025-12-22','2025-12-22','ginger',59),(14,'2022-05-10','2022-05-10','dozen corn ears',105),(15,'2024-10-26','2024-10-26','new pestcontrol oil',29),(16,'2025-09-21','2025-09-21','baked goods',96),(17,'2022-03-26','2022-03-26','shallots',25),(18,'2023-12-08','2023-12-08','shallots',19),(19,'2025-05-22','2025-05-22','new organic fertilizer',45),(20,'2024-04-23','2024-04-23','seeds',59),(21,'2025-07-22','2025-07-22','shallots',81),(22,'2024-11-20','2024-11-20','new organic fertilizer',43),(23,'2025-12-17','2025-12-17','fruit tree seedling',103),(24,'2024-12-14','2024-12-14','new organic fertilizer',66),(25,'2021-03-23','2021-03-23','berry shoots',86),(26,'2024-04-20','2024-04-20','shallots',33),(27,'2024-08-15','2024-08-15','ginger',112),(28,'2024-09-02','2024-09-02','berry shoots',96),(29,'2019-03-19','2019-03-19','shallots',28),(30,'2023-09-04','2023-09-04','sorrell bundle',95),(31,'2023-07-06','2023-07-06','new organic fertilizer',13),(32,'2025-10-25','2025-10-25','sorrell bundle',104),(33,'2019-09-05','2019-09-05','sorrell bundle',89),(34,'2024-03-22','2024-03-22','shallots',99),(35,'2023-03-06','2023-03-06','shallots',86),(36,'2025-09-19','2025-09-19','berry shoots',34),(37,'2025-11-14','2025-11-14','ginger',64),(38,'2025-05-14','2025-05-14','new pestcontrol oil',77),(39,'2021-08-28','2021-08-28','berry shoots',106),(40,'2024-03-19','2024-03-19','fruit tree seedling',52),(41,'2025-07-23','2025-07-23','new minerals',71),(42,'2025-10-14','2025-10-14','fruit tree seedling',30),(43,'2025-06-18','2025-06-18','baked goods',99),(44,'2025-06-15','2025-06-15','fruit tree seedling',112),(45,'2024-07-26','2024-07-26','sorrell bundle',84),(46,'2022-01-20','2022-01-20','sorrell bundle',34),(47,'2025-03-26','2025-03-26','sorrell bundle',66),(48,'2025-12-20','2025-12-20','dozen corn ears',39),(49,'2025-02-28','2025-02-28','new pestcontrol oil',53),(50,'2023-09-07','2023-09-07','dozen corn ears',31),(51,'2025-11-13','2025-11-13','ginger',81),(52,'2024-08-12','2024-08-12','berry shoots',45),(53,'2025-11-03','2025-11-03','new minerals',88),(54,'2024-03-02','2024-03-02','dozen corn ears',50),(55,'2025-08-07','2025-08-07','new organic fertilizer',17),(56,'2025-09-25','2025-09-25','ginger',65),(57,'2025-04-27','2025-04-27','dozen corn ears',58),(58,'2025-09-16','2025-09-16','ginger',56),(59,'2025-01-16','2025-01-16','shallots',94),(60,'2023-06-07','2023-06-07','seeds',14),(61,'2025-12-10','2025-12-10','sorrell bundle',38),(62,'2022-03-27','2022-03-27','shallots',91),(63,'2021-09-11','2021-09-11','sorrell bundle',35),(64,'2025-03-09','2025-03-09','new organic fertilizer',37),(65,'2025-03-20','2025-03-20','dozen corn ears',42),(66,'2021-07-16','2021-07-16','new organic fertilizer',32),(67,'2020-09-02','2020-09-02','fruit tree seedling',73),(68,'2025-09-07','2025-09-07','dozen corn ears',32),(69,'2022-10-18','2022-10-18','fruit tree seedling',54),(70,'2025-06-07','2025-06-07','sorrell bundle',36),(71,'2021-08-26','2021-08-26','fruit tree seedling',105),(72,'2022-05-07','2022-05-07','fruit tree seedling',65),(73,'2024-10-05','2024-10-05','seeds',80),(74,'2025-04-01','2025-04-01','new organic fertilizer',21),(75,'2024-06-20','2024-06-20','seeds',24),(76,'2025-11-19','2025-11-19','berry shoots',39),(77,'2025-09-22','2025-09-22','fruit tree seedling',39),(78,'2025-12-09','2025-12-09','baked goods',45),(79,'2024-11-14','2024-11-14','new minerals',22),(80,'2024-11-04','2024-11-04','fruit tree seedling',84),(81,'2023-08-07','2023-08-07','berry shoots',94),(82,'2023-10-11','2023-10-11','new pestcontrol oil',56),(83,'2022-07-25','2022-07-25','fruit tree seedling',104),(84,'2024-06-13','2024-06-13','fruit tree seedling',33),(85,'2022-05-19','2022-05-19','shallots',106),(86,'2024-09-22','2024-09-22','baked goods',45),(87,'2025-11-07','2025-11-07','fruit tree seedling',78),(88,'2025-12-10','2025-12-10','shallots',30),(89,'2025-11-26','2025-11-26','new pestcontrol oil',17),(90,'2025-08-25','2025-08-25','dozen corn ears',79),(91,'2025-04-22','2025-04-22','seeds',87),(92,'2020-03-08','2020-03-08','sorrell bundle',113),(93,'2024-09-28','2024-09-28','new pestcontrol oil',45),(94,'2024-06-04','2024-06-04','dozen corn ears',97),(95,'2023-03-11','2023-03-11','baked goods',16),(96,'2025-12-04','2025-12-04','baked goods',54),(97,'2022-06-25','2022-06-25','sorrell bundle',101),(98,'2021-06-17','2021-06-17','fruit tree seedling',80),(99,'2021-12-17','2021-12-17','ginger',27),(100,'2024-05-19','2024-05-19','new minerals',53),(101,'2024-07-02','2024-07-02','new organic fertilizer',108),(102,'2025-08-08','2025-08-08','new minerals',50),(106,'2025-12-25',NULL,NULL,50),(114,'2026-12-10',NULL,NULL,122);
/*!40000 ALTER TABLE `order` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_has_plant`
--

DROP TABLE IF EXISTS `order_has_plant`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_has_plant` (
  `order_idorder` int unsigned NOT NULL,
  `plant_idplant` int unsigned NOT NULL,
  `order_has_plant_form_idorder_has_plant_form` int unsigned NOT NULL,
  PRIMARY KEY (`order_idorder`,`plant_idplant`,`order_has_plant_form_idorder_has_plant_form`),
  KEY `fk_order_has_plant_plant1_idx` (`plant_idplant`),
  KEY `fk_order_has_plant_order1_idx` (`order_idorder`),
  KEY `fk_order_has_plant_order_has_plant_form1_idx` (`order_has_plant_form_idorder_has_plant_form`),
  CONSTRAINT `fk_order_has_plant_order1` FOREIGN KEY (`order_idorder`) REFERENCES `order` (`idorder`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_order_has_plant_order_has_plant_form1` FOREIGN KEY (`order_has_plant_form_idorder_has_plant_form`) REFERENCES `order_has_plant_form` (`idorder_has_plant_form`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_order_has_plant_plant1` FOREIGN KEY (`plant_idplant`) REFERENCES `plant` (`idplant`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_has_plant`
--

LOCK TABLES `order_has_plant` WRITE;
/*!40000 ALTER TABLE `order_has_plant` DISABLE KEYS */;
INSERT INTO `order_has_plant` VALUES (3,1,4),(8,1,2),(28,1,1),(36,1,3),(44,1,1),(46,1,4),(57,1,4),(83,1,3),(84,1,4),(86,1,4),(91,1,1),(14,2,1),(22,2,4),(23,2,2),(32,2,4),(38,2,1),(43,2,1),(43,2,4),(58,2,2),(59,2,3),(61,2,2),(63,2,1),(76,2,4),(83,2,1),(89,2,1),(90,2,3),(2,3,4),(14,3,3),(28,3,2),(30,3,1),(36,3,4),(41,3,2),(51,3,4),(92,3,3),(101,3,3),(12,4,3),(24,4,4),(30,4,4),(53,4,4),(56,4,2),(76,4,1),(99,4,1),(99,4,4),(5,5,2),(10,5,2),(16,5,2),(18,5,2),(26,5,1),(34,5,3),(34,5,4),(46,5,2),(57,5,1),(76,5,4),(77,5,3),(101,5,3),(102,5,2),(12,6,2),(60,6,2),(13,7,4),(27,7,2),(37,7,3),(60,7,3),(64,7,1),(66,7,1),(70,7,2),(81,7,3),(114,7,3),(8,8,2),(33,8,3),(42,8,4),(47,8,1),(52,8,1),(67,8,3),(71,8,1),(92,8,2),(6,9,2),(39,9,2),(50,9,2),(65,9,1),(80,9,4),(93,9,1),(97,9,3),(102,9,2),(12,10,1),(38,10,1),(41,10,2),(47,10,2),(47,10,4),(59,10,2),(62,10,2),(71,10,2),(79,10,1),(80,10,2),(87,10,2),(88,10,1),(93,10,2),(94,10,3),(114,10,4),(2,11,2),(4,11,1),(6,11,4),(15,11,1),(34,11,1),(49,11,1),(60,11,4),(62,11,1),(90,11,3),(5,12,4),(7,12,4),(14,12,1),(25,12,3),(53,12,1),(56,12,3),(79,12,3),(82,12,3),(98,12,1),(13,13,2),(13,13,3),(20,13,2),(31,13,3),(37,13,4),(69,13,4),(74,13,4),(75,13,1),(1,14,3),(17,14,1),(45,14,4),(69,14,2),(81,14,1),(89,14,1),(18,15,3),(48,15,3),(49,15,3),(55,15,4),(86,15,1),(7,16,4),(18,16,3),(24,16,2),(29,16,3),(57,16,3),(78,16,4),(91,16,4),(19,17,4),(35,17,2),(54,17,4),(74,17,4),(3,18,2),(11,18,2),(11,18,4),(32,18,4),(35,18,3),(42,18,3),(61,18,2),(97,18,1),(15,19,4),(16,19,3),(21,19,3),(63,19,2),(72,19,3),(78,19,3),(80,19,3),(22,20,3),(39,20,1),(40,20,4),(44,20,3),(69,20,2),(91,20,2),(5,21,3),(21,21,3),(58,21,2),(63,21,2),(68,21,1),(72,21,1),(87,21,3),(27,22,3),(56,22,3),(65,22,4),(66,22,2),(77,22,3),(82,22,1),(87,22,1),(95,22,4),(11,23,2),(19,23,4),(20,23,1),(25,23,2),(45,23,2),(46,23,2),(52,23,2),(59,23,1),(61,23,3),(79,23,1),(86,23,1),(23,24,4),(26,24,2),(29,24,4),(43,24,4),(81,24,4),(94,24,4),(7,25,3),(31,25,4),(38,25,1),(45,25,3),(48,25,2),(51,25,2),(73,25,1),(84,25,2),(85,25,2),(85,25,3),(88,25,2),(92,25,2),(100,25,1),(3,26,2),(17,26,4),(26,26,4),(27,26,3),(64,26,2),(98,26,1),(17,27,1),(40,27,4),(67,27,3),(83,27,4),(96,27,2),(97,27,1),(99,27,1),(19,28,1),(25,28,1),(41,28,2),(42,28,2),(52,28,1),(64,28,2),(70,28,1),(85,28,1),(88,28,3),(94,28,4),(95,28,2),(24,29,3),(29,29,3),(55,29,4),(70,29,1),(72,29,3),(78,29,3),(93,29,3),(96,29,3),(1,30,4),(4,30,2),(10,30,3),(10,30,4),(22,30,4),(62,30,1),(65,30,4),(75,30,2),(82,30,2),(100,30,2),(2,31,3),(20,31,2),(23,31,3),(30,31,4),(37,31,3),(49,31,3),(51,31,1),(74,31,4),(75,31,1),(77,31,2),(84,31,2),(90,31,1),(95,31,2),(6,32,3),(9,32,2),(31,32,3),(39,32,1),(44,32,4),(54,32,2),(68,32,2),(73,32,2),(98,32,1),(32,33,2),(33,33,4),(40,33,2),(48,33,2),(55,33,4),(68,33,3),(71,33,1),(73,33,2),(1,34,4),(16,34,2),(35,34,3),(36,34,2),(50,34,2),(53,34,4),(66,34,4),(67,34,2),(96,34,1),(4,35,2),(9,35,4),(15,35,3),(54,35,4),(58,35,4),(89,35,1),(100,35,4),(101,35,1),(8,36,3),(9,36,4),(21,36,3),(28,36,2),(33,36,4),(50,36,3),(102,36,1);
/*!40000 ALTER TABLE `order_has_plant` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_has_plant_form`
--

DROP TABLE IF EXISTS `order_has_plant_form`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_has_plant_form` (
  `idorder_has_plant_form` int unsigned NOT NULL AUTO_INCREMENT,
  `description` varchar(45) NOT NULL,
  PRIMARY KEY (`idorder_has_plant_form`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_has_plant_form`
--

LOCK TABLES `order_has_plant_form` WRITE;
/*!40000 ALTER TABLE `order_has_plant_form` DISABLE KEYS */;
INSERT INTO `order_has_plant_form` VALUES (1,'seed'),(2,'seedling'),(3,'cutling'),(4,'root');
/*!40000 ALTER TABLE `order_has_plant_form` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `people`
--

DROP TABLE IF EXISTS `people`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `people` (
  `idpeople` int unsigned NOT NULL AUTO_INCREMENT,
  `firstName` varchar(45) NOT NULL,
  `lastName` varchar(45) NOT NULL,
  PRIMARY KEY (`idpeople`)
) ENGINE=InnoDB AUTO_INCREMENT=123 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `people`
--

LOCK TABLES `people` WRITE;
/*!40000 ALTER TABLE `people` DISABLE KEYS */;
INSERT INTO `people` VALUES (1,'Dad','Zora'),(2,'Mom','Zora'),(3,'Rey','Zora'),(4,'Betul','Zora'),(5,'Neville','Longbottom'),(6,'Professor','Sprout'),(7,'Helga','Hufflepuff'),(8,'Gregor','Mendel'),(9,'Jeanne','Baret'),(10,'Carl','Linnaeus'),(11,'The','Theophratus'),(13,'Owen','Wilson'),(14,'Ella','Richardson'),(15,'Aiden','Jimenez'),(16,'Camila','Smith'),(17,'Ella','Morgan'),(18,'John','Wilson'),(19,'Sofia','Nelson'),(20,'Anthony','Williams'),(21,'Paisley','Evans'),(22,'Lincoln','Robinson'),(23,'Nova','Roberts'),(24,'Paisley','Adams'),(25,'Harper','Williams'),(26,'Thomas','Sanders'),(27,'Dylan','Evans'),(28,'Liam','Martin'),(29,'Harper','Garcia'),(30,'Amelia','Howard'),(31,'Charlotte','Torres'),(32,'Elijah','Gray'),(33,'Emily','Martin'),(34,'Audrey','Ortiz'),(35,'Audrey','Mendoza'),(36,'Skylar','White'),(37,'Everly','Jones'),(38,'Joshua','Cox'),(39,'Maya','Carter'),(40,'Kennedy','Rogers'),(41,'Wyatt','Phillips'),(42,'Madison','Cruz'),(43,'Mila','Cox'),(44,'Grayson','Thomas'),(45,'Gianna','Young'),(46,'Eli','Ramirez'),(47,'Caleb','Johnson'),(48,'Camila','Williams'),(49,'Jayden','White'),(50,'Aiden','Jones'),(51,'Genesis','Rodriguez'),(52,'Lincoln','Clark'),(53,'Nova','James'),(54,'Ryan','Miller'),(55,'Isabella','Gonzalez'),(56,'Joshua','Lewis'),(57,'Grayson','Jones'),(58,'Kennedy','Gutierrez'),(59,'Gabriel','Diaz'),(60,'Skylar','Morales'),(61,'Scarlett','Davis'),(62,'Sebastian','Allen'),(63,'Dylan','James'),(64,'Emily','Diaz'),(65,'Caleb','Morris'),(66,'Adrian','Ortiz'),(67,'Jacob','Richardson'),(68,'Eleanor','Anderson'),(69,'Charlotte','Jackson'),(70,'Abigail','King'),(71,'Kennedy','Long'),(72,'Oliver','Jackson'),(73,'Paisley','Collins'),(74,'Aaron','Hill'),(75,'Jayden','Evans'),(76,'Jacob','Peterson'),(77,'Levi','Moore'),(78,'Theodore','Cook'),(79,'Willow','Ross'),(80,'Luna','Collins'),(81,'Chloe','Rogers'),(82,'Gabriel','Brown'),(83,'Jackson','Ramirez'),(84,'Eli','Chavez'),(85,'Thomas','Williams'),(86,'Paisley','Alvarez'),(87,'Hazel','Edwards'),(88,'Daniel','Ortiz'),(89,'Charlotte','Kelly'),(90,'Aurora','Ward'),(91,'Adrian','Lewis'),(92,'Naomi','Ward'),(93,'Owen','Reyes'),(94,'Gabriel','Phillips'),(95,'Lucy','Price'),(96,'Theodore','Brown'),(97,'Grace','Green'),(98,'Olivia','Flores'),(99,'Lucas','Gomez'),(100,'Kennedy','Nguyen'),(101,'Nova','Adams'),(102,'Nora','Jimenez'),(103,'Genesis','Chavez'),(104,'Henry','Cox'),(105,'Elijah','Kim'),(106,'Ethan','Torres'),(107,'Grayson','Sanchez'),(108,'Michael','Gonzalez'),(109,'Charles','Ramos'),(110,'Evelyn','Murphy'),(111,'Isaac','Gonzalez'),(112,'Gabriel','Johnson'),(113,'Michael','Rogers'),(122,'Bob','Builder');
/*!40000 ALTER TABLE `people` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `plant`
--

DROP TABLE IF EXISTS `plant`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `plant` (
  `idplant` int unsigned NOT NULL AUTO_INCREMENT,
  `plantname` varchar(45) NOT NULL,
  `description` varchar(200) DEFAULT NULL,
  `plantorigin` varchar(45) DEFAULT NULL,
  `plant_type_id_type` int unsigned NOT NULL,
  PRIMARY KEY (`idplant`,`plant_type_id_type`),
  KEY `fk_plant_plant_type1_idx` (`plant_type_id_type`),
  CONSTRAINT `fk_plant_plant_type1` FOREIGN KEY (`plant_type_id_type`) REFERENCES `plant_type` (`id_type`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=37 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `plant`
--

LOCK TABLES `plant` WRITE;
/*!40000 ALTER TABLE `plant` DISABLE KEYS */;
INSERT INTO `plant` VALUES (1,'marigold','pretty flower','friend',1),(2,'zinnia','pretty flower','friend',1),(3,'daisy','pretty flower','friend',1),(4,'fouroclockplant','pretty flower','friend',1),(5,'forgetmenot','pretty flower','friend',1),(6,'codeflower','pretty flower','friend',1),(7,'lily','pretty flower','friend',1),(8,'curly parsley','for cooking','natural grocers seeds',2),(9,'lavendar','for sleep tea','friend',2),(10,'rosemary','for cooking','fareway garden center',2),(11,'thyme','for cooking','heirloom catalog',2),(12,'basil','for cooking','heirloom catalog',2),(13,'oregano','for cooking','amazon seed',2),(14,'sage','for cooking','friend',2),(15,'garlic chives','for cooking','friend',2),(16,'chives','for cooking','friend',2),(17,'parsley','for cooking','heirloom catalog',5),(18,'scallion','for cooking','heirloom catalog',5),(19,'zuccini','for cooking','heirloom catalog',5),(20,'european eggplants','for cooking','heirloom catalog',5),(21,'european cucumbers','for cooking','heirloom catalog',5),(22,'Armenian cucumbers','for cooking','heirloom catalog',5),(23,'pickling cucumbers','for cooking','heirloom catalog',5),(24,'turkish peppers','for cooking','heirloom catalog',5),(25,'bell peppers','for cooking','heirloom catalog',5),(26,'cayene peppers','for cooking','heirloom catalog',5),(27,'shishito peppers','for cooking','heirloom catalog',5),(28,'beefstate tomatoes','for cooking','heirloom catalog',5),(29,'cherry tomatoes','for cooking','heirloom catalog',5),(30,'gooseberries','nice to snack on','heirloom catalog',3),(31,'raspberries','nice to snack on','heirloom catalog',3),(32,'blackberries','nice to snack on','heirloom catalog',3),(33,'ground cherries','nice to snack on','heirloom catalog',3),(34,'turnips','nice to snack on','heirloom catalog',4),(35,'Jerusalem artichoke','nice to snack on','heirloom catalog',4),(36,'cosmo','pretty flower','friend',1);
/*!40000 ALTER TABLE `plant` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `plant_type`
--

DROP TABLE IF EXISTS `plant_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `plant_type` (
  `id_type` int unsigned NOT NULL AUTO_INCREMENT,
  `plant_type` varchar(45) NOT NULL,
  PRIMARY KEY (`id_type`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `plant_type`
--

LOCK TABLES `plant_type` WRITE;
/*!40000 ALTER TABLE `plant_type` DISABLE KEYS */;
INSERT INTO `plant_type` VALUES (1,'flower'),(2,'herb'),(3,'berry'),(4,'root'),(5,'veggie');
/*!40000 ALTER TABLE `plant_type` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-11 10:28:43
