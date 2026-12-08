-- MySQL dump 10.13  Distrib 5.7.26, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: phptask
-- ------------------------------------------------------
-- Server version	5.7.26

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `ml_admin`
--

DROP TABLE IF EXISTS `ml_admin`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `ml_admin` (
  `id` smallint(3) unsigned NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `username` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '管理账号',
  `password` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '管理密码',
  `encrypt` varchar(6) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '加密因子',
  `nickname` varchar(16) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '昵称',
  `avatar` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '头像',
  `last_login_time` int(10) unsigned DEFAULT NULL COMMENT '最后登录时间',
  `login_failure` tinyint(1) unsigned NOT NULL DEFAULT '0' COMMENT '失败次数',
  `create_time` int(10) unsigned DEFAULT NULL COMMENT '创建时间',
  `update_time` int(10) unsigned DEFAULT NULL COMMENT '更新时间',
  `last_login_ip` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '最后登录IP',
  `email` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '电子邮箱',
  `mobile` varchar(11) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '手机号码',
  `token` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT 'Session标识',
  `status` tinyint(2) NOT NULL DEFAULT '0' COMMENT '状态',
  PRIMARY KEY (`id`),
  KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='管理员表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ml_admin`
--

LOCK TABLES `ml_admin` WRITE;
/*!40000 ALTER TABLE `ml_admin` DISABLE KEYS */;
INSERT INTO `ml_admin` VALUES (1,'admin','18f94f50200b0f5a823f13c92d79504d','914686','Admin','/assets/img/avatar.png',1774348059,0,1546940765,1774348059,'127.0.0.1','admin@admin.com','','5e6a26d3-ce58-4291-97dc-4fe17a57ba8c',1),(2,'guanliyuan','cb396669d970fc1286651fb3477ac809','fDZDa9','','/assets/img/avatar.png',1774347769,0,1774343241,1774348046,'127.0.0.1','','','',1),(3,'tuanzhang1','d0563496148a5c6eb4493b13df3b5f92','BzMYlc','','/assets/img/avatar.png',1774346240,0,1774343302,1774347759,'127.0.0.1','','','',1);
/*!40000 ALTER TABLE `ml_admin` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ml_adminlog`
--

DROP TABLE IF EXISTS `ml_adminlog`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `ml_adminlog` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `admin_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '管理员ID',
  `username` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '管理员名字',
  `url` varchar(1500) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '操作页面',
  `title` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '日志标题',
  `content` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '内容',
  `ip` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT 'IP',
  `useragent` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT 'User-Agent',
  `create_time` int(10) unsigned DEFAULT NULL COMMENT '操作时间',
  PRIMARY KEY (`id`),
  KEY `name` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=73 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='操作日志';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ml_adminlog`
--

LOCK TABLES `ml_adminlog` WRITE;
/*!40000 ALTER TABLE `ml_adminlog` DISABLE KEYS */;
INSERT INTO `ml_adminlog` VALUES (1,1,'admin','/backend/index/login.html','登录','{\"__token__\":\"***\",\"username\":\"admin\",\"password\":\"***\",\"verify\":\"vpdb\"}','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/132.0.0.0 Safari/537.36',1773213339),(2,1,'admin','/backend.php/index/login.html','登录','{\"__token__\":\"***\",\"username\":\"admin\",\"password\":\"***\",\"verify\":\"gpkh\"}','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/132.0.0.0 Safari/537.36',1773215490),(3,1,'admin','/backend.php/index/login.html','登录','{\"__token__\":\"***\",\"username\":\"admin\",\"password\":\"***\",\"verify\":\"2xst\"}','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/132.0.0.0 Safari/537.36',1773215630),(4,1,'admin','/backend.php/index/login.html?url=/backend.php/index/index.html','登录','{\"url\":\"\\/backend.php\\/index\\/index.html\",\"__token__\":\"***\",\"username\":\"admin\",\"password\":\"***\",\"verify\":\"c63s\"}','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/132.0.0.0 Safari/537.36',1773224071),(5,1,'admin','/backend.php/index/login.html?url=/backend.php/index/index.html','登录','{\"url\":\"\\/backend.php\\/index\\/index.html\",\"__token__\":\"***\",\"username\":\"admin\",\"password\":\"***\",\"verify\":\"kur5\"}','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/132.0.0.0 Safari/537.36',1773716092),(6,1,'admin','/backend.php/index/login.html','登录','{\"__token__\":\"***\",\"username\":\"admin\",\"password\":\"***\",\"verify\":\"ewfw\"}','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/132.0.0.0 Safari/537.36',1774335248),(7,1,'admin','/backend.php/index/login.html?url=/backend.php/index/index.html','登录','{\"url\":\"\\/backend.php\\/index\\/index.html\",\"__token__\":\"***\",\"username\":\"admin\",\"password\":\"***\",\"verify\":\"nr7f\"}','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/132.0.0.0 Safari/537.36',1774336821),(8,1,'admin','/backend.php/auth.rule/del','菜单管理-删除','{\"action\":\"del\",\"id\":[\"58\"],\"param\":\"\"}','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/132.0.0.0 Safari/537.36',1774337166),(9,1,'admin','/backend.php/auth.rule/del','菜单管理-删除','{\"action\":\"del\",\"id\":[\"63\"],\"param\":\"\"}','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/132.0.0.0 Safari/537.36',1774337168),(10,1,'admin','/backend.php/index/login.html','登录','{\"__token__\":\"***\",\"username\":\"admin\",\"password\":\"***\",\"verify\":\"fwpt\"}','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/132.0.0.0 Safari/537.36',1774339036),(11,1,'admin','/backend.php/user.user/add?dialog=1','会员管理-新增','{\"dialog\":\"1\",\"row\":{\"username\":\"test\",\"nickname\":\"123\",\"mobile\":\"123132\",\"email\":\"123132@163.com\",\"password\":\"***\",\"gender\":\"0\",\"birthday\":\"2026-03-24\",\"motto\":\"1321\",\"overduedate\":\"\",\"status\":\"1\"}}','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/132.0.0.0 Safari/537.36',1774339117),(12,1,'admin','/backend.php/user.user/edit?id=1&dialog=1','会员管理-编辑','{\"id\":\"1\",\"dialog\":\"1\",\"row\":{\"username\":\"admin\",\"nickname\":\"admin\",\"mobile\":\"13400000000\",\"email\":\"admin@admin.com\",\"password\":\"***\",\"gender\":\"0\",\"birthday\":\"\",\"motto\":\"321321\",\"overduedate\":\"\",\"status\":\"1\",\"id\":\"1\"}}','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/132.0.0.0 Safari/537.36',1774339138),(13,1,'admin','/backend.php/user.user/edit?id=1&dialog=1','会员管理-编辑','{\"id\":\"1\",\"dialog\":\"1\",\"row\":{\"username\":\"admin\",\"nickname\":\"admin\",\"mobile\":\"13400000000\",\"email\":\"admin@admin.com\",\"password\":\"***\",\"gender\":\"0\",\"birthday\":\"\",\"motto\":\"\",\"overduedate\":\"\",\"status\":\"1\",\"id\":\"1\"}}','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/132.0.0.0 Safari/537.36',1774339154),(14,1,'admin','/backend.php/index/login.html?url=/backend.php/general.config/setting','登录','{\"url\":\"\\/backend.php\\/general.config\\/setting\",\"__token__\":\"***\",\"username\":\"admin\",\"password\":\"***\",\"verify\":\"kkc4\"}','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/132.0.0.0 Safari/537.36',1774342847),(15,1,'admin','/backend.php/auth.group/edit?id=2&dialog=1','角色管理-编辑','{\"id\":\"2\",\"dialog\":\"1\",\"__token__\":\"***\",\"row\":{\"parentid\":\"1\",\"title\":\"管理员\",\"description\":\"管理员\",\"rules\":\"\",\"status\":\"1\"}}','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/132.0.0.0 Safari/537.36',1774342915),(16,1,'admin','/backend.php/auth.group/add?dialog=1','角色管理-新增','{\"dialog\":\"1\",\"__token__\":\"***\",\"row\":{\"parentid\":\"2\",\"title\":\"团长\",\"rules\":\"\",\"description\":\"团长\",\"status\":\"1\"}}','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/132.0.0.0 Safari/537.36',1774342936),(17,1,'admin','/backend.php/auth.manager/get_group_list.html','管理员管理-未知(get_group_list)','{\"q_word\":[\"\"],\"pageNumber\":\"1\",\"pageSize\":\"200\",\"andOr\":\"OR\",\"orderBy\":[[\"name\",\"ASC\"]],\"searchTable\":\"tbl\",\"showField\":\"name\",\"keyField\":\"id\",\"searchField\":[\"name\"],\"name\":\"\"}','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/132.0.0.0 Safari/537.36',1774342945),(18,1,'admin','/backend.php/auth.manager/get_group_list.html','管理员管理-未知(get_group_list)','{\"q_word\":[\"\"],\"pageNumber\":\"1\",\"pageSize\":\"200\",\"andOr\":\"OR\",\"orderBy\":[[\"name\",\"ASC\"]],\"searchTable\":\"tbl\",\"showField\":\"name\",\"keyField\":\"id\",\"searchField\":[\"name\"],\"name\":\"\"}','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/132.0.0.0 Safari/537.36',1774342947),(19,1,'admin','/backend.php/auth.manager/get_group_list.html','管理员管理-未知(get_group_list)','{\"q_word\":[\"\"],\"pageNumber\":\"1\",\"pageSize\":\"200\",\"andOr\":\"OR\",\"orderBy\":[[\"name\",\"ASC\"]],\"searchTable\":\"tbl\",\"showField\":\"name\",\"keyField\":\"id\",\"searchField\":[\"name\"],\"name\":\"\"}','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/132.0.0.0 Safari/537.36',1774343014),(20,1,'admin','/backend.php/auth.manager/get_group_list.html','管理员管理-未知(get_group_list)','{\"q_word\":[\"\"],\"pageNumber\":\"1\",\"pageSize\":\"200\",\"andOr\":\"OR\",\"orderBy\":[[\"name\",\"ASC\"]],\"searchTable\":\"tbl\",\"showField\":\"name\",\"keyField\":\"id\",\"searchField\":[\"name\"],\"name\":\"\"}','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/132.0.0.0 Safari/537.36',1774343016),(21,1,'admin','/backend.php/auth.manager/get_group_list.html','管理员管理-未知(get_group_list)','{\"q_word\":[\"\"],\"pageNumber\":\"1\",\"pageSize\":\"200\",\"andOr\":\"OR\",\"orderBy\":[[\"name\",\"ASC\"]],\"searchTable\":\"tbl\",\"showField\":\"name\",\"keyField\":\"id\",\"searchField\":[\"name\"],\"name\":\"\"}','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/132.0.0.0 Safari/537.36',1774343112),(22,1,'admin','/backend.php/auth.manager/get_group_list.html','管理员管理-未知(get_group_list)','{\"q_word\":[\"\"],\"pageNumber\":\"1\",\"pageSize\":\"200\",\"andOr\":\"OR\",\"orderBy\":[[\"name\",\"ASC\"]],\"searchTable\":\"tbl\",\"showField\":\"name\",\"keyField\":\"id\",\"searchField\":[\"name\"],\"name\":\"\"}','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/132.0.0.0 Safari/537.36',1774343113),(23,1,'admin','/backend.php/auth.manager/get_group_list.html','管理员管理-未知(get_group_list)','{\"q_word\":[\"\"],\"pageNumber\":\"1\",\"pageSize\":\"200\",\"andOr\":\"OR\",\"orderBy\":[[\"name\",\"ASC\"]],\"searchTable\":\"tbl\",\"showField\":\"name\",\"keyField\":\"id\",\"searchField\":[\"name\"],\"name\":\"\"}','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/132.0.0.0 Safari/537.36',1774343228),(24,1,'admin','/backend.php/auth.manager/get_group_list.html','管理员管理-未知(get_group_list)','{\"q_word\":[\"\"],\"pageNumber\":\"1\",\"pageSize\":\"200\",\"andOr\":\"OR\",\"orderBy\":[[\"name\",\"ASC\"]],\"searchTable\":\"tbl\",\"showField\":\"name\",\"keyField\":\"id\",\"searchField\":[\"name\"],\"name\":\"\"}','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/132.0.0.0 Safari/537.36',1774343229),(25,1,'admin','/backend.php/auth.manager/add?dialog=1','管理员管理-新增','{\"dialog\":\"1\",\"__token__\":\"***\",\"group_text\":\"\",\"group\":\"1\",\"row\":{\"username\":\"guanliyuan\",\"password\":\"***\",\"password_confirm\":\"***\",\"email\":\"\",\"mobile\":\"\",\"nickname\":\"\",\"status\":\"1\"}}','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/132.0.0.0 Safari/537.36',1774343241),(26,1,'admin','/backend.php/auth.manager/get_group_list.html','管理员管理-未知(get_group_list)','{\"searchTable\":\"tbl\",\"searchKey\":\"id\",\"searchValue\":\"1\",\"orderBy\":[[\"name\",\"ASC\"]],\"showField\":\"name\",\"keyField\":\"id\",\"keyValue\":\"1\",\"searchField\":[\"name\"]}','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/132.0.0.0 Safari/537.36',1774343248),(27,1,'admin','/backend.php/auth.manager/get_group_list.html','管理员管理-未知(get_group_list)','{\"q_word\":[\"\"],\"pageNumber\":\"1\",\"pageSize\":\"200\",\"andOr\":\"OR\",\"orderBy\":[[\"name\",\"ASC\"]],\"searchTable\":\"tbl\",\"showField\":\"name\",\"keyField\":\"id\",\"searchField\":[\"name\"],\"name\":\"\"}','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/132.0.0.0 Safari/537.36',1774343250),(28,1,'admin','/backend.php/auth.manager/get_group_list.html','管理员管理-未知(get_group_list)','{\"q_word\":[\"\"],\"pageNumber\":\"1\",\"pageSize\":\"200\",\"andOr\":\"OR\",\"orderBy\":[[\"name\",\"ASC\"]],\"searchTable\":\"tbl\",\"showField\":\"name\",\"keyField\":\"id\",\"searchField\":[\"name\"],\"name\":\"\"}','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/132.0.0.0 Safari/537.36',1774343251),(29,1,'admin','/backend.php/auth.manager/get_group_list.html','管理员管理-未知(get_group_list)','{\"q_word\":[\"\"],\"pageNumber\":\"1\",\"pageSize\":\"200\",\"andOr\":\"OR\",\"orderBy\":[[\"name\",\"ASC\"]],\"searchTable\":\"tbl\",\"showField\":\"name\",\"keyField\":\"id\",\"searchField\":[\"name\"],\"name\":\"\"}','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/132.0.0.0 Safari/537.36',1774343252),(30,1,'admin','/backend.php/auth.manager/get_group_list.html','管理员管理-未知(get_group_list)','{\"searchTable\":\"tbl\",\"searchKey\":\"id\",\"searchValue\":\"1\",\"orderBy\":[[\"name\",\"ASC\"]],\"showField\":\"name\",\"keyField\":\"id\",\"keyValue\":\"1\",\"searchField\":[\"name\"]}','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/132.0.0.0 Safari/537.36',1774343271),(31,1,'admin','/backend.php/auth.manager/get_group_list.html','管理员管理-未知(get_group_list)','{\"q_word\":[\"\"],\"pageNumber\":\"1\",\"pageSize\":\"200\",\"andOr\":\"OR\",\"orderBy\":[[\"name\",\"ASC\"]],\"searchTable\":\"tbl\",\"showField\":\"name\",\"keyField\":\"id\",\"searchField\":[\"name\"],\"name\":\"\"}','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/132.0.0.0 Safari/537.36',1774343275),(32,1,'admin','/backend.php/auth.manager/get_group_list.html','管理员管理-未知(get_group_list)','{\"q_word\":[\"\"],\"pageNumber\":\"1\",\"pageSize\":\"200\",\"andOr\":\"OR\",\"orderBy\":[[\"name\",\"ASC\"]],\"searchTable\":\"tbl\",\"showField\":\"name\",\"keyField\":\"id\",\"searchField\":[\"name\"],\"name\":\"\"}','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/132.0.0.0 Safari/537.36',1774343276),(33,1,'admin','/backend.php/auth.manager/edit?id=2&dialog=1','管理员管理-编辑','{\"id\":\"2\",\"dialog\":\"1\",\"row\":{\"id\":\"2\",\"username\":\"guanliyuan\",\"password\":\"***\",\"password_confirm\":\"***\",\"email\":\"\",\"mobile\":\"\",\"nickname\":\"\",\"status\":\"1\"},\"__token__\":\"***\",\"group_text\":\"\",\"group\":\"2\"}','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/132.0.0.0 Safari/537.36',1774343277),(34,1,'admin','/backend.php/auth.manager/get_group_list.html','管理员管理-未知(get_group_list)','{\"q_word\":[\"\"],\"pageNumber\":\"1\",\"pageSize\":\"200\",\"andOr\":\"OR\",\"orderBy\":[[\"name\",\"ASC\"]],\"searchTable\":\"tbl\",\"showField\":\"name\",\"keyField\":\"id\",\"searchField\":[\"name\"],\"name\":\"\"}','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/132.0.0.0 Safari/537.36',1774343290),(35,1,'admin','/backend.php/auth.manager/get_group_list.html','管理员管理-未知(get_group_list)','{\"q_word\":[\"\"],\"pageNumber\":\"1\",\"pageSize\":\"200\",\"andOr\":\"OR\",\"orderBy\":[[\"name\",\"ASC\"]],\"searchTable\":\"tbl\",\"showField\":\"name\",\"keyField\":\"id\",\"searchField\":[\"name\"],\"name\":\"\"}','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/132.0.0.0 Safari/537.36',1774343291),(36,1,'admin','/backend.php/auth.manager/add?dialog=1','管理员管理-新增','{\"dialog\":\"1\",\"__token__\":\"***\",\"group_text\":\"\",\"group\":\"3\",\"row\":{\"username\":\"tuanzhang1\",\"password\":\"***\",\"password_confirm\":\"***\",\"email\":\"\",\"mobile\":\"\",\"nickname\":\"\",\"status\":\"1\"}}','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/132.0.0.0 Safari/537.36',1774343302),(37,1,'admin','/backend.php/auth.group/edit?id=3&dialog=1','角色管理-编辑','{\"id\":\"3\",\"dialog\":\"1\",\"__token__\":\"***\",\"row\":{\"parentid\":\"1\",\"title\":\"团长\",\"description\":\"团长\",\"rules\":\"\",\"status\":\"1\"}}','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/132.0.0.0 Safari/537.36',1774344022),(38,1,'admin','/backend.php/auth.rule/add?parentid=51&dialog=1','菜单管理-新增','{\"parentid\":\"51\",\"dialog\":\"1\",\"__token__\":\"***\",\"row\":{\"ismenu\":\"1\",\"parentid\":\"51\",\"name\":\"user.user\\/import\",\"title\":\"会员导入\",\"url\":\"\",\"icon\":\"\",\"condition\":\"\",\"menutype\":\"_iframe\",\"extend\":\"\",\"remark\":\"\",\"listorder\":\"0\",\"status\":\"1\"}}','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/132.0.0.0 Safari/537.36',1774344938),(39,1,'admin','/backend.php/auth.rule/edit?id=70&dialog=1','菜单管理-编辑','{\"id\":\"70\",\"dialog\":\"1\",\"__token__\":\"***\",\"row\":{\"ismenu\":\"1\",\"parentid\":\"51\",\"name\":\"user.user\\/import\",\"title\":\"导入\",\"url\":\"\",\"icon\":\"\",\"condition\":\"\",\"extend\":\"\",\"remark\":\"\",\"listorder\":\"0\",\"status\":\"1\",\"id\":\"70\"}}','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/132.0.0.0 Safari/537.36',1774344950),(40,1,'admin','/backend.php/auth.rule/edit?id=70&dialog=1','菜单管理-编辑','{\"id\":\"70\",\"dialog\":\"1\",\"__token__\":\"***\",\"row\":{\"ismenu\":\"0\",\"parentid\":\"51\",\"name\":\"user.user\\/import\",\"title\":\"导入\",\"url\":\"\",\"icon\":\"\",\"condition\":\"\",\"extend\":\"\",\"remark\":\"\",\"listorder\":\"0\",\"status\":\"1\",\"id\":\"70\"}}','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/132.0.0.0 Safari/537.36',1774344991),(41,1,'admin','/backend.php/auth.manager/get_group_list.html','管理员管理-未知(get_group_list)','{\"searchTable\":\"tbl\",\"searchKey\":\"id\",\"searchValue\":\"3\",\"orderBy\":[[\"name\",\"ASC\"]],\"showField\":\"name\",\"keyField\":\"id\",\"keyValue\":\"3\",\"searchField\":[\"name\"]}','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/132.0.0.0 Safari/537.36',1774345159),(42,1,'admin','/backend.php/auth.manager/get_group_list.html','管理员管理-未知(get_group_list)','{\"searchTable\":\"tbl\",\"searchKey\":\"id\",\"searchValue\":\"2\",\"orderBy\":[[\"name\",\"ASC\"]],\"showField\":\"name\",\"keyField\":\"id\",\"keyValue\":\"2\",\"searchField\":[\"name\"]}','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/132.0.0.0 Safari/537.36',1774345163),(43,1,'admin','/backend.php/auth.manager/get_group_list.html','管理员管理-未知(get_group_list)','{\"searchTable\":\"tbl\",\"searchKey\":\"id\",\"searchValue\":\"3\",\"orderBy\":[[\"name\",\"ASC\"]],\"showField\":\"name\",\"keyField\":\"id\",\"keyValue\":\"3\",\"searchField\":[\"name\"]}','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/132.0.0.0 Safari/537.36',1774345165),(44,1,'admin','/backend.php/auth.group/edit?id=3&dialog=1','角色管理-编辑','{\"id\":\"3\",\"dialog\":\"1\",\"__token__\":\"***\",\"row\":{\"parentid\":\"1\",\"title\":\"团长\",\"description\":\"团长\",\"rules\":\"50,51,52,53,54,55,56,70\",\"status\":\"1\"}}','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/132.0.0.0 Safari/537.36',1774345178),(45,2,'guanliyuan','/backend.php/index/login.html','登录','{\"__token__\":\"***\",\"username\":\"guanliyuan\",\"password\":\"***\",\"verify\":\"ygme\"}','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/132.0.0.0 Safari/537.36',1774345192),(46,2,'guanliyuan','/backend.php/index/login.html','未知(login)','{\"__token__\":\"***\",\"username\":\"admin\",\"password\":\"***\",\"verify\":\"ygme\"}','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/132.0.0.0 Safari/537.36',1774345207),(47,1,'admin','/backend.php/index/login.html','登录','{\"__token__\":\"***\",\"username\":\"admin\",\"password\":\"***\",\"verify\":\"pbhb\"}','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/132.0.0.0 Safari/537.36',1774345222),(48,1,'admin','/backend.php/auth.group/edit?id=2&dialog=1','角色管理-编辑','{\"id\":\"2\",\"dialog\":\"1\",\"__token__\":\"***\",\"row\":{\"parentid\":\"1\",\"title\":\"管理员\",\"description\":\"管理员\",\"rules\":\"50,51,52,53,54,55,56,70\",\"status\":\"1\"}}','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/132.0.0.0 Safari/537.36',1774345236),(49,1,'admin','/backend.php/auth.group/edit?id=2&dialog=1','角色管理-编辑','{\"id\":\"2\",\"dialog\":\"1\",\"__token__\":\"***\",\"row\":{\"parentid\":\"1\",\"title\":\"管理员\",\"description\":\"管理员\",\"rules\":\"52,53,54,55,56,51,50\",\"status\":\"1\"}}','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/132.0.0.0 Safari/537.36',1774345249),(50,2,'guanliyuan','/backend.php/index/login.html','登录','{\"__token__\":\"***\",\"username\":\"guanliyuan\",\"password\":\"***\",\"verify\":\"nrfz\"}','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/132.0.0.0 Safari/537.36',1774345260),(51,1,'admin','/backend.php/index/login.html','登录','{\"__token__\":\"***\",\"username\":\"admin\",\"password\":\"***\",\"verify\":\"xive\"}','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/132.0.0.0 Safari/537.36',1774345342),(52,1,'admin','/backend.php/index/login.html','登录','{\"__token__\":\"***\",\"username\":\"admin\",\"password\":\"***\",\"verify\":\"kbxd\"}','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/132.0.0.0 Safari/537.36',1774345367),(53,2,'guanliyuan','/backend.php/index/login.html','登录','{\"__token__\":\"***\",\"username\":\"guanliyuan\",\"password\":\"***\",\"verify\":\"vrjc\"}','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/132.0.0.0 Safari/537.36',1774345544),(54,2,'guanliyuan','/backend.php/index/login.html','未知(login)','{\"__token__\":\"***\",\"username\":\"guanliyuan\",\"password\":\"***\",\"verify\":\"vrjc\"}','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/132.0.0.0 Safari/537.36',1774345706),(55,1,'admin','/backend.php/index/login.html','登录','{\"__token__\":\"***\",\"username\":\"admin\",\"password\":\"***\",\"verify\":\"blph\"}','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/132.0.0.0 Safari/537.36',1774345873),(56,0,'未知','/backend.php/index/login.html','登录','{\"__token__\":\"***\",\"username\":\"guanliyuan\",\"password\":\"***\",\"verify\":\"ehww\"}','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/132.0.0.0 Safari/537.36',1774346065),(57,2,'guanliyuan','/backend.php/index/login.html','登录','{\"__token__\":\"***\",\"username\":\"guanliyuan\",\"password\":\"***\",\"verify\":\"xkcb\"}','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/132.0.0.0 Safari/537.36',1774346068),(58,3,'tuanzhang1','/backend.php/index/login.html','登录','{\"__token__\":\"***\",\"username\":\"tuanzhang1\",\"password\":\"***\",\"verify\":\"4yba\"}','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/132.0.0.0 Safari/537.36',1774346240),(59,3,'tuanzhang1','/backend.php/user.user/add?dialog=1','会员管理-新增','{\"dialog\":\"1\",\"row\":{\"username\":\"111\",\"leader_id\":\"3\",\"nickname\":\"111\",\"mobile\":\"111\",\"email\":\"\",\"password\":\"***\",\"gender\":\"0\",\"birthday\":\"\",\"motto\":\"\",\"overduedate\":\"\",\"status\":\"1\"}}','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/132.0.0.0 Safari/537.36',1774347086),(60,3,'tuanzhang1','/backend.php/user.user/add?dialog=1','会员管理-新增','{\"dialog\":\"1\",\"row\":{\"username\":\"321\",\"leader_id\":\"3\",\"nickname\":\"321\",\"mobile\":\"321321\",\"email\":\"\",\"password\":\"***\",\"gender\":\"0\",\"birthday\":\"\",\"motto\":\"\",\"overduedate\":\"\",\"status\":\"1\"}}','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/132.0.0.0 Safari/537.36',1774347396),(61,3,'tuanzhang1','/backend.php/user.user/add?dialog=1','会员管理-新增','{\"dialog\":\"1\",\"row\":{\"username\":\"321\",\"leader_id\":\"3\",\"nickname\":\"321\",\"mobile\":\"321\",\"email\":\"\",\"password\":\"***\",\"gender\":\"0\",\"birthday\":\"\",\"motto\":\"\",\"overduedate\":\"\",\"status\":\"1\"}}','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/132.0.0.0 Safari/537.36',1774347567),(62,2,'guanliyuan','/backend.php/index/login.html','登录','{\"__token__\":\"***\",\"username\":\"guanliyuan\",\"password\":\"***\",\"verify\":\"d2th\"}','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/132.0.0.0 Safari/537.36',1774347769),(63,2,'guanliyuan','/backend.php/user.user/add?dialog=1','会员管理-新增','{\"dialog\":\"1\",\"row\":{\"username\":\"123\",\"leader_id\":\"\",\"nickname\":\"123\",\"mobile\":\"123\",\"email\":\"\",\"password\":\"***\",\"gender\":\"0\",\"birthday\":\"\",\"motto\":\"\",\"overduedate\":\"\",\"status\":\"1\"}}','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/132.0.0.0 Safari/537.36',1774347796),(64,2,'guanliyuan','/backend.php/user.user/add?dialog=1','会员管理-新增','{\"dialog\":\"1\",\"row\":{\"username\":\"123\",\"leader_id\":\"\",\"nickname\":\"12344\",\"mobile\":\"123\",\"email\":\"\",\"password\":\"***\",\"gender\":\"0\",\"birthday\":\"\",\"motto\":\"\",\"overduedate\":\"\",\"status\":\"1\"}}','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/132.0.0.0 Safari/537.36',1774347800),(65,2,'guanliyuan','/backend.php/user.user/edit?id=4&dialog=1','会员管理-编辑','{\"id\":\"4\",\"dialog\":\"1\",\"row\":{\"username\":\"123\",\"leader_id\":\"3\",\"nickname\":\"12344\",\"mobile\":\"123\",\"email\":\"\",\"password\":\"***\",\"gender\":\"0\",\"birthday\":\"\",\"motto\":\"\",\"overduedate\":\"\",\"status\":\"1\",\"id\":\"4\"}}','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/132.0.0.0 Safari/537.36',1774347821),(66,2,'guanliyuan','/backend.php/user.user/add?dialog=1','会员管理-新增','{\"dialog\":\"1\",\"row\":{\"username\":\"321\",\"leader_id\":\"3\",\"nickname\":\"\",\"mobile\":\"321\",\"email\":\"\",\"password\":\"***\",\"gender\":\"0\",\"birthday\":\"\",\"motto\":\"\",\"overduedate\":\"\",\"status\":\"1\"}}','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/132.0.0.0 Safari/537.36',1774348017),(67,2,'guanliyuan','/backend.php/user.user/add?dialog=1','会员管理-新增','{\"dialog\":\"1\",\"row\":{\"username\":\"321333\",\"leader_id\":\"3\",\"nickname\":\"\",\"mobile\":\"321\",\"email\":\"\",\"password\":\"***\",\"gender\":\"0\",\"birthday\":\"\",\"motto\":\"\",\"overduedate\":\"\",\"status\":\"1\"}}','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/132.0.0.0 Safari/537.36',1774348020),(68,2,'guanliyuan','/backend.php/user.user/del','会员管理-删除','{\"action\":\"del\",\"id\":[\"1\"],\"param\":\"\"}','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/132.0.0.0 Safari/537.36',1774348029),(69,2,'guanliyuan','/backend.php/user.user/del','会员管理-删除','{\"action\":\"del\",\"id\":[\"2\"],\"param\":\"\"}','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/132.0.0.0 Safari/537.36',1774348031),(70,2,'guanliyuan','/backend.php/user.user/del','会员管理-删除','{\"action\":\"del\",\"id\":[\"5\"],\"param\":\"\"}','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/132.0.0.0 Safari/537.36',1774348037),(71,1,'admin','/backend.php/index/login.html','登录','{\"__token__\":\"***\",\"username\":\"admin\",\"password\":\"***\",\"verify\":\"byny\"}','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/132.0.0.0 Safari/537.36',1774348059),(72,1,'admin','/backend.php/user.user/add?dialog=1','会员管理-新增','{\"dialog\":\"1\",\"row\":{\"username\":\"321121\",\"leader_id\":\"3\",\"nickname\":\"\",\"mobile\":\"1231\",\"email\":\"\",\"password\":\"***\",\"gender\":\"0\",\"birthday\":\"\",\"motto\":\"\",\"overduedate\":\"\",\"status\":\"1\"}}','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/132.0.0.0 Safari/537.36',1774348082);
/*!40000 ALTER TABLE `ml_adminlog` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ml_attachment`
--

DROP TABLE IF EXISTS `ml_attachment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `ml_attachment` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `category` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '类别',
  `admin_id` smallint(3) unsigned NOT NULL DEFAULT '0' COMMENT '管理员id',
  `user_id` mediumint(8) unsigned NOT NULL DEFAULT '0' COMMENT '用户id',
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '文件名',
  `path` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '文件路径',
  `thumb` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '缩略图路径',
  `url` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '文件链接',
  `imagewidth` int(10) unsigned DEFAULT '0' COMMENT '宽度',
  `imageheight` int(10) unsigned DEFAULT '0' COMMENT '高度',
  `mime` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '文件mime类型',
  `ext` varchar(4) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '文件类型',
  `size` int(11) unsigned NOT NULL DEFAULT '0' COMMENT '文件大小',
  `md5` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '文件md5',
  `sha1` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT 'sha1 散列值',
  `driver` varchar(16) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'local' COMMENT '上传驱动',
  `create_time` int(10) unsigned DEFAULT NULL COMMENT '上传时间',
  `update_time` int(10) unsigned DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='附件表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ml_attachment`
--

LOCK TABLES `ml_attachment` WRITE;
/*!40000 ALTER TABLE `ml_attachment` DISABLE KEYS */;
/*!40000 ALTER TABLE `ml_attachment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ml_auth_group`
--

DROP TABLE IF EXISTS `ml_auth_group`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `ml_auth_group` (
  `id` mediumint(8) unsigned NOT NULL AUTO_INCREMENT COMMENT '用户组id,自增主键',
  `parentid` mediumint(8) unsigned NOT NULL DEFAULT '0' COMMENT '父组别',
  `title` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '用户组中文名称',
  `description` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '描述信息',
  `rules` text COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户组拥有的规则id，多个规则 , 隔开',
  `status` tinyint(2) NOT NULL DEFAULT '0' COMMENT '状态',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='权限组表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ml_auth_group`
--

LOCK TABLES `ml_auth_group` WRITE;
/*!40000 ALTER TABLE `ml_auth_group` DISABLE KEYS */;
INSERT INTO `ml_auth_group` VALUES (1,0,'超级管理员','拥有所有权限','*',1),(2,1,'管理员','管理员','52,53,54,55,56,51,50',1),(3,1,'团长','团长','50,51,52,53,54,55,56,70',1);
/*!40000 ALTER TABLE `ml_auth_group` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ml_auth_group_access`
--

DROP TABLE IF EXISTS `ml_auth_group_access`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `ml_auth_group_access` (
  `uid` mediumint(8) unsigned NOT NULL COMMENT '会员ID',
  `group_id` mediumint(8) unsigned NOT NULL COMMENT '级别ID',
  UNIQUE KEY `uid_group_id` (`uid`,`group_id`),
  KEY `uid` (`uid`),
  KEY `group_id` (`group_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='权限分组表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ml_auth_group_access`
--

LOCK TABLES `ml_auth_group_access` WRITE;
/*!40000 ALTER TABLE `ml_auth_group_access` DISABLE KEYS */;
INSERT INTO `ml_auth_group_access` VALUES (1,1),(2,2),(3,3);
/*!40000 ALTER TABLE `ml_auth_group_access` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ml_auth_rule`
--

DROP TABLE IF EXISTS `ml_auth_rule`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `ml_auth_rule` (
  `id` mediumint(8) unsigned NOT NULL AUTO_INCREMENT COMMENT '规则id,自增主键',
  `parentid` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '父ID',
  `name` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '规则名称',
  `title` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '规则名称',
  `icon` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '图标',
  `url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '规则URL',
  `condition` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '条件',
  `remark` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '备注',
  `ismenu` tinyint(1) unsigned NOT NULL DEFAULT '0' COMMENT '是否为菜单',
  `menutype` enum('_iframe','_blank','_layer') COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '菜单类型',
  `extend` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '扩展属性',
  `create_time` int(10) unsigned DEFAULT NULL COMMENT '创建时间',
  `update_time` int(10) unsigned DEFAULT NULL COMMENT '更新时间',
  `listorder` smallint(3) unsigned NOT NULL DEFAULT '0' COMMENT '排序',
  `status` tinyint(2) NOT NULL DEFAULT '0' COMMENT '状态',
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`),
  KEY `parentid` (`parentid`),
  KEY `listorder` (`listorder`)
) ENGINE=InnoDB AUTO_INCREMENT=71 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='节点表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ml_auth_rule`
--

LOCK TABLES `ml_auth_rule` WRITE;
/*!40000 ALTER TABLE `ml_auth_rule` DISABLE KEYS */;
INSERT INTO `ml_auth_rule` VALUES (1,0,'general','常规管理','iconfont icon-settings-4-line','','','',1,NULL,'',1691377129,1691377129,999,1),(2,0,'addon','插件管理','iconfont icon-equalizer-line','','','',1,NULL,'',1691377129,1691377129,0,1),(4,1,'general.profile','个人资料','iconfont icon-user-line','','','',1,NULL,'',1691377129,1691377129,0,1),(5,4,'general.profile/index','查看','','','','',0,NULL,'',1691377129,1691377129,0,1),(6,4,'general.profile/update','资料更新','','','','',0,NULL,'',1691377129,1691377129,0,1),(10,1,'general.config','配置管理','iconfont icon-list-settings-line','','','',1,NULL,'',1691377129,1691377129,999,1),(11,1,'general.config/setting','网站设置','iconfont icon-settings-4-line','','','',1,NULL,'',1691377129,1691377129,888,1),(12,28,'auth.rule','菜单管理','iconfont icon-list-unordered','','','',1,NULL,'',1691377129,1691377129,666,1),(13,1,'general.attachments','附件管理','iconfont icon-attachment-line','','','',1,NULL,'',1691377129,1691377129,666,1),(14,13,'general.attachments/index','查看','','','','',0,NULL,'',1691377129,1691377129,0,1),(15,13,'general.attachments/del','删除','','','','',0,NULL,'',1691377129,1691377129,0,1),(16,13,'general.attachments/getUrlFile','图片本地化','','','','',0,NULL,'',1691377129,1691377129,0,1),(17,13,'general.attachments/select','图片选择','','','','',0,NULL,'',1691377129,1691377129,0,1),(18,12,'auth.rule/index','查看','','','','',0,NULL,'',1691377129,1691377129,0,1),(19,12,'auth.rule/add','新增','','','','',0,NULL,'',1691377129,1691377129,0,1),(20,12,'auth.rule/edit','编辑','','','','',0,NULL,'',1691377129,1691377129,0,1),(21,12,'auth.rule/del','删除','','','','',0,NULL,'',1691377129,1691377129,0,1),(22,12,'auth.rule/multi','批量更新','','','','',0,NULL,'',1691377129,1691377129,0,1),(23,10,'general.config/add','新增','','','','',0,NULL,'',1691377129,1691377129,0,1),(24,10,'general.config/edit','编辑','','','','',0,NULL,'',1691377129,1691377129,0,1),(25,10,'general.config/del','删除','','','','',0,NULL,'',1691377129,1691377129,0,1),(26,10,'general.config/multi','批量更新','','','','',0,NULL,'',1691377129,1691377129,0,1),(27,10,'general.config/index','查看','','','','',0,NULL,'',1691377129,1691377129,0,1),(28,0,'auth','权限管理','iconfont icon-user-settings-line','','','',1,NULL,'',1691377129,1691377129,888,1),(29,28,'auth.manager','管理员管理','iconfont icon-user-settings-line','','','',1,NULL,'',1691377129,1691377129,999,1),(30,29,'auth.manager/index','查看','','','','',0,NULL,'',1691377129,1691377129,0,1),(31,29,'auth.manager/edit','编辑','','','','',0,NULL,'',1691377129,1691377129,0,1),(32,29,'auth.manager/del','删除','','','','',0,NULL,'',1691377129,1691377129,0,1),(33,29,'auth.manager/add','新增','','','','',0,NULL,'',1691377129,1691377129,0,1),(34,28,'auth.adminlog','管理日志','iconfont icon-history','','','',1,NULL,'',1691377129,1691377129,888,1),(35,34,'auth.adminlog/index','查看','','','','',0,NULL,'',1691377129,1691377129,0,1),(36,34,'auth.adminlog/deletelog','删除','','','','',0,NULL,'',1691377129,1691377129,0,1),(37,34,'auth.adminlog/detail','详情','','','','',0,NULL,'',1691377129,1691377129,0,1),(38,28,'auth.group','角色管理','iconfont icon-user-shared-2-line','','','',1,NULL,'',1691377129,1691377129,777,1),(41,38,'auth.group/index','查看','','','','',0,NULL,'',1691377129,1691377129,0,1),(42,38,'auth.group/add','新增','','','','',0,NULL,'',1691377129,1691377129,0,1),(43,38,'auth.group/edit','编辑','','','','',0,NULL,'',1691377129,1691377129,0,1),(44,38,'auth.group/del','删除','','','','',0,NULL,'',1691377129,1691377129,0,1),(45,2,'addon/index','查看','','','','',0,NULL,'',1691377129,1691377129,0,1),(46,2,'addon/config','配置','','','','',0,NULL,'',1691377129,1691377129,0,1),(49,2,'addon/state','禁用启用','','','','',0,NULL,'',1691377129,1691377129,0,1),(50,0,'user','会员管理','iconfont icon-user-line','','','',1,NULL,'',1714295576,1714295576,777,1),(51,50,'user.user','会员管理','iconfont icon-user-line','','','',1,NULL,'',1714295576,1714295576,99,1),(52,51,'user.user/index','查看','','','','',0,NULL,'',1714295576,1714295576,0,1),(53,51,'user.user/add','新增','','','','',0,NULL,'',1714295577,1714295577,0,1),(54,51,'user.user/edit','编辑','','','','',0,NULL,'',1714295577,1714295577,0,1),(55,51,'user.user/del','删除','','','','',0,NULL,'',1714295577,1714295577,0,1),(56,51,'user.user/multi','批量更新','','','','',0,NULL,'',1714295577,1714295577,0,1),(69,13,'general.attachments/edit','编辑','','','','',0,NULL,'',1691377129,1691377129,0,1),(70,51,'user.user/import','导入','','','','',0,'_iframe','',1774344938,1774344991,0,1);
/*!40000 ALTER TABLE `ml_auth_rule` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ml_config`
--

DROP TABLE IF EXISTS `ml_config`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `ml_config` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '配置ID',
  `name` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '配置名称',
  `type` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '配置类型',
  `title` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '配置说明',
  `group` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '配置分组',
  `options` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '配置项',
  `remark` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '配置说明',
  `create_time` int(10) unsigned DEFAULT NULL COMMENT '创建时间',
  `update_time` int(10) unsigned DEFAULT NULL COMMENT '更新时间',
  `status` tinyint(2) NOT NULL DEFAULT '0' COMMENT '状态',
  `value` text COLLATE utf8mb4_unicode_ci COMMENT '配置值',
  `visible` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '可见条件',
  `extend` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '扩展属性',
  `listorder` smallint(3) unsigned NOT NULL DEFAULT '0' COMMENT '排序',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_name` (`name`),
  KEY `type` (`type`),
  KEY `group` (`group`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='网站配置';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ml_config`
--

LOCK TABLES `ml_config` WRITE;
/*!40000 ALTER TABLE `ml_config` DISABLE KEYS */;
INSERT INTO `ml_config` VALUES (1,'name','text','站点名称','base','','',1551244923,1551244971,1,'我的网站','','',100),(2,'web_site_icp','text','备案信息','base','','',1551244923,1551244971,1,'','','',10),(3,'version','text','版本','base','','如果静态资源有变动请重新配置该值',1552435299,1552436083,1,'1.0.1','','',9),(4,'cdnurl','text','静态资源CDN','base','','如果全站静态资源使用第三方云储存请配置该值',1552435299,1552436083,1,'','','',8),(5,'web_site_statistics','textarea','站点代码','base','','',1551244957,1551244957,1,'','','',5),(6,'config_group','array','配置分组','system','','',1494408414,1494408414,1,'{\"base\":\"基础\",\"system\":\"系统\",\"develop\":\"开发\"}','','',6),(7,'theme','text','主题风格','system','','',1541752781,1541756888,1,'default','','',1),(8,'admin_forbid_ip','textarea','后台禁止访问IP','system','','匹配IP段用\"*\"占位，如192.168.*.*，多个IP地址请用英文逗号\",\"分割',1551244957,1551244957,1,'','','',2),(9,'upload_driver','radio','上传驱动','system','local:本地','图片或文件上传驱动',1541752781,1552436085,1,'local','','',0),(10,'attachmentcategory','array','附件类别','system','','',1751351438,1751351438,1,'{\"category1\":\"分类1\",\"category2\":\"分类2\",\"custom\":\"自定义\"}','','',5);
/*!40000 ALTER TABLE `ml_config` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ml_ems`
--

DROP TABLE IF EXISTS `ml_ems`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `ml_ems` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `event` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '事件',
  `email` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '邮箱',
  `code` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '验证码',
  `times` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '验证次数',
  `ip` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '操作IP',
  `create_time` int(10) unsigned DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='邮箱验证码表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ml_ems`
--

LOCK TABLES `ml_ems` WRITE;
/*!40000 ALTER TABLE `ml_ems` DISABLE KEYS */;
/*!40000 ALTER TABLE `ml_ems` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ml_field_type`
--

DROP TABLE IF EXISTS `ml_field_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `ml_field_type` (
  `name` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '字段类型',
  `title` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '中文类型名',
  `listorder` int(4) NOT NULL DEFAULT '0' COMMENT '排序',
  `default_define` varchar(128) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '默认定义',
  `ifoption` tinyint(1) unsigned NOT NULL DEFAULT '0' COMMENT '是否需要设置选项',
  `ifstring` tinyint(1) unsigned NOT NULL DEFAULT '0' COMMENT '是否自由字符',
  PRIMARY KEY (`name`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='字段类型表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ml_field_type`
--

LOCK TABLES `ml_field_type` WRITE;
/*!40000 ALTER TABLE `ml_field_type` DISABLE KEYS */;
INSERT INTO `ml_field_type` VALUES ('array','数组',7,'varchar(512) NOT NULL',0,0),('checkbox','复选框',2,'varchar(32) NOT NULL',1,0),('city','城市地区',22,'varchar(255) NOT NULL',0,0),('color','颜色值',21,'varchar(7) NOT NULL',0,0),('custom','自定义',23,'text NOT NULL',1,0),('datetime','日期和时间',15,'int(10) UNSIGNED NOT NULL',0,0),('datetimerange','日期和时间区间',16,'varchar(100) NOT NULL',0,0),('editor','编辑器',17,'mediumtext NOT NULL',0,1),('file','单文件',20,'varchar(255) NOT NULL',0,0),('files','多文件',19,'text NOT NULL',0,0),('image','单张图',11,'varchar(255) NOT NULL',0,0),('images','多张图',12,'text NOT NULL',0,0),('markdown','markdown编辑器',18,'mediumtext NOT NULL',0,1),('number','数字',14,'int(10) UNSIGNED NOT NULL',0,0),('password','密码',4,'varchar(255) NOT NULL',0,1),('radio','单选按钮',5,'char(10) NOT NULL',1,0),('select','下拉框',8,'char(10) NOT NULL',1,0),('selectpage','高级下拉框',10,'varchar(32) NOT NULL',1,0),('selects','下拉框(多选)',9,'varchar(32) NOT NULL',1,0),('switch','开关',6,'tinyint(2) UNSIGNED NOT NULL',0,0),('tags','标签',13,'varchar(255) NOT NULL',0,1),('text','输入框',1,'varchar(255) NOT NULL',0,1),('textarea','多行文本',3,'varchar(255) NOT NULL',0,1);
/*!40000 ALTER TABLE `ml_field_type` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ml_sms`
--

DROP TABLE IF EXISTS `ml_sms`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `ml_sms` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `event` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '事件',
  `mobile` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '手机号',
  `code` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '验证码',
  `times` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '验证次数',
  `ip` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '操作IP',
  `create_time` int(10) unsigned DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='短信验证码表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ml_sms`
--

LOCK TABLES `ml_sms` WRITE;
/*!40000 ALTER TABLE `ml_sms` DISABLE KEYS */;
/*!40000 ALTER TABLE `ml_sms` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ml_terms`
--

DROP TABLE IF EXISTS `ml_terms`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `ml_terms` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '分类ID',
  `parentid` smallint(5) NOT NULL DEFAULT '0' COMMENT '父ID',
  `name` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '分类名称',
  `module` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '所属模块',
  `setting` mediumtext COLLATE utf8mb4_unicode_ci COMMENT '相关配置信息',
  PRIMARY KEY (`id`),
  KEY `name` (`name`),
  KEY `module` (`module`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='分类表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ml_terms`
--

LOCK TABLES `ml_terms` WRITE;
/*!40000 ALTER TABLE `ml_terms` DISABLE KEYS */;
/*!40000 ALTER TABLE `ml_terms` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ml_user`
--

DROP TABLE IF EXISTS `ml_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `ml_user` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `username` varchar(16) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户名',
  `nickname` varchar(16) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '昵称',
  `password` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '密码',
  `encrypt` varchar(6) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '加密因子',
  `point` mediumint(8) NOT NULL DEFAULT '0' COMMENT '用户积分',
  `login` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '登录次数',
  `email` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '电子邮箱',
  `mobile` varchar(11) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '手机号',
  `gender` tinyint(1) unsigned NOT NULL DEFAULT '0' COMMENT '性别:0=未知,1=男,2=女',
  `birthday` date DEFAULT NULL COMMENT '生日',
  `motto` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '签名',
  `avatar` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '头像',
  `model_id` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '用户模型ID',
  `overduedate` int(10) unsigned DEFAULT NULL COMMENT '过期时间',
  `reg_ip` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '注册IP',
  `reg_time` int(10) unsigned DEFAULT NULL COMMENT '注册时间',
  `last_login_ip` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '最后登录IP',
  `last_login_time` int(10) unsigned DEFAULT NULL COMMENT '最后登录时间',
  `ischeck_email` tinyint(1) NOT NULL DEFAULT '0' COMMENT '是否验证过邮箱',
  `ischeck_mobile` tinyint(1) NOT NULL DEFAULT '0' COMMENT '是否验证过手机',
  `token` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT 'Token',
  `status` tinyint(1) NOT NULL DEFAULT '0' COMMENT '状态',
  `leader_id` int(10) unsigned DEFAULT NULL COMMENT '归属团长(admin.id)',
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`),
  KEY `email` (`email`),
  KEY `mobile` (`mobile`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='会员表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ml_user`
--

LOCK TABLES `ml_user` WRITE;
/*!40000 ALTER TABLE `ml_user` DISABLE KEYS */;
INSERT INTO `ml_user` VALUES (3,'321','321','fd238fada6d270e27cd3766f97651f37','06g8io',0,0,'','321',0,NULL,'','',0,NULL,'127.0.0.1',1774347567,'127.0.0.1',NULL,0,0,'',1,3),(4,'123','12344','9490ba41053f584ced679d33ac24135a','d6Tqjv',0,0,'','123',0,NULL,'','',0,NULL,'127.0.0.1',1774347800,'127.0.0.1',NULL,0,0,'',1,3),(6,'321121','','20e1e70534ed1f9989318c9097a97641','N5CZUn',0,0,'','1231',0,NULL,'','',0,NULL,'127.0.0.1',1774348082,'127.0.0.1',NULL,0,0,'',1,3);
/*!40000 ALTER TABLE `ml_user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ml_user_amount_log`
--

DROP TABLE IF EXISTS `ml_user_amount_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `ml_user_amount_log` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '会员ID',
  `amount` decimal(10,2) NOT NULL DEFAULT '0.00' COMMENT '变更余额',
  `before` decimal(10,2) NOT NULL DEFAULT '0.00' COMMENT '变更前余额',
  `after` decimal(10,2) NOT NULL DEFAULT '0.00' COMMENT '变更后余额',
  `remark` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '备注',
  `create_time` int(10) unsigned DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='会员余额变动表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ml_user_amount_log`
--

LOCK TABLES `ml_user_amount_log` WRITE;
/*!40000 ALTER TABLE `ml_user_amount_log` DISABLE KEYS */;
/*!40000 ALTER TABLE `ml_user_amount_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ml_user_group`
--

DROP TABLE IF EXISTS `ml_user_group`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `ml_user_group` (
  `id` tinyint(3) unsigned NOT NULL AUTO_INCREMENT COMMENT '会员组id',
  `name` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户组名称',
  `issystem` tinyint(1) unsigned NOT NULL DEFAULT '0' COMMENT '是否是系统组',
  `point` smallint(6) unsigned NOT NULL COMMENT '积分范围',
  `status` tinyint(1) NOT NULL DEFAULT '0' COMMENT '状态',
  `create_time` int(10) unsigned DEFAULT NULL COMMENT '创建时间',
  `update_time` int(10) unsigned DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='会员组';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ml_user_group`
--

LOCK TABLES `ml_user_group` WRITE;
/*!40000 ALTER TABLE `ml_user_group` DISABLE KEYS */;
INSERT INTO `ml_user_group` VALUES (1,'注册会员',1,0,1,1713774138,1713774138),(2,'初级会员',1,50,1,1713774138,1713774138),(3,'中级会员',1,100,1,1713774138,1713774138),(4,'高级会员',1,300,1,1713774138,1713774138);
/*!40000 ALTER TABLE `ml_user_group` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ml_user_point_log`
--

DROP TABLE IF EXISTS `ml_user_point_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `ml_user_point_log` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '会员ID',
  `point` int(10) NOT NULL DEFAULT '0' COMMENT '变更积分',
  `before` int(10) NOT NULL DEFAULT '0' COMMENT '变更前积分',
  `after` int(10) NOT NULL DEFAULT '0' COMMENT '变更后积分',
  `remark` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '备注',
  `create_time` int(10) unsigned DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='会员积分变动表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ml_user_point_log`
--

LOCK TABLES `ml_user_point_log` WRITE;
/*!40000 ALTER TABLE `ml_user_point_log` DISABLE KEYS */;
/*!40000 ALTER TABLE `ml_user_point_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ml_user_token`
--

DROP TABLE IF EXISTS `ml_user_token`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `ml_user_token` (
  `token` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'Token',
  `user_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '会员ID',
  `create_time` int(10) unsigned DEFAULT NULL COMMENT '创建时间',
  `expire_time` int(10) unsigned DEFAULT NULL COMMENT '过期时间',
  PRIMARY KEY (`token`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='会员Token表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ml_user_token`
--

LOCK TABLES `ml_user_token` WRITE;
/*!40000 ALTER TABLE `ml_user_token` DISABLE KEYS */;
INSERT INTO `ml_user_token` VALUES ('50a3c25ceacf946d9a1c5632ac7a9a9f4d741176',6,1774348082,1776940082),('9a7ae5ae59eb6bece37089ccb401c958d800b668',4,1774347800,1776939800),('e95b4d15d7c6d5480a49720551a3bc3271f7c5c6',3,1774347567,1776939567);
/*!40000 ALTER TABLE `ml_user_token` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ml_user_vip`
--

DROP TABLE IF EXISTS `ml_user_vip`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `ml_user_vip` (
  `id` tinyint(3) unsigned NOT NULL AUTO_INCREMENT COMMENT 'id',
  `level` tinyint(1) unsigned DEFAULT '0' COMMENT 'vip等级',
  `title` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'VIP名称',
  `days` smallint(6) unsigned NOT NULL COMMENT '天数',
  `amount` decimal(8,2) unsigned NOT NULL DEFAULT '0.00' COMMENT '价格',
  `equity` text COLLATE utf8mb4_unicode_ci COMMENT '权益',
  `create_time` int(10) unsigned DEFAULT NULL COMMENT '创建时间',
  `status` tinyint(1) NOT NULL DEFAULT '0' COMMENT '状态',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='VIP组';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ml_user_vip`
--

LOCK TABLES `ml_user_vip` WRITE;
/*!40000 ALTER TABLE `ml_user_vip` DISABLE KEYS */;
INSERT INTO `ml_user_vip` VALUES (1,1,'体验会员',1,1.00,'[{\"key\":\"VIP标识，彰显尊贵身份\",\"high\":\"2\"},{\"key\":\"海量资源，有效期内随心下载\",\"high\":\"1\"},{\"key\":\"无人工客服\",\"high\":\"2\"}]',1713754455,1),(2,2,'包月会员',30,20.00,'[{\"key\":\"VIP标识，彰显尊贵身份\",\"high\":\"2\"},{\"key\":\"海量资源，有效期内随心下载\",\"high\":\"1\"},{\"key\":\"5×8小时在线人工客服\",\"high\":\"2\"}]',1713755519,1),(3,3,'年卡会员',365,200.00,'[{\"key\":\"VIP标识，彰显尊贵身份\",\"high\":\"2\"},{\"key\":\"海量资源，有效期内随心下载\",\"high\":\"1\"},{\"key\":\"5×12小时在线人工客服\",\"high\":\"2\"}]',1713755820,1);
/*!40000 ALTER TABLE `ml_user_vip` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-03-24 18:36:03
