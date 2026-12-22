-- MariaDB dump 10.19  Distrib 10.4.32-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: salesdepartment
-- ------------------------------------------------------
-- Server version	10.4.32-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Temporary table structure for view `foreign_users`
--

DROP TABLE IF EXISTS `foreign_users`;
/*!50001 DROP VIEW IF EXISTS `foreign_users`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `foreign_users` AS SELECT
 1 AS `id`,
  1 AS `first_name`,
  1 AS `family_name`,
  1 AS `register_date`,
  1 AS `register_time`,
  1 AS `salary`,
  1 AS `comment`,
  1 AS `phone`,
  1 AS `status`,
  1 AS `last_login`,
  1 AS `foreign_phone` */;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `sales`
--

DROP TABLE IF EXISTS `sales`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `sales` (
  `id` int(11) NOT NULL COMMENT 'Първичен ключ, уникален номер на сделка',
  `user_id` int(10) unsigned NOT NULL COMMENT 'Потребител, с който е направена сделката',
  `salesperson_id` int(10) unsigned NOT NULL COMMENT 'Продавач, който е извършил сделката',
  `when` datetime NOT NULL DEFAULT current_timestamp() COMMENT 'Кога е извършена сделката - дата и час',
  KEY `user_id` (`user_id`),
  KEY `salesperson_id` (`salesperson_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sales`
--

LOCK TABLES `sales` WRITE;
/*!40000 ALTER TABLE `sales` DISABLE KEYS */;
INSERT INTO `sales` VALUES (1,125,1,'2021-11-26 12:55:53'),(2,1,1,'2021-12-03 13:07:56');
/*!40000 ALTER TABLE `sales` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sales_data`
--

DROP TABLE IF EXISTS `sales_data`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `sales_data` (
  `id` int(11) DEFAULT NULL,
  `user_id` int(10) unsigned DEFAULT NULL,
  `salesperson_id` int(10) unsigned DEFAULT NULL,
  `when` datetime DEFAULT NULL,
  `first_name` varchar(200) DEFAULT NULL,
  `family_name` varchar(100) DEFAULT NULL,
  `sname` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sales_data`
--

LOCK TABLES `sales_data` WRITE;
/*!40000 ALTER TABLE `sales_data` DISABLE KEYS */;
/*!40000 ALTER TABLE `sales_data` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `salespeople`
--

DROP TABLE IF EXISTS `salespeople`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `salespeople` (
  `id` int(10) unsigned NOT NULL,
  `snum` int(11) NOT NULL,
  `sname` varchar(255) NOT NULL,
  `city` varchar(255) NOT NULL,
  `comm` decimal(10,2) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `salespeople`
--

LOCK TABLES `salespeople` WRITE;
/*!40000 ALTER TABLE `salespeople` DISABLE KEYS */;
INSERT INTO `salespeople` VALUES (1,3,'Geogy Popow','Varna',11.00),(2,3,'Ivan Ivanov','Veliko Tarnovo',14.00),(3,34,'Stoyan Stoyanov','Burgas',3.63);
/*!40000 ALTER TABLE `salespeople` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `test`
--

DROP TABLE IF EXISTS `test`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `test` (
  `id` int(11) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `test`
--

LOCK TABLES `test` WRITE;
/*!40000 ALTER TABLE `test` DISABLE KEYS */;
/*!40000 ALTER TABLE `test` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `testtable`
--

DROP TABLE IF EXISTS `testtable`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `testtable` (
  `EGN` int(11) NOT NULL,
  `EGN2` int(11) NOT NULL,
  `EGN3` int(11) NOT NULL,
  `EGN4` int(11) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `testtable`
--

LOCK TABLES `testtable` WRITE;
/*!40000 ALTER TABLE `testtable` DISABLE KEYS */;
/*!40000 ALTER TABLE `testtable` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tree`
--

DROP TABLE IF EXISTS `tree`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tree` (
  `id` int(11) NOT NULL,
  `parent_id` int(11) DEFAULT NULL,
  `value` int(11) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tree`
--

LOCK TABLES `tree` WRITE;
/*!40000 ALTER TABLE `tree` DISABLE KEYS */;
/*!40000 ALTER TABLE `tree` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary table structure for view `users_and_foreigners`
--

DROP TABLE IF EXISTS `users_and_foreigners`;
/*!50001 DROP VIEW IF EXISTS `users_and_foreigners`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `users_and_foreigners` AS SELECT
 1 AS `id`,
  1 AS `first_name`,
  1 AS `family_name`,
  1 AS `register_date`,
  1 AS `register_time`,
  1 AS `salary`,
  1 AS `comment`,
  1 AS `phone`,
  1 AS `status`,
  1 AS `last_login`,
  1 AS `country`,
  1 AS `phone_foreign` */;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `users_foreign`
--

DROP TABLE IF EXISTS `users_foreign`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `users_foreign` (
  `user_id` int(11) NOT NULL,
  `country` varchar(255) NOT NULL,
  `phone` varchar(255) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users_foreign`
--

LOCK TABLES `users_foreign` WRITE;
/*!40000 ALTER TABLE `users_foreign` DISABLE KEYS */;
INSERT INTO `users_foreign` VALUES (125,'India','+7898 7897 87987876'),(126,'Korea',NULL);
/*!40000 ALTER TABLE `users_foreign` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users_high_salary`
--

DROP TABLE IF EXISTS `users_high_salary`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `users_high_salary` (
  `id` int(11) unsigned DEFAULT NULL,
  `first_name` varchar(200) DEFAULT NULL,
  `family_name` varchar(100) DEFAULT NULL,
  `register_date` date DEFAULT NULL,
  `register_time` time DEFAULT NULL,
  `salary` float(10,2) DEFAULT NULL,
  `comment` text DEFAULT NULL,
  `phone` varchar(21) DEFAULT NULL,
  `status` bit(1) DEFAULT NULL,
  `last_login` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users_high_salary`
--

LOCK TABLES `users_high_salary` WRITE;
/*!40000 ALTER TABLE `users_high_salary` DISABLE KEYS */;
/*!40000 ALTER TABLE `users_high_salary` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users_registered`
--

DROP TABLE IF EXISTS `users_registered`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `users_registered` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `first_name` varchar(200) NOT NULL,
  `family_name` varchar(100) NOT NULL,
  `register_date` date NOT NULL,
  `register_time` time NOT NULL,
  `salary` float(10,2) NOT NULL,
  `comment` text NOT NULL,
  `phone` varchar(21) NOT NULL,
  `status` bit(1) NOT NULL,
  `last_login` datetime DEFAULT NULL COMMENT 'When was the user logged in for a last time.',
  PRIMARY KEY (`id`),
  KEY `id` (`id`),
  KEY `family_name` (`family_name`),
  KEY `first_name` (`first_name`),
  KEY `phone` (`phone`)
) ENGINE=MyISAM AUTO_INCREMENT=128 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users_registered`
--

LOCK TABLES `users_registered` WRITE;
/*!40000 ALTER TABLE `users_registered` DISABLE KEYS */;
INSERT INTO `users_registered` VALUES (1,'Стоян','Петров','2021-10-14','17:25:35',2300.45,'Дългогодишен съдружник. ','889345345','',NULL),(2,'Петър','Петров','2021-10-13','12:06:20',1245.68,'Няма коментар.','+359 / 458 854','','2020-03-27 15:35:42'),(12,'ТЕСТ','Богданов','2021-10-13','18:06:00',1000.60,' Вмъкване на данни','+359/459 858','\0','2020-02-27 15:10:42'),(123,'Богдан','Богданов','2021-11-10','11:08:00',6987.00,'','+359 / 458 8556','','2020-03-27 15:35:42'),(124,'Богдан','Богданов','2021-11-10','16:07:00',1500.00,'','+359 / 458 853 767654','','2021-11-24 04:00:00'),(125,'Shri','Alakandji','2021-11-11','26:00:00',2000.00,'SQL developer! Very Good!','+359 887 97 97 37','',NULL),(127,'Петър','Богданов','2022-01-11','22:11:00',2000.56,'No commets.','+2598787879869875','\0',NULL);
/*!40000 ALTER TABLE `users_registered` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary table structure for view `users_registered_ordered`
--

DROP TABLE IF EXISTS `users_registered_ordered`;
/*!50001 DROP VIEW IF EXISTS `users_registered_ordered`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `users_registered_ordered` AS SELECT
 1 AS `id`,
  1 AS `first_name`,
  1 AS `family_name`,
  1 AS `register_date`,
  1 AS `register_time`,
  1 AS `salary`,
  1 AS `comment`,
  1 AS `phone`,
  1 AS `status`,
  1 AS `last_login` */;
SET character_set_client = @saved_cs_client;

--
-- Final view structure for view `foreign_users`
--

/*!50001 DROP VIEW IF EXISTS `foreign_users`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_unicode_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `foreign_users` AS select `users_registered`.`id` AS `id`,`users_registered`.`first_name` AS `first_name`,`users_registered`.`family_name` AS `family_name`,`users_registered`.`register_date` AS `register_date`,`users_registered`.`register_time` AS `register_time`,`users_registered`.`salary` AS `salary`,`users_registered`.`comment` AS `comment`,`users_registered`.`phone` AS `phone`,`users_registered`.`status` AS `status`,`users_registered`.`last_login` AS `last_login`,`users_foreign`.`phone` AS `foreign_phone` from (`users_foreign` left join `users_registered` on(`users_registered`.`id` = `users_foreign`.`user_id`)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `users_and_foreigners`
--

/*!50001 DROP VIEW IF EXISTS `users_and_foreigners`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_unicode_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `users_and_foreigners` AS select `users_registered`.`id` AS `id`,`users_registered`.`first_name` AS `first_name`,`users_registered`.`family_name` AS `family_name`,`users_registered`.`register_date` AS `register_date`,`users_registered`.`register_time` AS `register_time`,`users_registered`.`salary` AS `salary`,`users_registered`.`comment` AS `comment`,`users_registered`.`phone` AS `phone`,`users_registered`.`status` AS `status`,`users_registered`.`last_login` AS `last_login`,`users_foreign`.`country` AS `country`,`users_foreign`.`phone` AS `phone_foreign` from (`users_registered` left join `users_foreign` on(`users_registered`.`id` = `users_foreign`.`user_id`)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `users_registered_ordered`
--

/*!50001 DROP VIEW IF EXISTS `users_registered_ordered`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_unicode_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `users_registered_ordered` AS select `users_registered`.`id` AS `id`,`users_registered`.`first_name` AS `first_name`,`users_registered`.`family_name` AS `family_name`,`users_registered`.`register_date` AS `register_date`,`users_registered`.`register_time` AS `register_time`,`users_registered`.`salary` AS `salary`,`users_registered`.`comment` AS `comment`,`users_registered`.`phone` AS `phone`,`users_registered`.`status` AS `status`,`users_registered`.`last_login` AS `last_login` from `users_registered` order by `users_registered`.`family_name`,`users_registered`.`first_name` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-14 15:03:03
