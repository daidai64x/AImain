-- MySQL dump 10.13  Distrib 8.0.44, for Win64 (x86_64)
--
-- Host: localhost    Database: ai_course_system
-- ------------------------------------------------------
-- Server version	8.0.44

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Current Database: `ai_course_system2`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `ai_course_system2` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `ai_course_system2`;

--
-- Table structure for table `announcement`
--

DROP TABLE IF EXISTS `announcement`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `announcement` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '閸忣剙鎲D',
  `title` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '閸忣剙鎲￠弽鍥暯',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci COMMENT '閸忣剙鎲￠崘鍛啇',
  `cover_image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '鐏忎線娼伴崶鍓у',
  `is_top` tinyint DEFAULT '0' COMMENT '閺勵垰鎯佺純顕€銆? 0-閸?1-閺?,
  `view_count` int DEFAULT '0' COMMENT '濞村繗顫嶅▎鈩冩殶',
  `status` tinyint DEFAULT '1' COMMENT '閻樿埖鈧? 0-閼藉顭?1-閸欐垵绔?,
  `publish_time` datetime DEFAULT NULL COMMENT '閸欐垵绔烽弮鍫曟？',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '閸掓稑缂撻弮鍫曟？',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '閺囧瓨鏌婇弮鍫曟？',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='閸忣剙鎲＄悰?;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `announcement`
--

LOCK TABLES `announcement` WRITE;
/*!40000 ALTER TABLE `announcement` DISABLE KEYS */;
INSERT INTO `announcement` VALUES (1,'濞嗐垼绻嬬€涳缚绡勯妴濠佹眽瀹搞儲娅ら懗钘夌唨绾偓閵嗗顕崇粙?,'濞嗐垼绻嬮崥鍕秴閸氬苯顒熼柅澶夋叏閵嗗﹣姹夊銉︽閼宠棄鐔€绾偓閵嗗顕崇粙瀣剁磼閺堫剝顕崇粙瀣殺鐢箓顣径褍顔嶅ǎ鍗炲弳娴滃棜袙娴滃搫浼愰弲楦垮厴閻ㄥ嫬鐔€閺堫剚顩ц箛鐐光偓浣圭壋韫囧啯濡ч張顖氭嫲鎼存梻鏁ゆ０鍡楃厵閵嗕繐n\n## 鐠囧墽鈻奸悧纭呭\n- AI閻儴鐦戦崶鎹愭皑鐎佃壈鍩呯€涳缚绡刓n- 閸︺劎鍤庢禒锝囩垳鏉╂劘顢戠€圭偠杩擻n- AI閺呴缚鍏橀崝鈺傛殌缁涙梻鏋抃n\n缁佹繂銇囩€硅泛顒熸稊鐘冲墻韫囶偓绱?,NULL,1,1,1,'2026-04-01 22:35:54','2026-04-01 22:35:54','2026-04-01 22:35:54');
/*!40000 ALTER TABLE `announcement` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `assessment_category`
--

DROP TABLE IF EXISTS `assessment_category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `assessment_category` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '閼宠棄濮忛崥宥囆?,
  `code` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '閼宠棄濮忔禒锝囩垳',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci COMMENT '閼宠棄濮忛幓蹇氬牚',
  `weight` decimal(5,2) DEFAULT '1.00' COMMENT '閺夊啴鍣?,
  `icon` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '閸ョ偓鐖?,
  `color` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '妫版粏澹?,
  `sort_order` int DEFAULT '0' COMMENT '閹烘帒绨?,
  `status` tinyint DEFAULT '1' COMMENT '閻樿埖鈧?,
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `uk_code` (`code`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='鐠囧嫭绁撮懗钘夊缁鍩嗙悰?;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `assessment_category`
--

LOCK TABLES `assessment_category` WRITE;
/*!40000 ALTER TABLE `assessment_category` DISABLE KEYS */;
INSERT INTO `assessment_category` VALUES (1,'娑撴挷绗熼惌銉ㄧ槕閼宠棄濮?,'professional_knowledge','鐎甸€涙眽瀹搞儲娅ら懗钘夌唨绾偓閻炲棜顔戦妴浣虹暬濞夋洖甯悶鍡愨偓浣鼓侀崹瀣仸閺嬪嫮鐡戞稉鎾茬瑹閻儴鐦戦惃鍕笁閹伙紕鈻兼惔?,1.00,'el-icon-reading','#409EFF',1,1,'2026-04-20 19:06:30','2026-04-20 19:06:30'),(2,'鐎圭偠杩旀惔鏃傛暏閼宠棄濮?,'practical_application','鏉╂劗鏁ら幍鈧€涳妇鐓＄拠鍡毿掗崘鍐茬杽闂勫懘妫舵０妯糕偓浣哥暚閹存劙銆嶉惄顔肩磻閸欐垹娈戦懗钘夊',1.20,'el-icon-s-platform','#67C23A',2,1,'2026-04-20 19:06:30','2026-04-20 19:06:30'),(3,'妤傛﹢妯侀崚娑欐煀閼宠棄濮?,'advanced_innovation','閻欘剛鐝涢幀婵娾偓鍐︹偓浣稿灡閺傜増鈧繄娣妴浣叫掗崘鍐差槻閺夊倿妫舵０妯兼畱閼宠棄濮?,1.50,'el-icon-magic-stick','#E6A23C',3,1,'2026-04-20 19:06:30','2026-04-20 19:06:30'),(4,'缂佺厧鎮庣槐鐘插悋閼宠棄濮?,'comprehensive_quality','閸ャ垽妲﹂崡蹇庣稊閵嗕焦鐭￠柅姘炽€冩潏淇扁偓渚€銆嶉惄顔绢吀閻炲棛鐡戠紒鐓庢値缁辩姴鍚?,1.00,'el-icon-user','#F56C6C',4,1,'2026-04-20 19:06:30','2026-04-20 19:06:30'),(5,'AI鎼存梻鏁ら懗钘夊','ai_application','娴ｈ法鏁I瀹搞儱鍙跨憴锝呭枀鐎圭偤妾梻顕€顣介惃鍕厴閸?,1.30,'el-icon-cpu','#909399',5,1,'2026-04-20 19:06:30','2026-04-20 19:06:30'),(6,'AI鐎瑰鍙忔稉搴濋浮閻?,'ai_ethics','鐎电I鐎瑰鍙忔搴ㄦ珦閵嗕椒楦￠悶鍡涙６妫版娈戠拋銈囩叀閸滃苯绨茬€电鍏橀崝?,1.10,'el-icon-warning','#b37feb',6,1,'2026-04-20 19:06:30','2026-04-20 19:06:30');
/*!40000 ALTER TABLE `assessment_category` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `assessment_item`
--

DROP TABLE IF EXISTS `assessment_item`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `assessment_item` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `category_id` bigint NOT NULL COMMENT '閼宠棄濮忕猾璇插焼ID',
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '鐠囧嫭绁存い鐟版倳缁?,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci COMMENT '鐠囧嫭绁存い瑙勫伎鏉?,
  `max_score` int DEFAULT '100' COMMENT '閺堚偓妤傛ê鍨?,
  `weight` decimal(5,2) DEFAULT '1.00' COMMENT '閺夊啴鍣?,
  `sort_order` int DEFAULT '0' COMMENT '閹烘帒绨?,
  `status` tinyint DEFAULT '1' COMMENT '閻樿埖鈧?,
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_category` (`category_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='鐠囧嫭绁存い纭呫€?;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `assessment_item`
--

LOCK TABLES `assessment_item` WRITE;
/*!40000 ALTER TABLE `assessment_item` DISABLE KEYS */;
INSERT INTO `assessment_item` VALUES (1,1,'閻炲棜顔戦惌銉ㄧ槕濞村鐛?,'閸╄櫣顢呴悶鍡氼啈閻儴鐦戦惃鍕ゴ妤犲本鍨氱紒?,100,1.00,1,1,'2026-04-20 19:06:30','2026-04-20 19:06:30'),(2,1,'閻儴鐦戦崶鎹愭皑鐎瑰本鍨氭惔?,'閻儴鐦戦崶鎹愭皑鐎涳缚绡勭€瑰本鍨氶幆鍛枌',100,0.80,2,1,'2026-04-20 19:06:30','2026-04-20 19:06:30'),(3,1,'濮掑倸搴烽悶鍡毿?,'鐎佃鐗宠箛鍐╊洤韫囩數娈戦悶鍡毿掔粙瀣',100,0.90,3,1,'2026-04-20 19:06:30','2026-04-20 19:06:30'),(4,2,'娴狅絿鐖滅€圭偠杩?,'閸︺劎鍤庣紓鏍柤缂佸啩绡勯幋鎰摋',100,1.20,1,1,'2026-04-20 19:06:30','2026-04-20 19:06:30'),(5,2,'妞ゅ湱娲扮€瑰本鍨?,'鐎圭偠杩旀い鍦窗鐎瑰本鍨氶幆鍛枌',100,1.00,2,1,'2026-04-20 19:06:30','2026-04-20 19:06:30'),(6,2,'闂傤噣顣界憴锝呭枀','鐟欙絽鍠呯€圭偤妾梻顕€顣介惃鍕厴閸?,100,1.10,3,1,'2026-04-20 19:06:30','2026-04-20 19:06:30'),(7,3,'閸掓稒鏌婇幀婵堟樊','閸掓稒鏌婇弬瑙勵攳鐠佹崘顓搁懗钘夊',100,1.00,1,1,'2026-04-20 19:06:30','2026-04-20 19:06:30'),(8,3,'閻梻鈹掗懗钘夊','閻欘剛鐝涢惍鏃傗敀閸滃本甯扮槐銏ｅ厴閸?,100,1.00,2,1,'2026-04-20 19:06:30','2026-04-20 19:06:30'),(9,3,'缁旂偠绂岄幋鎰摋','鐎涳妇顫栫粩鐐剁閼惧嘲顨涢幆鍛枌',100,1.20,3,1,'2026-04-20 19:06:30','2026-04-20 19:06:30'),(10,4,'閸ャ垽妲﹂崡蹇庣稊','閸ャ垽妲﹂崥鍫滅稊鐞涖劎骞?,100,1.00,1,1,'2026-04-20 19:06:30','2026-04-20 19:06:30'),(11,4,'濞岀喖鈧俺銆冩潏?,'鐞涖劏鎻崪灞剧煛闁俺鍏橀崝?,100,0.90,2,1,'2026-04-20 19:06:30','2026-04-20 19:06:30'),(12,4,'鐎涳缚绡勯幀浣稿','鐎涳缚绡勭粔顖涚€幀褍鎷版稉璇插З閹?,100,0.80,3,1,'2026-04-20 19:06:30','2026-04-20 19:06:30'),(13,5,'AI瀹搞儱鍙挎担璺ㄦ暏','閻旂喓绮屾担璺ㄦ暏閸氬嫮琚獳I瀹搞儱鍙?,100,1.00,1,1,'2026-04-20 19:06:30','2026-04-20 19:06:30'),(14,5,'AI閸斺晜鏆€娴滄帒濮?,'娑撳盯I閸斺晜鏆€閻ㄥ嫪绨伴崝銊ㄥ窛闁?,100,0.80,2,1,'2026-04-20 19:06:30','2026-04-20 19:06:30'),(15,5,'AI妞ゅ湱娲扮€圭偠杩?,'AI閻╃鍙фい鍦窗鐎圭偠杩旂紒蹇涚崣',100,1.20,3,1,'2026-04-20 19:06:30','2026-04-20 19:06:30'),(16,6,'鐎瑰鍙忛幇蹇氱槕','AI鐎瑰鍙忔搴ㄦ珦鐠併倗鐓?,100,1.00,1,1,'2026-04-20 19:06:30','2026-04-20 19:06:30'),(17,6,'娴硷妇鎮婇崚銈嗘焽','AI娴硷妇鎮婇梻顕€顣介崚銈嗘焽閼宠棄濮?,100,1.00,2,1,'2026-04-20 19:06:30','2026-04-20 19:06:30'),(18,6,'閸氬牐顫夋惔鏃傛暏','閸氬牐顫夋担璺ㄦ暏AI閻ㄥ嫯鍏橀崝?,100,0.90,3,1,'2026-04-20 19:06:30','2026-04-20 19:06:30');
/*!40000 ALTER TABLE `assessment_item` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `assessment_ranking`
--

DROP TABLE IF EXISTS `assessment_ranking`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `assessment_ranking` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL COMMENT '閻劍鍩汭D',
  `total_score` decimal(5,2) DEFAULT NULL COMMENT '缂佺厧鎮庨幀璇插瀻',
  `overall_rank` int DEFAULT NULL COMMENT '缂佺厧鎮庨幒鎺戞倳',
  `total_users` int DEFAULT NULL COMMENT '閸欏倷绗岄幒鎺戞倳閹姹夐弫?,
  `assess_period` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '鐠囧嫭绁撮崨銊︽埂: weekly/monthly/all',
  `period_start` date DEFAULT NULL COMMENT '閸涖劍婀″鈧慨瀣）閺?,
  `period_end` date DEFAULT NULL COMMENT '閸涖劍婀＄紒鎾存将閺冦儲婀?,
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_user` (`user_id`) USING BTREE,
  KEY `idx_period` (`assess_period`,`period_start`) USING BTREE,
  KEY `idx_rank` (`overall_rank`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='鐠囧嫭绁撮幒鎺戞倳鐞?;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `assessment_ranking`
--

LOCK TABLES `assessment_ranking` WRITE;
/*!40000 ALTER TABLE `assessment_ranking` DISABLE KEYS */;
INSERT INTO `assessment_ranking` VALUES (1,3,0.00,1,1,'all','2024-01-01','2026-04-22','2026-04-22 21:46:14','2026-04-22 21:46:14'),(2,1,85.00,1,100,'all',NULL,NULL,'2026-04-22 21:49:02','2026-04-22 21:49:02'),(3,2,78.00,2,100,'all',NULL,NULL,'2026-04-22 21:49:02','2026-04-22 21:49:02'),(4,3,92.00,3,100,'all',NULL,NULL,'2026-04-22 21:49:02','2026-04-22 21:49:02'),(5,4,65.00,10,100,'all',NULL,NULL,'2026-04-22 21:49:02','2026-04-22 21:49:02'),(6,5,73.00,5,100,'all',NULL,NULL,'2026-04-22 21:49:02','2026-04-22 21:49:02'),(7,1,85.00,1,100,'all',NULL,NULL,'2026-04-22 22:26:55','2026-04-22 22:26:55'),(8,2,78.00,2,100,'all',NULL,NULL,'2026-04-22 22:26:55','2026-04-22 22:26:55'),(9,3,92.00,3,100,'all',NULL,NULL,'2026-04-22 22:26:55','2026-04-22 22:26:55'),(10,4,65.00,10,100,'all',NULL,NULL,'2026-04-22 22:26:55','2026-04-22 22:26:55'),(11,5,73.00,5,100,'all',NULL,NULL,'2026-04-22 22:26:55','2026-04-22 22:26:55');
/*!40000 ALTER TABLE `assessment_ranking` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `assessment_record`
--

DROP TABLE IF EXISTS `assessment_record`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `assessment_record` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL COMMENT '閻劍鍩汭D',
  `category_id` bigint NOT NULL COMMENT '閼宠棄濮忕猾璇插焼ID',
  `item_id` bigint NOT NULL COMMENT '鐠囧嫭绁存い绗紻',
  `score` decimal(5,2) DEFAULT NULL COMMENT '瀵版鍨?,
  `max_score` decimal(5,2) DEFAULT '100.00' COMMENT '濠娾€冲瀻',
  `source` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '瀵版鍨庨弶銉︾爱: quiz/code/progress/manual',
  `source_id` bigint DEFAULT NULL COMMENT '閺夈儲绨甀D',
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '婢跺洦鏁?,
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_user` (`user_id`) USING BTREE,
  KEY `idx_category` (`category_id`) USING BTREE,
  KEY `idx_user_category` (`user_id`,`category_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='鐠囧嫭绁寸拋鏉跨秿鐞?;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `assessment_record`
--

LOCK TABLES `assessment_record` WRITE;
/*!40000 ALTER TABLE `assessment_record` DISABLE KEYS */;
INSERT INTO `assessment_record` VALUES (1,4,1,1,0.00,170.00,'test',2,NULL,'2026-04-20 23:13:38','2026-04-20 23:13:38'),(2,4,1,1,0.00,170.00,'test',3,NULL,'2026-04-20 23:16:55','2026-04-20 23:16:55'),(3,4,1,1,40.00,170.00,'test',5,NULL,'2026-04-20 23:34:01','2026-04-20 23:34:01'),(4,4,2,4,70.00,170.00,'test',6,NULL,'2026-04-21 16:06:00','2026-04-21 16:06:00'),(5,3,1,1,0.00,170.00,'test',7,NULL,'2026-04-22 18:37:11','2026-04-22 18:37:11'),(6,1,1,1,85.00,100.00,NULL,NULL,NULL,'2026-04-22 21:49:14','2026-04-22 21:49:14'),(7,1,2,5,72.00,100.00,NULL,NULL,NULL,'2026-04-22 21:49:14','2026-04-22 21:49:14'),(8,1,3,9,68.00,100.00,NULL,NULL,NULL,'2026-04-22 21:49:14','2026-04-22 21:49:14'),(9,1,4,13,55.00,100.00,NULL,NULL,NULL,'2026-04-22 21:49:14','2026-04-22 21:49:14'),(10,1,5,17,45.00,100.00,NULL,NULL,NULL,'2026-04-22 21:49:14','2026-04-22 21:49:14'),(11,1,6,21,78.00,100.00,NULL,NULL,NULL,'2026-04-22 21:49:14','2026-04-22 21:49:14');
/*!40000 ALTER TABLE `assessment_record` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `assessment_summary`
--

DROP TABLE IF EXISTS `assessment_summary`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `assessment_summary` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL COMMENT '閻劍鍩汭D',
  `category_id` bigint NOT NULL COMMENT '閼宠棄濮忕猾璇插焼ID',
  `total_score` decimal(5,2) DEFAULT NULL COMMENT '閹鍨?,
  `max_score` decimal(5,2) DEFAULT '100.00' COMMENT '濠娾€冲瀻',
  `level` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '缁涘楠? A/B/C/D/E',
  `rank_in_category` int DEFAULT NULL COMMENT '鐠囥儴鍏橀崝娑欏笓閸?,
  `total_users` int DEFAULT NULL COMMENT '閸欏倷绗岄幒鎺戞倳閹姹夐弫?,
  `last_assess_time` datetime DEFAULT NULL COMMENT '閺堚偓閸氬氦鐦庡ù瀣闂?,
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `uk_user_category` (`user_id`,`category_id`) USING BTREE,
  KEY `idx_user` (`user_id`) USING BTREE,
  KEY `idx_category` (`category_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='鐠囧嫭绁村Ч鍥ㄢ偓鏄忋€?;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `assessment_summary`
--

LOCK TABLES `assessment_summary` WRITE;
/*!40000 ALTER TABLE `assessment_summary` DISABLE KEYS */;
INSERT INTO `assessment_summary` VALUES (1,4,1,13.33,100.00,'E',1,1,'2026-04-20 23:34:01','2026-04-20 23:13:37','2026-04-20 23:34:01'),(2,4,2,70.00,100.00,'C',1,0,'2026-04-21 16:05:59','2026-04-21 16:05:59','2026-04-21 16:05:59'),(3,3,1,0.00,100.00,'E',2,1,'2026-04-22 18:37:11','2026-04-22 18:37:11','2026-04-22 18:37:11'),(4,1,1,85.00,100.00,NULL,1,10,NULL,'2026-04-22 22:25:37','2026-04-22 22:25:37'),(5,1,2,72.00,100.00,NULL,3,10,NULL,'2026-04-22 22:25:37','2026-04-22 22:25:37'),(6,1,3,68.00,100.00,NULL,4,10,NULL,'2026-04-22 22:25:37','2026-04-22 22:25:37'),(7,1,4,55.00,100.00,NULL,7,10,NULL,'2026-04-22 22:25:37','2026-04-22 22:25:37'),(8,1,5,45.00,100.00,NULL,8,10,NULL,'2026-04-22 22:25:37','2026-04-22 22:25:37'),(9,1,6,78.00,100.00,NULL,2,10,NULL,'2026-04-22 22:25:37','2026-04-22 22:25:37');
/*!40000 ALTER TABLE `assessment_summary` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `chat_history`
--

DROP TABLE IF EXISTS `chat_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `chat_history` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '鐠佹澘缍岻D',
  `user_id` bigint NOT NULL COMMENT '閻劍鍩汭D',
  `session_id` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '娴兼俺鐦絀D',
  `role` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '鐟欐帟澹? user/assistant',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '濞戝牊浼呴崘鍛啇',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '閸掓稑缂撻弮鍫曟？',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `user_id` (`user_id`) USING BTREE,
  CONSTRAINT `chat_history_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=37 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='AI閼卞﹤銇夌拋鏉跨秿鐞?;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `chat_history`
--

LOCK TABLES `chat_history` WRITE;
/*!40000 ALTER TABLE `chat_history` DISABLE KEYS */;
INSERT INTO `chat_history` VALUES (1,2,'session_1775055710819_56t9gjkqb','user','娴ｇ姴銈介敍灞惧灉閹啿顒熸稊鐘崇箒鎼达箑顒熸稊?,'2026-04-01 23:02:02'),(2,2,'session_1775055710819_56t9gjkqb','assistant','濞ｅ崬瀹崇€涳缚绡勯敍鍦杄ep Learning閿涘妲搁張鍝勬珤鐎涳缚绡勯惃鍕娑擃亜鐡欐０鍡楃厵閿涘苯鐣犳担璺ㄦ暏婢舵艾鐪扮粊鐐电病缂冩垹绮堕弶銉ヮ劅娑旂姵鏆熼幑顔炬畱鐏炲倹顐奸崠鏍€冪粈鎭掆偓鍌涚箒鎼达箑顒熸稊鐘叉躬閸ユ儳鍎氱拠鍡楀焼閵嗕浇顕㈤棅瀹犵槕閸掝偁鈧浇鍤滈悞鎯邦嚔鐟封偓婢跺嫮鎮婄粵澶愵暙閸╃喎褰囧妞剧啊缁愪胶鐗幀褑绻樼仦鏇樷偓鍌氱埗鐟欎胶娈戝ǎ鍗炲鐎涳缚绡勫Ο鈥崇€烽崠鍛閿涙NN閿涘牆宓庣粔顖滎殻缂佸繒缍夌紒婊愮礆閵嗕阜NN閿涘牆鎯婇悳顖滎殻缂佸繒缍夌紒婊愮礆閵嗕箑ransformer缁涘鈧?,'2026-04-01 23:02:02'),(3,2,'session_1775187718492_8hk9wuopq','user','k-means娴犫偓娑斿牊鍓伴幀?,'2026-04-03 11:42:12'),(4,2,'session_1775187718492_8hk9wuopq','assistant','鏉╂瑦妲告稉鈧稉顏勭发婵傜晫娈戦梻顕€顣介敍浣风稊娑撶瘓I鐠囧墽鈻奸崝鈺傛殌閿涘本鍨滄稉鏄忣洣閸欘垯浜掔敮顔荤稑鐟欙絿鐡熸禒銉ょ瑓閺傚綊娼伴惃鍕６妫版﹫绱癨n\n- 娴滃搫浼愰弲楦垮厴閸╄櫣顢呭鍌氬悍\n- 閺堝搫娅掔€涳缚绡勭粻妤佺《閸樼喓鎮奬n- 濞ｅ崬瀹崇€涳缚绡勬稉搴ｎ殻缂佸繒缍夌紒娣簄- 閻儴鐦戦崶鎹愭皑閹垛偓閺堢棆n- 婢堆嗩嚔鐟封偓濡€崇€穃n- Python缂傛牜鈻兼稉搴濆敩閻胶銇氭笟濯唍\n鐠囧嘲鐨剧拠鏇㈡６閹存垼绻栨禍娑欐煙闂堛垻娈戦梻顕€顣介敍灞惧灉娴兼艾鏁栭崝娑楄礋娴ｇ姾袙缁涙棑绱?,'2026-04-03 11:42:12'),(5,2,'session_1775187718492_8hk9wuopq','user','Python缂傛牜鈻兼稉搴濆敩閻胶銇氭笟?,'2026-04-03 11:42:34'),(6,2,'session_1775187718492_8hk9wuopq','assistant','Python閺勵垯姹夊銉︽閼充粙顣崺鐔告付濞翠浇顢戦惃鍕椽缁嬪顕㈢懛鈧稊瀣╃閵嗗倸鐣犻崗閿嬫箒缁犫偓濞蹭焦妲楃拠鑽ゆ畱鐠囶厽纭堕妴浣疯荡鐎靛瞼娈戠粔鎴濐劅鐠侊紕鐣绘惔鎿勭礄婵′炯umPy閵嗕赋andas閿涘鎷伴張鍝勬珤鐎涳缚绡勫鍡樼仸閿涘牆顩ensorFlow閵嗕赋yTorch閿涘鈧揪ython闁倸鎮庨悽銊ょ艾閺佺増宓佹径鍕倞閵嗕焦膩閸ㄥ顔勭紒鍐︹偓浣虹暬濞夋洖鐤勯悳鎵搼娴犺濮熼妴?,'2026-04-03 11:42:34'),(7,2,'session_1775187718492_8hk9wuopq','user','娴ｇ姵妲告禒鈧稊鍫濆斧閻?,'2026-04-03 11:44:18'),(8,2,'session_1775187718492_8hk9wuopq','assistant','鏉╂瑦妲告稉鈧稉顏勭发婵傜晫娈戦梻顕€顣介敍浣风稊娑撶瘓I鐠囧墽鈻奸崝鈺傛殌閿涘本鍨滄稉鏄忣洣閸欘垯浜掔敮顔荤稑鐟欙絿鐡熸禒銉ょ瑓閺傚綊娼伴惃鍕６妫版﹫绱癨n\n- 娴滃搫浼愰弲楦垮厴閸╄櫣顢呭鍌氬悍\n- 閺堝搫娅掔€涳缚绡勭粻妤佺《閸樼喓鎮奬n- 濞ｅ崬瀹崇€涳缚绡勬稉搴ｎ殻缂佸繒缍夌紒娣簄- 閻儴鐦戦崶鎹愭皑閹垛偓閺堢棆n- 婢堆嗩嚔鐟封偓濡€崇€穃n- Python缂傛牜鈻兼稉搴濆敩閻胶銇氭笟濯唍\n鐠囧嘲鐨剧拠鏇㈡６閹存垼绻栨禍娑欐煙闂堛垻娈戦梻顕€顣介敍灞惧灉娴兼艾鏁栭崝娑楄礋娴ｇ姾袙缁涙棑绱?,'2026-04-03 11:44:18'),(9,2,'session_1775557791068_usjzr5bcz','user','娴ｇ姴銈?,'2026-04-07 18:29:58'),(10,2,'session_1775557791068_usjzr5bcz','assistant','娴ｇ姴銈介敍浣瑰灉閺勭枆I鐠囧墽鈻奸崝鈺傛殌閿涘苯绶㈡妯哄彺娑撹桨缍橀張宥呭閵嗗倷缍橀崣顖欎簰闂傤喗鍨滈崗鍏呯艾娴滃搫浼愰弲楦垮厴閵嗕焦婧€閸ｃ劌顒熸稊鐘偓浣圭箒鎼达箑顒熸稊鐘偓浣虹叀鐠囧棗娴樼拫杈╃搼閺傚綊娼伴惃鍕６妫版﹫绱濋幋鎴滅窗鐏忚棄濮忔稉杞扮稑鐟欙絿鐡熼妴?,'2026-04-07 18:29:58'),(11,2,'session_1775557791068_usjzr5bcz','user','娴ｇ姵妲告禒鈧稊鍫熌侀崹?,'2026-04-07 18:30:05'),(12,2,'session_1775557791068_usjzr5bcz','assistant','鏉╂瑦妲告稉鈧稉顏勭发婵傜晫娈戦梻顕€顣介敍浣风稊娑撶瘓I鐠囧墽鈻奸崝鈺傛殌閿涘本鍨滄稉鏄忣洣閸欘垯浜掔敮顔荤稑鐟欙絿鐡熸禒銉ょ瑓閺傚綊娼伴惃鍕６妫版﹫绱癨n\n- 娴滃搫浼愰弲楦垮厴閸╄櫣顢呭鍌氬悍\n- 閺堝搫娅掔€涳缚绡勭粻妤佺《閸樼喓鎮奬n- 濞ｅ崬瀹崇€涳缚绡勬稉搴ｎ殻缂佸繒缍夌紒娣簄- 閻儴鐦戦崶鎹愭皑閹垛偓閺堢棆n- 婢堆嗩嚔鐟封偓濡€崇€穃n- Python缂傛牜鈻兼稉搴濆敩閻胶銇氭笟濯唍\n鐠囧嘲鐨剧拠鏇㈡６閹存垼绻栨禍娑欐煙闂堛垻娈戦梻顕€顣介敍灞惧灉娴兼艾鏁栭崝娑楄礋娴ｇ姾袙缁涙棑绱?,'2026-04-07 18:30:05'),(13,2,'session_1775574727521_3utxb08q7','user','鐠у嘲娲挎晶?,'2026-04-07 23:12:11'),(14,2,'session_1775574755257_sh1tftkh1','user','娴ｇ姴銈?,'2026-04-07 23:12:38'),(15,2,'session_1775574755257_sh1tftkh1','assistant','娴ｇ姴銈介敍浣哥发妤傛ê鍙撮懗钘夊簻閸斺晙缍橀妴鍌濐嚞闂傤喗婀佹禒鈧稊鍫ユ６妫版ɑ鍨滈崣顖欎簰鐢喕缍樼憴锝囩摕閸氭绱?,'2026-04-07 23:12:46'),(16,2,'session_1775574727521_3utxb08q7','assistant','\"鐠у嘲娲挎晶姗? 鏉╂瑤閲滈惌顓☆嚔閸欘垵鍏橀弶銉︾爱娴滃簼鑵戦崶鐣屾畱瀵よ櫣鐡氶弬鍥у娑擃叏绱濈€瑰啴鈧艾鐖堕悽銊︽降瑜般垹顔愭禍杞版粦鐎甸€涚艾閺屾劗顫掓禍瀣⒖閹存牜骞囩挒锛勬畱閸ф艾娴愰崪灞芥渐鐎规碍鈧礁瀹抽妴鍌氭躬閻滈鍞粈鍙ョ窗閿涘矁绻栨稉顏嗙叚鐠囶厺绡冮崣顖濆厴閹稿洣绔存禍娑楁眽鐎电懓顦婚悾灞烩偓浣恒仦娴兼矮绨ㄦ禒鑸靛灗閸忔湹绮弬褰掓桨閹镐焦婀佹潏鍐ㄥ繁閻ㄥ嫬鐣ㄩ崗銊﹀妳閹存牠妲诲鈥崇妇閻炲棎鈧繐n\n娓氬顩ч敍灞芥躬閺€鎸庝笉閵嗕礁鍟楁禍瀣暙閸╃噦绱濇禍杞版粦閸欘垵鍏樻导姘愁嚛閳ユ粏鎹ｉ崶鏉戭暰閳ユ繃娼佃ぐ銏狀啇鐎佃鏂傛惔婊勬杺缁涙牗鍨ㄩ弻鎰昂闁插秴銇囨禍瀣╂閹镐椒绻氱€瑰牏鐝涢崷铏规畱閹礁瀹抽敍宀冾吇娑撳搫绨茬拠銉ょ箽閹镐椒绔寸€规氨娈戠捄婵堫瀲閼板奔绗夐崣鍌欑瑢閸忔湹鑵戦惃鍕吙鐠佺儤鍨ㄩ懓鍛邦攽閸斻劊鈧倸婀禍娲閸忓磭閮存稉顓ㄧ礉閳ユ粏鎹ｉ崶鏉戭暰閳ユ繂褰查懗鑺ュ壈閸涘磭娼冩稉鈧粔宥咁嚠娴滆桨绗屾禍杞扮闂傛潙鍙х化鑽ゆ畱娣囨繃濮㈤崪宀冪殤閹卞骸顕鍛畱閺傜懓绱￠妴淇搉\n鐠囬攱褰佹笟娑欐纯婢舵氨娈戞稉濠佺瑓閺傚洣淇婇幁顖ょ礉娴犮儰绌堕幋鎴犵舶閸戠儤娲块崙鍡欌€橀惃鍕礀缁涙柣鈧?,'2026-04-07 23:12:50'),(17,2,'session_1775574778914_34dneg69p','user','娴ｇ姴銈?,'2026-04-07 23:13:02'),(18,2,'session_1775574778914_34dneg69p','assistant','娴ｇ姴銈介敍浣哥发妤傛ê鍙寸憴浣稿煂娴ｇ姰鈧倹婀佹禒鈧稊鍫ユ６妫版ɑ鍨滈崣顖欎簰鐢喖濮担鐘盒掔粵鏂挎偋閿?,'2026-04-07 23:13:05'),(19,2,'session_1775574778914_34dneg69p','user','娴ｇ姵妲告禒鈧稊鍫熌侀崹?,'2026-04-07 23:13:12'),(20,2,'session_1775574778914_34dneg69p','assistant','閹存垶妲搁悽閬嶆▼闁插奔绨惍鏂垮絺閻ㄥ嫯绉存径褑顫夊Ο陇顕㈢懛鈧Ο鈥崇€烽妴鍌涘灉閸欘偊鈧矮绠熼崡鍐６閿涘本妲搁梼鍧楀櫡娴滄垶甯归崙铏规畱娑撯偓缁夊秹鈧氨鏁ら崹瀣暕鐠侇厾绮岀拠顓♀枅濡€崇€烽妴?,'2026-04-07 23:13:13'),(21,4,'session_1776697247153','user','鐎涳缚绡勭捄顖滃殠鐟欏嫬鍨?,'2026-04-20 23:01:01'),(22,4,'session_1776697247153','assistant','鏉╂瑦妲告稉鈧稉顏勭发婵傜晫娈戦梻顕€顣介敍浣风稊娑撶瘓I鐠囧墽鈻奸崝鈺傛殌閿涘本鍨滄稉鏄忣洣閸欘垯浜掔敮顔荤稑鐟欙絿鐡熸禒銉ょ瑓閺傚綊娼伴惃鍕６妫版﹫绱癨n\n- 娴滃搫浼愰弲楦垮厴閸╄櫣顢呭鍌氬悍\n- 閺堝搫娅掔€涳缚绡勭粻妤佺《閸樼喓鎮奬n- 濞ｅ崬瀹崇€涳缚绡勬稉搴ｎ殻缂佸繒缍夌紒娣簄- 閻儴鐦戦崶鎹愭皑閹垛偓閺堢棆n- 婢堆嗩嚔鐟封偓濡€崇€穃n- Python缂傛牜鈻兼稉搴濆敩閻胶銇氭笟濯唍\n鐠囧嘲鐨剧拠鏇㈡６閹存垼绻栨禍娑欐煙闂堛垻娈戦梻顕€顣介敍灞惧灉娴兼艾鏁栭崝娑楄礋娴ｇ姾袙缁涙棑绱?,'2026-04-20 23:01:01'),(23,4,'session_1776697247153','user','娴滃搫浼愰弲楦垮厴閸╄櫣顢呭鍌氬悍','2026-04-20 23:01:07'),(24,4,'session_1776697247153','assistant','娴滃搫浼愰弲楦垮厴閿涘湏rtificial Intelligence閿涘瞼鐣濈粔鐧咺閿涘妲哥拋锛勭暬閺堣櫣顫栫€涳妇娈戞稉鈧稉顏勫瀻閺€顖ょ礉閺冦劌婀惍鏃傗敀閸滃苯绱戦崣鎴ｅ厴婢剁喐膩閹风喆鈧礁娆㈡导绋挎嫲閹碘晛鐫嶆禍铏硅閺呴缚鍏橀惃鍕倞鐠佹亽鈧焦鏌熷▔鏇樷偓浣瑰Η閺堫垰鎷版惔鏃傛暏缁崵绮洪妴鍌欐眽瀹搞儲娅ら懗鐣屾畱娑撴槒顩﹂惍鏃傗敀妫板棗鐓欓崠鍛閿涙碍婧€閸ｃ劌顒熸稊鐘偓浣圭箒鎼达箑顒熸稊鐘偓浣藉殰閻掓儼顕㈢懛鈧径鍕倞閵嗕浇顓哥粻妤佹簚鐟欏棜顫庨妴浣风瑩鐎瑰墎閮寸紒鐔虹搼閵?,'2026-04-20 23:01:07'),(25,4,'session_1776697247153','user','娴犫偓娑斿牊妲搁張鍝勬珤鐎涳缚绡勯敍?,'2026-04-20 23:01:15'),(26,4,'session_1776697247153','assistant','閺堝搫娅掔€涳缚绡勯敍鍦chine Learning閿涘妲告禍鍝勪紣閺呴缚鍏橀惃鍕壋韫囧啰鐖虹粚鍫曨暙閸╃喍绠ｆ稉鈧敍灞界暊娴ｈ儻顓哥粻妤佹簚缁崵绮洪懗钘夘檮娴犲孩鏆熼幑顔昏厬閼奉亜濮╃€涳缚绡勯崪灞炬暭鏉╂冻绱濋懓灞炬￥闂団偓鏉╂稖顢戦弰搴ｂ€橀惃鍕椽缁嬪鈧倷瀵岀憰浣鸿閸ㄥ瀵橀幏顒婄窗\n1. 閻╂垹娼辩€涳缚绡勯敍姘▏閻劍鐖ｇ拋鐗堟殶閹诡喛绻樼悰宀冾唲缂佸儨n2. 閺冪姷娲冮惈锝咁劅娑旂媴绱版禒搴㈡弓閺嶅洩顔囬弫鐗堝祦娑擃厼褰傞悳鐗埬佸寤玭3. 瀵搫瀵茬€涳缚绡勯敍姘垛偓姘崇箖娑撳海骞嗘晶鍐ф唉娴滄帒顒熸稊鐘虫付娴兼鐡ラ悾?,'2026-04-20 23:01:15'),(27,4,'session_1776697247153','user','婵″倷缍嶉柅澶嬪閸氬牓鈧倻娈戦張鍝勬珤鐎涳缚绡勭粻妤佺《閿?,'2026-04-20 23:01:18'),(28,4,'session_1776697247153','assistant','閺堝搫娅掔€涳缚绡勯敍鍦chine Learning閿涘妲告禍鍝勪紣閺呴缚鍏橀惃鍕壋韫囧啰鐖虹粚鍫曨暙閸╃喍绠ｆ稉鈧敍灞界暊娴ｈ儻顓哥粻妤佹簚缁崵绮洪懗钘夘檮娴犲孩鏆熼幑顔昏厬閼奉亜濮╃€涳缚绡勯崪灞炬暭鏉╂冻绱濋懓灞炬￥闂団偓鏉╂稖顢戦弰搴ｂ€橀惃鍕椽缁嬪鈧倷瀵岀憰浣鸿閸ㄥ瀵橀幏顒婄窗\n1. 閻╂垹娼辩€涳缚绡勯敍姘▏閻劍鐖ｇ拋鐗堟殶閹诡喛绻樼悰宀冾唲缂佸儨n2. 閺冪姷娲冮惈锝咁劅娑旂媴绱版禒搴㈡弓閺嶅洩顔囬弫鐗堝祦娑擃厼褰傞悳鐗埬佸寤玭3. 瀵搫瀵茬€涳缚绡勯敍姘垛偓姘崇箖娑撳海骞嗘晶鍐ф唉娴滄帒顒熸稊鐘虫付娴兼鐡ラ悾?,'2026-04-20 23:01:18'),(29,3,'session_1776856000569','user','閻㈢喐鍨氶崶鍓у','2026-04-22 19:06:41'),(30,3,'session_1776856000569','assistant','鐠囬攱褰佹笟娑樺徔娴ｆ挾娈戦崶鎯у剼閹诲繗鍫敍灞惧灉閸欘垯浜掔敮顔荤稑閻㈢喐鍨氶崶鍓у閵嗗倷绶ユ俊鍌︾窗\n- 閻㈢喐鍨氭稉鈧鐘辨眽瀹搞儲娅ら懗鑺ユ簚閸ｃ劋姹夐惃鍕禈閻楀槹n- 閻㈣绔存稉顏嗩殻缂佸繒缍夌紒婊呫仛閹板繐娴榎n- 閻㈢喐鍨氭稉鈧鐘虫殶閹诡喖鍨庨弸鎰禈鐞涖劎娈戦崶鍓у\n- 閻㈣绔撮崣顏勫讲閻栬京娈戦悮顐㈡尛\n\n閺€顖涘瘮閻ㄥ嫰顥撻弽纭风窗閸愭瑥鐤勯妴浣稿З濠曨偁鈧焦褰冮悽姹団偓浣硅ˉ閻㈡眹鈧胶绀岄幓蹇嬧偓浣规寜瑜扳斂鈧?D閵嗕礁鍎氱槐鐘活棑閵嗕浇绂岄崡姘箙閸忓鈧礁顦查崣顦俷','2026-04-22 19:06:41'),(31,3,'session_1776856059652','user','閻㈢喐鍨氶崶鍓у','2026-04-22 19:07:40'),(32,3,'session_1776856059652','assistant','鐠囬攱褰佹笟娑樺徔娴ｆ挾娈戦崶鎯у剼閹诲繗鍫敍灞惧灉閸欘垯浜掔敮顔荤稑閻㈢喐鍨氶崶鍓у閵嗗倷绶ユ俊鍌︾窗\n- 閻㈢喐鍨氭稉鈧鐘辨眽瀹搞儲娅ら懗鑺ユ簚閸ｃ劋姹夐惃鍕禈閻楀槹n- 閻㈣绔存稉顏嗩殻缂佸繒缍夌紒婊呫仛閹板繐娴榎n- 閻㈢喐鍨氭稉鈧鐘虫殶閹诡喖鍨庨弸鎰禈鐞涖劎娈戦崶鍓у\n- 閻㈣绔撮崣顏勫讲閻栬京娈戦悮顐㈡尛\n\n閺€顖涘瘮閻ㄥ嫰顥撻弽纭风窗閸愭瑥鐤勯妴浣稿З濠曨偁鈧焦褰冮悽姹団偓浣硅ˉ閻㈡眹鈧胶绀岄幓蹇嬧偓浣规寜瑜扳斂鈧?D閵嗕礁鍎氱槐鐘活棑閵嗕浇绂岄崡姘箙閸忓鈧礁顦查崣顦俷','2026-04-22 19:07:40'),(33,3,'session_1776856069157','user','閻㈢喐鍨氶崶鍓у','2026-04-22 19:07:49'),(34,3,'session_1776856069157','assistant','鐠囬攱褰佹笟娑樺徔娴ｆ挾娈戦崶鎯у剼閹诲繗鍫敍灞惧灉閸欘垯浜掔敮顔荤稑閻㈢喐鍨氶崶鍓у閵嗗倷绶ユ俊鍌︾窗\n- 閻㈢喐鍨氭稉鈧鐘辨眽瀹搞儲娅ら懗鑺ユ簚閸ｃ劋姹夐惃鍕禈閻楀槹n- 閻㈣绔存稉顏嗩殻缂佸繒缍夌紒婊呫仛閹板繐娴榎n- 閻㈢喐鍨氭稉鈧鐘虫殶閹诡喖鍨庨弸鎰禈鐞涖劎娈戦崶鍓у\n- 閻㈣绔撮崣顏勫讲閻栬京娈戦悮顐㈡尛\n\n閺€顖涘瘮閻ㄥ嫰顥撻弽纭风窗閸愭瑥鐤勯妴浣稿З濠曨偁鈧焦褰冮悽姹団偓浣硅ˉ閻㈡眹鈧胶绀岄幓蹇嬧偓浣规寜瑜扳斂鈧?D閵嗕礁鍎氱槐鐘活棑閵嗕浇绂岄崡姘箙閸忓鈧礁顦查崣顦俷','2026-04-22 19:07:49'),(35,3,'session_1776856081779','user','閻㈢喐鍨氶崶鍓у','2026-04-22 19:08:02'),(36,3,'session_1776856081779','assistant','鐠囬攱褰佹笟娑樺徔娴ｆ挾娈戦崶鎯у剼閹诲繗鍫敍灞惧灉閸欘垯浜掔敮顔荤稑閻㈢喐鍨氶崶鍓у閵嗗倷绶ユ俊鍌︾窗\n- 閻㈢喐鍨氭稉鈧鐘辨眽瀹搞儲娅ら懗鑺ユ簚閸ｃ劋姹夐惃鍕禈閻楀槹n- 閻㈣绔存稉顏嗩殻缂佸繒缍夌紒婊呫仛閹板繐娴榎n- 閻㈢喐鍨氭稉鈧鐘虫殶閹诡喖鍨庨弸鎰禈鐞涖劎娈戦崶鍓у\n- 閻㈣绔撮崣顏勫讲閻栬京娈戦悮顐㈡尛\n\n閺€顖涘瘮閻ㄥ嫰顥撻弽纭风窗閸愭瑥鐤勯妴浣稿З濠曨偁鈧焦褰冮悽姹団偓浣硅ˉ閻㈡眹鈧胶绀岄幓蹇嬧偓浣规寜瑜扳斂鈧?D閵嗕礁鍎氱槐鐘活棑閵嗕浇绂岄崡姘箙閸忓鈧礁顦查崣顦俷','2026-04-22 19:08:02');
/*!40000 ALTER TABLE `chat_history` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `code_record`
--

DROP TABLE IF EXISTS `code_record`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `code_record` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '鐠佹澘缍岻D',
  `user_id` bigint NOT NULL COMMENT '閻劍鍩汭D',
  `title` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '娴狅絿鐖滈弽鍥暯',
  `code` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '娴狅絿鐖滈崘鍛啇',
  `language` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '缂傛牜鈻肩拠顓♀枅',
  `description` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '娴狅絿鐖滈幓蹇氬牚',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '閸掓稑缂撻弮鍫曟？',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '閺囧瓨鏌婇弮鍫曟？',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `user_id` (`user_id`) USING BTREE,
  CONSTRAINT `code_record_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='娴狅絿鐖滄穱婵嗙摠鐠佹澘缍嶇悰?;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `code_record`
--

LOCK TABLES `code_record` WRITE;
/*!40000 ALTER TABLE `code_record` DISABLE KEYS */;
/*!40000 ALTER TABLE `code_record` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `competition`
--

DROP TABLE IF EXISTS `competition`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `competition` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '濞戞挸顭烽弫鐠塂',
  `name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '缂佹梻鍋犵粋宀勫触瀹ュ泦?,
  `level` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'national' COMMENT '缂佹梻鍋犵粋宀€鐥閸╁棝鏁嶅鐥憈ional-闁搞儴妫?缂佺嫏宥囩provincial-闁活亙鑳舵鍥晬鐎圭抱hool-闁哄稄绱曟?,
  `organizer` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '濞戞捁顕ф慨娆撳础閺囨氨绉?,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci COMMENT '缂佹梻鍋犵粋宀€绮?缁?,
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci COMMENT '缂佹梻鍋犵粋宀勫礃閸?閻犲浄闄勯崕?,
  `requirements` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci COMMENT '闁告瑥鍊界粋宀€鎲版担鍦勾',
  `awards` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci COMMENT '濠靛倹鐗犻妴宥囨媼閸撗呮瀭',
  `registration_start` datetime DEFAULT NULL COMMENT '闁硅翰鍎遍幃鏇烆嚕??闁哄啫鐖煎Λ?,
  `registration_end` datetime DEFAULT NULL COMMENT '闁硅翰鍎遍幃鏇㈠箣??闁哄啫鐖煎Λ?,
  `competition_start` datetime DEFAULT NULL COMMENT '婵絾妫佺粋灞筋嚕??闁哄啫鐖煎Λ?,
  `competition_end` datetime DEFAULT NULL COMMENT '婵絾妫佺粋宀€绱掗幘瀛樺皢闁哄啫鐖煎Λ?,
  `status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT 'upcoming' COMMENT '闁绘鍩?闁挎稒顒痯coming-闁告鍟块惃銏狀嚕??闁挎稑顔慹gistering-闁硅翰鍎遍幃鏇熺▔?缁辨籍ngoing-閺夆晜绋?濞?缁辨紴nded-鐎规瓕灏欑划銊╁级',
  `cover_image` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '閻忓繋绶氬浼村炊閸撗冾暬URL',
  `attachment_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '闂傚嫬瀚▎顢籖L',
  `view_count` int DEFAULT '0' COMMENT '婵炴潙绻?婵炲棌鍓濋弳?,
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '闁告帗绋戠紓鎾诲籍閸洘锛?,
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '闁哄洤鐡ㄩ弻濠囧籍閸洘锛?,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='閻庢冻濡?缂佹梻鍋犵粋宀€鎮?;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `competition`
--

LOCK TABLES `competition` WRITE;
/*!40000 ALTER TABLE `competition` DISABLE KEYS */;
INSERT INTO `competition` VALUES (1,'閸忋劌娴楁径褍顒熼悽鐔舵眽瀹搞儲娅ら懗钘夊灡閺傛澘銇囩挧?,'national','閺佹瑨鍋涢柈?,'闂堛垹鎮滈崗銊ユ禇妤傛ɑ鐗庢径褍顒熼悽鐔烘畱AI缁旂偠绂?,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'registering',NULL,NULL,3,'2026-04-21 17:02:05','2026-04-22 23:02:00'),(2,'閽冩繃藟閺夘垰鍙忛崶鍊熻拫娴犺泛銇囩挧?,'national','瀹搞儰淇婇柈?,'鏉烆垯娆㈤崪灞间繆閹垱濡ч張顖滅彽鐠?,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'ongoing',NULL,NULL,0,'2026-04-21 17:02:05','2026-04-21 17:02:05'),(3,'閻胶楠嘇I閸掓稒鏌婃径褑绂?,'provincial','閻焦鏆€閼叉彃宸?,'閻胶楠囨禍鍝勪紣閺呴缚鍏樼粩鐐剁',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'upcoming',NULL,NULL,0,'2026-04-21 17:02:05','2026-04-21 17:02:05'),(4,'閺嶏紕楠囩粙瀣碍鐠佹崘顓告径褑绂?,'school','鐠侊紕鐣婚張鍝勵劅闂?,'閺嶏紕楠囩紓鏍柤缁旂偠绂?,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'registering',NULL,NULL,0,'2026-04-21 17:02:05','2026-04-21 17:02:05');
/*!40000 ALTER TABLE `competition` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `discussion_post`
--

DROP TABLE IF EXISTS `discussion_post`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `discussion_post` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '鐢牕鐡橧D',
  `user_id` bigint NOT NULL COMMENT '閻劍鍩汭D',
  `small_module_id` bigint DEFAULT NULL COMMENT '閸忓疇浠堢亸蹇斈侀崸妗癉',
  `title` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '鐢牕鐡欓弽鍥暯',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci COMMENT '鐢牕鐡欓崘鍛啇',
  `view_count` int DEFAULT '0' COMMENT '濞村繗顫嶅▎鈩冩殶',
  `reply_count` int DEFAULT '0' COMMENT '閸ョ偛顦插▎鈩冩殶',
  `is_top` tinyint DEFAULT '0' COMMENT '閺勵垰鎯佺純顕€銆?,
  `status` tinyint DEFAULT '1' COMMENT '閻樿埖鈧? 0-缁備胶鏁?1-濮濓絽鐖?,
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '閸掓稑缂撻弮鍫曟？',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '閺囧瓨鏌婇弮鍫曟？',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `user_id` (`user_id`) USING BTREE,
  KEY `small_module_id` (`small_module_id`) USING BTREE,
  CONSTRAINT `discussion_post_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `discussion_post_ibfk_2` FOREIGN KEY (`small_module_id`) REFERENCES `kg_small_module` (`id`) ON DELETE SET NULL ON UPDATE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='鐠併劏顔戦崠鍝勭瑯鐎涙劘銆?;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `discussion_post`
--

LOCK TABLES `discussion_post` WRITE;
/*!40000 ALTER TABLE `discussion_post` DISABLE KEYS */;
/*!40000 ALTER TABLE `discussion_post` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `discussion_reply`
--

DROP TABLE IF EXISTS `discussion_reply`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `discussion_reply` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '閸ョ偛顦睮D',
  `post_id` bigint NOT NULL COMMENT '鐢牕鐡橧D',
  `user_id` bigint NOT NULL COMMENT '閻劍鍩汭D',
  `parent_id` bigint DEFAULT NULL COMMENT '閻栬泛娲栨径宀籇(閻劋绨Δ闂磋厬濡?',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci COMMENT '閸ョ偛顦查崘鍛啇',
  `like_count` int DEFAULT '0' COMMENT '閻愮绂愰弫?,
  `status` tinyint DEFAULT '1' COMMENT '閻樿埖鈧? 0-缁備胶鏁?1-濮濓絽鐖?,
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '閸掓稑缂撻弮鍫曟？',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `post_id` (`post_id`) USING BTREE,
  KEY `user_id` (`user_id`) USING BTREE,
  KEY `parent_id` (`parent_id`) USING BTREE,
  CONSTRAINT `discussion_reply_ibfk_1` FOREIGN KEY (`post_id`) REFERENCES `discussion_post` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `discussion_reply_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `discussion_reply_ibfk_3` FOREIGN KEY (`parent_id`) REFERENCES `discussion_reply` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='鐠併劏顔戦崠鍝勬礀婢跺秷銆?;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `discussion_reply`
--

LOCK TABLES `discussion_reply` WRITE;
/*!40000 ALTER TABLE `discussion_reply` DISABLE KEYS */;
/*!40000 ALTER TABLE `discussion_reply` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `kg_big_module`
--

DROP TABLE IF EXISTS `kg_big_module`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `kg_big_module` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '婢堆勀侀崸妗癉',
  `root_id` bigint DEFAULT '1' COMMENT '閹碘偓鐏炵偞鐗撮懞鍌滃仯ID',
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '濡€虫健閸氬秶袨',
  `description` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '濡€虫健閹诲繗鍫?,
  `icon` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '閸ョ偓鐖?,
  `color` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '閼哄倻鍋ｆ０婊嗗',
  `order_num` int DEFAULT '0' COMMENT '閺勫墽銇氭い鍝勭碍',
  `status` tinyint DEFAULT '1' COMMENT '閻樿埖鈧? 0-缁備胶鏁?1-閸氼垳鏁?,
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '閸掓稑缂撻弮鍫曟？',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '閺囧瓨鏌婇弮鍫曟？',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='閻儴鐦戦崶鎹愭皑婢堆勀侀崸妤勩€?;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `kg_big_module`
--

LOCK TABLES `kg_big_module` WRITE;
/*!40000 ALTER TABLE `kg_big_module` DISABLE KEYS */;
INSERT INTO `kg_big_module` VALUES (1,1,'娴滃搫浼愰弲楦垮厴濮掑倽顔?,'娴滃搫浼愰弲楦垮厴閻ㄥ嫬鐔€閺堫剚顩ц箛鐐光偓浣稿絺鐏炴洖宸婚崣鎻掓嫲鎼存梻鏁ゆ０鍡楃厵','el-icon-cpu','#409EFF',1,1,'2026-04-01 22:35:54','2026-04-01 22:35:54'),(2,1,'閻儴鐦戠悰銊с仛娑撳海鐓＄拠鍡楁禈鐠?,'閻儴鐦戠悰銊с仛閺傝纭堕崪宀€鐓＄拠鍡楁禈鐠嬭鲸鐎鐑樺Η閺?,'el-icon-connection','#67C23A',2,1,'2026-04-01 22:35:54','2026-04-01 22:35:54'),(3,1,'閺堝搫娅掔€涳缚绡?,'閺堝搫娅掔€涳缚绡勯惃鍕唨閺堫剙甯悶鍡楁嫲鐢摜鏁ょ粻妤佺《','el-icon-data-analysis','#E6A23C',3,1,'2026-04-01 22:35:54','2026-04-01 22:35:54'),(4,1,'濞ｅ崬瀹崇€涳缚绡勯崺铏诡攨','缁佺偟绮＄純鎴犵捕閸滃本绻佹惔锕€顒熸稊鐘垫畱閺嶇绺惧鍌氬悍','el-icon-cpu','#F56C6C',4,1,'2026-04-01 22:35:54','2026-04-01 22:35:54'),(5,1,'婢堆嗩嚔鐟封偓濡€崇€?,'婢堆嗩嚔鐟封偓濡€崇€烽惃鍕斧閻炲棗鎷版惔鏃傛暏','el-icon-chat-dot-round','#909399',5,1,'2026-04-01 22:35:54','2026-04-01 22:35:54');
/*!40000 ALTER TABLE `kg_big_module` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `kg_knowledge_point`
--

DROP TABLE IF EXISTS `kg_knowledge_point`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `kg_knowledge_point` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '閻儴鐦戦悙绗紻',
  `small_module_id` bigint NOT NULL COMMENT '閹碘偓鐏炵偛鐨Ο鈥虫健ID',
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '閻儴鐦戦悙鐟版倳缁?,
  `description` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '閻儴鐦戦悙瑙勫伎鏉?,
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci COMMENT '鐠囷妇绮忛崘鍛啇(Markdown閺嶇厧绱?',
  `resource_type` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '閻犙冨缁喚鐚剧拠鑼偓鐑芥晬濮濈deo-閻熸瑥妫?闁挎稑顔塺oject-濡炪倕婀卞ú浼存晬鐎规姪cument-闁哄倸娲﹂妴鍌炴晬鐎圭磤ol-鐎规悶鍎遍崣鍧楁晬鐎规唭urse-閻犲洤澧介埢?,
  `video_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '鐟欏棝顣堕柧鐐复',
  `video_title` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '鐟欏棝顣堕弽鍥暯',
  `resource_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '閻╃鍙х挧鍕爱闁剧偓甯?,
  `external_links` text COLLATE utf8mb4_general_ci COMMENT '濠㈣埖鐗犻崕鎾煣閻愵剙澶岼SON闁挎稒鐡焮"title":"","url":"","description":"","icon":"","rating":5}]',
  `introduction` text COLLATE utf8mb4_general_ci COMMENT '濞?濞村棙銇勯崗鍝ョ煓缂備礁绉撮崬瀵糕偓?,
  `evaluation` text COLLATE utf8mb4_general_ci COMMENT '閻犲洤瀚悳顖涚▔鎼达紕绱﹂悹?,
  `code_example` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci COMMENT '娴狅絿鐖滅粈杞扮伐',
  `difficulty` tinyint DEFAULT '1' COMMENT '闂呮儳瀹? 1-閸忋儵妫?2-閸╄櫣顢?3-鏉╂盯妯?4-妤傛楠?,
  `order_num` int DEFAULT '0' COMMENT '閺勫墽銇氭い鍝勭碍',
  `status` tinyint DEFAULT '1' COMMENT '閻樿埖鈧? 0-缁備胶鏁?1-閸氼垳鏁?,
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  KEY `small_module_id` (`small_module_id`) USING BTREE,
  CONSTRAINT `kg_knowledge_point_ibfk_1` FOREIGN KEY (`small_module_id`) REFERENCES `kg_small_module` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=38 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='閻儴鐦戦悙纭呫€?;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `kg_knowledge_point`
--

LOCK TABLES `kg_knowledge_point` WRITE;
/*!40000 ALTER TABLE `kg_knowledge_point` DISABLE KEYS */;
INSERT INTO `kg_knowledge_point` VALUES (1,2,'k-means缁犳纭?,NULL,'## K-means閼辨氨琚玕n\n### 缁犳纭跺銉╊€僜n\n1. **閸掓繂顫愰崠?*閿涙岸娈㈤張娲偓澶嬪K娑擃亙鑵戣箛鍐仯閿涘牐宸濊箛鍐跨礆\n\n2. **閸掑棝鍘?*閿涙艾鐨㈠В蹇庨嚋閺佺増宓侀悙鐟板瀻闁板秴鍩岄張鈧潻鎴犳畱鐠愩劌绺綷n```\nc = arg min ||x - 娓瓅|\n```\n\n3. **閺囧瓨鏌?*閿涙岸鍣搁弬鎷岊吀缁犳鐦℃稉顏嗙殻閻ㄥ嫯宸濊箛鍍渘```\n娓璲 = (1/|Cj|) * 鍗?x\n```\n\n4. **鏉╊厺鍞?*閿涙岸鍣告径宥嗩劄妤?-3閻╂潙鍩岄弨鑸垫殐\n\n### 閻╊喗鐖ｉ崙鑺ユ殶\n閺堚偓鐏忓繐瀵茬花鍥у敶楠炶櫕鏌熺拠顖氭▕閿涙瓡n```\nJ = 鍗?||x - 娓璲||铏廫n```\n\n### sklearn鐎圭偟骞嘰n```python\nfrom sklearn.cluster import KMeans\n\nkmeans = KMeans(n_clusters=3, random_state=42)\nlabels = kmeans.fit_predict(X)\ncenters = kmeans.cluster_centers_\n```\n\n### 闁瀚↘閸婄唱n1. **閼叉﹢鍎村▔鏇炲灟(Elbow Method)**\n2. **鏉烆喖绮ㄧ化缁樻殶(Silhouette Score)**\n','document',NULL,NULL,NULL,'[{\"title\":\"瀵板懏鍧婇崝鐕?,\"url\":\"#\",\"description\":\"閺嗗倹妫ゆ径鏍劥鐠у嫭绨柧鐐复閿涘苯绶熺粻锛勬倞閸涙ɑ鍧婇崝鐕?,\"icon\":\"el-icon-warning\",\"rating\":0,\"tag\":\"瀵板懏鍧婇崝鐕?,\"featured\":false}]','## 娴犫偓娑斿牊妲窴-means閼辨氨琚玕n\nK-means閺勵垱娓剁敮鍝ユ暏閻ㄥ嫭妫ら惄鎴犳奖鐎涳缚绡勯懕姘辫缁犳纭舵稊瀣╃閿涘矂鈧俺绻冩潻顓濆敩鐏忓棙鏆熼幑顔煎灊閸掑棔璐烱娑擃亞鐨ｉ妴淇搉\n### 缁犳纭跺銉╊€僜n\n1. **閸掓繂顫愰崠?*閿涙岸娈㈤張娲偓澶嬪K娑擃亙鑵戣箛鍐仯閿涘牐宸濊箛鍐跨礆\n2. **閸掑棝鍘?*閿涙艾鐨㈠В蹇庨嚋閺佺増宓侀悙鐟板瀻闁板秴鍩岄張鈧潻鎴犳畱鐠愩劌绺綷n3. **閺囧瓨鏌?*閿涙岸鍣搁弬鎷岊吀缁犳鐦℃稉顏嗙殻閻ㄥ嫯宸濊箛鍍渘4. **鏉╊厺鍞?*閿涙岸鍣告径宥囨纯閸掔増鏁归弫娌憂\n### 閻╊喗鐖ｉ崙鑺ユ殶\n\n閺堚偓鐏忓繐瀵茬花鍥у敶楠炶櫕鏌熺拠顖氭▕閿涙瓡n$$J = sum_{j=1}^{K} sum_{i in C_j} ||x^{(i)} - mu_j||^2$$\n\n### 闁瀚↘閸婄唱n\n1. **閼叉﹢鍎村▔鏇炲灟(Elbow Method)**閿涙俺顫囩€电喐瀚勯悙绛2. **鏉烆喖绮ㄧ化缁樻殶(Silhouette Score)**閿涙俺銆€闁插繗浠涚猾鏄忓窛闁?,'### 鐎涳缚绡勯梾鎯у\n\n**闂呮儳瀹?*閿涙艾鍙嗛梻銊ч獓\n\n### 鐎涳缚绡勫楦款唴\n\n1. **濮掑倸搴烽悶鍡毿?*閿涙艾鍘涢悶鍡毿掗懕姘辫閻ㄥ嫬鐔€閺堫剚鈧繃鍏俓n2. **娴狅絿鐖滅€圭偟骞?*閿涙碍甯归懡鎰▏閻⑩暞klearn鎼存挸鐤勯悳鐧╪3. **鐎圭偠杩旀惔鏃傛暏**閿涙艾婀惇鐔风杽閺佺増宓侀梿鍡曠瑐缂佸啩绡刓n\n### 閹恒劏宕樼挧鍕爱\n\n瀵板懏鍧婇崝?,NULL,1,0,1,'2026-04-02 22:50:31','2026-04-22 20:55:35'),(2,6,'娴滃搫浼愰弲楦垮厴閻ㄥ嫬鐣炬稊?,'閻炲棜袙娴滃搫浼愰弲楦垮厴閻ㄥ嫬鐔€閺堫剙鐣炬稊?,'## 娴滃搫浼愰弲楦垮厴閻ㄥ嫬鐣炬稊濉\n娴滃搫浼愰弲楦垮厴閺勵垵顓哥粻妤佹簚缁夋垵顒熼惃鍕娑擃亜鍨庨弨顖ょ礉閺冦劌婀崚娑⑩偓鐘哄厴婢剁喐膩閹风喆鈧礁娆㈡导绋挎嫲閹碘晛鐫嶆禍铏硅閺呴缚鍏橀惃鍕兇缂佺喆鈧繐n\n### 瀵桨姹夊銉︽閼?vs 瀵彉姹夊銉︽閼崇祿n\n- **瀵彉姹夊銉︽閼?*閿涙矮绗撳▔銊ょ艾閻楃懓鐣炬禒璇插閻ㄥ嫭娅ら懗鐣岄兇缂佺噦绱欐俊鍌濐嚔闂婂啿濮幍瀣剁礆\n- **瀵桨姹夊銉︽閼?*閿涙艾鍙块張澶愨偓姘辨暏閺呴缚鍏橀惃鍕兇缂佺噦绱欐俊鍌欐眽缁崵楠囬崚顐ゆ畱AI閿涘　n\n### 閺嶇绺鹃惄顔界垼\n\n1. 閻儴鐦戦幒銊ф倞閿涙碍膩閹风喍姹夌猾鑽ゆ畱闁槒绶幒銊ф倞閼宠棄濮廫n2. 閼奉亜濮╃€涳缚绡勯敍姘矤閺佺増宓佹稉顓″殰閸斻劏骞忛崣鏍叀鐠囧摫n3. 閺呴缚鍏樻禍銈勭鞍閿涙俺鍤滈悞璺烘勾娑撳簼姹夌猾鏄忕箻鐞涘奔姘﹀ù涔梟\n### 閹垛偓閺堫垰鍨庨弨鐥媙\n| 閸掑棙鏁?| 閹诲繗鍫?| 鎼存梻鏁?|\n|------|------|------|\n| 閺堝搫娅掔€涳缚绡?| 娴犲孩鏆熼幑顔昏厬鐎涳缚绡?| 閹恒劏宕樼化鑽ょ埠閵嗕線顣╁ù瀣瀻閺?|\n| 鐠侊紕鐣婚張楦款潒鐟?| 閻炲棜袙閸滃苯顦╅悶鍡楁禈閸?| 娴滈缚鍔拠鍡楀焼閵嗕浇鍤滈崝銊┾敋妞?|\n| 閼奉亞鍔х拠顓♀枅婢跺嫮鎮?| 閻炲棜袙閸滃瞼鏁撻幋鎰嚔鐟封偓 | 閺堝搫娅掔紙鏄忕槯閵嗕浇浜版径鈺傛簚閸ｃ劋姹?|\n| 閺堝搫娅掓禍鍝勵劅 | 閺呴缚鍏橀張鍝勬珤娴?| 瀹搞儰绗熼張鍝勬珤娴滄亽鈧焦婀囬崝鈩冩簚閸ｃ劋姹?|\n','course',NULL,NULL,NULL,'[{\"title\":\"瀵板懏鍧婇崝鐕?,\"url\":\"#\",\"description\":\"閺嗗倹妫ゆ径鏍劥鐠у嫭绨柧鐐复閿涘苯绶熺粻锛勬倞閸涙ɑ鍧婇崝鐕?,\"icon\":\"el-icon-warning\",\"rating\":0,\"tag\":\"瀵板懏鍧婇崝鐕?,\"featured\":false}]','## 娴犫偓娑斿牊妲告禍鍝勪紣閺呴缚鍏榎n\n娴滃搫浼愰弲楦垮厴閿涘湏rtificial Intelligence閿涘妲搁惍鏃傗敀瀵偓閸欐垹鏁ゆ禍搴⒛侀幏鐔粹偓浣告娴肩鎷伴幍鈺佺潔娴滆櫣娈戦弲楦垮厴閻ㄥ嫮鎮婄拋鎭掆偓浣规煙濞夋洏鈧焦濡ч張顖氬挤鎼存梻鏁ょ化鑽ょ埠閻ㄥ嫪绔撮梻銊︽煀閻ㄥ嫭濡ч張顖滎潠鐎涳负鈧繐n\n### 瀵搫鎬ユ禍鍝勪紣閺呴缚鍏榎n\n- **瀵彉姹夊銉︽閼?*閿涙矮绗撳▔銊ょ艾閻楃懓鐣炬禒璇插閿涘苯顩х拠顓㈢叾閸斺晜澧滈妴浣告禈閸嶅繗鐦戦崚鐜昻- **瀵桨姹夊銉︽閼?*閿涙艾鍙块張澶愨偓姘辨暏閺呴缚鍏橀敍宀冨厴閸嶅繋姹夌猾璁崇閺嶉攱鈧繆鈧啫鎷伴幒銊ф倞閿涘牏娲伴崜宥勭矝閺勵垳鐖虹粚鍓佹窗閺嶅浄绱歕n\n### 閺嶇绺鹃惄顔界垼\n\n1. 閻儴鐦戦幒銊ф倞閿涙碍膩閹风喍姹夌猾鑽ゆ畱闁槒绶幒銊ф倞閼宠棄濮廫n2. 閼奉亜濮╃€涳缚绡勯敍姘矤閺佺増宓佹稉顓″殰閸斻劏骞忛崣鏍叀鐠囧摫n3. 閺呴缚鍏樻禍銈勭鞍閿涙俺鍤滈悞璺烘勾娑撳簼姹夌猾鏄忕箻鐞涘奔姘﹀ù涔梟\n### 閹垛偓閺堫垰鍨庨弨鐥媙\n閺堝搫娅掔€涳缚绡勯妴浣筋吀缁犳婧€鐟欏棜顫庨妴浣藉殰閻掓儼顕㈢懛鈧径鍕倞閵嗕焦婧€閸ｃ劋姹夌€涳妇鐡?,'### 鐎涳缚绡勯梾鎯у\n\n**闂呮儳瀹?*閿涙艾鍙嗛梻銊ч獓\n\n### 鐎涳缚绡勫楦款唴\n\n1. **闁倸鎮庢禍铏瑰參**閿涙岸娴傞崺铏诡攨鐎涳缚绡勯懓鍜冪礉鐎电I閹扮喎鍙寸搾锝囨畱娴犺缍嶆禍绡璶2. **鐎涳缚绡勭捄顖滃殠**閿涙艾缂撶拋顔煎帥闁俺绻冪憴鍡涱暥鐠囧墽鈻兼禍鍡毿扐I閺佺繝缍嬫潪顔肩波\n\n### 閹恒劏宕樼挧鍕爱\n\n瀵板懏鍧婇崝?,NULL,1,1,1,'2026-04-22 19:30:21','2026-04-22 20:55:35'),(3,6,'娴滃搫浼愰弲楦垮厴閻ㄥ嫬褰傜仦鏇炲坊缁?,'娴滃棜袙AI娴犲氦鐧侀悽鐔峰煂閻滄澘婀惃鍕坊閸?,'## 娴滃搫浼愰弲楦垮厴閸欐垵鐫嶉崢鍡欌柤\n\n### 閽€宀冨▕閺堢噦绱?940-1956閿涘　n- **1943楠?*閿涙瓉cCulloch閸滃itts閹绘劕鍤粊鐐电病閸忓啯膩閸ㄥ獑n- **1950楠?*閿涙艾娴橀悘闈涘絺鐞涖劊鈧﹨顓哥粻妤佹簚閸ｃ劋绗岄弲楦垮厴閵嗗绱濋幓鎰毉閸ュ墽浼掑ù瀣槸\n- **1956楠?*閿涙俺鎻悧纭呭瘶閺傤垯绱扮拋顕嗙礉AI濮掑倸搴峰锝呯础鐠囩偟鏁揬n\n### 缁楊兛绔村▎鈩冩爱濞碱噯绱?956-1974閿涘　n- 缁楋箑褰挎稉璁崇疅閻╂稖顢慭n- 闁氨鏁ら梻顕€顣藉Ч鍌澬掗崳顭掔礄GPS閿涘　n- ELIZA閼卞﹤銇夌粙瀣碍\n- **鐏炩偓闂?*閿涙俺顓哥粻妤勫厴閸旀稐绗夌搾鐮沶\n### 缁楊兛绨╁▎鈩冩爱濞碱噯绱?980-1987閿涘　n- **娑撴挸顔嶇化鑽ょ埠**閸忕鎹n- 閺冦儲婀扮粭顑跨安娴狅綀顓哥粻妤佹簚鐠佲€冲灊\n- 缁佺偟绮＄純鎴犵捕閻梻鈹掔紒褏鐢婚崣鎴濈潔\n\n### 缁楊兛绗佸▎鈩冩爱濞碱噯绱?993-閼峰厖绮栭敍濉- **1997楠?*閿涙BM濞ｈ精鎽戦幋妯垮劏閸ヤ粙妾挒鈩冾棎閸愮姴鍟梊n- **2011楠?*閿涙BM濞屽啯锛庨崷鈫梕opardy閼剧柉鍎╘n- **2016楠?*閿涙lphaGo閹存鍎ㄩ弶搴濈瑯閻牄n- **2020楠炵鍤︽禒?*閿涙艾銇囩拠顓♀枅濡€崇€风粣浣虹壃閹嗙箻鐏炴槥n\n### 閺堫亝娼电搾瀣◢\n\n1. 闁氨鏁ゆ禍鍝勪紣閺呴缚鍏橀敍鍦揋I閿涘鐖虹粚绂眓2. 閸欘垵袙闁插ぞI\n3. AI鐎瑰鍙忔稉搴☆嚠姒绘€絥4. 婢舵碍膩閹竸I缁崵绮篭n','document',NULL,NULL,NULL,'[{\"title\":\"瀵板懏鍧婇崝鐕?,\"url\":\"#\",\"description\":\"閺嗗倹妫ゆ径鏍劥鐠у嫭绨柧鐐复閿涘苯绶熺粻锛勬倞閸涙ɑ鍧婇崝鐕?,\"icon\":\"el-icon-warning\",\"rating\":0,\"tag\":\"瀵板懏鍧婇崝鐕?,\"featured\":false}]','## 娴滃搫浼愰弲楦垮厴閸欐垵鐫嶉崢鍡欌柤\n\n### 閽€宀冨▕閺堢噦绱?940-1956閿涘　n\n- 1943楠炶揪绱癕cCulloch閸滃itts閹绘劕鍤粊鐐电病閸忓啯膩閸ㄥ獑n- 1950楠炶揪绱伴崶鍓т紥閸欐垼銆冮妴濠咁吀缁犳婧€閸ｃ劋绗岄弲楦垮厴閵嗗獑n- 1956楠炶揪绱版潏鍓у閼煎懏鏌夋导姘愁唴閿涘瓑I濮濓絽绱＄拠鐐垫晸\n\n### 娑撳顐煎ù顏呯枂\n\n- **缁楊兛绔村▎?1956-1974)**閿涙氨顑侀崣铚傚瘜娑斿娲撶悰瀛縩- **缁楊兛绨╁▎?1980-1987)**閿涙矮绗撶€瑰墎閮寸紒鐔峰彺鐠х﹥n- **缁楊兛绗佸▎?1993-閼峰厖绮?**閿涙碍绻佹惔锕€顒熸稊鐘电崐閻瓨鈧嗙箻鐏?,'### 鐎涳缚绡勯梾鎯у\n\n**闂呮儳瀹?*閿涙艾鍙嗛梻銊ч獓\n\n### 鐎涳缚绡勫楦款唴\n\n鏉╂瑩鍎撮崚鍡楀敶鐎瑰綊鈧倸鎮庢担婊€璐熼崢鍡楀蕉閼冲本娅欐禍鍡毿掗敍灞肩瑝闂団偓鐟曚焦绻侀崗銉х埡缁屽墎绮忛懞鍌樷偓淇搉\n### 閹恒劏宕樼挧鍕爱\n\n瀵板懏鍧婇崝?,NULL,1,2,1,'2026-04-22 19:30:21','2026-04-22 20:55:35'),(4,6,'娴滃搫浼愰弲楦垮厴閻ㄥ嫮鐖虹粚鍫曨暙閸?,'娴滃棜袙AI閻ㄥ嫪瀵岀憰浣虹埡缁岃埖鏌熼崥?,'## 娴滃搫浼愰弲楦垮厴閻梻鈹掓０鍡楃厵\n\n### 娑撴槒顩﹂惍鏃傗敀閺傜懓鎮淺n\n#### 1. 閺堝搫娅掔€涳缚绡?(Machine Learning)\n鐠佲晞顓哥粻妤佹簚娴犲孩鏆熼幑顔昏厬閼奉亜濮╃€涳缚绡勯惃鍕潠鐎涱泜n\n#### 2. 濞ｅ崬瀹崇€涳缚绡?(Deep Learning)\n娴ｈ法鏁ゆ径姘湴缁佺偟绮＄純鎴犵捕鏉╂稖顢戦悧鐟扮窙鐎涳缚绡刓n\n#### 3. 鐠侊紕鐣婚張楦款潒鐟?(Computer Vision)\n娴ｆ寧婧€閸ｃ劏鍏樻径鐔烘箙閹冲倸娴橀崓蹇撴嫲鐟欏棝顣禱n- 閸ユ儳鍎氶崚鍡欒閵嗕胶娲伴弽鍥梾濞村鈧浇顕㈡稊澶婂瀻閸撶瀳n- 鎼存梻鏁ら敍姘眽閼存瓕鐦戦崚顐犫偓浣藉殰閸斻劑鈹氭す韬测偓浣稿鞍鐎涳箑濂栭崓寤玭\n#### 4. 閼奉亞鍔х拠顓♀枅婢跺嫮鎮?(NLP)\n娴ｆ寧婧€閸ｃ劏鍏樻径鐔烘倞鐟欙絽鎷伴悽鐔稿灇娴滆櫣琚拠顓♀枅\n- 閺堝搫娅掔紙鏄忕槯閵嗕焦鍎忛幇鐔峰瀻閺嬫劑鈧線妫剁粵鏃傞兇缂佺剠n- 婢堆嗩嚔鐟封偓濡€崇€烽敍鍦燣M閿涘　n\n#### 5. 鐠囶參鐓剁拠鍡楀焼 (Speech Recognition)\n鐏忓棜顕㈤棅瀹犳祮閹诡澀璐熼弬鍥ㄦ拱\n- 鐠囶參鐓堕崝鈺傚閵嗕礁鐤勯弮鍓佺倳鐠囨叚n\n#### 6. 閺堝搫娅掓禍鍝勵劅 (Robotics)\n鐠佹崘顓搁崪灞惧付閸掕埖娅ら懗鑺ユ簚閸ｃ劋姹塡n- 瀹搞儰绗熼張鍝勬珤娴滄亽鈧焦婀囬崝鈩冩簚閸ｃ劋姹夐妴浣规￥娴滅儤婧€\n\n#### 7. 閻儴鐦戦崶鎹愭皑 (Knowledge Graph)\n缂佹挻鐎崠鏍€冪粈鍝勭杽娴ｆ挸寮烽崗璺哄彠缁睜n- 閹兼粎鍌ㄥ鏇熸惛閵嗕線妫剁粵鏃傞兇缂佺剠n\n#### 8. 閹恒劏宕樼化鑽ょ埠 (Recommendation System)\n娑擃亝鈧冨閸愬懎顔愰幒銊ㄥ礃\n- 閻㈤潧鏅㈤幒銊ㄥ礃閵嗕浇顫嬫０鎴炲腹閼芥€絥',NULL,NULL,NULL,NULL,'[{\"title\":\"瀵板懏鍧婇崝鐕?,\"url\":\"#\",\"description\":\"閺嗗倹妫ゆ径鏍劥鐠у嫭绨柧鐐复閿涘苯绶熺粻锛勬倞閸涙ɑ鍧婇崝鐕?,\"icon\":\"el-icon-warning\",\"rating\":0,\"tag\":\"瀵板懏鍧婇崝鐕?,\"featured\":false}]','## 娴滃搫浼愰弲楦垮厴閻梻鈹掓０鍡楃厵\n\n### 娑撴槒顩﹂惍鏃傗敀閺傜懓鎮淺n\n1. **閺堝搫娅掔€涳缚绡?*閿涙矮绮犻弫鐗堝祦娑擃叀鍤滈崝銊ヮ劅娑旂嚩n2. **濞ｅ崬瀹崇€涳缚绡?*閿涙艾顦跨仦鍌滎殻缂佸繒缍夌紒婊呭瀵颁礁顒熸稊鐕秐3. **鐠侊紕鐣婚張楦款潒鐟?*閿涙俺顔€閺堝搫娅掗惇瀣櫐閸ユ儳鍎氶崪宀冾潒妫版叚n4. **閼奉亞鍔х拠顓♀枅婢跺嫮鎮?*閿涙氨鎮婄憴锝呮嫲閻㈢喐鍨氭禍铏硅鐠囶叀鈻圽n5. **鐠囶參鐓剁拠鍡楀焼**閿涙艾鐨㈢拠顓㈢叾鏉烆剚宕叉稉鐑樻瀮閺堢悵n6. **閺堝搫娅掓禍鍝勵劅**閿涙俺顔曠拋鈥虫嫲閹貉冨煑閺呴缚鍏橀張鍝勬珤娴滅n7. **閻儴鐦戦崶鎹愭皑**閿涙氨绮ㄩ弸鍕鐞涖劎銇氱€圭偘缍嬮崗宕囬兇\n8. **閹恒劏宕樼化鑽ょ埠**閿涙矮閲滈幀褍瀵查崘鍛啇閹恒劏宕?,'### 鐎涳缚绡勯梾鎯у\n\n**闂呮儳瀹?*閿涙艾鍙嗛梻銊ч獓\n\n### 鐎涳缚绡勫楦款唴\n\n娴滃棜袙閸氬嫪閲滈惍鏃傗敀妫板棗鐓欓惃鍕唨閺堫剚顩ц箛纰夌礉閸氬海鐢婚崣顖欎簰闁瀚ㄩ幇鐔峰彺鐡掞絿娈戦弬鐟版倻濞ｅ崬鍙嗙€涳缚绡勯妴淇搉\n### 閹恒劏宕樼挧鍕爱\n\n瀵板懏鍧婇崝?,NULL,1,3,1,'2026-04-22 19:30:21','2026-04-22 20:55:35'),(5,6,'娴滃搫浼愰弲楦垮厴閻ㄥ嫬绨查悽銊ユ簚閺?,'娴滃棜袙AI閸︺劌鎮囩悰灞肩瑹閻ㄥ嫬鐤勯梽鍛安閻?,'## AI鎼存梻鏁ら崷鐑樻珯\n\n### 閸栬崵鏋熼崑銉ユ倣\n- **閸栬顒熻ぐ鍗炲剼鐠囧﹥鏌?*閿涙瓚閸忓鈧竼T閵嗕府RI閸掑棙鐎絓n- **閼筋垳澧块惍鏂垮絺**閿涙艾濮為柅鐔告煀閼筋垰褰傞悳鐧╪- **鏉堝懎濮拠濠冩焽**閿涙氨妫侀悩璺哄瀻閺嬫劕鎷伴悿鍓ф⒕妫板嫭绁碶n- **閹靛婀抽張鍝勬珤娴?*閿涙氨绨块崙鍡樺閺堫垵绶熼崝鈥恘\n### 闁叉垼鐎洪張宥呭\n- **妞嬪孩甯跺Ο鈥崇€?*閿涙矮淇婇悽銊ㄧ槑娴艰埇鈧礁寮藉▎楦跨槗\n- **閺呴缚鍏橀幎鏇€?*閿涙矮閲滈幀褍瀵查幎鏇＄カ瀵ら缚顔匼n- **缁犳纭舵禍銈嗘**閿涙岸鐝０鎴滄唉閺勬挾鐡ラ悾顧- **鐎广垺鍩涢張宥呭**閿涙碍娅ら懗钘夘吂閺堝硵n\n### 娴溿倝鈧艾鍤悰瀛縩- **閼奉亜濮╂す楣冣敀**閿涙瓈4/L5缁狙勬￥娴滄椽鈹氭す绂眓- **閺呴缚鍏樻禍銈夆偓?*閿涙矮淇婇崣铚傜喘閸栨牓鈧焦瀚㈤崼鐢割暕濞村獑n- **鐠侯垰绶炵憴鍕灊**閿涙艾鐤勯弮璺侯嚤閼割亙绱崠鏈秐\n### 閺佹瑨鍋涙０鍡楃厵\n- **閺呴缚鍏樻潏鍛嚤**閿涙矮閲滈幀褍瀵茬€涳缚绡勯幒銊ㄥ礃\n- **娴ｆ粈绗熼幍瑙勬暭**閿涙俺鍤滈崝銊ㄧ槑閸掑棗鎷伴崣宥夘洯\n- **鐎涳缚绡勯崚鍡樼€?*閿涙岸顣╃拃锕€鎷伴獮鏌ヮ暕\n\n### 閸掑爼鈧姳绗焅n- **鐠愩劑鍣哄Λ鈧ù?*閿涙俺顫嬬憴澶屽繁闂勯攱顥呭ù濯唍- **妫板嫭绁撮幀褏娣幎?*閿涙俺顔曟径鍥ㄦ櫊闂呮粓顣╃拃顩俷- **閺屾梹鈧呮晸娴?*閿涙碍娅ら懗鑺ュ笓娴滎湤n',NULL,NULL,NULL,NULL,'[{\"title\":\"瀵板懏鍧婇崝鐕?,\"url\":\"#\",\"description\":\"閺嗗倹妫ゆ径鏍劥鐠у嫭绨柧鐐复閿涘苯绶熺粻锛勬倞閸涙ɑ鍧婇崝鐕?,\"icon\":\"el-icon-warning\",\"rating\":0,\"tag\":\"瀵板懏鍧婇崝鐕?,\"featured\":false}]','## AI鎼存梻鏁ら崷鐑樻珯\n\n### 閸栬崵鏋熼崑銉ユ倣\n\n- 閸栬顒熻ぐ鍗炲剼鐠囧﹥鏌囬敍鍦堕崗澶堚偓涓員閵嗕府RI閸掑棙鐎介敍濉- 閼筋垳澧块惍鏂垮絺閿涙艾濮為柅鐔告煀閼筋垰褰傞悳鐧╪- 鏉堝懎濮拠濠冩焽閿涙氨妫侀悩璺哄瀻閺嬫劕鎷伴悿鍓ф⒕妫板嫭绁碶n\n### 闁叉垼鐎洪張宥呭\n\n- 妞嬪孩甯跺Ο鈥崇€烽敍姘繆閻劏鐦庢导鑸偓浣稿冀濞嗛缚鐦揬n- 閺呴缚鍏橀幎鏇€愰敍姘嚋閹冨閹舵洝绁楦款唴\n- 缁犳纭舵禍銈嗘閿涙岸鐝０鎴滄唉閺勬挾鐡ラ悾顧\n### 娴溿倝鈧艾鍤悰瀛縩\n- 閼奉亜濮╂す楣冣敀閿涙瓈4/L5缁狙勬￥娴滄椽鈹氭す绂眓- 閺呴缚鍏樻禍銈夆偓姘剧窗娣団€冲娇娴兼ê瀵查妴浣瑰閸敻顣╁ù濯唍\n### 閸忔湹绮０鍡楃厵\n\n閺佹瑨鍋涢妴浣稿煑闁姳绗熼妴浣概稊鎰崯娴ｆ挶鈧礁鐣ㄩ崗銊ф磧閹貉呯搼','### 鐎涳缚绡勯梾鎯у\n\n**闂呮儳瀹?*閿涙艾鍙嗛梻銊ч獓\n\n### 鐎涳缚绡勫楦款唴\n\n鏉╂瑩鍎撮崚鍡楀敶鐎瑰綊鈧倸鎮庢担婊€璐熸禍鍡毿掗幀褍顒熸稊鐙呯礉鐎圭偤妾惔鏃傛暏娑擃參娓剁憰浣虹波閸氬牆鍙挎担鎾活暙閸╃喐绻侀崗銉х埡缁岃翰鈧繐n\n### 閹恒劏宕樼挧鍕爱\n\n瀵板懏鍧婇崝?,NULL,1,4,1,'2026-04-22 19:30:21','2026-04-22 20:55:35'),(6,6,'娴滃搫浼愰弲楦垮厴閻ㄥ嫪楦￠悶鍡曠瑢閹告垶鍨?,'娴滃棜袙AI閸欐垵鐫嶇敮锔芥降閻ㄥ嫪楦￠悶鍡涙６妫?,'## AI娴硷妇鎮婃稉搴㈠閹存n\n### 娴硷妇鎮婇梻顕€顣絓n\n1. **闂呮劗顫嗘穱婵囧Б**閿涙碍鏆熼幑顔芥暪闂嗗棗鎷版担璺ㄦ暏鏉堝湱鏅玕n2. **缁犳纭堕崑蹇氼潌**閿涙艾鍙曢獮铏偓褍鎷板褑顫嬮梻顕€顣絓n3. **鐠愶絼鎹㈣ぐ鎺戠潣**閿涙I閸愬磭鐡ユ径杈嚖閻ㄥ嫯鐭楁禒鏄忣吇鐎规瓡n4. **鐏忓彉绗熻ぐ鍗炴惙**閿涙俺鍤滈崝銊ュ鐎电懓姘ㄦ稉姘辨畱閸愭彃鍤甛n5. **濮濓箑娅掗崠鏍棑闂?*閿涙I閸愭稐绨ㄦ惔鏃傛暏\n\n### 閹垛偓閺堫垱瀵幋姒巒\n1. **閸欘垵袙闁插﹥鈧?*閿涙碍绻佹惔锕€顒熸稊鐘垫畱姒涙垹娲呴梻顕€顣絓n2. **鐎瑰鍙忛幀?*閿涙艾顕幎妤佺壉閺堫剚鏁鹃崙绫爊3. **閺佺増宓佹笟婵婄**閿涙岸鐝拹銊╁櫤閺佺増宓侀棁鈧Ч淇搉4. **鐠侊紕鐣婚幋鎰拱**閿涙俺顔勭紒鍐カ濠ф劖绉烽懓姊妌5. **濞夋稑瀵查懗钘夊**閿涙俺娉曟０鍡楃厵闁倸绨查幀顪\n### 鐎瑰鍙忔搴ㄦ珦\n\n- **鐎靛綊缍堥梻顕€顣?*閿涙氨鈥樻穱婊盜閻╊喗鐖ｆ稉搴濇眽缁崵娲伴弽鍥︾閼风⒍n- **閼宠棄濮忛幒褍鍩?*閿涙岸妲诲顢鐡掑懓绉烘禍铏硅閹貉冨煑\n- **濠娿儳鏁ら梼鑼跺瘱**閿涙岸妲诲顢閻劋绨張澶婎唺閻╊喚娈慭n\n### 缁€鍙ョ窗瑜板崬鎼穃n\n1. **閺佹澘鐡фウ鎸庣煛**閿涙I閸欐垵鐫嶆稉宥呮綆鐞涱摙n2. **娣団剝浼呴懠褎鍩?*閿涙氨鐣诲▔鏇熷腹閼芥劕鎮撶拹銊ュ\n3. **濞ｅ崬瀹虫导顏堚偓?*閿涙俺娅勯崑鍥︿繆閹垱纭惧顧',NULL,NULL,NULL,NULL,'[{\"title\":\"瀵板懏鍧婇崝鐕?,\"url\":\"#\",\"description\":\"閺嗗倹妫ゆ径鏍劥鐠у嫭绨柧鐐复閿涘苯绶熺粻锛勬倞閸涙ɑ鍧婇崝鐕?,\"icon\":\"el-icon-warning\",\"rating\":0,\"tag\":\"瀵板懏鍧婇崝鐕?,\"featured\":false}]','## AI娴硷妇鎮婃稉搴㈠閹存n\n### 娴硷妇鎮婇梻顕€顣絓n\n1. **闂呮劗顫嗘穱婵囧Б**閿涙碍鏆熼幑顔芥暪闂嗗棗鎷版担璺ㄦ暏鏉堝湱鏅玕n2. **缁犳纭堕崑蹇氼潌**閿涙艾鍙曢獮铏偓褍鎷板褑顫嬮梻顕€顣絓n3. **鐠愶絼鎹㈣ぐ鎺戠潣**閿涙I閸愬磭鐡ユ径杈嚖閻ㄥ嫯鐭楁禒鏄忣吇鐎规瓡n4. **鐏忓彉绗熻ぐ鍗炴惙**閿涙俺鍤滈崝銊ュ鐎电懓姘ㄦ稉姘辨畱閸愭彃鍤甛n\n### 閹垛偓閺堫垱瀵幋姒巒\n1. **閸欘垵袙闁插﹥鈧?*閿涙碍绻佹惔锕€顒熸稊鐘垫畱姒涙垹娲呴梻顕€顣絓n2. **鐎瑰鍙忛幀?*閿涙艾顕幎妤佺壉閺堫剚鏁鹃崙绫爊3. **閺佺増宓佹笟婵婄**閿涙岸鐝拹銊╁櫤閺佺増宓侀棁鈧Ч淇搉\n### 缁€鍙ョ窗瑜板崬鎼穃n\n- 閺佹澘鐡фウ鎸庣煛閿涙I閸欐垵鐫嶆稉宥呮綆鐞涱摙n- 娣団剝浼呴懠褎鍩ч敍姘辩暬濞夋洘甯归懡鎰倱鐠愩劌瀵瞈n- 濞ｅ崬瀹虫导顏堚偓鐙呯窗閾忔艾浜ｆ穱鈩冧紖濞夋稒浜?,'### 鐎涳缚绡勯梾鎯у\n\n**闂呮儳瀹?*閿涙艾鍙嗛梻銊ч獓\n\n### 鐎涳缚绡勫楦款唴\n\n鏉╂瑩鍎撮崚鍡楀敶鐎瑰綊鈧倸鎮庢担婊€璐熺悰銉ュ帠閻儴鐦戞禍鍡毿掗敍瀛塈娴硷妇鎮婇弮銉ф抄闁插秷顩﹂敍灞界紦鐠侇喖鍙у▔銊ｂ偓淇搉\n### 閹恒劏宕樼挧鍕爱\n\n瀵板懏鍧婇崝?,NULL,2,5,1,'2026-04-22 19:30:21','2026-04-22 20:55:35'),(7,7,'閺堝搫娅掔€涳缚绡勫鍌濆牚','閻炲棜袙閺堝搫娅掔€涳缚绡勯惃鍕暰娑斿鎷板銉ょ稊閸樼喓鎮?,'## 閺堝搫娅掔€涳缚绡勫鍌濆牚\n\n### 鐎规矮绠焅n閺堝搫娅掔€涳缚绡勯弰顖氼嚠閼充粙鈧俺绻冪紒蹇涚崣閼奉亜濮╅弨纭呯箻閻ㄥ嫯顓哥粻妤佹簚缁犳纭堕惃鍕埡缁岃翰鈧繐n\n### 缂佸嫭鍨氱憰浣虹\n1. **閺佺増宓?*閿涙俺顔勭紒鍐╃壉閺堢悵n2. **濡€崇€?*閿涙艾顒熸稊鐘垫畱閸嬪洩顔曠粚娲？\n3. **缁犳纭?*閿涙矮绱崠鏍ㄦ煙濞夋槥n4. **鐠囧嫪鍙婇幐鍥ㄧ垼**閿涙俺銆€闁插繑膩閸ㄥ鈧嗗厴\n\n### 瀹搞儰缍斿ù浣衡柤\n```\n閺佺増宓侀弨鍫曟肠 閳?閺佺増宓佹０鍕槱閻?閳?閻楃懓绶涘銉р柤 閳?濡€崇€风拋顓犵矊 閳?濡€崇€风拠鍕強 閳?闁劎璁瞈n```\n\n### 闁插秷顩﹀鍌氬悍\n- **閻楃懓绶?Feature)**閿涙俺绶崗銉ュ綁闁插猾n- **閺嶅洨顒?Label)**閿涙俺绶崙铏规窗閺嶅槹n- **鐠侇厾绮岄梿?Training Set)**閿涙艾顒熸稊鐘垫暏閻ㄥ嫭鏆熼幑鐢沶- **濞村鐦梿?Test Set)**閿涙俺鐦庢导鎵暏閻ㄥ嫭鏆熼幑鐢沶- **濞夋稑瀵查懗钘夊(Generalization)**閿涙艾顕弬鐗堟殶閹诡喚娈戦柅鍌氱安閼宠棄濮廫n','document',NULL,NULL,NULL,'[{\"title\":\"閸氬瓨浠兼潏鐐簚閸ｃ劌顒熸稊鐙呯礄娑擃厽鏋冮敍濉?,\"url\":\"https://www.bilibili.com/video/BV1owrpYKEtP/\",\"description\":\"2025楠炴潙鍙曠拋銈嗘付婵傜晫娈戦張鍝勬珤鐎涳缚绡勭拠鍓р柤閿涘苯鎯旈幁鈺勬彧閹哄牐顕抽敍宀勫帳閺堝鑵戦弬鍥х摟楠炴洏鈧浇顕虫禒韬测偓浣峰敩閻礁鎷扮€圭偞鍨い鍦窗\",\"icon\":\"el-icon-video-camera\",\"rating\":5,\"tag\":\"鐟欏棝顣剁拠鍓р柤\",\"featured\":true},{\"title\":\"閼挎粓绗╅弫娆戔柤閺堝搫娅掔€涳缚绡刓",\"url\":\"https://www.runoob.com/ml/ml-tutorial.html\",\"description\":\"闂堢偛鐖堕柅鍌氭値閸掓繂顒熼懓鍜冪礉閸愬懎顔愰柅姘箶閺勬挻鍣﹂敍宀勫帳閺堝鐣弫瀵告畱娴狅絿鐖滅粈杞扮伐\",\"icon\":\"el-icon-document\",\"rating\":5,\"tag\":\"閸︺劎鍤庨弫娆戔柤\",\"featured\":false}]','## 娴犫偓娑斿牊妲搁張鍝勬珤鐎涳缚绡刓n\n閺堝搫娅掔€涳缚绡勯敍鍦chine Learning閿涘妲告禍鍝勪紣閺呴缚鍏橀敍鍦揑閿涘娈戞稉鈧稉顏勫瀻閺€顖ょ礉鐎瑰啩濞囩拋锛勭暬閺堣櫣閮寸紒鐔诲厴婢剁喎鍩勯悽銊︽殶閹诡喖鎷扮粻妤佺《閼奉亜濮╃€涳缚绡勯崪灞炬暭鏉╂稑鍙鹃幀褑鍏橀妴淇搉\n### 閺堝搫娅掔€涳缚绡勬稉搴濈炊缂佺喓绱粙瀣畱閸栧搫鍩哱n\n| 娴肩姷绮虹紓鏍柤 | 閺堝搫娅掔€涳缚绡?|\n|----------|----------|\n| 缁嬪绨崨妯肩椽閸愭瑦妲戠涵顔炬畱鐟欏嫬鍨?| 鐠侊紕鐣婚張杞扮矤閺佺増宓佹稉顓烆劅娑旂姾顫夐崚?|\n| 闁倻鏁ゆ禍搴ㄦ６妫版ɑ妲戠涵顔衡偓浣筋潐閸掓瑦绔婚弲鎵畱閹懎鍠?| 闁倻鏁ゆ禍搴☆槻閺夊倶鈧浇顫夐崚娆撴娴犮儲妲戠涵顔炬畱閹懎鍠?|\n| 娓氬鐡欓敍姘辩椽閸愭瑨顓哥粻妤€娅掔粙瀣碍 | 娓氬鐡欓敍姘崇槕閸掝偄鐎崷楣冨仏娴犲墎娈戠粙瀣碍 |\n\n### 閺堝搫娅掔€涳缚绡勯惃鍕瑏婢堆嗩洣缁辩嚩n\n1. **閺佺増宓?*閿涙碍婧€閸ｃ劌顒熸稊鐘垫畱閻曞啯鏋￠敍宀冨窛闁插繗绉烘妯糕偓浣规殶闁插繗绉烘径姘辨畱閺佺増宓侀敍宀勨偓姘埗閼冲€燁唨濡€崇€风€涳箑绶辩搾濠傘偨\n   - 鐠侇厾绮岄弫鐗堝祦閿涙氨鏁ら弶銉︽殌濡€崇€烽惃鍕殶閹圭敍n   - 濞村鐦弫鐗堝祦閿涙氨鏁ら弶銉︻梾妤犲本膩閸ㄥ顒熸稊鐘虫櫏閺嬫粎娈戦弫鐗堝祦\n   - 閻喎鐤勯弫鐗堝祦閿涙碍膩閸ㄥ婀€圭偤妾惔鏃傛暏娑擃參浜ｉ崚鎵畱閺傜増鏆熼幑鐢沶\n2. **缁犳纭?*閿涙碍婧€閸ｃ劌顒熸稊鐘垫畱鐎涳缚绡勯弬瑙勭《閿涘奔绗夐崥宀€娈戠粻妤佺《闁倻鏁ゆ禍搴濈瑝閸氬瞼琚崹瀣畱闂傤噣顣絓n   - 閻╂垹娼辩€涳缚绡勯敍姘箒閺嶅洤鍣粵鏃€顢嶉惃鍕劅娑旂嚩n   - 閺冪姷娲冮惈锝咁劅娑旂媴绱板▽鈩冩箒閺嶅洤鍣粵鏃€顢嶉敍宀冨殰瀹歌鲸澹樼憴鍕伐\n   - 瀵搫瀵茬€涳缚绡勯敍姘垛偓姘崇箖鐠囨洟鏁婇崪灞筋殯閸旇鲸娼电€涳缚绡刓n\n3. **濡€崇€?*閿涙艾顒熸稊鐘垫畱缂佹挻鐏夐敍灞芥皑閸嶅繐顒熼悽鐔奉劅閸掓壆娈戦惌銉ㄧ槕娑撯偓閺嶇﹥n   - 鐠侇厾绮屾潻鍥┾柤閿涙氨鐣诲▔鏇氱矤閺佺増宓佹稉顓烆劅娑旂姾顫夊濯唍   - 閹恒劎鎮婃潻鍥┾柤閿涙矮濞囬悽銊ヮ劅閸掓壆娈戠憴鍕伐閸嬫岸顣╁ù濯唍\n### 鎼存梻鏁ゆ０鍡楃厵\n\n閺堝搫娅掔€涳缚绡勫鑼病楠炴寧纭炬惔鏃傛暏娴滃孩甯归懡鎰兇缂佺喆鈧礁娴橀崓蹇氱槕閸掝偁鈧浇顕㈤棅瀹犵槕閸掝偁鈧線鍣鹃摶宥呭瀻閺嬫劑鈧浇鍤滈崝銊┾敋妞瑰墎鐡戞导妤€顦挎０鍡楃厵閵?,'### 鐎涳缚绡勯梾鎯у\n\n**闂呮儳瀹?*閿涙艾鍙嗛梻銊ч獓\n\n### 閹恒劏宕樼挧鍕爱\n\n**鐟欏棝顣剁拠鍓р柤**閿涘牊甯归懡鎰喘閸忓牞绱氶敍姝昻- 閸氬瓨浠兼潏鐐簚閸ｃ劌顒熸稊鐘侯嚦缁嬪绱欓崫鏂挎憽閸濇柨鎽￠敍? 2025楠炴潙鍙曠拋銈嗘付婵傜晫娈戦張鍝勬珤鐎涳缚绡勭拠鍓р柤閿涘矂鍘ら張澶夎厬閺傚洤鐡ч獮鏇樷偓浣筋嚦娴犺翰鈧椒鍞惍浣告嫲鐎圭偞鍨い鍦窗\n\n**閸︺劎鍤庨弫娆戔柤**閿涙瓡n- 閼挎粓绗╅弫娆戔柤閺堝搫娅掔€涳缚绡?- 闂堢偛鐖堕柅鍌氭値閸掓繂顒熼懓鍜冪礉閸愬懎顔愰柅姘箶閺勬挻鍣﹂敍宀勫帳閺堝鐣弫瀵告畱娴狅絿鐖滅粈杞扮伐\n\n### 鐎涳缚绡勫楦款唴\n\n1. **閸忓牏婀呯憴鍡涱暥**閿涙艾缂撶拋顔煎帥鐟欏倻婀呴崥瀛樹患鏉堟崘顕崇粙瀣剁礉瀵よ櫣鐝涘鍌氬悍閹呮倞鐟欘枹n2. **閸嬫氨绮屾稊?*閿涙碍鐦＄€涳箑鐣稉鈧懞鍌濐潒妫版垵鎮楅敍灞界暚閹存劕顕惔鏃傛畱娴狅絿鐖滄担婊€绗熼崪宀冾嚦閸氬簼绡勬０姒巒3. **閸欏倽鈧啯鏆€缁?*閿涙矮濞囬悽銊ㄥ綅妤︾喐鏆€缁嬪绻樼悰灞芥彥闁喐鐓￠梼鍛嫲缂佸啩绡刓n4. **閸嬫岸銆嶉惄?*閿涙艾鐔€绾偓鐎瑰本鍨氶崥搴礉閹恒劏宕樼亸婵婄槸Kaggle閸忋儵妫В鏃囩婵′繂itanic閻㈢喎鐡ㄦ０鍕ゴ\n\n### 鐠囧墽鈻奸崘鍛啇\n\n閸氬瓨浠兼潏鐐簚閸ｃ劌顒熸稊鐘侯嚦缁嬪鍏滈惄鏍电窗\n- 閻╂垹娼辩€涳缚绡勯敍鍫㈠殠閹冩礀瑜版帇鈧線鈧槒绶崶鐐茬秺閵嗕胶顨ｇ紒蹇曠秹缂佹粣绱歕n- 閺冪姷娲冮惈锝咁劅娑旂媴绱欓懕姘辫閵嗕線妾风紒杈剧礆\n- 娑撴捇顣介敍鍫濆枀缁涙牗鐖查妴涔咷Boost閵嗕焦甯归懡鎰兇缂佺噦绱歕n- 濞ｅ崬瀹崇€涳缚绡勯崺铏诡攨\n- 閺堝搫娅掔€涳缚绡勫鈧崣鎴炴付娴ｅ啿鐤勭捄?,NULL,1,1,1,'2026-04-22 19:30:21','2026-04-22 20:51:53'),(8,7,'閻╂垹娼辩€涳缚绡勭拠锕佇?,'閺堝鐖ｇ粵鐐殶閹诡喚娈戠€涳缚绡勯弬瑙勭《','## 閻╂垹娼辩€涳缚绡刓n\n### 濮掑倸搴穃n閻╂垹娼辩€涳缚绡勬担璺ㄦ暏瀹稿弶鐖ｅ▔銊ф畱鐠侇厾绮岄弫鐗堝祦鐎涳缚绡勬潏鎾冲弳閸掓媽绶崙铏规畱閺勭姴鐨犻崗宕囬兇閵嗕繐n\n### 閸掑棛琚梻顕€顣絓n妫板嫭绁寸粋缁樻殠閺嶅洨顒穃n- 娴滃苯鍨庣猾浼欑窗閺?閸氾负鈧礁鐎崷楣冨仏娴?濮濓絽鐖堕柇顔绘\n- 婢舵艾鍨庣猾浼欑窗閸ュ墽澧栭崚鍡欒閵嗕胶鏌ч惀鍛扮槚閺傜挕n\n### 閸ョ偛缍婇梻顕€顣絓n妫板嫭绁存潻鐐电敾閸婄唱n- 閹村じ鐜０鍕ゴ閵嗕浇鍋傜粊銊ょ幆閺嶇鈧焦淇惔锕傤暕濞村獑n\n### 鐢摜鏁ょ粻妤佺《\n\n| 缁犳纭?| 缁鐎?| 闁倻鏁ら崷鐑樻珯 |\n|------|------|----------|\n| 缁炬寧鈧冩礀瑜?| 閸ョ偛缍?| 鏉╃偟鐢婚崐濂割暕濞?|\n| 闁槒绶崶鐐茬秺 | 閸掑棛琚?| 娴滃苯鍨庣猾濠氭６妫?|\n| 閸愬磭鐡ラ弽?| 閸掑棛琚?閸ョ偛缍?| 鐟欏嫬鍨崣顖澬掗柌濠冣偓?|\n| 闂呭繑婧€濡喗鐏?| 閸掑棛琚?閸ョ偛缍?| 闂嗗棙鍨氱€涳缚绡?|\n| SVM | 閸掑棛琚?| 妤傛娣弫鐗堝祦 |\n| 缁佺偟绮＄純鎴犵捕 | 閸掑棛琚?閸ョ偛缍?| 婢跺秵娼呭Ο鈥崇础 |\n','document',NULL,NULL,NULL,'[{\"title\":\"瀵板懏鍧婇崝鐕?,\"url\":\"#\",\"description\":\"閺嗗倹妫ゆ径鏍劥鐠у嫭绨柧鐐复閿涘苯绶熺粻锛勬倞閸涙ɑ鍧婇崝鐕?,\"icon\":\"el-icon-warning\",\"rating\":0,\"tag\":\"瀵板懏鍧婇崝鐕?,\"featured\":false}]','## 閻╂垹娼辩€涳缚绡勭拠锕佇抃n\n### 濮掑倸搴穃n\n娴ｈ法鏁ゅ鍙夌垼濞夈劎娈戠拋顓犵矊閺佺増宓佺€涳缚绡勬潏鎾冲弳閸掓媽绶崙铏规畱閺勭姴鐨犻崗宕囬兇閵嗕繐n\n### 閸掑棛琚梻顕€顣絓n\n妫板嫭绁寸粋缁樻殠閺嶅洨顒穃n- 娴滃苯鍨庣猾浼欑窗閺?閸氾负鈧礁鐎崷楣冨仏娴?濮濓絽鐖堕柇顔绘\n- 婢舵艾鍨庣猾浼欑窗閸ュ墽澧栭崚鍡欒閵嗕胶鏌ч惀鍛扮槚閺傜挕n\n### 閸ョ偛缍婇梻顕€顣絓n\n妫板嫭绁存潻鐐电敾閸婄唱n- 閹村じ鐜０鍕ゴ閵嗕浇鍋傜粊銊ょ幆閺嶇鈧焦淇惔锕傤暕濞村獑n\n### 鐢摜鏁ょ粻妤佺《\n\n| 缁犳纭?| 缁鐎?| 闁倻鏁ら崷鐑樻珯 |\n|------|------|----------|\n| 缁炬寧鈧冩礀瑜?| 閸ョ偛缍?| 鏉╃偟鐢婚崐濂割暕濞?|\n| 闁槒绶崶鐐茬秺 | 閸掑棛琚?| 娴滃苯鍨庣猾濠氭６妫?|\n| 閸愬磭鐡ラ弽?| 閸掑棛琚?閸ョ偛缍?| 鐟欏嫬鍨崣顖澬掗柌濠冣偓?|\n| SVM | 閸掑棛琚?| 妤傛娣弫鐗堝祦 |','### 鐎涳缚绡勯梾鎯у\n\n**闂呮儳瀹?*閿涙艾鐔€绾偓\n\n### 鐎涳缚绡勫楦款唴\n\n1. **缁犳纭堕柅澶嬪**閿涙碍鐗撮幑顕€妫舵０妯艰閸ㄥ鈧瀚ㄩ崥鍫モ偓鍌滅暬濞夋槥n2. **鐠囧嫪鍙婇幐鍥ㄧ垼**閿涙艾鍨庣猾鑽ゆ暏閸戝棛鈥橀悳鍥モ偓浣虹翱绾喚宸奸妴浣稿将閸ョ偟宸奸敍娑樻礀瑜版帞鏁SE閵嗕阜铏廫n\n### 閹恒劏宕樼挧鍕爱\n\n瀵板懏鍧婇崝?,NULL,1,2,1,'2026-04-22 19:30:21','2026-04-22 20:55:35'),(9,7,'閺冪姷娲冮惈锝咁劅娑旂姾顕涚憴?,'閺冪姵鐖ｇ粵鐐殶閹诡喚娈戠€涳缚绡勯弬瑙勭《','## 閺冪姷娲冮惈锝咁劅娑旂嚩n\n### 濮掑倸搴穃n閺冪姷娲冮惈锝咁劅娑旂姳绮犻張顏呯垼濞夈劎娈戦弫鐗堝祦娑擃厼褰傞悳鐗埬佸蹇撴嫲缂佹挻鐎妴淇搉\n### 閼辨氨琚?Clustering)\n鐏忓棛娴夋导鍏肩壉閺堫剙鍨庨崚鏉挎倱娑撯偓缁ㄥ槹n- K-means\n- 鐏炲倹顐奸懕姘辫\n- DBSCAN\n\n### 闂勫秶娣?Dimensionality Reduction)\n閸戝繐鐨悧鐟扮窙閺佷即鍣洪崥灞炬娣囨繄鏆€娣団剝浼匼n- PCA\n- t-SNE\n- UMAP\n\n### 瀵倸鐖跺Λ鈧ù?Anomaly Detection)\n鐠囧棗鍩嗗鍌氱埗閺佺増宓侀悙绛- Isolation Forest\n- One-Class SVM\n\n### 閸忓疇浠堢憴鍕灟(Association Rule)\n閸欐垹骞囬弫鐗堝祦妞ら€涚闂傚娈戦崗宕囬兇\n- Apriori\n- FP-Growth\n','document',NULL,NULL,NULL,'[{\"title\":\"瀵板懏鍧婇崝鐕?,\"url\":\"#\",\"description\":\"閺嗗倹妫ゆ径鏍劥鐠у嫭绨柧鐐复閿涘苯绶熺粻锛勬倞閸涙ɑ鍧婇崝鐕?,\"icon\":\"el-icon-warning\",\"rating\":0,\"tag\":\"瀵板懏鍧婇崝鐕?,\"featured\":false}]','## 閺冪姷娲冮惈锝咁劅娑旂姾顕涚憴顤\n### 濮掑倸搴穃n\n娴犲孩婀弽鍥ㄦ暈閻ㄥ嫭鏆熼幑顔昏厬閸欐垹骞囧Ο鈥崇础閸滃瞼绮ㄩ弸鍕┾偓淇搉\n### 娑撴槒顩︽禒璇插\n\n1. **閼辨氨琚?*閿涙艾鐨㈤惄闀愭妧閺嶉攱婀伴崚鍡楀煂閸氬奔绔寸花鍢皀   - K-means閵嗕礁鐪板▎陇浠涚猾姹団偓涓廈SCAN\n\n2. **闂勫秶娣?*閿涙艾鍣虹亸鎴犲瀵颁焦鏆熼柌蹇撴倱閺冩湹绻氶悾娆庝繆閹棆n   - PCA閵嗕辜-SNE閵嗕箒MAP\n\n3. **瀵倸鐖跺Λ鈧ù?*閿涙俺鐦戦崚顐㈢磽鐢憡鏆熼幑顔惧仯\n\n4. **閸忓疇浠堢憴鍕灟**閿涙艾褰傞悳鐗堟殶閹诡噣銆嶆稊瀣？閻ㄥ嫬鍙х化?,'### 鐎涳缚绡勯梾鎯у\n\n**闂呮儳瀹?*閿涙俺绻橀梼绂眓\n### 鐎涳缚绡勫楦款唴\n\n1. **閼辨氨琚崗銉╂，**閿涙-means閺勵垱娓剁粻鈧崡鏇炵杽閻劎娈戦懕姘辫缁犳纭禱n2. **闂勫秶娣箛鍛劅**閿涙瓍CA閺勵垰鐔€绾偓閿涘苯绻€妞ょ粯甯夐幓顡\n### 閹恒劏宕樼挧鍕爱\n\n瀵板懏鍧婇崝?,NULL,2,3,1,'2026-04-22 19:30:21','2026-04-22 20:55:35'),(10,7,'濡€崇€风拠鍕強閹稿洦鐖?,'鐞涳繝鍣哄Ο鈥崇€烽幀褑鍏橀惃鍕煙濞?,'## 濡€崇€风拠鍕強閹稿洦鐖n\n### 閸掑棛琚幐鍥ㄧ垼\n\n#### 閸戝棛鈥橀悳?(Accuracy)\n濮濓絿鈥樻０鍕ゴ閻ㄥ嫭鐦笟濯唍```\nAccuracy = (TP + TN) / (TP + TN + FP + FN)\n```\n\n#### 缁墽鈥橀悳?(Precision)\n妫板嫭绁存稉鐑橆劀娓氬鑵戠€圭偤妾稉鐑橆劀娓氬娈戝В鏂剧伐\n```\nPrecision = TP / (TP + FP)\n```\n\n#### 閸欘剙娲栭悳?(Recall)\n鐎圭偤妾锝勭伐娑擃叀顫﹀锝団€樻０鍕ゴ閻ㄥ嫭鐦笟濯唍```\nRecall = TP / (TP + FN)\n```\n\n#### F1閸掑棙鏆焅n缁墽鈥橀悳鍥ф嫲閸欘剙娲栭悳鍥╂畱鐠嬪啫鎷伴獮鍐叉綆\n```\nF1 = 2 * (Precision * Recall) / (Precision + Recall)\n```\n\n### 閸ョ偛缍婇幐鍥ㄧ垼\n\n#### 閸у洦鏌熺拠顖氭▕ (MSE)\n```\nMSE = (1/n) * 鍗?y_actual - y_pred)铏廫n```\n\n#### 楠炲啿娼庣紒婵嗩嚠鐠囶垰妯?(MAE)\n```\nMAE = (1/n) * 鍗眧y_actual - y_pred|\n```\n\n#### R铏?閸愬啿鐣剧化缁樻殶\n鐞涳繝鍣哄Ο鈥崇€风€佃鏆熼幑顔炬畱閹风喎鎮庣粙瀣\n',NULL,NULL,NULL,NULL,'[{\"title\":\"瀵板懏鍧婇崝鐕?,\"url\":\"#\",\"description\":\"閺嗗倹妫ゆ径鏍劥鐠у嫭绨柧鐐复閿涘苯绶熺粻锛勬倞閸涙ɑ鍧婇崝鐕?,\"icon\":\"el-icon-warning\",\"rating\":0,\"tag\":\"瀵板懏鍧婇崝鐕?,\"featured\":false}]','## 濡€崇€风拠鍕強閹稿洦鐖n\n### 閸掑棛琚幐鍥ㄧ垼\n\n#### 閸戝棛鈥橀悳?(Accuracy)\n濮濓絿鈥樻０鍕ゴ閻ㄥ嫭鐦笟濯唍\n#### 缁墽鈥橀悳?(Precision)\n妫板嫭绁存稉鐑橆劀娓氬鑵戠€圭偤妾稉鐑橆劀娓氬娈戝В鏂剧伐\n\n#### 閸欘剙娲栭悳?(Recall)\n鐎圭偤妾锝勭伐娑擃叀顫﹀锝団€樻０鍕ゴ閻ㄥ嫭鐦笟濯唍\n#### F1閸掑棙鏆焅n缁墽鈥橀悳鍥ф嫲閸欘剙娲栭悳鍥╂畱鐠嬪啫鎷伴獮鍐叉綆\n\n### 閸ョ偛缍婇幐鍥ㄧ垼\n\n- **MSE**閿涙艾娼庨弬纭咁嚖瀹哥敍n- **MAE**閿涙艾閽╅崸鍥╃卜鐎电顕ゅ鐢沶- **R铏?*閿涙艾鍠呯€规氨閮撮弫?,'### 鐎涳缚绡勯梾鎯у\n\n**闂呮儳瀹?*閿涙艾鐔€绾偓\n\n### 鐎涳缚绡勫楦款唴\n\n鏉╂瑤绨虹拠鍕強閹稿洦鐖ｉ弰顖浤侀崹瀣槑娴兼壆娈戦崺铏诡攨閿涘苯绻€妞ょ粯甯夐幓掳鈧繐n\n### 閹恒劏宕樼挧鍕爱\n\n瀵板懏鍧婇崝?,NULL,2,4,1,'2026-04-22 19:30:21','2026-04-22 20:55:35'),(11,7,'鏉╁洦瀚欓崥鍫滅瑢濞嗙姵瀚欓崥?,'閻炲棜袙濡€崇€风拋顓犵矊娑擃厾娈戠敮姝岊潌闂傤噣顣?,'## 鏉╁洦瀚欓崥鍫滅瑢濞嗙姵瀚欓崥鍦絥\n### 濞嗙姵瀚欓崥?(Underfitting)\n濡€崇€锋潻鍥︾艾缁犫偓閸楁洩绱濋弮鐘崇《閹规洘宕忛弫鐗堝祦娑擃厾娈戝Ο鈥崇础\n\n**鐞涖劎骞?*閿涙瓡n- 鐠侇厾绮岄梿鍡楁嫲濞村鐦梿鍡樷偓褑鍏橀柈钘夋▕\n- 妤傛ê浜稿?High Bias)\n\n**鐟欙絽鍠呴弬瑙勭《**閿涙瓡n1. 婢х偛濮炲Ο鈥崇€锋径宥嗘絽鎼搭泜n2. 婢х偛濮為悧鐟扮窙\n3. 閸戝繐鐨锝呭灟閸栨湺n\n### 鏉╁洦瀚欓崥?(Overfitting)\n濡€崇€锋潻鍥︾艾婢跺秵娼呴敍宀冾唶娴ｅ繋绨＄拋顓犵矊閺佺増宓侀惃鍕珨婢圭櫒n\n**鐞涖劎骞?*閿涙瓡n- 鐠侇厾绮岄梿鍡樷偓褑鍏樻總鏂ょ礉濞村鐦梿鍡樷偓褑鍏樺鐢沶- 妤傛ɑ鏌熷?High Variance)\n\n**鐟欙絽鍠呴弬瑙勭《**閿涙瓡n1. 婢х偛濮炵拋顓犵矊閺佺増宓乗n2. 閸戝繐鐨Ο鈥崇€锋径宥嗘絽鎼搭泜n3. 濮濓絽鍨崠?L1/L2)\n4. Dropout\n5. 閺冣晛浠?Early Stopping)\n6. 娴溿倕寮舵宀冪槈\n\n### 閸嬪繐妯?閺傜懓妯婇弶鍐€€ (Bias-Variance Tradeoff)\n```\n閹槒顕ゅ?= 閸嬪繐妯婅檹 + 閺傜懓妯?+ 娑撳秴褰茬痪锕侇嚖瀹哥敍n```\n',NULL,NULL,NULL,NULL,'[{\"title\":\"瀵板懏鍧婇崝鐕?,\"url\":\"#\",\"description\":\"閺嗗倹妫ゆ径鏍劥鐠у嫭绨柧鐐复閿涘苯绶熺粻锛勬倞閸涙ɑ鍧婇崝鐕?,\"icon\":\"el-icon-warning\",\"rating\":0,\"tag\":\"瀵板懏鍧婇崝鐕?,\"featured\":false}]','## 鏉╁洦瀚欓崥鍫滅瑢濞嗙姵瀚欓崥鍦絥\n### 濞嗙姵瀚欓崥?(Underfitting)\n\n濡€崇€锋潻鍥︾艾缁犫偓閸楁洩绱濋弮鐘崇《閹规洘宕忛弫鐗堝祦娑擃厾娈戝Ο鈥崇础\n\n**鐞涖劎骞?*閿涙俺顔勭紒鍐肠閸滃本绁寸拠鏇㈡肠閹嗗厴闁棄妯奬n\n**鐟欙絽鍠呴弬瑙勭《**閿涙瓡n1. 婢х偛濮炲Ο鈥崇€锋径宥嗘絽鎼搭泜n2. 婢х偛濮為悧鐟扮窙\n3. 閸戝繐鐨锝呭灟閸栨湺n\n### 鏉╁洦瀚欓崥?(Overfitting)\n\n濡€崇€锋潻鍥︾艾婢跺秵娼呴敍宀冾唶娴ｅ繋绨＄拋顓犵矊閺佺増宓侀惃鍕珨婢圭櫒n\n**鐞涖劎骞?*閿涙俺顔勭紒鍐肠閹嗗厴婵傛枻绱濆ù瀣槸闂嗗棙鈧嗗厴瀹哥敍n\n**鐟欙絽鍠呴弬瑙勭《**閿涙瓡n1. 婢х偛濮炵拋顓犵矊閺佺増宓乗n2. 閸戝繐鐨Ο鈥崇€锋径宥嗘絽鎼搭泜n3. 濮濓絽鍨崠?L1/L2)\n4. Dropout\n5. 閺冣晛浠燶n\n### 閸嬪繐妯?閺傜懓妯婇弶鍐€€\n\n閹槒顕ゅ?= 閸嬪繐妯婅檹 + 閺傜懓妯?+ 娑撳秴褰茬痪锕侇嚖瀹?,'### 鐎涳缚绡勯梾鎯у\n\n**闂呮儳瀹?*閿涙俺绻橀梼绂眓\n### 鐎涳缚绡勫楦款唴\n\n閻炲棜袙鏉╁洦瀚欓崥鍫濇嫲濞嗙姵瀚欓崥鍫㈡畱濮掑倸搴风€甸€涚艾濡€崇€风拫鍐х喘闂堢偛鐖堕柌宥堫洣閵嗕繐n\n### 閹恒劏宕樼挧鍕爱\n\n瀵板懏鍧婇崝?,NULL,2,5,1,'2026-04-22 19:30:21','2026-04-22 20:55:35'),(12,7,'閻楃懓绶涘銉р柤','閺佺増宓佹０鍕槱閻炲棗鎷伴悧鐟扮窙婢跺嫮鎮?,'閻楃懓绶涘銉р柤閿涙碍鏆熼幑顕€顣╂径鍕倞閸栧懏瀚紓鍝勩亼閸婄厧顦╅悶鍡愨偓浣哥磽鐢鈧厧顦╅悶鍡楁嫲閺佺増宓侀弽鍥у櫙閸栨牭绱遍悧鐟扮窙閸欐ɑ宕查崠鍛鐎佃鏆熼崣妯诲床閵嗕竻ox-Cox閸欐ɑ宕查崪灞藉瀻濡楄绱遍悧鐟扮窙闁瀚ㄩ崠鍛鏉╁洦鎶ゅ▔鏇樷偓浣稿瘶鐟佸懏纭堕崪灞界サ閸忋儲纭堕敍娑氬瀵颁焦褰侀崣鏍у瘶閹风悕CA閵嗕讣VD閸滃本鏋冮張顒傚瀵颁箑F-IDF閵?,NULL,NULL,NULL,NULL,'[{\"title\":\"瀵板懏鍧婇崝鐕?,\"url\":\"#\",\"description\":\"閺嗗倹妫ゆ径鏍劥鐠у嫭绨柧鐐复閿涘苯绶熺粻锛勬倞閸涙ɑ鍧婇崝鐕?,\"icon\":\"el-icon-warning\",\"rating\":0,\"tag\":\"瀵板懏鍧婇崝鐕?,\"featured\":false}]','## 閻楃懓绶涘銉р柤\n\n### 閺佺増宓佹０鍕槱閻炲摫n\n1. **缂傚搫銇戦崐鐓庮槱閻?*\n   - 閸掔娀娅庨妴浣告綆閸婄厧锝為崗鍛偓渚€顣╁ù瀣侀崹瀣綖閸忓尲n\n2. **瀵倸鐖堕崐鐓庮槱閻?*\n   - 缂佺喕顓搁弬瑙勭《閿?锜介崢鐔峰灟閿涘鈧浮QR閺傝纭禱n\n3. **閺佺増宓侀弽鍥у櫙閸?*\n   - Min-Max瑜版帊绔撮崠鏈秐   - Z-score閺嶅洤鍣崠鏈秐\n### 閻楃懓绶涢崣妯诲床\n\n1. 鐎佃鏆熼崣妯诲床閿涙艾顦╅悶鍡椾焊閹礁鍨庣敮鍍渘2. Box-Cox閸欐ɑ宕查敍姘劀閹礁瀵瞈n3. 閸掑棙銆?Binning)閿涙氨顬囬弫锝呭鏉╃偟鐢婚崣姗€鍣篭n\n### 閻楃懓绶涢柅澶嬪\n\n1. 鏉╁洦鎶ゅ▔鏇窗閻╃鍙х化缁樻殶閵嗕礁宕遍弬瑙勵梾妤犲n2. 閸栧懓顥婂▔鏇窗闁帒缍婇悧鐟扮窙濞戝牓娅嶾n3. 瀹撳苯鍙嗗▔鏇窗L1濮濓絽鍨崠鏍モ偓浣圭埐濡€崇€烽悧鐟扮窙闁插秷顩﹂幀?,'### 鐎涳缚绡勯梾鎯у\n\n**闂呮儳瀹?*閿涙俺绻橀梼绂眓\n### 鐎涳缚绡勫楦款唴\n\n閻楃懓绶涘銉р柤閺勵垱婧€閸ｃ劌顒熸稊鐘辫厬闂堢偛鐖堕柌宥堫洣閻ㄥ嫪绔撮悳顖ょ礉閻╁瓨甯磋ぐ鍗炴惙濡€崇€烽幀褑鍏橀妴淇搉\n### 閹恒劏宕樼挧鍕爱\n\n瀵板懏鍧婇崝?,NULL,3,6,1,'2026-04-22 19:30:21','2026-04-22 20:55:35'),(13,7,'缁佺偟绮＄純鎴犵捕閸╄櫣顢?,'閻炲棜袙缁佺偟绮＄純鎴犵捕閻ㄥ嫬鐔€閺堫剙甯悶?,'缁佺偟绮＄純鎴犵捕閸╄櫣顢呴敍姘鳖殻缂佸繐鍘撳Ο鈥崇€烽崠鍛鏉堟挸鍙嗛妴浣规綀闁插秲鈧礁浜哥純顔兼嫲濠碘偓濞茶鍤遍弫鑸偓鍌氱埗閻劍绺哄ú璇插毐閺佹澘瀵橀幏鐞抜gmoid閵嗕箑anh閵嗕阜eLU閸滃eaky ReLU閵嗗倻缍夌紒婊呯波閺嬪嫬瀵橀幏顒冪翻閸忋儱鐪伴妴渚€娈ｉ挊蹇撶湴閸滃矁绶崙鍝勭湴閵嗗倸顒熸稊鐘虫簚閸掕泛瀵橀幏顒€澧犻崥鎴滅炊閹绢厹鈧焦宕径鍗炲毐閺佹澘鎷伴崣宥呮倻娴肩姵鎸遍妴?,NULL,NULL,NULL,NULL,'[{\"title\":\"瀵板懏鍧婇崝鐕?,\"url\":\"#\",\"description\":\"閺嗗倹妫ゆ径鏍劥鐠у嫭绨柧鐐复閿涘苯绶熺粻锛勬倞閸涙ɑ鍧婇崝鐕?,\"icon\":\"el-icon-warning\",\"rating\":0,\"tag\":\"瀵板懏鍧婇崝鐕?,\"featured\":false}]','## 缁佺偟绮＄純鎴犵捕閸╄櫣顢匼n\n### 缁佺偟绮￠崗鍐┠侀崹濯唍\n- 鏉堟挸鍙嗛敍姝洪埀? x閳? ..., x閳ф┙n- 閺夊啴鍣搁敍姝搁埀? w閳? ..., w閳ф┙n- 閸嬪繒鐤嗛敍姝淺n- 濠碘偓濞茶鍤遍弫甯窗锜絓n- 鏉堟挸鍤敍姝?= 锜?鍗眞宀暈宀?+ b)\n\n### 鐢摜鏁ゅ┑鈧ú璇插毐閺佺櫒n\n| 閸戣姤鏆?| 閸忣剙绱?| 閻楀湱鍋?|\n|------|------|------|\n| Sigmoid | 1/(1+e閳﹀嚢? | 鏉堟挸鍤?-1閿涘本妲楁鍗炴嫲 |\n| Tanh | (e鑰?e閳﹀嚢?/(e鑰?e閳﹀嚢? | 鏉堟挸鍤?1閸? |\n| ReLU | max(0,x) | 鐠侊紕鐣昏箛顐礉濮婎垰瀹冲☉鍫濄亼鐏?|\n\n### 缂冩垹绮剁紒鎾寸€痋n\n1. 鏉堟挸鍙嗙仦鍌︾窗閹恒儲鏁归悧鐟扮窙\n2. 闂呮劘妫岀仦鍌︾窗閻楃懓绶涢幓鎰絿\n3. 鏉堟挸鍤仦鍌︾窗妫板嫭绁寸紒鎾寸亯','### 鐎涳缚绡勯梾鎯у\n\n**闂呮儳瀹?*閿涙俺绻橀梼绂眓\n### 鐎涳缚绡勫楦款唴\n\n閻炲棜袙缁佺偟绮＄純鎴犵捕閻ㄥ嫬鐔€閺堫剙甯悶鍡樻Ц鐎涳缚绡勫ǎ鍗炲鐎涳缚绡勯惃鍕唨绾偓閵嗕繐n\n### 閹恒劏宕樼挧鍕爱\n\n瀵板懏鍧婇崝?,NULL,2,7,1,'2026-04-22 19:30:21','2026-04-22 20:55:35'),(14,8,'濞ｅ崬瀹崇€涳缚绡勫鍌濆牚','娴滃棜袙濞ｅ崬瀹崇€涳缚绡勯惃鍕絺鐏炴洖鎷版惔鏃傛暏','## 濞ｅ崬瀹崇€涳缚绡勫鍌濆牚\n\n### 娴犫偓娑斿牊妲稿ǎ鍗炲鐎涳缚绡刓n濞ｅ崬瀹崇€涳缚绡勯弰顖欏▏閻劌鍙块張澶婎樋娑擃亪娈ｉ挊蹇撶湴閻ㄥ嫮顨ｇ紒蹇曠秹缂佹粍娼电€涳缚绡勯弫鐗堝祦閻ㄥ嫬鐪板▎鈥冲鐞涖劎銇氶妴淇搉\n### 閸欐垵鐫嶉崢鍡欌柤\n1. **1943楠?*閿涙氨顨ｇ紒蹇撳帗濡€崇€风拠鐐垫晸\n2. **1986楠?*閿涙艾寮介崥鎴滅炊閹绢厾鐣诲▔鏄瀗3. **2006楠?*閿涙碍绻佹惔锔夸繆韫囩數缍夌紒婊愮礉濞ｅ崬瀹崇€涳缚绡勫锝呯础閹绘劕鍤璡n4. **2012楠?*閿涙lexNet閸︹問mageNet缁旂偠绂岀粣浣虹壃\n5. **2017楠?*閿涙瓖ransformer閺嬭埖鐎痋n6. **2020楠炵鍤︽禒?*閿涙艾銇囩拠顓♀枅濡€崇€烽悥鍡楀絺\n\n### 閺嶇绺炬导妯哄◢\n1. **閼奉亜濮╅悧鐟扮窙鐎涳缚绡?*閿涙碍妫ら棁鈧幍瀣紣鐠佹崘顓搁悧鐟扮窙\n2. **缁旑垰鍩岀粩顖氼劅娑?*閿涙氨娲块幒銉ょ矤閸樼喎顫愰弫鐗堝祦閸掓媽绶崙绡璶3. **闁氨鏁ら幀?*閿涙艾褰叉惔鏃傛暏娴滃骸顦跨粔宥勬崲閸旑摙n4. **閸欘垱澧跨仦鏇熲偓?*閿涙碍鏆熼幑顔跨Ш婢舵碍鈧嗗厴鐡掑﹤銈絓n\n### 鎼存梻鏁ゆ０鍡楃厵\n- 鐠侊紕鐣婚張楦款潒鐟欏绱欓崶鎯у剼閸掑棛琚妴浣烘窗閺嶅洦顥呭ù瀣剁礆\n- 閼奉亞鍔х拠顓♀枅婢跺嫮鎮婇敍鍫熸簚閸ｃ劎鐐曠拠鎴欌偓浣规瀮閺堫剛鏁撻幋鎰剁礆\n- 鐠囶參鐓剁拠鍡楀焼閿涘牐顕㈤棅鍐插И閹靛鈧礁锛愮痪纭呯槕閸掝偓绱歕n','document',NULL,NULL,NULL,'[{\"title\":\"瀵板懏鍧婇崝鐕?,\"url\":\"#\",\"description\":\"閺嗗倹妫ゆ径鏍劥鐠у嫭绨柧鐐复閿涘苯绶熺粻锛勬倞閸涙ɑ鍧婇崝鐕?,\"icon\":\"el-icon-warning\",\"rating\":0,\"tag\":\"瀵板懏鍧婇崝鐕?,\"featured\":false}]','濞ｅ崬瀹崇€涳缚绡勯弰顖欏▏閻劌鍙块張澶婎樋娑擃亪娈ｉ挊蹇撶湴閻ㄥ嫮顨ｇ紒蹇曠秹缂佹粍娼电€涳缚绡勯弫鐗堝祦閻ㄥ嫬鐪板▎鈥冲鐞涖劎銇?,NULL,NULL,1,1,1,'2026-04-22 19:30:21','2026-04-22 20:56:46'),(15,8,'閸楅袧缁佺偟绮＄純鎴犵捕CNN','閸ユ儳鍎氭径鍕倞閻ㄥ嫭鐗宠箛鍐秹缂佹粎绮ㄩ弸?,'## 閸楅袧缁佺偟绮＄純鎴犵捕(CNN)\n\n### 閸╃儤婀扮紒鎾寸€痋n1. **閸楅袧鐏?Convolutional Layer)**\n   - 閸楅袧閺?Filter/Kernel)\n   - 濮濄儵鏆?Stride)\n   - 婵夘偄鍘?Padding)\n   - 閻楃懓绶涢崶?Feature Map)\n\n2. **濮圭姴瀵茬仦?Pooling Layer)**\n   - 閺堚偓婢堆勭潨閸?Max Pooling)\n   - 楠炲啿娼庡Ч鐘插(Average Pooling)\n\n3. **閸忋劏绻涢幒銉ョ湴(Fully Connected Layer)**\n   - 閸掑棛琚崳鈺榥\n### 缂佸繐鍚€缂冩垹绮禱n\n| 缂冩垹绮?| 楠炵繝鍞?| 閸掓稒鏌婇悙?|\n|------|------|--------|\n| LeNet | 1998 | 閺冣晜婀NN缂佹挻鐎?|\n| AlexNet | 2012 | Dropout閵嗕阜eLU |\n| VGG | 2014 | 鐏忓繐宓庣粔顖涚壋閸棗褰?|\n| ResNet | 2015 | 濞堝妯婃潻鐐村复 |\n| EfficientNet | 2019 | 婢跺秴鎮庣紓鈺傛杹 |\n','course',NULL,NULL,NULL,'[{\"title\":\"瀵板懏鍧婇崝鐕?,\"url\":\"#\",\"description\":\"閺嗗倹妫ゆ径鏍劥鐠у嫭绨柧鐐复閿涘苯绶熺粻锛勬倞閸涙ɑ鍧婇崝鐕?,\"icon\":\"el-icon-warning\",\"rating\":0,\"tag\":\"瀵板懏鍧婇崝鐕?,\"featured\":false}]','閸楅袧缁佺偟绮＄純鎴犵捕閺勵垯绗撻梻銊ф暏娴滃骸顦╅悶鍡楁禈閸嶅繒娈戠粊鐐电病缂冩垹绮堕敍灞藉瘶閸氼偄宓庣粔顖氱湴閵嗕焦鐫滈崠鏍х湴閵嗕礁鍙忔潻鐐村复鐏?,NULL,NULL,2,2,1,'2026-04-22 19:30:21','2026-04-22 20:56:46'),(16,8,'瀵邦亞骞嗙粊鐐电病缂冩垹绮禦NN','鎼村繐鍨弫鐗堝祦婢跺嫮鎮婇惃鍕秹缂佹粎绮ㄩ弸?,'## 瀵邦亞骞嗙粊鐐电病缂冩垹绮?RNN)\n\n### 閸╃儤婀扮紒鎾寸€痋n- 閺冨爼妫垮?timestep)閿涙瓖\n- 闂呮劘妫岄悩鑸碘偓渚婄窗h\n- 鏉堟挸鍙嗛敍姝篭n- 鏉堟挸鍤敍姝癨n\n### 閸撳秴鎮滅拋锛勭暬\n```\nh = f(W璺痟 + U璺痻 + b)\no = g(V璺痟 + c)\n```\n\n### 闂傤噣顣絓n1. **濮婎垰瀹冲☉鍫濄亼**閿涙岸鏆辨惔蹇撳灙娓氭繆绂嗛梻顕€顣絓n2. **濮婎垰瀹抽悥鍡欏仮**閿涙俺顔勭紒鍐х瑝缁嬪啿鐣綷n\n### 閺€纭呯箻閸欐ü缍媆n\n| 閸欐ü缍?| 閺€纭呯箻 |\n|------|------|\n| LSTM | 闂傘劍甯堕張鍝勫煑閿涘矂鏆遍張鐔剁贩鐠?|\n| GRU | 缁犫偓閸栨牠妫幒褝绱濈拋顓犵矊閺囨潙鎻?|\n| Bi-RNN | 閸欏苯鎮滄穱鈩冧紖 |\n\n### 鎼存梻鏁ら崷鐑樻珯\n- 閺堝搫娅掔紙鏄忕槯\n- 閺傚洦婀伴悽鐔稿灇\n- 鐠囶參鐓剁拠鍡楀焼\n- 閺冨爼妫挎惔蹇撳灙妫板嫭绁碶n','document',NULL,NULL,NULL,'[{\"title\":\"瀵板懏鍧婇崝鐕?,\"url\":\"#\",\"description\":\"閺嗗倹妫ゆ径鏍劥鐠у嫭绨柧鐐复閿涘苯绶熺粻锛勬倞閸涙ɑ鍧婇崝鐕?,\"icon\":\"el-icon-warning\",\"rating\":0,\"tag\":\"瀵板懏鍧婇崝鐕?,\"featured\":false}]','## 瀵邦亞骞嗙粊鐐电病缂冩垹绮?RNN)\n\n### 閸╃儤婀扮紒鎾寸€痋n\n- 閺冨爼妫垮?timestep)閿涙瓖\n- 闂呮劘妫岄悩鑸碘偓渚婄窗h\n- 鏉堟挸鍙嗛敍姝篭n- 鏉堟挸鍤敍姝癨n\n### 閸撳秴鎮滅拋锛勭暬\n\n$$h_t = f(W cdot h_{t-1} + U cdot x_t + b)$$\n\n### 闂傤噣顣絓n\n1. **濮婎垰瀹冲☉鍫濄亼**閿涙岸鏆辨惔蹇撳灙娓氭繆绂嗛梻顕€顣絓n2. **濮婎垰瀹抽悥鍡欏仮**閿涙俺顔勭紒鍐х瑝缁嬪啿鐣綷n\n### 閺€纭呯箻閸欐ü缍媆n\n| 閸欐ü缍?| 閺€纭呯箻 |\n|------|------|\n| LSTM | 闂傘劍甯堕張鍝勫煑閿涘矂鏆遍張鐔剁贩鐠?|\n| GRU | 缁犫偓閸栨牠妫幒褝绱濈拋顓犵矊閺囨潙鎻?|','### 鐎涳缚绡勯梾鎯у\n\n**闂呮儳瀹?*閿涙俺绻橀梼绂眓\n### 鐎涳缚绡勫楦款唴\n\n1. **閸╄櫣顢呭鍌氬悍**閿涙氨鎮婄憴锝呯碍閸掓鏆熼幑顔碱槱閻炲棛娈戦崺鐑樻拱閹繃鍏俓n2. **LSTM/GRU**閿涙碍鐖ｉ崙鍝汵N閺堝顫惔锔界Х婢堕亶妫舵０姗堢礉LSTM閸滃瓘RU閺勵垱鏁兼潻娑氬閺堢悵n\n### 閹恒劏宕樼挧鍕爱\n\n瀵板懏鍧婇崝?,NULL,2,3,1,'2026-04-22 19:30:21','2026-04-22 20:55:35'),(17,8,'Transformer閺嬭埖鐎?,'閻滈鍞琋LP閻ㄥ嫭鐗宠箛鍐╃仸閺?,'## Transformer閺嬭埖鐎痋n\n### 閺嶇绺剧紒鍕\n\n#### 1. 閼奉亝鏁為幇蹇撳閺堝搫鍩?Self-Attention)\n```\nAttention(Q, K, V) = softmax(QK / 閳瓰) 鑴?V\n```\n- Q(Query)閿涙碍鐓＄拠銏犳倻闁插猾n- K(Key)閿涙岸鏁崥鎴﹀櫤\n- V(Value)閿涙艾鈧厧鎮滈柌寤玭\n#### 2. 婢舵艾銇斿▔銊﹀壈閸?Multi-Head Attention)\n楠炴儼顢戠拋锛勭暬婢舵矮閲滃▔銊﹀壈閸旀矐n\n#### 3. 娴ｅ秶鐤嗙紓鏍垳(Positional Encoding)\n- 濮濓絽楦?娴ｆ瑥楦＄紓鏍垳\n- 閸欘垰顒熸稊鐘垫畱娴ｅ秶鐤嗗畵灞藉弳\n\n#### 4. 閸撳秹顩純鎴犵捕(FFN)\n```\nFFN(x) = max(0, xW閳?+ b閳?W閳?+ b閳т繐n```\n\n### 缂佸繐鍚€濡€崇€穃n1. **BERT**閿涙艾寮婚崥鎴犵椽閻礁娅掗敍灞惧负閻浇顕㈢懛鈧Ο鈥崇€穃n2. **GPT**閿涙艾宕熼崥鎴Ｐ掗惍浣告珤閿涘矁鍤滈崶鐐茬秺閻㈢喐鍨歕n3. **T5**閿涙ncoder-Decoder閺嬭埖鐎痋n4. **ViT**閿涙瓘ision Transformer\n','course',NULL,NULL,NULL,'[{\"title\":\"瀵板懏鍧婇崝鐕?,\"url\":\"#\",\"description\":\"閺嗗倹妫ゆ径鏍劥鐠у嫭绨柧鐐复閿涘苯绶熺粻锛勬倞閸涙ɑ鍧婇崝鐕?,\"icon\":\"el-icon-warning\",\"rating\":0,\"tag\":\"瀵板懏鍧婇崝鐕?,\"featured\":false}]','Transformer閺勵垰鐔€娴滃孩鏁為幇蹇撳閺堝搫鍩楅惃鍕仸閺嬪嫸绱濋弰鐤奅RT閵嗕笩PT缁涘銇囧Ο鈥崇€烽惃鍕唨绾偓',NULL,NULL,3,4,1,'2026-04-22 19:30:21','2026-04-22 20:56:46'),(18,8,'娴兼ê瀵茬粻妤佺《','缁佺偟绮＄純鎴犵捕鐠侇厾绮岄惃鍕喘閸栨牗鏌熷▔?,'## 娴兼ê瀵茬粻妤佺《\n\n### 濮婎垰瀹虫稉瀣閸欐ü缍媆n\n#### 閹靛綊鍣哄顖氬娑撳妾?BGD)\n- 娴ｈ法鏁ら崗銊╁劥閺佺増宓乗n- 閺€鑸垫殐缁嬪啿鐣鹃敍灞肩稻閹鳖晜n\n#### 闂呭繑婧€濮婎垰瀹虫稉瀣(SGD)\n- 娴ｈ法鏁ら崡鏇氶嚋閺嶉攱婀癨n- 閺€鑸垫殐韫囶偓绱濇担鍡涙缚閼筋摙n\n#### 鐏忓繑澹掗柌蹇旑潽鎼达缚绗呴梽?Mini-Batch GD)\n- 娴ｈ法鏁ゆ稉鈧幍瑙勬殶閹圭敍n- 楠炲疇銆€閺佸牏宸奸崪宀€菙鐎规碍鈧湤n\n### 妤傛楠囨导妯哄閸ｂ晿n\n| 缁犳纭?| 閺囧瓨鏌婄憴鍕灟 | 閻楀湱鍋?|\n|------|----------|------|\n| SGD | 鑳?= 鑳?- 鐣忛埈鍢?| 缁犫偓閸楁洘婀侀弫?|\n| Momentum | v = 绾瑅 + 鐣忛埈鍢?| 閸旂娀鈧喐鏁归弫?|\n| AdaGrad | 鑳?= 鑳?- 鐣?閳?G+钄?閳槜 | 閼奉亪鈧倸绨茬€涳缚绡勯悳?|\n| RMSProp | 娴ｈ法鏁ら幐鍥ㄦ殶鐞涙澘鍣?| 婢跺嫮鎮婇棃鐐查挬缁嬫娊妫舵０?|\n| Adam | Momentum + RMSProp | 姒涙顓婚張鈧导?|\n\n### 鐎涳缚绡勯悳鍥╃摜閻ｎ櫌n1. **閸ュ搫鐣剧€涳缚绡勯悳?*\n2. **鐎涳缚绡勯悳鍥€滈崙?*\n3. **Warmup**\n4. **娴ｆ瑥楦￠柅鈧悘?*\n','document',NULL,NULL,NULL,'[{\"title\":\"瀵板懏鍧婇崝鐕?,\"url\":\"#\",\"description\":\"閺嗗倹妫ゆ径鏍劥鐠у嫭绨柧鐐复閿涘苯绶熺粻锛勬倞閸涙ɑ鍧婇崝鐕?,\"icon\":\"el-icon-warning\",\"rating\":0,\"tag\":\"瀵板懏鍧婇崝鐕?,\"featured\":false}]','## 娴兼ê瀵茬粻妤佺《\n\n### 濮婎垰瀹虫稉瀣閸欐ü缍媆n\n- **BGD**閿涙矮濞囬悽銊ュ弿闁劍鏆熼幑顕嗙礉閺€鑸垫殐缁嬪啿鐣炬担鍡樺弮\n- **SGD**閿涙矮濞囬悽銊ュ礋娑擃亝鐗遍張顒婄礉閺€鑸垫殐韫囶偂绲鹃棁鍥幢\n- **Mini-Batch GD**閿涙矮濞囬悽銊ょ閹佃鏆熼幑顕嗙礉楠炲疇銆€閺佸牏宸奸崪宀€菙鐎规碍鈧湤n\n### 妤傛楠囨导妯哄閸ｂ晿n\n| 缁犳纭?| 閻楀湱鍋?|\n|------|------|\n| SGD | 缁犫偓閸楁洘婀侀弫?|\n| Momentum | 閸旂娀鈧喐鏁归弫?|\n| AdaGrad | 閼奉亪鈧倸绨茬€涳缚绡勯悳?|\n| RMSProp | 婢跺嫮鎮婇棃鐐查挬缁嬫娊妫舵０?|\n| Adam | 姒涙顓婚張鈧导?|\n\n### 鐎涳缚绡勯悳鍥╃摜閻ｎ櫌n\n1. 閸ュ搫鐣剧€涳缚绡勯悳鍢皀2. 鐎涳缚绡勯悳鍥€滈崙寤玭3. Warmup\n4. 娴ｆ瑥楦￠柅鈧悘?,'### 鐎涳缚绡勯梾鎯у\n\n**闂呮儳瀹?*閿涙艾鐔€绾偓閸掓媽绻橀梼绂眓\n### 鐎涳缚绡勫楦款唴\n\n1. **閸忋儵妫?*閿涙矮绮燬GD瀵偓婵獑n2. **瀹搞儳鈻肩€圭偠杩?*閿涙艾銇囨径姘殶閹懎鍠屾稉濠am閺佸牊鐏夊鍫濄偨\n\n### 閹恒劏宕樼挧鍕爱\n\n瀵板懏鍧婇崝?,NULL,2,5,1,'2026-04-22 19:30:21','2026-04-22 20:55:35'),(19,8,'閻㈢喐鍨氱€佃濮夌純鎴犵捕GAN','閻㈢喐鍨氬Ο鈥崇€烽惃鍕壋韫囧啯鏌熷▔?,'## 閻㈢喐鍨氱€佃濮夌純鎴犵捕(GAN)\n\n### 閸╃儤婀伴崢鐔烘倞\nGAN閻㈠彉琚辨稉顏嗙秹缂佹粎绮嶉幋鎰剁窗\n- **閻㈢喐鍨氶崳?Generator)**閿涙氨鏁撻幋鎰海閺嶉攱婀癨n- **閸掋倕鍩嗛崳?Discriminator)**閿涙艾灏崚鍡欐埂閸嬪洦鐗遍張鐞漬\n### 鐎佃濮夌拋顓犵矊\n```\nmin_G max_D E[log D(x)] + E[log(1-D(G(z)))]\n```\n\n### 鐠侇厾绮屾潻鍥┾柤\n1. 閸ュ搫鐣鹃悽鐔稿灇閸ｎ煉绱濈拋顓犵矊閸掋倕鍩嗛崳鈺榥2. 閸ュ搫鐣鹃崚銈呭焼閸ｎ煉绱濈拋顓犵矊閻㈢喐鍨氶崳鈺榥3. 娴溿倖娴涙潻顓濆敩\n\n### 缂佸繐鍚€GAN閸欐ü缍媆n\n| 濡€崇€?| 閸掓稒鏌?|\n|------|------|\n| DCGAN | 濞ｅ崬瀹抽崡椋幮滸AN |\n| WGAN | Wasserstein鐠烘繄顬?|\n| CGAN | 閺夆€叉閻㈢喐鍨?|\n| StyleGAN | 妞嬪孩鐗搁幒褍鍩?|\n| CycleGAN | 閸╃喕绺肩粔?|\n\n### 鎼存梻鏁n- 閸ユ儳鍎氶悽鐔稿灇\n- 閸ユ儳鍎氱紙鏄忕槯\n- 鐡掑懎鍨庢潏銊у芳\n- 閸ユ儳鍎氱紓鏍帆\n- 閺佺増宓佹晶鐐插繁\n',NULL,NULL,NULL,NULL,'[{\"title\":\"瀵板懏鍧婇崝鐕?,\"url\":\"#\",\"description\":\"閺嗗倹妫ゆ径鏍劥鐠у嫭绨柧鐐复閿涘苯绶熺粻锛勬倞閸涙ɑ鍧婇崝鐕?,\"icon\":\"el-icon-warning\",\"rating\":0,\"tag\":\"瀵板懏鍧婇崝鐕?,\"featured\":false}]','## 閻㈢喐鍨氱€佃濮夌純鎴犵捕(GAN)\n\n### 閸╃儤婀伴崢鐔烘倞\n\nGAN閻㈠彉琚辨稉顏嗙秹缂佹粎绮嶉幋鎰剁窗\n- **閻㈢喐鍨氶崳?Generator)**閿涙氨鏁撻幋鎰海閺嶉攱婀癨n- **閸掋倕鍩嗛崳?Discriminator)**閿涙艾灏崚鍡欐埂閸嬪洦鐗遍張鐞漬\n### 鐎佃濮夌拋顓犵矊\n\n$$min_G max_D E[log D(x)] + E[log(1-D(G(z)))]$$\n\n### 缂佸繐鍚€GAN閸欐ü缍媆n\n| 濡€崇€?| 閸掓稒鏌?|\n|------|------|\n| DCGAN | 濞ｅ崬瀹抽崡椋幮滸AN |\n| WGAN | Wasserstein鐠烘繄顬?|\n| StyleGAN | 妞嬪孩鐗搁幒褍鍩?|\n| CycleGAN | 閸╃喕绺肩粔?|','### 鐎涳缚绡勯梾鎯у\n\n**闂呮儳瀹?*閿涙岸鐝痪顪\n### 鐎涳缚绡勫楦款唴\n\nGAN閺勵垳鏁撻幋鎰侀崹瀣畱閺嶇绺鹃敍宀€鎮婄憴锝呭従閸樼喓鎮婄€甸€涚艾閻㈢喐鍨氬寤嘔鐎涳缚绡勫鍫ュ櫢鐟曚降鈧繐n\n### 閹恒劏宕樼挧鍕爱\n\n瀵板懏鍧婇崝?,NULL,3,6,1,'2026-04-22 19:30:21','2026-04-22 20:55:35'),(20,9,'NLP濮掑倽鍫?,'娴滃棜袙NLP閻ㄥ嫬褰傜仦鏇炴嫲鎼存梻鏁?,'## 閼奉亞鍔х拠顓♀枅婢跺嫮鎮婂鍌濆牚\n\n### 娴犫偓娑斿牊妲窷LP\n閼奉亞鍔х拠顓♀枅婢跺嫮鎮婇弰顖濐吀缁犳婧€缁夋垵顒熼崪灞兼眽瀹搞儲娅ら懗鐣屾畱娴溿倕寮舵０鍡楃厵閿涘瞼鐖虹粚璺侯洤娴ｆ洖鐤勯悳棰佹眽閺堥缚鍤滈悞鎯邦嚔鐟封偓娴溿倓绨伴妴淇搉\n### NLP娴犺濮熼崚鍡欒\n\n#### 閸╄櫣顢呮禒璇插\n- 閸掑棜鐦?Word Segmentation)\n- 鐠囧秵鈧勭垼濞?POS Tagging)\n- 閸涜棄鎮曠€圭偘缍嬬拠鍡楀焼(NER)\n- 娓氭繂鐡ㄩ崣銉︾《閸掑棙鐎絓n\n#### 妤傛ê鐪版禒璇插\n- 閺傚洦婀伴崚鍡欒\n- 閹懏鍔呴崚鍡樼€絓n- 閺堝搫娅掔紙鏄忕槯\n- 闂傤喚鐡熺化鑽ょ埠\n- 閺傚洦婀伴幗妯款洣\n- 鐎电鐦界化鑽ょ埠\n\n### 閹垛偓閺堫垱顢嬮弸绂眓```\n閺傚洦婀?閳?閸掑棜鐦?閳?鐠囧秵鈧勭垼濞?閳?閸涜棄鎮曠€圭偘缍嬬拠鍡楀焼 閳?閸欍儲纭堕崚鍡樼€?閳?鐠囶厺绠熼崚鍡樼€?閳?娴犺濮熸潏鎾冲毉\n```\n','document',NULL,NULL,NULL,'[{\"title\":\"瀵板懏鍧婇崝鐕?,\"url\":\"#\",\"description\":\"閺嗗倹妫ゆ径鏍劥鐠у嫭绨柧鐐复閿涘苯绶熺粻锛勬倞閸涙ɑ鍧婇崝鐕?,\"icon\":\"el-icon-warning\",\"rating\":0,\"tag\":\"瀵板懏鍧婇崝鐕?,\"featured\":false}]','閼奉亞鍔х拠顓♀枅婢跺嫮鎮婇弰顖濐唨鐠侊紕鐣婚張铏规倞鐟欙絽鎷伴悽鐔稿灇娴滆櫣琚拠顓♀枅閻ㄥ嫭濡ч張?,NULL,NULL,1,1,1,'2026-04-22 19:30:21','2026-04-22 20:56:46'),(21,9,'鐠囧秴鎮滈柌蹇氥€冪粈?,'鐏忓棙鏋冮張顒冩祮閹诡澀璐熼弫鏉库偓鑹般€冪粈?,'## 鐠囧秴鎮滈柌蹇氥€冪粈绡璶\n### 娑撹桨绮堟稊鍫ユ付鐟曚浇鐦濋崥鎴﹀櫤\n鐠侊紕鐣婚張鐑樻￥濞夋洜娲块幒銉ヮ槱閻炲棙鏋冮張顒婄礉闂団偓鐟曚礁鐨㈤弬鍥ㄦ拱鏉烆剚宕叉稉鐑樻殶閸婄厧鎮滈柌蹇嬧偓淇搉\n### 閸欐垵鐫嶉崢鍡欌柤\n1. **缁傜粯鏆庣悰銊с仛**閿涙瓌ne-Hot缂傛牜鐖淺n2. **閸掑棗绔峰蹇氥€冪粈?*閿涙俺鐦濆畵灞藉弳(Word Embedding)\n3. **娑撳﹣绗呴弬鍥€冪粈?*閿涙岸顣╃拋顓犵矊濡€崇€穃n\n### One-Hot缂傛牜鐖淺n- 鐠囧秷銆冩径褍鐨稉绡n- 濮ｅ繋閲滅拠宥堛€冪粈杞拌礋V缂佹潙鎮滈柌寤玭- 閸欘亝婀佺€电懓绨叉担宥囩枂娑?閿涘苯鍙炬禒鏍﹁礋0\n\n**闂傤噣顣?*閿涙氨娣惔锔句绩闂呬勘鈧浇顕㈡稊澶愮細濞岀剠n\n### Word2Vec\nGoogle 2013楠炲瓨褰侀崙铏规畱鐠囧秴鎮滈柌蹇斈侀崹濯唍\n#### Skip-gram\n娴犲簼鑵戣箛鍐槤妫板嫭绁存稉濠佺瑓閺傚槹n\n#### CBOW\n娴犲簼绗傛稉瀣瀮妫板嫭绁存稉顓炵妇鐠囧硵n\n### 妫板嫯顔勭紒鍐嚔鐟封偓濡€崇€穃n\n| 濡€崇€?| 閻楀湱鍋?|\n|------|------|\n| ELMo | 閸欏苯鎮淟STM |\n| BERT | 閸欏苯鎮滄稉濠佺瑓閺傚洦甯洪惍?|\n| GPT | 閸楁洖鎮滈懛顏勬礀瑜?|\n| RoBERTa | 娴兼ê瀵睟ERT |\n','document',NULL,NULL,NULL,'[{\"title\":\"瀵板懏鍧婇崝鐕?,\"url\":\"#\",\"description\":\"閺嗗倹妫ゆ径鏍劥鐠у嫭绨柧鐐复閿涘苯绶熺粻锛勬倞閸涙ɑ鍧婇崝鐕?,\"icon\":\"el-icon-warning\",\"rating\":0,\"tag\":\"瀵板懏鍧婇崝鐕?,\"featured\":false}]','## 鐠囧秴鎮滈柌蹇氥€冪粈绡璶\n### 娑撹桨绮堟稊鍫ユ付鐟曚浇鐦濋崥鎴﹀櫤\n\n鐠侊紕鐣婚張鐑樻￥濞夋洜娲块幒銉ヮ槱閻炲棙鏋冮張顒婄礉闂団偓鐟曚礁鐨㈤弬鍥ㄦ拱鏉烆剚宕叉稉鐑樻殶閸婄厧鎮滈柌蹇嬧偓淇搉\n### 閸欐垵鐫嶉崢鍡欌柤\n\n1. **缁傜粯鏆庣悰銊с仛**閿涙瓌ne-Hot缂傛牜鐖淺n2. **閸掑棗绔峰蹇氥€冪粈?*閿涙俺鐦濆畵灞藉弳(Word Embedding)\n3. **娑撳﹣绗呴弬鍥€冪粈?*閿涙岸顣╃拋顓犵矊濡€崇€穃n\n### Word2Vec\n\nGoogle 2013楠炲瓨褰侀崙铏规畱鐠囧秴鎮滈柌蹇斈侀崹濯唍- Skip-gram閿涙矮绮犳稉顓炵妇鐠囧秹顣╁ù瀣╃瑐娑撳鏋僜n- CBOW閿涙矮绮犳稉濠佺瑓閺傚洭顣╁ù瀣╄厬韫囧啳鐦漒n\n### 妫板嫯顔勭紒鍐嚔鐟封偓濡€崇€穃n\nBERT閵嗕笩PT缁?,'### 鐎涳缚绡勯梾鎯у\n\n**闂呮儳瀹?*閿涙俺绻橀梼绂眓\n### 鐎涳缚绡勫楦款唴\n\n1. **Word2Vec**閿涙氨鎮婄憴顤塀OW閸滃kip-gram娑撱倗顫掑Ο鈥崇€穃n2. **妫板嫯顔勭紒鍐┠侀崹?*閿涙ERT閺勵垰绻€妞ょ粯甯夐幓锛勬畱濮掑倸搴穃n\n### 閹恒劏宕樼挧鍕爱\n\n瀵板懏鍧婇崝?,NULL,2,2,1,'2026-04-22 19:30:21','2026-04-22 20:55:35'),(22,9,'閺傚洦婀伴崚鍡欒','鐏忓棙鏋冮張顒€鍨庨柊宥呭煂妫板嫬鐣炬稊澶岃閸?,'## 閺傚洦婀伴崚鍡欒\n\n### 娴犺濮熺€规矮绠焅n缂佹瑥鐣鹃弬鍥ㄦ拱閿涘矂顣╁ù瀣従閹碘偓鐏炵偟琚崚鐜昻\n### 鎼存梻鏁ら崷鐑樻珯\n- 閸ㄥ啫婧囬柇顔绘濡偓濞村獑n- 閹懏鍔呴崚鍡樼€絓n- 閺備即妞堥崚鍡欒\n- 閹板繐娴樼拠鍡楀焼\n\n### 娴肩姷绮洪弬瑙勭《\n1. **TF-IDF + 閸掑棛琚崳?*\n   - SVM\n   - 閺堝绀岀拹婵嗗骄閺傜棆n   - 闁槒绶崶鐐茬秺\n\n2. **閻楃懓绶涘銉р柤**\n   - 鐠囧秷顣板Ο鈥崇€?BOW)\n   - N-gram閻楃懓绶沑n   - 鐠囧秵鈧呭瀵颁箺n\n### 濞ｅ崬瀹崇€涳缚绡勯弬瑙勭《\n\n#### CNN for Text\n```\nEmbedding 閳?Conv 閳?Pooling 閳?FC 閳?Output\n```\n\n#### RNN for Text\n```\nEmbedding 閳?LSTM/GRU 閳?FC 閳?Output\n```\n\n#### Attention\n```\nEmbedding 閳?Self-Attention 閳?FC 閳?Output\n```\n','document',NULL,NULL,NULL,'[{\"title\":\"瀵板懏鍧婇崝鐕?,\"url\":\"#\",\"description\":\"閺嗗倹妫ゆ径鏍劥鐠у嫭绨柧鐐复閿涘苯绶熺粻锛勬倞閸涙ɑ鍧婇崝鐕?,\"icon\":\"el-icon-warning\",\"rating\":0,\"tag\":\"瀵板懏鍧婇崝鐕?,\"featured\":false}]','閹跺﹥鏋冮張顒€鍨庨柊宥呭煂妫板嫬鐣炬稊澶岃閸掝偆娈戞禒璇插閿涘苯绨查悽銊ュ瘶閹奉剙鐎崷楣冨仏娴犺埖顥呭ù瀣ㄢ偓浣瑰剰閹扮喎鍨庨弸?,NULL,NULL,1,3,1,'2026-04-22 19:30:21','2026-04-22 20:56:46'),(23,9,'鎼村繐鍨崚鏉跨碍閸掓膩閸?,'婢跺嫮鎮婃惔蹇撳灙閻㈢喐鍨氭禒璇插','## 鎼村繐鍨崚鏉跨碍閸?Seq2Seq)濡€崇€穃n\n### 娴犺濮熺€规矮绠焅n鏉堟挸鍙嗘稉鈧稉顏勭碍閸掓绱濇潏鎾冲毉閸欙缚绔存稉顏勭碍閸掓n\n### 鎼存梻鏁ら崷鐑樻珯\n- 閺堝搫娅掔紙鏄忕槯閿涙矮缍樻總?閳?Hello\n- 閺傚洦婀伴幗妯款洣閿涙岸鏆遍弬?閳?閻厽鏋僜n- 鐎电鐦界化鑽ょ埠閿涙岸妫?閳?缁涙摶n- 鐠囶參鐓剁拠鍡楀焼閿涙俺顕㈤棅?閳?閺傚洦婀癨n\n### 閸╃儤婀伴弸鑸电€痋n```\nEncoder 閳?Context 閳?Decoder\n```\n\n### Encoder\n婢跺嫮鎮婃潏鎾冲弳鎼村繐鍨敍宀€鏁撻幋鎰瑐娑撳鏋冮崥鎴﹀櫤\n- RNN/LSTM/GRU\n- Transformer Encoder\n\n### Decoder\n閸╄桨绨稉濠佺瑓閺傚洤鎮滈柌蹇曟晸閹存劘绶崙鍝勭碍閸掓n- RNN/LSTM/GRU\n- Transformer Decoder\n\n### 濞夈劍鍓伴崝娑欐簚閸掔Ρn- 鐠併€coder閸忚櫕鏁炴潏鎾冲弳閻ㄥ嫮娴夐崗鎶藉劥閸掑摫n- 鐟欙絽鍠呴梹鍨碍閸掓ぞ淇婇幁顖欐丢婢堕亶妫舵０姒巒',NULL,NULL,NULL,NULL,'[{\"title\":\"瀵板懏鍧婇崝鐕?,\"url\":\"#\",\"description\":\"閺嗗倹妫ゆ径鏍劥鐠у嫭绨柧鐐复閿涘苯绶熺粻锛勬倞閸涙ɑ鍧婇崝鐕?,\"icon\":\"el-icon-warning\",\"rating\":0,\"tag\":\"瀵板懏鍧婇崝鐕?,\"featured\":false}]','## 鎼村繐鍨崚鏉跨碍閸?Seq2Seq)濡€崇€穃n\n### 娴犺濮熺€规矮绠焅n\n鏉堟挸鍙嗘稉鈧稉顏勭碍閸掓绱濇潏鎾冲毉閸欙缚绔存稉顏勭碍閸掓n\n### 鎼存梻鏁ら崷鐑樻珯\n\n- 閺堝搫娅掔紙鏄忕槯閿涙矮缍樻總?閳?Hello\n- 閺傚洦婀伴幗妯款洣閿涙岸鏆遍弬?閳?閻厽鏋僜n- 鐎电鐦界化鑽ょ埠閿涙岸妫?閳?缁涙摶n\n### 閸╃儤婀伴弸鑸电€痋n\n```\nEncoder 閳?Context 閳?Decoder\n```\n\n### 濞夈劍鍓伴崝娑欐簚閸掔Ρn\n- 鐠併€coder閸忚櫕鏁炴潏鎾冲弳閻ㄥ嫮娴夐崗鎶藉劥閸掑摫n- 鐟欙絽鍠呴梹鍨碍閸掓ぞ淇婇幁顖欐丢婢堕亶妫舵０?,'### 鐎涳缚绡勯梾鎯у\n\n**闂呮儳瀹?*閿涙俺绻橀梼绂眓\n### 鐎涳缚绡勫楦款唴\n\nSeq2Seq閺勭枽LP娑擃參娼敮鎼佸櫢鐟曚胶娈戝Ο鈥崇€烽弸鑸电€敍灞炬ЦTransformer閻ㄥ嫬鐔€绾偓閵嗕繐n\n### 閹恒劏宕樼挧鍕爱\n\n瀵板懏鍧婇崝?,NULL,2,4,1,'2026-04-22 19:30:21','2026-04-22 20:55:35'),(24,10,'閻儴鐦戦崶鎹愭皑濮掑倽鍫?,'閻炲棜袙閻儴鐦戦崶鎹愭皑閻ㄥ嫬鐔€閺堫剚顩ц箛?,'## 閻儴鐦戦崶鎹愭皑濮掑倽鍫猏n\n### 娴犫偓娑斿牊妲搁惌銉ㄧ槕閸ユ崘姘╘n閻儴鐦戦崶鎹愭皑閺勵垳鏁ら崶鍓х波閺嬪嫯銆冪粈铏圭叀鐠囧棛娈戠拠顓濈疅缂冩垹绮堕敍宀€鏁遍懞鍌滃仯閿涘牆鐤勬担鎿勭礆閸滃矁绔熼敍鍫濆彠缁紮绱氱紒鍕灇閵嗕繐n\n### 閺嶇绺鹃崗鍐\n1. **鐎圭偘缍?Entity)**\n   - 閻滄澘鐤勬稉鏍櫕閻ㄥ嫪绨ㄩ悧鈥恘   - 婵″偊绱版禍鎭掆偓浣告勾閻愬箍鈧胶绮嶇紒鍥モ偓浣诡洤韫囩がn\n2. **閸忓磭閮?Relation)**\n   - 鐎圭偘缍嬫稊瀣？閻ㄥ嫯浠堢化绫爊   - 婵″偊绱版担宥勭艾閵嗕礁鐫樻禍搴涒偓渚€鍘ら崑绂眓\n3. **鐏炵偞鈧?Attribute)**\n   - 鐎圭偘缍嬮惃鍕瀵颁箺n   - 婵″偊绱版慨鎾虫倳閵嗕礁鍕炬Λ鍕┾偓渚€顤侀懝鐬坣\n4. **娑撳鍘撶紒?Triple)**\n   - 閻儴鐦戦惃鍕唨閺堫剙宕熼崗鍍渘   - (婢舵潙鐤勬担? 閸忓磭閮? 鐏忔儳鐤勬担?\n\n### 鐞涖劎銇氱粈杞扮伐\n```\n(瀵姳绗? 鐏炲懍缍囨禍? 閸栨ぞ鍚?\n(閸栨ぞ鍚? 娴ｅ秳绨? 娑擃厼娴?\n(瀵姳绗? 闁板秴浼? 閺夊骸娲?\n```\n','document',NULL,NULL,NULL,'[{\"title\":\"瀵板懏鍧婇崝鐕?,\"url\":\"#\",\"description\":\"閺嗗倹妫ゆ径鏍劥鐠у嫭绨柧鐐复閿涘苯绶熺粻锛勬倞閸涙ɑ鍧婇崝鐕?,\"icon\":\"el-icon-warning\",\"rating\":0,\"tag\":\"瀵板懏鍧婇崝鐕?,\"featured\":false}]','閻劌娴樼紒鎾寸€悰銊с仛閻儴鐦戦惃鍕嚔娑斿缍夌紒婊愮礉閻㈠崬鐤勬担鎾扁偓浣稿彠缁眹鈧椒绗侀崗鍐矋缂佸嫭鍨?,NULL,NULL,1,1,1,'2026-04-22 19:30:21','2026-04-22 20:56:46'),(25,10,'閻儴鐦戦崶鎹愭皑閺嬪嫬缂?,'娴犲孩鏆熼幑顔昏厬閺嬪嫬缂撻惌銉ㄧ槕閸ユ崘姘?,'## 閻儴鐦戦崶鎹愭皑閺嬪嫬缂揬n\n### 閺嬪嫬缂撳ù浣衡柤\n```\n閺佺増宓侀弨鍫曟肠 閳?閻儴鐦戦幎钘夊絿 閳?閻儴鐦戦摶宥呮値 閳?閻儴鐦戠€涙ê鍋?閳?鎼存梻鏁ら張宥呭\n```\n\n### 1. 閻儴鐦戦幎钘夊絿\n娴犲簼绗夐崥灞炬降濠ф劖濞婇崣鏍叀鐠囧摫n\n#### 鐎圭偘缍嬮幎钘夊絿(NER)\n- 鎼村繐鍨弽鍥ㄦ暈閺傝纭禱n- BERT-CRF\n\n#### 閸忓磭閮撮幎钘夊絿\n- 閻╂垹娼辩€涳缚绡勯弬瑙勭《\n- 鏉╂粎鈻奸惄鎴犳奖閺傝纭禱n- 閼辨柨鎮庨幎钘夊絿\n\n### 2. 閻儴鐦戦摶宥呮値\n閺佹潙鎮庨弶銉ㄥ殰娑撳秴鎮撻弶銉︾爱閻ㄥ嫮鐓＄拠鍝眓\n#### 鐎圭偘缍嬬€靛綊缍圽n- 閻╅晲鎶€鎼达箒顓哥粻姊妌- 鐞涖劎銇氱€涳缚绡刓n\n#### 閸愯尙鐛婂Λ鈧ù濯唍- 閹舵洜銈ㄧ粵鏍殣\n- 缂冾喕淇婃惔锕€濮為弶鍍渘\n### 3. 閻儴鐦戠€涙ê鍋峔n\n#### RDF閸ョ偓鏆熼幑顔肩氨\n- Apache Jena\n- Virtuoso\n\n#### 鐏炵偞鈧冩禈閺佺増宓佹惔鎻琻- Neo4j\n- Neptune\n',NULL,NULL,NULL,NULL,'[{\"title\":\"瀵板懏鍧婇崝鐕?,\"url\":\"#\",\"description\":\"閺嗗倹妫ゆ径鏍劥鐠у嫭绨柧鐐复閿涘苯绶熺粻锛勬倞閸涙ɑ鍧婇崝鐕?,\"icon\":\"el-icon-warning\",\"rating\":0,\"tag\":\"瀵板懏鍧婇崝鐕?,\"featured\":false}]','## 閻儴鐦戦崶鎹愭皑閺嬪嫬缂揬n\n### 閺嬪嫬缂撳ù浣衡柤\n\n閺佺増宓侀弨鍫曟肠 閳?閻儴鐦戦幎钘夊絿 閳?閻儴鐦戦摶宥呮値 閳?閻儴鐦戠€涙ê鍋?閳?鎼存梻鏁ら張宥呭\n\n### 1. 閻儴鐦戦幎钘夊絿\n\n- **鐎圭偘缍嬮幎钘夊絿(NER)**閿涙艾绨崚妤佺垼濞夈劍鏌熷▔鏇樷偓涓匛RT-CRF\n- **閸忓磭閮撮幎钘夊絿**閿涙氨娲冮惈锝咁劅娑旂姰鈧浇绻欑粙瀣磧閻絾鏌熷▔鏄瀗\n### 2. 閻儴鐦戦摶宥呮値\n\n- **鐎圭偘缍嬬€靛綊缍?*閿涙氨娴夋导鐓庡鐠侊紕鐣籠n- **閸愯尙鐛婂Λ鈧ù?*閿涙碍濮囩粊銊х摜閻ｎ櫌n\n### 3. 閻儴鐦戠€涙ê鍋峔n\n- RDF閸ョ偓鏆熼幑顔肩氨閿涙pache Jena\n- 鐏炵偞鈧冩禈閺佺増宓佹惔鎿勭窗Neo4j','### 鐎涳缚绡勯梾鎯у\n\n**闂呮儳瀹?*閿涙岸鐝痪顪\n### 鐎涳缚绡勫楦款唴\n\n閻儴鐦戦崶鎹愭皑閺嬪嫬缂撳☉澶婂挤婢舵矮閲滈幎鈧張顖滃箚閼哄偊绱濋棁鈧憰浣规箒娑撯偓鐎规氨娈慛LP閸╄櫣顢呴妴淇搉\n### 閹恒劏宕樼挧鍕爱\n\n瀵板懏鍧婇崝?,NULL,3,2,1,'2026-04-22 19:30:21','2026-04-22 20:55:35'),(26,10,'閻儴鐦戠悰銊с仛鐎涳缚绡?,'鐏忓棛鐓＄拠鍡楃サ閸忋儱鍩岄崥鎴﹀櫤缁屾椽妫?,'## 閻儴鐦戠悰銊с仛鐎涳缚绡刓n\n### 娴犫偓娑斿牊妲搁惌銉ㄧ槕鐞涖劎銇氱€涳缚绡刓n鐏忓棛鐓＄拠鍡楁禈鐠嬪彉鑵戦惃鍕杽娴ｆ挸鎷伴崗宕囬兇閺勭姴鐨犻崚棰佺秵缂佸顭嗙€靛棗鎮滈柌蹇曗敄闂傛番鈧繐n\n### 缂佸繐鍚€濡€崇€穃n\n#### TransE\n閺嶇绺鹃幀婵囧厒閿涙 + r 閳?t\n```\n鐠烘繄顬?= ||h + r - t||\n```\n\n闁倻鏁ゆ稉鈧€甸€涚閸忓磭閮碶n\n#### TransH\n鐠佲晛鐤勬担鎾虫躬娑撳秴鎮撻崗宕囬兇娑撳婀佹稉宥呮倱鐞涖劎銇歕n\n#### TransR\n鐎圭偘缍嬮崪灞藉彠缁婀稉宥呮倱缁屾椽妫縗n\n#### TransD\n閸斻劍鈧焦妲х亸鍕叐闂冪がn\n### 鐠囧嫪鍙婃禒璇插\n\n#### 闁剧偓甯存０鍕ゴ\n妫板嫭绁寸紓鍝勩亼閻ㄥ嫪绗侀崗鍐矋\n- 妫板嫭绁存径鏉戠杽娴ｆ搫绱?? , r , t)\n- 妫板嫭绁寸亸鎯х杽娴ｆ搫绱?h , r , ?)\n\n#### 娑撳鍘撶紒鍕瀻缁睜n閸掋倖鏌囨稉澶婂帗缂佸嫭妲搁崥锔筋劀绾敍n',NULL,NULL,NULL,NULL,'[{\"title\":\"瀵板懏鍧婇崝鐕?,\"url\":\"#\",\"description\":\"閺嗗倹妫ゆ径鏍劥鐠у嫭绨柧鐐复閿涘苯绶熺粻锛勬倞閸涙ɑ鍧婇崝鐕?,\"icon\":\"el-icon-warning\",\"rating\":0,\"tag\":\"瀵板懏鍧婇崝鐕?,\"featured\":false}]','## 閻儴鐦戠悰銊с仛鐎涳缚绡刓n\n### 娴犫偓娑斿牊妲搁惌銉ㄧ槕鐞涖劎銇氱€涳缚绡刓n\n鐏忓棛鐓＄拠鍡楁禈鐠嬪彉鑵戦惃鍕杽娴ｆ挸鎷伴崗宕囬兇閺勭姴鐨犻崚棰佺秵缂佸顭嗙€靛棗鎮滈柌蹇曗敄闂傛番鈧繐n\n### 缂佸繐鍚€濡€崇€穃n\n#### TransE\n\n閺嶇绺鹃幀婵囧厒閿涙 + r 閳?t\n\n闁倻鏁ゆ稉鈧€甸€涚閸忓磭閮碶n\n#### TransH\n\n鐠佲晛鐤勬担鎾虫躬娑撳秴鎮撻崗宕囬兇娑撳婀佹稉宥呮倱鐞涖劎銇歕n\n#### TransR\n\n鐎圭偘缍嬮崪灞藉彠缁婀稉宥呮倱缁屾椽妫縗n\n### 鐠囧嫪鍙婃禒璇插\n\n- 闁剧偓甯存０鍕ゴ\n- 娑撳鍘撶紒鍕瀻缁?,'### 鐎涳缚绡勯梾鎯у\n\n**闂呮儳瀹?*閿涙岸鐝痪顪\n### 鐎涳缚绡勫楦款唴\n\n閻儴鐦戠悰銊с仛鐎涳缚绡勯弰顖滅叀鐠囧棗娴樼拫閬嶎暙閸╃喓娈戦弽绋跨妇閻梻鈹掗弬鐟版倻閵嗕繐n\n### 閹恒劏宕樼挧鍕爱\n\n瀵板懏鍧婇崝?,NULL,3,3,1,'2026-04-22 19:30:21','2026-04-22 20:55:35'),(27,11,'AI娴硷妇鎮婂鍌濆牚','娴滃棜袙AI娴硷妇鎮婇惃鍕唨閺堫剚顩ц箛?,'## AI娴硷妇鎮婂鍌濆牚\n\n### 娴犫偓娑斿牊妲窤I娴硷妇鎮奬nAI娴硷妇鎮婇弰顖滅埡缁岀I瀵偓閸欐垵鎷版担璺ㄦ暏鏉╁洨鈻兼稉顓壕瀵扮兘妫舵０妯兼畱鐎涳妇顫栭妴淇搉\n### 閺嶇绺鹃崢鐔峰灟\n\n#### 1. 閺堝娉幀?Beneficence)\n- AI鎼存棁顕氶柅鐘殿洿娴滆櫣琚玕n- 娣囧啳绻樻禍铏硅缁傚繒顨嶾n\n#### 2. 闂堢偘婵€鐎硅櫕鈧?Non-maleficence)\n- 娑撳秳婵€鐎瑰厖姹夌猾绫爊- 鐏忓﹪鍣告禍铏硅閺夊啫鍩刓n\n#### 3. 閼奉亙瀵岄幀?Autonomy)\n- 鐏忓﹪鍣告禍铏硅閸愬磭鐡ラ弶鍍渘- 娴滆櫣琚穱婵囧瘮閹貉冨煑\n\n#### 4. 閸忣剚顒滈幀?Justice)\n- 閸忣剙閽╅崚鍡涘帳閸掆晝娉璡n- 闁灝鍘ゅ褑顫嬮崪灞戒焊鐟欎箺n\n#### 5. 閸欘垵袙闁插﹥鈧?Explainability)\n- AI閸愬磭鐡ラ崣顖滄倞鐟欘枹n- 鏉╁洨鈻奸柅蹇旀\n\n### 娴硷妇鎮婇崶鏉款暔\n1. **閻絻婧呴梾楣冾暯**閿涙俺鍤滈崝銊┾敋妞硅泛鍠呯粵鏈秐2. **闂呮劗顫唙s娓氬灝鍩?*閿涙碍鏆熼幑顔诲▏閻劏绔熼悾瀛縩3. **鐏忓彉绗焩s閺佸牏宸?*閿涙俺鍤滈崝銊ュ瑜板崬鎼穃n','document',NULL,NULL,NULL,'[{\"title\":\"瀵板懏鍧婇崝鐕?,\"url\":\"#\",\"description\":\"閺嗗倹妫ゆ径鏍劥鐠у嫭绨柧鐐复閿涘苯绶熺粻锛勬倞閸涙ɑ鍧婇崝鐕?,\"icon\":\"el-icon-warning\",\"rating\":0,\"tag\":\"瀵板懏鍧婇崝鐕?,\"featured\":false}]','閻梻鈹扐I瀵偓閸欐垵鎷版担璺ㄦ暏鏉╁洨鈻兼稉顓犳畱闁挸鐥夐梻顕€顣介敍灞藉瘶閹奉剟娈ｇ粔浣碘偓浣镐焊鐟欎降鈧浇鐭楁禒?,NULL,NULL,1,1,1,'2026-04-22 19:30:21','2026-04-22 20:56:46'),(28,11,'缁犳纭堕崑蹇氼潌娑撳骸鍙曢獮?,'閻炲棜袙閸滃矁袙閸愮煥I閸忣剙閽╅幀褔妫舵０?,'## 缁犳纭堕崑蹇氼潌娑撳骸鍙曢獮鐮沶\n### 娴犫偓娑斿牊妲哥粻妤佺《閸嬪繗顫哱nAI缁崵绮洪崷銊ュ枀缁涙牔鑵戠€佃鐓囨禍娑氬參娴ｆ挷楠囬悽鐔洪兇缂佺喐鈧傜瑝閸忣剙閽╅妴淇搉\n### 閸嬪繗顫嗛弶銉︾爱\n\n#### 1. 閺佺増宓侀崑蹇氼潌\n- 鐠侇厾绮岄弫鐗堝祦娑撳秴閽╃悰顡- 閸樺棗褰堕崑蹇氼潌瀵ゅ墎鐢籠n- 閺嶅洦鏁炵拹銊╁櫤瀹割喖绱揬n\n#### 2. 缁犳纭堕崑蹇氼潌\n- 閻楃懓绶涢柅澶嬪閸嬪繐妯奬n- 濡€崇€烽崑鍥啎閸嬪繐妯奬n- 娴兼ê瀵查惄顔界垼閸嬪繐妯奬n\n### 閸忣剙閽╅幀褍鐣炬稊濉\n#### 娴滃搫褰涚紒鐔活吀鐎涳箑鍙曢獮鐮沶鐎甸€涚瑝閸氬瞼鍏㈡担鎾崇安閺堝娴夐崥宀勵暕濞村宸糪n\n#### 閸у洨鐡戦張杞扮窗\n鐎靛湱娴夐崥灞炬蒋娴犲墎娈戞稉顏冪秼鎼存梹婀侀惄绋挎倱妫板嫭绁碶n\n#### 閺嶁€冲櫙閸忣剙閽‐n妫板嫭绁村鍌滃芳鎼存柧绗岀€圭偤妾鍌滃芳娑撯偓閼风⒍n\n### 鐟欙絽鍠呴弬瑙勵攳\n\n#### 閺佺増宓佺仦鍌炴桨\n1. 閺佺増宓侀獮瀹犮€€閸滃苯顤冨绡璶2. 閸嬪繗顫嗗Λ鈧ù瀣嫲娣囶喗顒淺n3. 閸忣剙閽╅幀褎鏆熼幑顔芥暪闂嗗摫n\n#### 缁犳纭剁仦鍌炴桨\n1. 閸忣剙閽╅幀褏瀹抽弶鐔剁喘閸栨湺n2. 鐎佃濮夐崢璇蹭焊鐟欎箺n3. 婢舵矮鎹㈤崝鈥愁劅娑旂嚩n',NULL,NULL,NULL,NULL,'[{\"title\":\"瀵板懏鍧婇崝鐕?,\"url\":\"#\",\"description\":\"閺嗗倹妫ゆ径鏍劥鐠у嫭绨柧鐐复閿涘苯绶熺粻锛勬倞閸涙ɑ鍧婇崝鐕?,\"icon\":\"el-icon-warning\",\"rating\":0,\"tag\":\"瀵板懏鍧婇崝鐕?,\"featured\":false}]','## 缁犳纭堕崑蹇氼潌娑撳骸鍙曢獮鐮沶\n### 娴犫偓娑斿牊妲哥粻妤佺《閸嬪繗顫哱n\nAI缁崵绮洪崷銊ュ枀缁涙牔鑵戠€佃鐓囨禍娑氬參娴ｆ挷楠囬悽鐔洪兇缂佺喐鈧傜瑝閸忣剙閽╅妴淇搉\n### 閸嬪繗顫嗛弶銉︾爱\n\n1. **閺佺増宓侀崑蹇氼潌**閿涙俺顔勭紒鍐╂殶閹诡喕绗夐獮瀹犮€€閵嗕礁宸婚崣鎻掍焊鐟欎礁娆㈢紒鐠2. **缁犳纭堕崑蹇氼潌**閿涙氨澹掑渚€鈧瀚ㄩ崑蹇撴▕閵嗕椒绱崠鏍窗閺嶅洤浜稿鐢沶\n### 閸忣剙閽╅幀褍鐣炬稊濉\n- **娴滃搫褰涚紒鐔活吀鐎涳箑鍙曢獮?*閿涙艾顕稉宥呮倱缂囥倓缍嬫惔鏃€婀侀惄绋挎倱妫板嫭绁撮悳鍢皀- **閸у洨鐡戦張杞扮窗**閿涙艾顕惄绋挎倱閺夆€叉閻ㄥ嫪閲滄担鎾崇安閺堝娴夐崥宀勵暕濞村獑n\n### 鐟欙絽鍠呴弬瑙勵攳\n\n- 閺佺増宓佺仦鍌炴桨閿涙碍鏆熼幑顔奸挬鐞涒€虫嫲婢х偛宸盶n- 缁犳纭剁仦鍌炴桨閿涙艾鍙曢獮铏偓褏瀹抽弶鐔剁喘閸?,'### 鐎涳缚绡勯梾鎯у\n\n**闂呮儳瀹?*閿涙俺绻橀梼绂眓\n### 鐎涳缚绡勫楦款唴\n\nAI閸忣剙閽╅幀褎妫╅惄濠囧櫢鐟曚緤绱濆楦款唴娴滃棜袙閻╃鍙у鍌氬悍閸滃本鏌熷▔鏇樷偓淇搉\n### 閹恒劏宕樼挧鍕爱\n\n瀵板懏鍧婇崝?,NULL,2,2,1,'2026-04-22 19:30:21','2026-04-22 20:55:35'),(29,11,'AI鐎瑰鍙忔稉搴☆嚠閹舵鏁鹃崙?,'娴滃棜袙AI鐎瑰鍙忔繛浣藉剨閸滃矂妲婚幎?,'## AI鐎瑰鍙忔稉搴☆嚠閹舵鏁鹃崙绫爊\n### 鐎佃濮夐弨璇插毊缁鐎穃n\n#### 1. 鐎佃濮夐弽閿嬫拱(Adversarial Examples)\n閸︺劏绶崗銉よ厬濞ｈ濮炴禍铏硅闂呭彞浜掔€电喕顫庨惃鍕閸旑煉绱濈€佃壈鍤уΟ鈥崇€烽柨娆掝嚖\n\n```\nx_adv = x + 钄氳矾sign(閳樂x J(鑳? x, y))\n```\n\n#### 2. 閺佺増宓侀幎鏇熺槰(Data Poisoning)\n閸︺劏顔勭紒鍐╂殶閹诡喕鑵戝宥呭弳閹埖鍓伴弽閿嬫拱\n\n#### 3. 濡€崇€烽崐鎺戠氨(Model Inversion)\n娴犲孩膩閸ㄥ绶崙鐑樹划婢跺秷顔勭紒鍐╂殶閹圭敍n\n#### 4. 濡€崇€烽崝顐ｅ瘮(Model Hijacking)\n鐏忓棙浼撻幇蹇涒偓鏄忕帆濞夈劌鍙嗗Ο鈥崇€穃n\n### 闂冩彃灏介弬瑙勭《\n\n#### 1. 鐎佃濮夌拋顓犵矊(Adversarial Training)\n閸︺劏顔勭紒鍐ц厬閸旂姴鍙嗙€佃濮夐弽閿嬫拱\n\n#### 2. 鏉堟挸鍙嗘０鍕槱閻炲摫n- 閻楃懓绶涢崢瀣級\n- 闂呭繑婧€閸栨湺n- 鏉堟挸鍙嗘宀冪槈\n\n#### 3. 濡€崇€烽崝鐘叉祼\n- 閽傛悂顩撮梼鎻掑敖\n- 濮濓絽鍨崠鏈秐- 闂嗗棙鍨氶弬瑙勭《\n',NULL,NULL,NULL,NULL,'[{\"title\":\"瀵板懏鍧婇崝鐕?,\"url\":\"#\",\"description\":\"閺嗗倹妫ゆ径鏍劥鐠у嫭绨柧鐐复閿涘苯绶熺粻锛勬倞閸涙ɑ鍧婇崝鐕?,\"icon\":\"el-icon-warning\",\"rating\":0,\"tag\":\"瀵板懏鍧婇崝鐕?,\"featured\":false}]','## AI鐎瑰鍙忔稉搴☆嚠閹舵鏁鹃崙绫爊\n### 鐎佃濮夐弨璇插毊缁鐎穃n\n1. **鐎佃濮夐弽閿嬫拱**閿涙艾婀潏鎾冲弳娑擃厽鍧婇崝鐘绘娴犮儱鐧傜憴澶屾畱閹垫澘濮╅敍灞筋嚤閼峰瓨膩閸ㄥ鏁婄拠鐥媙2. **閺佺増宓侀幎鏇熺槰**閿涙艾婀拋顓犵矊閺佺増宓佹稉顓燁槻閸忋儲浼撻幇蹇旂壉閺堢悵n3. **濡€崇€烽崐鎺戠氨**閿涙矮绮犲Ο鈥崇€锋潏鎾冲毉閹垹顦茬拋顓犵矊閺佺増宓乗n\n### 闂冩彃灏介弬瑙勭《\n\n1. **鐎佃濮夌拋顓犵矊**閿涙艾婀拋顓犵矊娑擃厼濮為崗銉ヮ嚠閹舵鐗遍張鐞漬2. **鏉堟挸鍙嗘０鍕槱閻?*閿涙氨澹掑浣稿竾缂傗斂鈧線娈㈤張鍝勫\n3. **濡€崇€烽崝鐘叉祼**閿涙俺鎹€妫ｅ繘妲诲掳鈧焦顒滈崚娆忓','### 鐎涳缚绡勯梾鎯у\n\n**闂呮儳瀹?*閿涙岸鐝痪顪\n### 鐎涳缚绡勫楦款唴\n\nAI鐎瑰鍙忛弰顖氱秼閸撳秶鐖虹粚鍓佸劰閻愮櫢绱濈€甸€涚艾鐎圭偤妾惔鏃傛暏闂堢偛鐖堕柌宥堫洣閵嗕繐n\n### 閹恒劏宕樼挧鍕爱\n\n瀵板懏鍧婇崝?,NULL,3,3,1,'2026-04-22 19:30:21','2026-04-22 20:55:35'),(30,11,'AI閸欘垵袙闁插﹥鈧?,'閻炲棜袙閸滃奔濞囬悽藡I閸欘垵袙闁插﹥鈧勫Η閺?,'## AI閸欘垵袙闁插﹥鈧湤n\n### 娑撹桨绮堟稊鍫ユ付鐟曚礁褰茬憴锝夊櫞閹湤n\n1. **鐠嬪啳鐦崪灞炬暭鏉?*閿涙氨鎮婄憴锝喣侀崹瀣晩鐠囶垰甯崶鐕秐2. **娣団€叉崲瀵よ櫣鐝?*閿涙氨鏁ら幋铚備繆娴犵眲I閸愬磭鐡n3. **閸氬牐顫夌憰浣圭湴**閿涙碍纭剁憴鍕洣濮瑰倽袙闁插ガn4. **閸忣剙閽╅幀?*閿涙碍顥呭ù瀣焊鐟欎箺n5. **閻儴鐦戦崣鎴犲箛**閿涙矮绮犲Ο鈥崇€锋稉顓熷絹閸欐牜鐓＄拠鍝眓\n### 閸欘垵袙闁插﹥鈧冨瀻缁睜n\n#### 娴滃澧犵憴锝夊櫞(Intrinsic)\n濡€崇€烽張顒冮煩閸欘垵袙闁插ガn- 閸愬磭鐡ラ弽鎱璶- 缁炬寧鈧冩礀瑜版妰n- 鐟欏嫬鍨€涳缚绡刓n\n#### 娴滃鎮楃憴锝夊櫞(Post-hoc)\n鐠侇厾绮岄崥搴㈠潑閸旂姾袙闁插ガn- 閻楃懓绶涢柌宥堫洣閹湤n- 濞夈劍鍓伴崝娑樺讲鐟欏棗瀵瞈n- 娴狅絿鎮婂Ο鈥崇€穃n\n### 閹垛偓閺堫垱鏌熷▔鏄瀗\n#### 1. 閻楃懓绶涢柌宥堫洣閹湤n- SHAP閸婄唱n- LIME\n- Permutation Importance\n\n#### 2. 濞夈劍鍓伴崝娑樺讲鐟欏棗瀵瞈n- NLP娑擃厾娈戝▔銊﹀壈閸旀稒娼堥柌宄攏- 鐠侊紕鐣婚張楦款潒鐟欏鑵戦惃鍕劰閸旀稑娴榎n','document',NULL,NULL,NULL,'[{\"title\":\"瀵板懏鍧婇崝鐕?,\"url\":\"#\",\"description\":\"閺嗗倹妫ゆ径鏍劥鐠у嫭绨柧鐐复閿涘苯绶熺粻锛勬倞閸涙ɑ鍧婇崝鐕?,\"icon\":\"el-icon-warning\",\"rating\":0,\"tag\":\"瀵板懏鍧婇崝鐕?,\"featured\":false}]','鐠併€閸愬磭鐡ユ潻鍥┾柤閸欘垳鎮婄憴锝呮嫲閸欘垵鎷峰┃顖滄畱閺傝纭堕敍灞藉瘶閹风悞HAP閵嗕俯IME缁?,NULL,NULL,2,4,1,'2026-04-22 19:30:21','2026-04-22 20:56:46'),(31,11,'闂呮劗顫嗘穱婵囧Б娑撳氦浠堥柇锕€顒熸稊?,'AI闂呮劗顫嗘穱婵囧Б閹垛偓閺?,'## 闂呮劗顫嗘穱婵囧Б娑撳氦浠堥柇锕€顒熸稊鐕秐\n### 闂呮劗顫嗘繛浣藉剨\n\n#### 1. 閺佺増宓佸▔鍕苟\n- 鐠侇厾绮岄弫鐗堝祦閸栧懎鎯堥弫蹇斿妳娣団剝浼匼n- 濡€崇€风拋鏉跨箓鐠侇厾绮岄弫鐗堝祦\n\n#### 2. 閹存劕鎲抽幒銊︽焽閺€璇插毊\n閸掋倖鏌囬弽閿嬫拱閺勵垰鎯侀崷銊唲缂佸啴娉︽稉鐠\n#### 3. 濡€崇€烽崣宥嗙川\n娴犲孩膩閸ㄥ浠径宥堫唲缂佸啯鐗遍張鐞漬\n### 闂呮劗顫嗘穱婵囧Б閹垛偓閺堢棆n\n#### 1. 瀹割喖鍨庨梾鎰潌(Differential Privacy)\n閸︺劍鏆熼幑顔藉灗鐠侊紕鐣绘稉顓熷潑閸旂姴娅旀竟鐧╪\n#### 2. 閼辨棃鍋婄€涳缚绡?Federated Learning)\n閸掑棗绔峰蹇氼唲缂佸喛绱濇穱婵囧Б閺佺増宓侀張顒€婀撮崠鏈秐```\n鐎广垺鍩涚粩顖濐唲缂?閳?閺堫剙婀撮弴瀛樻煀 閳?閸欏倹鏆熼懕姘値 閳?閸忋劌鐪Ο鈥崇€穃n```\n\n#### 3. 鐎瑰鍙忔径姘煙鐠侊紕鐣?MPC)\n婢舵碍鏌熼崡蹇庣稊鐠侊紕鐣婚敍灞肩瑝閺嗘挳婀堕崢鐔奉潗閺佺増宓乗n\n#### 4. 閸氬本鈧礁濮炵€靛摫n鐎电懓濮炵€靛棙鏆熼幑顔炬纯閹恒儴顓哥粻姊妌\n### 閼辨棃鍋婄€涳缚绡勫鍡樼仸\n- TensorFlow Federated\n- PySyft\n- FATE\n',NULL,NULL,NULL,NULL,'[{\"title\":\"瀵板懏鍧婇崝鐕?,\"url\":\"#\",\"description\":\"閺嗗倹妫ゆ径鏍劥鐠у嫭绨柧鐐复閿涘苯绶熺粻锛勬倞閸涙ɑ鍧婇崝鐕?,\"icon\":\"el-icon-warning\",\"rating\":0,\"tag\":\"瀵板懏鍧婇崝鐕?,\"featured\":false}]','## 闂呮劗顫嗘穱婵囧Б娑撳氦浠堥柇锕€顒熸稊鐕秐\n### 闂呮劗顫嗘繛浣藉剨\n\n1. **閺佺増宓佸▔鍕苟**閿涙俺顔勭紒鍐╂殶閹诡喖瀵橀崥顐ｆ櫛閹扮喍淇婇幁鐥媙2. **閹存劕鎲抽幒銊︽焽閺€璇插毊**閿涙艾鍨介弬顓熺壉閺堫剚妲搁崥锕€婀拋顓犵矊闂嗗棔鑵慭n3. **濡€崇€烽崣宥嗙川**閿涙矮绮犲Ο鈥崇€烽幁銏狀槻鐠侇厾绮岄弽閿嬫拱\n\n### 闂呮劗顫嗘穱婵囧Б閹垛偓閺堢棆n\n1. **瀹割喖鍨庨梾鎰潌**閿涙艾婀弫鐗堝祦閹存牞顓哥粻妞捐厬濞ｈ濮為崳顏勶紣\n2. **閼辨棃鍋婄€涳缚绡?*閿涙艾鍨庣敮鍐ㄧ础鐠侇厾绮岄敍灞肩箽閹躲倖鏆熼幑顔芥拱閸︽澘瀵瞈n3. **鐎瑰鍙忔径姘煙鐠侊紕鐣?*閿涙艾顦块弬鐟板礂娴ｆ粏顓哥粻妤嬬礉娑撳秵姣氶棁鎻掑斧婵鏆熼幑鐢沶\n### 閼辨棃鍋婄€涳缚绡勫鍡樼仸\n\nTensorFlow Federated閵嗕赋ySyft閵嗕笚ATE','### 鐎涳缚绡勯梾鎯у\n\n**闂呮儳瀹?*閿涙岸鐝痪顪\n### 鐎涳缚绡勫楦款唴\n\n闂呮劗顫嗘穱婵囧Б閺勭枆I閸欐垵鐫嶉惃鍕櫢鐟曚焦鏌熼崥鎴礉閻楃懓鍩嗛弰顖氭躬閸栬崵鏋熼妴渚€鍣鹃摶宥囩搼妫板棗鐓欓妴淇搉\n### 閹恒劏宕樼挧鍕爱\n\n瀵板懏鍧婇崝?,NULL,3,5,1,'2026-04-22 19:30:21','2026-04-22 20:55:35'),(32,1,'閸愬磭鐡ラ弽?,'閻炲棜袙閸愬磭鐡ラ弽鎴犵暬濞夋洜娈戦崢鐔烘倞','## 閸愬磭鐡ラ弽鎱璶\n### 濮掑倸搴穃n閸愬磭鐡ラ弽鎴炴Ц娑撯偓缁夊秶鏁ゆ禍搴″瀻缁鎷伴崶鐐茬秺閻ㄥ嫮娲冮惈锝咁劅娑旂姷鐣诲▔鏇礉闁俺绻冮弽鎴濊埌缂佹挻鐎潻娑滎攽閸愬磭鐡ラ妴淇搉\n### 閸掓帒鍨庨弽鍥у櫙\n\n#### 娣団剝浼呮晶鐐垫抄\n鐞涳繝鍣洪悢鐢垫畱閸戝繐鐨柌寤玭```\nGain(S, A) = H(S) - H(S|A)\n```\n\n#### 閸╁搫鍑圭化缁樻殶\n鐞涳繝鍣洪弫鐗堝祦閻ㄥ嫪绗夌痪顖氬\n```\nGini(S) = 1 - 鍗?pi铏廫n```\n\n### 鐢摜鏁ょ粻妤佺《\n- **ID3**閿涙矮濞囬悽銊や繆閹垰顤冮惄濂琻- **C4.5**閿涙矮濞囬悽銊や繆閹垰顤冮惄濠勫芳\n- **CART**閿涙矮濞囬悽銊ョ唨鐏忚偐閮撮弫鐧╪\n### 閸擃亝鐏婇弬瑙勭《\n1. **妫板嫬澹€閺?*閿涙碍褰侀崜宥呬粻濮濄垺鐖查惃鍕晸闂€绺梟2. **閸氬骸澹€閺?*閿涙氨鏁撻幋鎰暚閺佸瓨鐖查崥搴″閺嬫紥n\n### sklearn鐎圭偟骞嘰n```python\nfrom sklearn.tree import DecisionTreeClassifier\n\nclf = DecisionTreeClassifier(max_depth=5)\nclf.fit(X_train, y_train)\n```\n','document',NULL,NULL,NULL,'[{\"title\":\"瀵板懏鍧婇崝鐕?,\"url\":\"#\",\"description\":\"閺嗗倹妫ゆ径鏍劥鐠у嫭绨柧鐐复閿涘苯绶熺粻锛勬倞閸涙ɑ鍧婇崝鐕?,\"icon\":\"el-icon-warning\",\"rating\":0,\"tag\":\"瀵板懏鍧婇崝鐕?,\"featured\":false}]','闁俺绻冮弽鎴濊埌缂佹挻鐎潻娑滎攽閸愬磭鐡ラ惃鍕暬濞夋洩绱濋崚鎺戝瀻閺嶅洤鍣張澶変繆閹垰顤冮惄濠傛嫲閸╁搫鍑圭化缁樻殶',NULL,NULL,2,3,1,'2026-04-22 19:32:04','2026-04-22 20:56:46'),(33,1,'閺€顖涘瘮閸氭垿鍣洪張?,'閻炲棜袙SVM缁犳纭堕崢鐔烘倞','## 閺€顖涘瘮閸氭垿鍣洪張?SVM)\n\n### 濮掑倸搴穃n閺€顖涘瘮閸氭垿鍣洪張绡燰M閺勵垯绔寸粔宥呭繁婢堆呮畱閸掑棛琚粻妤佺《閿涘矂鈧俺绻冪€电粯澹橀張鈧导妯跨Т楠炴娊娼版潻娑滎攽閸掑棛琚妴淇搉\n### 閺嶇鍤遍弫鐧╪娴ｇ笌VM閼宠棄顧勬径鍕倞闂堢偟鍤庨幀褔妫舵０姗堢窗\n\n| 閺嶇鍤遍弫?| 閸忣剙绱?| 閻楀湱鍋?|\n|--------|------|------|\n| 缁炬寧鈧勭壋 | K(x, y) = x*y | 缁犫偓閸楁洟鐝弫?|\n| 婢舵岸銆嶅蹇旂壋 | K(x, y) = (ax*y + b)^d | 閻忓灚妞跨紒鏉戝 |\n| RBF閺?| K(x, y) = exp(-||x-y||铏?2锜借檹) | 鎼存梻鏁ら張鈧獮?|\n\n### 鏉烆垶妫块梾鎿籲閸忎浇顔忔稉鈧€规氨鈻兼惔锔炬畱閸掑棛琚柨娆掝嚖閿涘苯顤冨鐑樐侀崹瀣畱妞翠焦顥楅幀褋鈧繐n\n### sklearn鐎圭偟骞嘰n```python\nfrom sklearn.svm import SVC\n\nclf = SVC(kernel=\'rbf\', C=1.0)\nclf.fit(X_train, y_train)\n```\n\n### 闁倻鏁ら崷鐑樻珯\n- 鐏忓繑鐗遍張顑锯偓渚€鐝紒瀛樻殶閹圭敍n- 閸ユ儳鍎氶崚鍡欒\n- 閺傚洦婀伴崚鍡欒\n','document',NULL,NULL,NULL,'[{\"title\":\"瀵板懏鍧婇崝鐕?,\"url\":\"#\",\"description\":\"閺嗗倹妫ゆ径鏍劥鐠у嫭绨柧鐐复閿涘苯绶熺粻锛勬倞閸涙ɑ鍧婇崝鐕?,\"icon\":\"el-icon-warning\",\"rating\":0,\"tag\":\"瀵板懏鍧婇崝鐕?,\"featured\":false}]','闁俺绻冪€电粯澹橀張鈧导妯跨Т楠炴娊娼版潻娑滎攽閸掑棛琚惃鍕暬濞夋洩绱濋弽绋垮毐閺佹澘顦╅悶鍡涙姜缁炬寧鈧囨６妫?,NULL,NULL,3,4,1,'2026-04-22 19:32:04','2026-04-22 20:56:46'),(34,3,'妞诡剙鐨甸崣顖氥亱閸愬磭鐡ユ潻鍥┾柤','閻炲棜袙MDP閸╃儤婀板鍌氬悍','## 妞诡剙鐨甸崣顖氥亱閸愬磭鐡ユ潻鍥┾柤(MDP)\n\n### 閺嶇绺剧憰浣虹\n- **閻樿埖鈧線娉﹂崥?S**閿涙碍澧嶉張澶婂讲閼崇晫娈戦悩鑸碘偓涔梟- **閸斻劋缍旈梿鍡楁値 A**閿涙碍澧嶉張澶婂讲閼崇晫娈戦崝銊ょ稊\n- **鏉烆剛些濮掑倻宸?P**閿涙氨濮搁幀浣芥祮缁夎崵娈戝鍌滃芳\n- **婵傛牕濮抽崙鑺ユ殶 R**閿涙岸鍣伴崣鏍уЗ娴ｆ粌鎮楅惃鍕殯閸旂浂n- **閹舵ɑ澧搁崶鐘茬摍 绾?*閿涙碍婀弶銉ヮ殯閸旇京娈戦柌宥堫洣閹湤n\n### 缁涙牜鏆怽n缁涙牜鏆愯熀鐎规矮绠熸禍鍡楁躬濮ｅ繋閲滈悩鑸碘偓浣风瑓闁瀚ㄩ崝銊ょ稊閻ㄥ嫭鏌熷蹇ョ窗\n```\n锜?a|s) = P(at = a | st = s)\n```\n\n### 閻╊喗鐖n閺堚偓娴兼ê瀵茬槐顖濐吀閹舵ɑ澧告總鏍уС閻ㄥ嫭婀￠張娑崇窗\n```\nG = 鍗?绾琟t * Rt\n```\n\n### 妞诡剙鐨甸崣顖氥亱閹嗗窛\n閺堫亝娼甸崣顏冪瑢瑜版挸澧犻悩鑸碘偓浣规箒閸忕绱濇稉搴ょ箖閸樼粯妫ら崗鐐解偓淇搉',NULL,NULL,NULL,NULL,'[{\"title\":\"瀵板懏鍧婇崝鐕?,\"url\":\"#\",\"description\":\"閺嗗倹妫ゆ径鏍劥鐠у嫭绨柧鐐复閿涘苯绶熺粻锛勬倞閸涙ɑ鍧婇崝鐕?,\"icon\":\"el-icon-warning\",\"rating\":0,\"tag\":\"瀵板懏鍧婇崝鐕?,\"featured\":false}]','## 妞诡剙鐨甸崣顖氥亱閸愬磭鐡ユ潻鍥┾柤(MDP)\n\n### 閺嶇绺剧憰浣虹\n\n- **閻樿埖鈧線娉﹂崥?S**閿涙碍澧嶉張澶婂讲閼崇晫娈戦悩鑸碘偓涔梟- **閸斻劋缍旈梿鍡楁値 A**閿涙碍澧嶉張澶婂讲閼崇晫娈戦崝銊ょ稊\n- **鏉烆剛些濮掑倻宸?P**閿涙氨濮搁幀浣芥祮缁夎崵娈戝鍌滃芳\n- **婵傛牕濮抽崙鑺ユ殶 R**閿涙岸鍣伴崣鏍уЗ娴ｆ粌鎮楅惃鍕殯閸旂浂n- **閹舵ɑ澧搁崶鐘茬摍 绾?*閿涙碍婀弶銉ヮ殯閸旇京娈戦柌宥堫洣閹湤n\n### 閻╊喗鐖n\n閺堚偓娴兼ê瀵茬槐顖濐吀閹舵ɑ澧告總鏍уС閻ㄥ嫭婀￠張娌憂\n### 妞诡剙鐨甸崣顖氥亱閹嗗窛\n\n閺堫亝娼甸崣顏冪瑢瑜版挸澧犻悩鑸碘偓浣规箒閸忕绱濇稉搴ょ箖閸樼粯妫ら崗?,'### 鐎涳缚绡勯梾鎯у\n\n**闂呮儳瀹?*閿涙岸鐝痪顪\n### 鐎涳缚绡勫楦款唴\n\nMDP閺勵垰宸遍崠鏍ь劅娑旂姷娈戦弫鏉款劅閸╄櫣顢呴敍宀勬付鐟曚椒绔寸€规氨娈戦弫鏉款劅閸╄櫣顢呴妴淇搉\n### 閹恒劏宕樼挧鍕爱\n\n瀵板懏鍧婇崝?,NULL,3,1,1,'2026-04-22 19:32:04','2026-04-22 20:55:35'),(35,3,'濞ｅ崬瀹砆缂冩垹绮禗QN','閻炲棜袙DQN缁犳纭堕崢鐔烘倞','## 濞ｅ崬瀹砆缂冩垹绮?DQN)\n\n### 閺嶇绺鹃幀婵囧厒\n鐏忓棙绻佹惔锕€顒熸稊鐘辩瑢Q-Learning缂佹挸鎮庨敍灞煎▏閻劎顨ｇ紒蹇曠秹缂佹粏绻庢导绯涢崐鐓庡毐閺佽埇鈧繐n\n### 閸忔娊鏁幎鈧張鐥媙\n#### 1. 缂佸繘鐛欓崶鐐存杹(Experience Replay)\n鐎涙ê鍋嶇紒蹇涚崣閸掓澘娲栭弨鍓х处閸愭彃灏敍宀勬閺堟椽鍣伴弽鍑ょ礉閹垫挾鐗弫鐗堝祦閻╃鍙ч幀褋鈧繐n\n#### 2. 閻╊喗鐖ｇ純鎴犵捕(Target Network)\n鐎规碍婀￠弴瀛樻煀閻╊喗鐖ｇ純鎴犵捕閻ㄥ嫬寮弫甯礉閹绘劙鐝弨鑸垫殐閹佲偓淇搉\n### 缁犳纭跺銉╊€僜n1. 閸掓繂顫愰崠鏈＄純鎴犵捕閸滃瞼娲伴弽鍥╃秹缂佹泛n2. 鐏忓棛绮℃灞界摠閸忋儱娲栭弨鍓х处閸愭彃灏痋n3. 娴犲海绱﹂崘鎻掑隘闂呭繑婧€闁插洦鐗盶n4. 鐠侊紕鐣籘D閻╊喗鐖ｉ獮鑸垫纯閺傜櫄缂冩垹绮禱n5. 鐎规碍婀￠弴瀛樻煀閻╊喗鐖ｇ純鎴犵捕\n\n### 鎼存梻鏁n- Atari濞撳憡鍨橽n- 閺堝搫娅掓禍鐑樺付閸掔Ρn- 閼奉亜濮╂す楣冣敀\n',NULL,NULL,NULL,NULL,'[{\"title\":\"瀵板懏鍧婇崝鐕?,\"url\":\"#\",\"description\":\"閺嗗倹妫ゆ径鏍劥鐠у嫭绨柧鐐复閿涘苯绶熺粻锛勬倞閸涙ɑ鍧婇崝鐕?,\"icon\":\"el-icon-warning\",\"rating\":0,\"tag\":\"瀵板懏鍧婇崝鐕?,\"featured\":false}]','## 濞ｅ崬瀹砆缂冩垹绮?DQN)\n\n### 閺嶇绺鹃幀婵囧厒\n\n鐏忓棙绻佹惔锕€顒熸稊鐘辩瑢Q-Learning缂佹挸鎮庨敍灞煎▏閻劎顨ｇ紒蹇曠秹缂佹粏绻庢导绯涢崐鐓庡毐閺佽埇鈧繐n\n### 閸忔娊鏁幎鈧張鐥媙\n1. **缂佸繘鐛欓崶鐐存杹**閿涙艾鐡ㄩ崒銊х病妤犲苯鍩岄崶鐐存杹缂傛挸鍟块崠鐚寸礉闂呭繑婧€闁插洦鐗遍敍灞惧ⅵ閻瓨鏆熼幑顔炬祲閸忚櫕鈧湤n2. **閻╊喗鐖ｇ純鎴犵捕**閿涙艾鐣鹃張鐔告纯閺傛壆娲伴弽鍥╃秹缂佹粎娈戦崣鍌涙殶閿涘本褰佹妯绘暪閺佹稒鈧湤n\n### 鎼存梻鏁n\nAtari濞撳憡鍨欓妴浣规簚閸ｃ劋姹夐幒褍鍩楅妴浣藉殰閸斻劑鈹氭す?,'### 鐎涳缚绡勯梾鎯у\n\n**闂呮儳瀹?*閿涙岸鐝痪顪\n### 鐎涳缚绡勫楦款唴\n\nDQN閺勵垱绻佹惔锕€宸遍崠鏍ь劅娑旂姷娈戦崗銉╂，濡€崇€烽敍灞界紦鐠侇喚绮ㄩ崥鍫濈杽鐠洪潧顒熸稊鐘偓淇搉\n### 閹恒劏宕樼挧鍕爱\n\n瀵板懏鍧婇崝?,NULL,3,2,1,'2026-04-22 19:32:04','2026-04-22 20:55:35'),(36,4,'濞ｉ攱绌惌鈺呮█','閻炲棜袙濞ｉ攱绌惌鈺呮█濮掑倸搴?,'## 濞ｉ攱绌惌鈺呮█\n\n### 閸╃儤婀板鍌氬悍\n濞ｉ攱绌惌鈺呮█閺勵垰鍨庣猾鑽ょ波閺嬫粎娈戦崣顖濐潒閸栨牞銆冮弽纭风窗\n\n|  | 妫板嫭绁村锝勭伐 | 妫板嫭绁寸拹鐔剁伐 |\n|--|----------|----------|\n| **鐎圭偤妾锝勭伐** | TP | FN |\n| **鐎圭偤妾拹鐔剁伐** | FP | TN |\n\n### 閹稿洦鐖ｇ拋锛勭暬\n\n#### 閸戝棛鈥橀悳鍢皀```\nAccuracy = (TP + TN) / Total\n```\n\n#### 缁墽鈥橀悳鍢皀```\nPrecision = TP / (TP + FP)\n```\n\n#### 閸欘剙娲栭悳鍢皀```\nRecall = TP / (TP + FN)\n```\n\n#### F1閸掑棙鏆焅n```\nF1 = 2 * Precision * Recall / (Precision + Recall)\n```\n\n### 闁倻鏁ら崷鐑樻珯\n鐎甸€涚艾娑撳秴閽╃悰鈩冩殶閹诡噣娉﹂敍灞捐穿濞ｅ棛鐓╅梼鐢靛閸掝偅婀侀悽銊ｂ偓淇搉','document',NULL,NULL,NULL,'[{\"title\":\"瀵板懏鍧婇崝鐕?,\"url\":\"#\",\"description\":\"閺嗗倹妫ゆ径鏍劥鐠у嫭绨柧鐐复閿涘苯绶熺粻锛勬倞閸涙ɑ鍧婇崝鐕?,\"icon\":\"el-icon-warning\",\"rating\":0,\"tag\":\"瀵板懏鍧婇崝鐕?,\"featured\":false}]','閸掑棛琚紒鎾寸亯閻ㄥ嫬褰茬憴鍡楀鐞涖劍鐗搁敍灞藉瘶閸氱帄P/TN/FP/FN閸ユ稐閲滈幐鍥ㄧ垼',NULL,NULL,1,1,1,'2026-04-22 19:32:04','2026-04-22 20:56:46'),(37,4,'娴溿倕寮舵宀冪槈','閻炲棜袙濡€崇€锋宀冪槈閺傝纭?,'## 娴溿倕寮舵宀冪槈\n\n### K閹舵ü姘﹂崣澶愮崣鐠囦箺n鐏忓棙鏆熼幑顔煎瀻娑撶瘯娴犳枻绱濇潪顔界ウ娴ｈ法鏁ら崗鏈佃厬娑撯偓娴犳垝缍旀稉娲崣鐠囦線娉﹂敍姝昻\n```\n[1] [2] [3] [4] [5]\n T  T  T  T  V   閳?缁?閹舵n T  T  T  V  T   閳?缁?閹舵n T  T  V  T  T   閳?缁?閹舵n T  V  T  T  T   閳?缁?閹舵n V  T  T  T  T   閳?缁?閹舵n```\n\n### 閻ｆ瑤绔存禍銈呭级妤犲矁鐦塡nK缁涘绨弽閿嬫拱閺佹壆娈戦悧瑙勭暕閹懎鍠岄敍灞剧槨濞嗏€冲涧閻ｆ瑤绔存稉顏呯壉閺堫兛缍旀稉娲崣鐠囦降鈧繐n\n### 娴兼鍋n1. 閸忓懎鍨庨崚鈺冩暏閺堝妾洪弫鐗堝祦\n2. 閸戝繐鐨拠鍕強閸嬪繐妯奬n3. 閹绘劙鐝Ο鈥崇€风粙鍐茬暰閹湤n\n### sklearn鐎圭偟骞嘰n```python\nfrom sklearn.model_selection import cross_val_score\n\nscores = cross_val_score(model, X, y, cv=5)\n```\n','document',NULL,NULL,NULL,'[{\"title\":\"瀵板懏鍧婇崝鐕?,\"url\":\"#\",\"description\":\"閺嗗倹妫ゆ径鏍劥鐠у嫭绨柧鐐复閿涘苯绶熺粻锛勬倞閸涙ɑ鍧婇崝鐕?,\"icon\":\"el-icon-warning\",\"rating\":0,\"tag\":\"瀵板懏鍧婇崝鐕?,\"featured\":false}]','鐠囧嫪鍙婂Ο鈥崇€峰▔娑樺閼宠棄濮忛惃鍕煙濞夋洩绱滽閹舵ü姘﹂崣澶愮崣鐠囦礁鍘栭崚鍡楀焺閻劍鏆熼幑?,NULL,NULL,2,2,1,'2026-04-22 19:32:04','2026-04-22 20:56:46');
/*!40000 ALTER TABLE `kg_knowledge_point` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `kg_learning_roadmap`
--

DROP TABLE IF EXISTS `kg_learning_roadmap`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `kg_learning_roadmap` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '濞戞挸顭烽弫鐠塂',
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '閻?閸ゅ酣宕ュ鍥?,
  `description` text COLLATE utf8mb4_unicode_ci COMMENT '閻?閸ゅ酣骞撹箛姘墯',
  `icon` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '闁搞儳鍋撻悥锝囩尵鐠囧弶鍊?,
  `color` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '濞戞挸顭?濡増绮忔竟?,
  `bg_color` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '闁煎啿鏈▍娆愶紣濠婂棗顥?,
  `order_num` int DEFAULT '0' COMMENT '闁圭儤甯掔花顓熸償韫囨挸濞?,
  `status` tinyint DEFAULT '1' COMMENT '闁绘鍩?闁?-缂佸倷鑳堕弫銈夋晬?-闁?閺?,
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='閻庢冻缂氱弧鍕崉?閸ゅ海鎮?;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `kg_learning_roadmap`
--

LOCK TABLES `kg_learning_roadmap` WRITE;
/*!40000 ALTER TABLE `kg_learning_roadmap` DISABLE KEYS */;
INSERT INTO `kg_learning_roadmap` VALUES (1,'Python缂傛牜鈻奸崺铏诡攨','Python閸╄櫣顢呯拠顓熺《娑撳孩鐗宠箛鍐╊洤韫?,'el-icon-edit','#409EFF','#ecf5ff',1,1,'2026-04-22 21:37:37','2026-04-22 21:37:37'),(2,'Python鏉╂盯妯侀幎鈧懗?,'Python妤傛楠囬悧瑙勨偓褌绗屽銉р柤鐎圭偠杩?,'el-icon-s-tools','#67C23A','#f0f9eb',2,1,'2026-04-22 21:37:37','2026-04-22 21:37:37'),(3,'閺佺増宓佹径鍕倞娑撳骸鍨庨弸?,'閺佺増宓佺粔鎴濐劅瀹搞儱鍙挎稉搴ｇ埠鐠佲€冲瀻閺?,'el-icon-data-analysis','#E6A23C','#fdf6ec',3,1,'2026-04-22 21:37:37','2026-04-22 21:37:37'),(4,'閺堝搫娅掔€涳缚绡?,'娴肩姷绮洪張鍝勬珤鐎涳缚绡勭粻妤佺《娑撳骸绨查悽?,'el-icon-s-marketing','#F56C6C','#fef0f0',4,1,'2026-04-22 21:37:37','2026-04-22 21:37:37'),(5,'濞ｅ崬瀹崇€涳缚绡?,'缁佺偟绮＄純鎴犵捕娑撳孩绻佹惔锕€顒熸稊鐘愁攱閺?,'el-icon-s-grid','#909399','#f4f4f5',5,1,'2026-04-22 21:37:37','2026-04-22 21:37:37'),(6,'AI鎼存梻鏁ょ€圭偠杩?,'AI閹垛偓閺堫垰婀崥鍕暙閸╃喓娈戞惔鏃傛暏','el-icon-s-platform','#b37feb','#f9f0ff',6,1,'2026-04-22 21:37:37','2026-04-22 21:37:37'),(7,'AI婢堆勀侀崹瀣安閻?,'婢堆嗩嚔鐟封偓濡€崇€锋稉宥ent瀵偓閸?,'el-icon-cpu','#36d1dc','#ecf8f8',7,1,'2026-04-22 21:37:37','2026-04-22 21:37:37');
/*!40000 ALTER TABLE `kg_learning_roadmap` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `kg_resource_submission`
--

DROP TABLE IF EXISTS `kg_resource_submission`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `kg_resource_submission` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '濞戞挸顭烽弫鐠塂',
  `knowledge_point_id` bigint NOT NULL COMMENT '闁活厹鍎撮惁鎴︽倷缁楃椿',
  `user_id` bigint DEFAULT NULL COMMENT '闁圭粯鍔掑锕傛偨閵婏箑鐓旾D',
  `user_name` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '闁圭粯鍔掑锕傛偨閵婏箑鐓曢柛?,
  `title` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '閻犙冨缁噣寮介崶?',
  `url` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '閻犙冨缁噣鏌ч悙顒€澶?,
  `description` text COLLATE utf8mb4_unicode_ci COMMENT '閻犙冨缁噣骞撹箛姘墯',
  `content` text COLLATE utf8mb4_unicode_ci COMMENT '閻犙冨缁噣宕橀崨?闁挎稑婀rkdown闁哄秶鍘х槐锟犳晬',
  `reason` text COLLATE utf8mb4_unicode_ci COMMENT '闁圭粯鍔掑锕傛偠閸℃瑦鏆?,
  `status` tinyint DEFAULT '0' COMMENT '闁绘鍩?闁?-鐎垫澘鎳?闁哄秹娼荤槐?-鐎瑰憡鐓￠崳鎵棯缁涘湱绀?-鐎圭寮剁€氬棛绱?,
  `reviewer_id` bigint DEFAULT NULL COMMENT '閻庡厜鍓濋悧铏缁℃墬',
  `reviewer_name` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '閻庡厜鍓濋悧铏閸?闁?,
  `review_comment` text COLLATE utf8mb4_unicode_ci COMMENT '閻庡厜鍓濋悧鎶藉箛韫?',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '闁告帗绋戠紓鎾诲籍閸洘锛?,
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '闁哄洤鐡ㄩ弻濠囧籍閸洘锛?,
  PRIMARY KEY (`id`),
  KEY `idx_knowledge_point_id` (`knowledge_point_id`),
  KEY `idx_user_id` (`user_id`),
  KEY `idx_status` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='闁活厹鍎撮惁鎴︽倷閻?濞戞梻濮剧粊顐⑩攦閹邦厼绲瑰ù婧垮€涢妴?;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `kg_resource_submission`
--

LOCK TABLES `kg_resource_submission` WRITE;
/*!40000 ALTER TABLE `kg_resource_submission` DISABLE KEYS */;
/*!40000 ALTER TABLE `kg_resource_submission` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `kg_roadmap_item`
--

DROP TABLE IF EXISTS `kg_roadmap_item`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `kg_roadmap_item` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '濞戞挸顭烽弫鐠塂',
  `topic_id` bigint NOT NULL COMMENT '濞戞挸顭?ID',
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '闁活厹鍎撮惁鎴︽倷閻熺増鍊崇紒?,
  `order_num` int DEFAULT '0' COMMENT '闁圭儤甯掔花顓熸償韫囨挸濞?,
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_topic_id` (`topic_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='閻庢冻缂氱弧鍕崉?閸ゅ酣鎯岄妷銊ф闁绘劗顢婇妴?;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `kg_roadmap_item`
--

LOCK TABLES `kg_roadmap_item` WRITE;
/*!40000 ALTER TABLE `kg_roadmap_item` DISABLE KEYS */;
/*!40000 ALTER TABLE `kg_roadmap_item` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `kg_roadmap_topic`
--

DROP TABLE IF EXISTS `kg_roadmap_topic`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `kg_roadmap_topic` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '濞戞挸顭烽弫鐠塂',
  `roadmap_id` bigint NOT NULL COMMENT '閻?閸ゅ丢D',
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '濞戞挸顭?闁告艾绉惰ⅷ',
  `order_num` int DEFAULT '0' COMMENT '闁圭儤甯掔花顓熸償韫囨挸濞?,
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_roadmap_id` (`roadmap_id`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='閻庢冻缂氱弧鍕崉?閸ゅ孩绋夋繝?閻?;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `kg_roadmap_topic`
--

LOCK TABLES `kg_roadmap_topic` WRITE;
/*!40000 ALTER TABLE `kg_roadmap_topic` DISABLE KEYS */;
INSERT INTO `kg_roadmap_topic` VALUES (1,1,'Python閸忋儵妫?,1,'2026-04-22 21:37:37','2026-04-22 21:37:37'),(2,1,'閺佺増宓佺紒鎾寸€?,2,'2026-04-22 21:37:37','2026-04-22 21:37:37'),(3,1,'閸戣姤鏆熸潻娑㈡▉',3,'2026-04-22 21:37:37','2026-04-22 21:37:37'),(4,1,'闂堛垹鎮滅€电钖?,4,'2026-04-22 21:37:37','2026-04-22 21:37:37'),(5,1,'瀵倸鐖舵稉搴㈡瀮娴?,5,'2026-04-22 21:37:37','2026-04-22 21:37:37'),(6,2,'濡€虫健娑撳骸瀵?,1,'2026-04-22 21:37:37','2026-04-22 21:37:37'),(7,2,'楠炶泛褰傜紓鏍柤',2,'2026-04-22 21:37:37','2026-04-22 21:37:37'),(8,2,'濞村鐦稉搴ょ殶鐠?,3,'2026-04-22 21:37:37','2026-04-22 21:37:37'),(9,2,'缂冩垹绮剁紓鏍柤',4,'2026-04-22 21:37:37','2026-04-22 21:37:37'),(10,3,'NumPy',1,'2026-04-22 21:37:37','2026-04-22 21:37:37'),(11,3,'Pandas',2,'2026-04-22 21:37:37','2026-04-22 21:37:37'),(12,3,'閺佺増宓侀崣顖濐潒閸?,3,'2026-04-22 21:37:37','2026-04-22 21:37:37'),(13,3,'缂佺喕顓搁崚鍡樼€?,4,'2026-04-22 21:37:37','2026-04-22 21:37:37'),(14,4,'閻╂垹娼辩€涳缚绡?,1,'2026-04-22 21:37:37','2026-04-22 21:37:37'),(15,4,'閺冪姷娲冮惈锝咁劅娑?,2,'2026-04-22 21:37:37','2026-04-22 21:37:37'),(16,4,'濡€崇€风拠鍕強',3,'2026-04-22 21:37:37','2026-04-22 21:37:37'),(17,4,'閻楃懓绶涘銉р柤',4,'2026-04-22 21:37:37','2026-04-22 21:37:37'),(18,5,'缁佺偟绮＄純鎴犵捕閸╄櫣顢?,1,'2026-04-22 21:37:37','2026-04-22 21:37:37'),(19,5,'TensorFlow/PyTorch',2,'2026-04-22 21:37:37','2026-04-22 21:37:37'),(20,5,'閸楅袧缁佺偟绮＄純鎴犵捕',3,'2026-04-22 21:37:37','2026-04-22 21:37:37'),(21,5,'瀵邦亞骞嗙粊鐐电病缂冩垹绮?,4,'2026-04-22 21:37:37','2026-04-22 21:37:37'),(22,5,'Transformer',5,'2026-04-22 21:37:37','2026-04-22 21:37:37'),(23,6,'鐠侊紕鐣婚張楦款潒鐟?,1,'2026-04-22 21:37:37','2026-04-22 21:37:37'),(24,6,'閼奉亞鍔х拠顓♀枅婢跺嫮鎮?,2,'2026-04-22 21:37:37','2026-04-22 21:37:37'),(25,6,'AI濡€崇€烽柈銊ц',3,'2026-04-22 21:37:37','2026-04-22 21:37:37'),(26,6,'AI鏉堝懎濮紓鏍柤',4,'2026-04-22 21:37:37','2026-04-22 21:37:37'),(27,7,'婢堆勀侀崹瀣唨绾偓',1,'2026-04-22 21:37:37','2026-04-22 21:37:37'),(28,7,'RAG閹垛偓閺?,2,'2026-04-22 21:37:37','2026-04-22 21:37:37'),(29,7,'Agent瀵偓閸?,3,'2026-04-22 21:37:37','2026-04-22 21:37:37'),(30,7,'鐞涘奔绗熸惔鏃傛暏',4,'2026-04-22 21:37:37','2026-04-22 21:37:37');
/*!40000 ALTER TABLE `kg_roadmap_topic` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `kg_root`
--

DROP TABLE IF EXISTS `kg_root`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `kg_root` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '閺嶇濡悙绗紻',
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '閸氬秶袨',
  `description` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '閹诲繗鍫?,
  `icon` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '閸ョ偓鐖?,
  `color` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '#667eea' COMMENT '妫版粏澹?,
  `status` tinyint DEFAULT '1' COMMENT '閻樿埖鈧? 0-缁備胶鏁?1-閸氼垳鏁?,
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='閻儴鐦戦崶鎹愭皑閺嶇濡悙纭呫€?;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `kg_root`
--

LOCK TABLES `kg_root` WRITE;
/*!40000 ALTER TABLE `kg_root` DISABLE KEYS */;
INSERT INTO `kg_root` VALUES (1,'娴滃搫浼愰弲楦垮厴','娴滃搫浼愰弲楦垮厴鐠囧墽鈻奸惌銉ㄧ槕娴ｆ挾閮?,'el-icon-cpu','#667eea',1,'2026-04-02 17:56:12','2026-04-02 17:56:12');
/*!40000 ALTER TABLE `kg_root` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `kg_small_module`
--

DROP TABLE IF EXISTS `kg_small_module`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `kg_small_module` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '鐏忓繑膩閸ф“D',
  `big_module_id` bigint NOT NULL COMMENT '閹碘偓鐏炵偛銇囧Ο鈥虫健ID',
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '濡€虫健閸氬秶袨',
  `description` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '濡€虫健閹诲繗鍫?,
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci COMMENT '鐠囷妇绮忛崘鍛啇(Markdown閺嶇厧绱?',
  `video_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '閺佹瑥顒熺憴鍡涱暥URL',
  `video_title` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '鐟欏棝顣堕弽鍥暯',
  `order_num` int DEFAULT '0' COMMENT '閺勫墽銇氭い鍝勭碍',
  `status` tinyint DEFAULT '1' COMMENT '閻樿埖鈧? 0-缁備胶鏁?1-閸氼垳鏁?,
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '閸掓稑缂撻弮鍫曟？',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '閺囧瓨鏌婇弮鍫曟？',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `big_module_id` (`big_module_id`) USING BTREE,
  CONSTRAINT `kg_small_module_ibfk_1` FOREIGN KEY (`big_module_id`) REFERENCES `kg_big_module` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='閻儴鐦戦崶鎹愭皑鐏忓繑膩閸ф銆?;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `kg_small_module`
--

LOCK TABLES `kg_small_module` WRITE;
/*!40000 ALTER TABLE `kg_small_module` DISABLE KEYS */;
INSERT INTO `kg_small_module` VALUES (1,3,'閻╂垹娼辩€涳缚绡?,'閻╂垹娼辩€涳缚绡勯惃鍕唨閺堫剚顩ц箛闈涙嫲鐢摜鏁ょ粻妤佺《','## 閻╂垹娼辩€涳缚绡刓n\n閻╂垹娼辩€涳缚绡勯弰顖涙簚閸ｃ劌顒熸稊鐘辫厬閺堚偓鐢瓕顫嗛惃鍕閸ㄥ绱濈€瑰啩濞囬悽銊ョ敨閺堝鐖ｇ粵鍓ф畱鐠侇厾绮岄弫鐗堝祦閺夈儱顒熸稊鐘虫Ё鐏忓嫬鍤遍弫鑸偓淇搉\n### 娑撴槒顩︾粻妤佺《\n- 缁炬寧鈧冩礀瑜版妰n- 闁槒绶崶鐐茬秺\n- 閸愬磭鐡ラ弽鎱璶- 閺€顖涘瘮閸氭垿鍣洪張绡璶- 缁佺偟绮＄純鎴犵捕',NULL,NULL,1,1,'2026-04-01 22:35:54','2026-04-01 22:35:54'),(2,3,'閺冪姷娲冮惈锝咁劅娑?,'閺冪姷娲冮惈锝咁劅娑旂姷娈戦崺鐑樻拱濮掑倸搴烽崪灞界埗閻劎鐣诲▔?,'## 閺冪姷娲冮惈锝咁劅娑旂嚩n\n閺冪姷娲冮惈锝咁劅娑旂姳濞囬悽銊︾梾閺堝鐖ｇ粵鍓ф畱閺佺増宓侀弶銉ュ絺閻滅増鏆熼幑顔昏厬閻ㄥ嫭膩瀵繐鎷扮紒鎾寸€妴淇搉\n### 娑撴槒顩︾粻妤佺《\n- K-means閼辨氨琚玕n- 鐏炲倹顐奸懕姘辫\n- 娑撶粯鍨氶崚鍡楀瀻閺?PCA)\n- 閸忓疇浠堢憴鍕灟',NULL,NULL,2,1,'2026-04-01 22:35:54','2026-04-01 22:35:54'),(3,3,'瀵搫瀵茬€涳缚绡?,'瀵搫瀵茬€涳缚绡勯惃鍕唨閺堫剚顩ц箛闈涙嫲鐢摜鏁ょ粻妤佺《','## 瀵搫瀵茬€涳缚绡刓n\n瀵搫瀵茬€涳缚绡勯弰顖欑缁夊秹鈧俺绻冩稉搴ｅ箚婢у啩姘︽禍鎺撴降鐎涳缚绡勯張鈧导妯肩摜閻ｃ儳娈戦張鍝勬珤鐎涳缚绡勯弬瑙勭《閵嗕繐n\n### 閺嶇绺惧鍌氬悍\n- 閺呴缚鍏樻担?Agent)\n- 閻滎垰顣?Environment)\n- 婵傛牕濮?Reward)\n- 閻樿埖鈧?State)\n- 閸斻劋缍?Action)',NULL,NULL,3,1,'2026-04-01 22:35:54','2026-04-01 22:35:54'),(4,3,'濡€崇€风拠鍕強','閺堝搫娅掔€涳缚绡勫Ο鈥崇€烽惃鍕槑娴肩増鏌熷▔鏇炴嫲閹稿洦鐖?,'## 濡€崇€风拠鍕強\n\n濡€崇€风拠鍕強閺勵垱婧€閸ｃ劌顒熸稊鐘辫厬闂堢偛鐖堕柌宥堫洣閻ㄥ嫪绔撮悳顖ょ礉閻劋绨拠鍕強濡€崇€烽惃鍕偓褑鍏橀妴淇搉\n### 鐠囧嫪鍙婇幐鍥ㄧ垼\n- 閸戝棛鈥橀悳?Accuracy)\n- 缁墽鈥橀悳?Precision)\n- 閸欘剙娲栭悳?Recall)\n- F1閸掑棙鏆焅n- AUC-ROC',NULL,NULL,4,1,'2026-04-01 22:35:54','2026-04-01 22:35:54'),(5,1,'娴滃搫浼愰弲楦垮厴閻ㄥ嫬褰傜仦鏇炲坊閸?,'娴滃搫浼愰弲楦垮厴閻ㄥ嫬褰傜仦鏇炲坊閸?,'娴滃搫浼愰弲楦垮厴閻ㄥ嫬褰傜仦鏇炲坊閸?,NULL,NULL,5,1,'2026-04-02 16:39:26','2026-04-02 16:39:26'),(6,1,'娴滃搫浼愰弲楦垮厴閸╄櫣顢呭鍌氬悍','娴滃搫浼愰弲楦垮厴閻ㄥ嫬鐔€閺堫剚顩ц箛鍏哥瑢閸欐垵鐫嶉崢鍡欌柤','娴滃搫浼愰弲楦垮厴閸╄櫣顢呭鍌氬悍娴犲绮涢敍灞藉瘶閹奉剙鐣炬稊澶堚偓浣稿絺鐏炴洖宸荤粙瀣ㄢ偓浣虹埡缁屽爼顣崺鐔粹偓浣哥安閻劌婧€閺咁垰鎷版导锔炬倞閹告垶鍨?,NULL,NULL,6,1,'2026-04-22 19:30:21','2026-04-22 19:30:21'),(7,3,'閺堝搫娅掔€涳缚绡勯崺铏诡攨','閺堝搫娅掔€涳缚绡勯惃鍕唨閺堫剚顩ц箛闈涙嫲缁犳纭堕崚鍡欒','閺堝搫娅掔€涳缚绡勯崺铏诡攨娴犲绮涢敍灞藉瘶閹奉剚顩ф潻鑸偓浣烘磧閻絽顒熸稊鐘偓浣规￥閻╂垹娼辩€涳缚绡勯妴浣鼓侀崹瀣槑娴艰埇鈧浇绻冮幏鐔锋値婢跺嫮鎮婇妴浣哄瀵颁礁浼愮粙瀣嫲缁佺偟绮＄純鎴犵捕閸╄櫣顢?,NULL,NULL,5,1,'2026-04-22 19:30:21','2026-04-22 19:30:21'),(8,3,'濞ｅ崬瀹崇€涳缚绡勯崺铏诡攨','濞ｅ崬瀹崇粊鐐电病缂冩垹绮堕惃鍕唨閺堫剚顩ц箛?,'濞ｅ崬瀹崇€涳缚绡勯崺铏诡攨娴犲绮涢敍灞藉瘶閹奉剚顩ф潻鑸偓涓哊N閵嗕阜NN閵嗕箑ransformer閵嗕椒绱崠鏍暬濞夋洖鎷癎AN',NULL,NULL,6,1,'2026-04-22 19:30:21','2026-04-22 19:30:21'),(9,3,'閼奉亞鍔х拠顓♀枅婢跺嫮鎮?,'NLP閻ㄥ嫬鐔€閺堫剚顩ц箛闈涙嫲閹垛偓閺?,'閼奉亞鍔х拠顓♀枅婢跺嫮鎮婃禒瀣矝閿涘苯瀵橀幏顒侇洤鏉╄埇鈧浇鐦濋崥鎴﹀櫤閵嗕焦鏋冮張顒€鍨庣猾璇叉嫲Seq2Seq濡€崇€?,NULL,NULL,7,1,'2026-04-22 19:30:21','2026-04-22 19:30:21'),(10,3,'閻儴鐦戦崶鎹愭皑','缂佹挻鐎崠鏍叀鐠囧棜銆冪粈杞扮瑢鎼存梻鏁?,'閻儴鐦戦崶鎹愭皑娴犲绮涢敍灞藉瘶閹奉剚顩ф潻鑸偓浣圭€鍝勬嫲鐞涖劎銇氱€涳缚绡?,NULL,NULL,8,1,'2026-04-22 19:30:21','2026-04-22 19:30:21'),(11,1,'AI娴硷妇鎮婃稉搴＄暔閸?,'娴滃搫浼愰弲楦垮厴娴硷妇鎮婇崪灞界暔閸忋劑妫舵０?,'AI娴硷妇鎮婃稉搴＄暔閸忋劋绮欑紒宥忕礉閸栧懏瀚鍌濆牚閵嗕胶鐣诲▔鏇炰焊鐟欎降鈧竸I鐎瑰鍙忛崪灞藉讲鐟欙綁鍣撮幀?,NULL,NULL,7,1,'2026-04-22 19:30:21','2026-04-22 19:30:21');
/*!40000 ALTER TABLE `kg_small_module` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `question_bank`
--

DROP TABLE IF EXISTS `question_bank`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `question_bank` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `category_id` bigint NOT NULL COMMENT '閼宠棄濮忕猾璇插焼ID',
  `question_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '妫版娲扮猾璇茬€? choice/judge/essay',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '妫版娲伴崘鍛啇',
  `options` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci COMMENT '闁銆?JSON閺嶇厧绱￠敍宀勨偓澶嬪妫版鏁?',
  `answer` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci COMMENT '缁涙梹顢?,
  `analysis` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci COMMENT '鐟欙絾鐎?,
  `difficulty` int DEFAULT '1' COMMENT '闂呮儳瀹? 1-5',
  `score` int DEFAULT '10' COMMENT '閸掑棗鈧?,
  `tags` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '閺嶅洨顒?,
  `status` tinyint DEFAULT '1' COMMENT '閻樿埖鈧?,
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_category` (`category_id`) USING BTREE,
  KEY `idx_type` (`question_type`) USING BTREE,
  KEY `idx_difficulty` (`difficulty`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=75 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='妫版ê绨辩悰?;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `question_bank`
--

LOCK TABLES `question_bank` WRITE;
/*!40000 ALTER TABLE `question_bank` DISABLE KEYS */;
INSERT INTO `question_bank` VALUES (1,1,'choice','娴滃搫浼愰弲楦垮厴閻ㄥ嫯瀚抽弬鍥╃級閸愭瑦妲告禒鈧稊鍫吹','[\"A. AI\", \"B. AR\", \"C. VR\", \"D. IoT\"]','A','AI閺勭枆rtificial Intelligence閻ㄥ嫮缂夐崘娆欑礉閹板繋璐熸禍鍝勪紣閺呴缚鍏橀妴?,1,10,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(2,1,'choice','娴犮儰绗呴崫顏冮嚋娑撳秴鐫樻禍搴㈡簚閸ｃ劌顒熸稊鐘垫畱娑撳銇囩猾璇茬€烽敍?,'[\"A. 閻╂垹娼辩€涳缚绡刓", \"B. 閺冪姷娲冮惈锝咁劅娑旂嚩", \"C. 瀵搫瀵茬€涳缚绡刓", \"D. 濞ｅ崬瀹崇€涳缚绡刓"]','D','閺堝搫娅掔€涳缚绡勯惃鍕瑏婢堆呰閸ㄥ妲搁惄鎴犳奖鐎涳缚绡勯妴浣规￥閻╂垹娼辩€涳缚绡勯崪灞藉繁閸栨牕顒熸稊鐘偓鍌涚箒鎼达箑顒熸稊鐘虫Ц娑撯偓缁夊秴鐤勯悳鐗堟簚閸ｃ劌顒熸稊鐘垫畱閹垛偓閺堫垬鈧?,2,10,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(3,1,'choice','缁佺偟绮＄純鎴犵捕閻ㄥ嫬鐔€閺堫剙宕熼崗鍐╂Ц娴犫偓娑斿牞绱?,'[\"A. 閸楅袧閺嶇珕", \"B. 缁佺偟绮￠崗鍍?, \"C. 濮圭姴瀵茬仦淇?, \"D. 閸忋劏绻涢幒銉ョ湴\"]','B','缁佺偟绮＄純鎴犵捕閻ㄥ嫬鐔€閺堫剙宕熼崗鍐╂Ц缁佺偟绮￠崗鍐跨礄閹扮喓鐓￠崳顭掔礆閿涘本膩閹风喓鏁撻悧鈺冾殻缂佸繐鍘撻惃鍕紣娴ｆ粍鏌熷蹇嬧偓?,1,10,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(4,1,'choice','娴犮儰绗呴崫顏冮嚋濠碘偓濞茶鍤遍弫鏉垮讲娴犮儴袙閸愯櫕顫惔锔界Х婢堕亶妫舵０姗堢吹','[\"A. Sigmoid\", \"B. Tanh\", \"C. ReLU\", \"D. 娴犮儰绗傞柈鎴掔瑝閼崇祿"]','C','ReLU閸戣姤鏆熼崷銊︻劀閸栨椽妫跨€靛吋鏆熼幁鎺嶈礋1閿涘苯褰叉禒銉︽箒閺佸牏绱︾憴锝嗩潽鎼达附绉锋径閬嶆６妫版ǜ鈧?,2,10,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(5,1,'choice','閸愬磭鐡ラ弽鎴犵暬濞夋洑鑵戦敍灞间繆閹垰顤冮惄濠勬暏娴滃簼绮堟稊鍫吹','[\"A. 閸擃亝鐏奬", \"B. 闁瀚ㄩ張鈧导妯煎瀵颁箺", \"C. 闂冨弶顒涙潻鍥ㄥ珯閸氬溄", \"D. 閹绘劙鐝崙鍡欌€橀悳鍢?]','B','娣団剝浼呮晶鐐垫抄閻劋绨柅澶嬪閺堚偓娴兼娈戦崚鍡氼棁閻楃懓绶涢敍灞间繆閹垰顤冮惄濠呯Ш婢堆嶇礉閻楃懓绶涚€电懓鍨庣猾鑽ゆ畱鐠愶紕灏炵搾濠傘亣閵?,2,10,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(6,1,'choice','K-means缁犳纭堕惃鍑ㄦ禒锝堛€冩禒鈧稊鍫吹','[\"A. 鏉╊厺鍞▎鈩冩殶\", \"B. 閼辨氨琚稉顓炵妇閺佷即鍣篭", \"C. 閺佺増宓佺紒鏉戝\", \"D. 閺嶉攱婀伴弫浼村櫤\"]','B','K-means娑擃厾娈慘鐞涖劎銇氶懕姘辫娑擃厼绺鹃惃鍕殶闁插骏绱濋崡铏付缂佸牆鐨㈤弫鐗堝祦閸掑棙鍨欿娑擃亞鐨ｉ妴?,1,10,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(7,1,'choice','娴犮儰绗呴崫顏冮嚋娑撳秵妲稿ǎ鍗炲鐎涳缚绡勫鍡樼仸閿?,'[\"A. TensorFlow\", \"B. PyTorch\", \"C. Keras\", \"D. NumPy\"]','D','NumPy閺勭枿ython閻ㄥ嫮顫栫€涳箒顓哥粻妤€绨遍敍灞肩瑝閺勵垱绻佹惔锕€顒熸稊鐘愁攱閺嬭翰鈧?,1,10,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(8,1,'choice','閸楅袧缁佺偟绮＄純鎴犵捕(CNN)娑撴槒顩﹂悽銊ょ艾婢跺嫮鎮婃禒鈧稊鍫㈣閸ㄥ娈戦弫鐗堝祦閿?,'[\"A. 閺冨爼妫挎惔蹇撳灙\", \"B. 閸ユ儳鍎歕", \"C. 閺傚洦婀癨", \"D. 闂婃娊顣禱"]','B','CNN閺堚偓閸掓繃妲告稉鍝勬禈閸嶅繐顦╅悶鍡氼啎鐠侊紕娈戦敍宀勨偓姘崇箖閸楅袧閹垮秳缍旈幓鎰絿閸ユ儳鍎氶惃鍕敄闂傚澹掑浣碘偓?,1,10,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(9,1,'choice','濮婎垰瀹虫稉瀣缁犳纭舵稉顓ㄧ礉鐎涳缚绡勯悳鍥箖婢堆傜窗鐎佃壈鍤ф禒鈧稊鍫ユ６妫版﹫绱?,'[\"A. 閺€鑸垫殐鏉╁洦鍙僜", \"B. 閺冪姵纭堕弨鑸垫殐\", \"C. 鏉╁洦瀚欓崥鍦?, \"D. 濞嗙姵瀚欓崥鍦?]','B','鐎涳缚绡勯悳鍥箖婢堆冨讲閼宠棄顕遍懛瀛橆潽鎼达缚绗呴梽宥呮躬閺堚偓娴兼袙闂勫嫯绻庨棁鍥幢閻㈡俺鍤﹂崣鎴炴殠閿涘本妫ゅ▔鏇熸暪閺佹稏鈧?,2,10,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(10,1,'choice','閼奉亞鍔х拠顓♀枅婢跺嫮鎮?NLP)娑擃叏绱濈拠宥呮倻闁插繒娈戞担婊呮暏閺勵垯绮堟稊鍫吹','[\"A. 閸掑棜鐦漒", \"B. 鐏忓棜鐦濈拠顓熸Ё鐏忓嫪璐熼崥鎴﹀櫤鐞涖劎銇歕", \"C. 鐠囶厽纭堕崚鍡樼€絓", \"D. 閹懏鍔呴崚鍡樼€絓"]','B','鐠囧秴鎮滈柌蹇撶殺鐠囧秷顕㈤弰鐘茬殸閸掓媽绻涚紒顓炴倻闁插繒鈹栭梻杈剧礉閸欘垯浜掗幑鏇熷磸鐠囧秷顕㈡稊瀣？閻ㄥ嫯顕㈡稊澶婂彠缁眹鈧?,2,10,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(11,1,'judge','閺堝搫娅掔€涳缚绡勯弰顖欐眽瀹搞儲娅ら懗鐣屾畱娑撯偓娑擃亜鐡欐０鍡楃厵閵?,NULL,'濮濓絿鈥?,'閺堝搫娅掔€涳缚绡勯弰顖欐眽瀹搞儲娅ら懗鐣屾畱閺嶇绺剧€涙劙顣崺鐔剁娑撯偓閿涘本妲哥€圭偟骞囨禍鍝勪紣閺呴缚鍏橀惃鍕櫢鐟曚焦鏌熷▔鏇樷偓?,1,5,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(12,1,'judge','濞ｅ崬瀹崇€涳缚绡勭亸杈ㄦЦ閺堝搫娅掔€涳缚绡勯妴?,NULL,'闁挎瑨顕?,'濞ｅ崬瀹崇€涳缚绡勯弰顖涙簚閸ｃ劌顒熸稊鐘垫畱娑撯偓娑擃亜鍨庨弨顖ょ礉娴ｈ法鏁ゆ径姘湴缁佺偟绮＄純鎴犵捕鏉╂稖顢戦悧鐟扮窙鐎涳缚绡勯敍灞肩瑝閼崇晫鐡戦崥灞肩艾閺堝搫娅掔€涳缚绡勯妴?,2,5,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(13,1,'judge','閻╂垹娼辩€涳缚绡勯棁鈧憰浣圭垼濞夈劍鏆熼幑顔衡偓?,NULL,'濮濓絿鈥?,'閻╂垹娼辩€涳缚绡勬担璺ㄦ暏鐢附婀侀弽鍥╊劮閻ㄥ嫯顔勭紒鍐╂殶閹诡喛绻樼悰灞筋劅娑旂媴绱濆Ο鈥崇€烽柅姘崇箖閺嶅洨顒烽弶銉ㄧ殶閺佹潙寮弫鑸偓?,1,5,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(14,1,'judge','閺冪姷娲冮惈锝咁劅娑旂姴褰叉禒銉ュ絺閻滅増鏆熼幑顔昏厬閻ㄥ嫰娈ｉ挊蹇斈佸蹇嬧偓?,NULL,'濮濓絿鈥?,'閺冪姷娲冮惈锝咁劅娑旂姳绗夐棁鈧憰浣圭垼缁涙拝绱濋崣顖欎簰閸欐垹骞囬弫鐗堝祦娑擃厾娈戦崘鍛躬缂佹挻鐎崪灞灸佸蹇嬧偓?,1,5,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(15,1,'judge','缁佺偟绮＄純鎴犵捕鐏炲倹鏆熺搾濠傤樋閿涘本膩閸ㄥ鈧嗗厴娑撯偓鐎规俺绉烘總濮愨偓?,NULL,'闁挎瑨顕?,'鏉╁洦绻侀惃鍕秹缂佹粌褰查懗钘夘嚤閼峰瓨顫惔锔界Х婢朵究鈧浇绻冮幏鐔锋値缁涘妫舵０姗堢礉闂団偓鐟曚礁鎮庨悶鍡氼啎鐠侊紕缍夌紒婊呯波閺嬪嫨鈧?,2,5,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(16,1,'judge','鏉╁洦瀚欓崥鍫熸Ц閹稿洦膩閸ㄥ婀拋顓犵矊闂嗗棔绗傜悰銊у箛婵傛垝绲鹃崷銊︾ゴ鐠囨洟娉︽稉濠呫€冮悳鏉挎▕閵?,NULL,'濮濓絿鈥?,'鏉╁洦瀚欓崥鍫熸Ц閹稿洦膩閸ㄥ绻冩惔锕€顒熸稊鐘侯唲缂佸啯鏆熼幑顔炬畱閻楃懓绶涢敍灞剧【閸栨牞鍏橀崝娑樻▕閵?,1,5,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(17,1,'judge','濮濓絽鍨崠鏍у讲娴犮儵妲诲銏ｇ箖閹风喎鎮庨妴?,NULL,'濮濓絿鈥?,'濮濓絽鍨崠鏍偓姘崇箖濞ｈ濮為幆鈺冪稈妞ゅ綊妾洪崚鑸的侀崹瀣槻閺夊倸瀹抽敍灞藉讲娴犮儲婀侀弫鍫ユЩ濮濄垼绻冮幏鐔锋値閵?,2,5,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(18,1,'judge','娴溿倕寮舵宀冪槈閸欘垯浜掗幓鎰扮彯濡€崇€烽惃鍕【閸栨牞鍏橀崝娑栤偓?,NULL,'濮濓絿鈥?,'娴溿倕寮舵宀冪槈闁俺绻冩径姘偧鐠侇厾绮岄崪宀勭崣鐠囦緤绱濋崣顖欎簰閺囨潙鍣涵顔兼勾鐠囧嫪鍙婂Ο鈥崇€烽幀褑鍏橀敍灞藉簻閸斺晠鈧瀚ㄩ張鈧导妯荒侀崹瀣ㄢ偓?,2,5,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(19,1,'judge','濮婎垰瀹虫稉瀣閸欘亣鍏橀悽銊ょ艾閸戦晲绱崠鏍６妫版ǜ鈧?,NULL,'闁挎瑨顕?,'濮婎垰瀹虫稉瀣閸欘垯浜掗悽銊ょ艾闂堢偛鍤导妯哄闂傤噣顣介敍灞肩稻閸欘垵鍏橀弨鑸垫殐閸掓澘鐪柈銊︽付娴兼鈧矂娼崗銊ョ湰閺堚偓娴兼ǜ鈧?,3,5,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(20,1,'judge','閺佺増宓佽ぐ鎺嶇閸栨牕褰叉禒銉ュ闁喐膩閸ㄥ鏁归弫娑栤偓?,NULL,'濮濓絿鈥?,'瑜版帊绔撮崠鏍﹀▏娑撳秴鎮撻悧鐟扮窙婢跺嫪绨崥灞肩闁插繒楠囬敍灞藉讲娴犮儱濮為柅鐔割潽鎼达缚绗呴梽宥囨畱閺€鑸垫殐鏉╁洨鈻奸妴?,2,5,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(21,1,'essay','鐠囬鐣濇潻鎵磧閻絽顒熸稊鐘叉嫲閺冪姷娲冮惈锝咁劅娑旂姷娈戦崠鍝勫焼閿涘苯鑻熼崥鍕娑撯偓娑擃亜绨查悽銊ユ簚閺咁垬鈧?,NULL,'閻╂垹娼辩€涳缚绡勬担璺ㄦ暏閺嶅洦鏁為弫鐗堝祦鐠侇厾绮屽Ο鈥崇€烽敍宀勨偓鍌滄暏娴滃骸鍨庣猾璇叉嫲閸ョ偛缍婃禒璇插閿涙稒妫ら惄鎴犳奖鐎涳缚绡勬担璺ㄦ暏閺堫亝鐖ｅ▔銊︽殶閹诡喖褰傞悳鐗堟殶閹诡喖鍞撮崷銊х波閺嬪嫸绱濋柅鍌滄暏娴滃氦浠涚猾璇叉嫲闂勫秶娣妴鍌氱安閻劌婧€閺咁垽绱伴惄鎴犳奖鐎涳缚绡?閸ㄥ啫婧囬柇顔绘閸掑棛琚敍娑欐￥閻╂垹娼辩€涳缚绡?鐎广垺鍩涢崚鍡欏參閵?,'缁涙梹顢嶆惔鏂垮瘶閸氼偓绱?.閻╂垹娼辩€涳缚绡勭€规矮绠熼崪宀€澹掗悙鐧哥幢2.閺冪姷娲冮惈锝咁劅娑旂姴鐣炬稊澶婃嫲閻楀湱鍋ｉ敍?.娑撱倛鈧懐娈戞稉鏄忣洣閸栧搫鍩嗛敍?.閸氬嫪濡囨稉鈧稉顏勬値閻炲棛娈戞惔鏃傛暏閸︾儤娅欓妴?,3,20,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(22,2,'choice','Python娑擃厾鏁ゆ禍搴㈡簚閸ｃ劌顒熸稊鐘垫畱鐢摜鏁ゆ惔鎾存Ц閿?,'[\"A. NumPy\", \"B. Pandas\", \"C. Scikit-learn\", \"D. 娴犮儰绗傞柈鑺ユЦ\"]','D','NumPy閵嗕赋andas閸滃cikit-learn闁姤妲窹ython娑擃厼鐖堕悽銊ф畱閺堝搫娅掔€涳缚绡勬惔鎾扁偓?,1,10,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(23,2,'choice','娴犮儰绗呴崫顏冮嚋閺勭枿ython閻ㄥ嫭鏆熼幑顔煎讲鐟欏棗瀵叉惔鎿勭吹','[\"A. TensorFlow\", \"B. Matplotlib\", \"C. Django\", \"D. Flask\"]','B','Matplotlib閺勭枿ython閺堚偓鐢摜鏁ら惃鍕殶閹诡喖褰茬憴鍡楀鎼存挶鈧?,1,10,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(24,2,'choice','Jupyter Notebook閻ㄥ嫪瀵岀憰浣烘暏闁梹妲搁敍?,'[\"A. 缂冩垹鐝鈧崣鎱?, \"B. 閺佺増宓侀崚鍡樼€介崪灞藉讲鐟欏棗瀵瞈", \"C. 濞撳憡鍨欏鈧崣鎱?, \"D. 缁夎濮╂惔鏃傛暏瀵偓閸欐叚"]','B','Jupyter Notebook閺勵垯姘︽禍鎺戠础缂傛牜鈻奸悳顖氼暔閿涘奔瀵岀憰浣烘暏娴滃孩鏆熼幑顔煎瀻閺嬫劑鈧礁褰茬憴鍡楀閸滃本婧€閸ｃ劌顒熸稊鐘茬杽妤犲被鈧?,1,10,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(25,2,'choice','Pandas娑擃厾鏁ゆ禍搴ゎ嚢閸欐渿SV閺傚洣娆㈤惃鍕毐閺佺増妲搁敍?,'[\"A. read_csv()\", \"B. load_csv()\", \"C. import_csv()\", \"D. open_csv()\"]','A','Pandas娴ｈ法鏁ead_csv()閸戣姤鏆熺拠璇插絿CSV閺傚洣娆㈤妴?,1,10,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(26,2,'choice','娴犮儰绗呴崫顏冮嚋娑撳秵妲窹ython閻ㄥ嫬鎯婇悳顖濐嚔閸欍儻绱?,'[\"A. for\", \"B. while\", \"C. do-while\", \"D. 娴犮儰绗傞柈鎴掔瑝閺勭棆"]','C','Python娑擃厽鐥呴張濉猳-while瀵邦亞骞嗙拠顓炲綖閿涘苯褰ч張濉畂r閸滃瘍hile瀵邦亞骞嗛妴?,1,10,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(27,2,'choice','NumPy閺佹壆绮嶉惃鍕瘜鐟曚椒绱崝鎸庢Ц閿?,'[\"A. 鐎涙ê鍋嶆禒缁樺壈缁鐎烽弫鐗堝祦\", \"B. 妤傛ɑ鏅ラ惃鍕殶閸婅壈顓哥粻姊?, \"C. 閺€顖涘瘮閸ユ儳鑸伴悾宀勬桨\", \"D. 缂冩垹绮剁紓鏍柤\"]','B','NumPy閺佹壆绮嶉弨顖涘瘮閸氭垿鍣洪崠鏍ㄦ惙娴ｆ粣绱濋弫鏉库偓鑹邦吀缁犳鏅ラ悳鍥箼妤傛ü绨琍ython閸掓銆冮妴?,2,10,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(28,2,'choice','閺堝搫娅掔€涳缚绡勬い鍦窗娑擃叏绱濋弫鐗堝祦妫板嫬顦╅悶鍡涒偓姘埗閸栧懏瀚崫顏冪昂濮濄儵顎冮敍?,'[\"A. 閺佺増宓佸〒鍛閸滃瞼澹掑浣镐紣缁嬪獑", \"B. 濡€崇€风拋顓犵矊\", \"C. 濡€崇€烽柈銊ц\", \"D. 闂団偓濮瑰倸鍨庨弸鎬?]','A','閺佺増宓佹０鍕槱閻炲棔瀵岀憰浣稿瘶閹奉剚鏆熼幑顔界濞叉ぜ鈧胶宸辨径鍗炩偓鐓庮槱閻炲棎鈧胶澹掑浣虹椽閻降鈧礁缍婃稉鈧崠鏍搼濮濄儵顎冮妴?,2,10,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(29,2,'choice','Scikit-learn娑擃叏绱漟it()閺傝纭堕惃鍕稊閻劍妲搁敍?,'[\"A. 妫板嫭绁碶", \"B. 鐠侇厾绮屽Ο鈥崇€穃", \"C. 鐠囧嫪鍙婂Ο鈥崇€穃", \"D. 娣囨繂鐡ㄥΟ鈥崇€穃"]','B','fit()閺傝纭堕悽銊ょ艾鐠侇厾绮屽Ο鈥崇€烽敍灞筋劅娑旂姵鏆熼幑顔昏厬閻ㄥ嫭膩瀵繐鎷伴崣鍌涙殶閵?,1,10,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(30,2,'choice','娴犮儰绗呴崫顏冮嚋閹稿洦鐖ｉ悽銊ょ艾鐠囧嫪鍙婇崚鍡欒濡€崇€烽敍?,'[\"A. MSE\", \"B. MAE\", \"C. 閸戝棛鈥橀悳鍢?, \"D. R铏廫"]','C','閸戝棛鈥橀悳鍥ㄦЦ閸掑棛琚Ο鈥崇€烽惃鍕埗閻劏鐦庢导鐗堝瘹閺嶅浄绱滿SE閵嗕府AE閵嗕阜铏忛弰顖氭礀瑜版帗膩閸ㄥ娈戠拠鍕強閹稿洦鐖ｉ妴?,2,10,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(31,2,'choice','娴溿倕寮舵宀冪槈閻ㄥ嫪瀵岀憰浣烘窗閻ㄥ嫭妲搁敍?,'[\"A. 婢х偛濮炵拋顓犵矊閺佺増宓乗", \"B. 閺囨潙鍣涵顔跨槑娴肩増膩閸ㄥ鈧嗗厴\", \"C. 閸旂姴鎻╃拋顓犵矊闁喎瀹砛", \"D. 閸戝繐鐨悧鐟扮窙閺佷即鍣篭"]','B','娴溿倕寮舵宀冪槈闁俺绻冩径姘偧鐠侇厾绮岄崪宀勭崣鐠囦緤绱濋弴鏉戝櫙绾喖婀寸拠鍕強濡€崇€烽惃鍕【閸栨牞鍏橀崝娑栤偓?,2,10,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(32,2,'judge','Python閺勵垯绔寸粔宥埿掗柌濠傜€风拠顓♀枅閵?,NULL,'濮濓絿鈥?,'Python閺勵垵袙闁插﹤鐎风拠顓♀枅閿涘奔鍞惍渚€鈧劘顢戠憴锝夊櫞閹笛嗩攽閿涘奔绗夐棁鈧憰浣虹椽鐠囨垯鈧?,1,5,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(33,2,'judge','NumPy閺佹壆绮嶉崣顖欎簰鐎涙ê鍋嶆稉宥呮倱缁鐎烽惃鍕殶閹诡喓鈧?,NULL,'闁挎瑨顕?,'NumPy閺佹壆绮嶇憰浣圭湴閹碘偓閺堝鍘撶槐鐘佃閸ㄥ娴夐崥宀嬬礉鏉╂瑦妲搁崗鍫曠彯閺佸牐顓哥粻妤冩畱閸撳秵褰侀妴?,2,5,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(34,2,'judge','Pandas閻ㄥ嚍ataFrame閺勵垯绨╃紒瀛樻殶閹诡喚绮ㄩ弸鍕┾偓?,NULL,'濮濓絿鈥?,'DataFrame閺勭枿andas閻ㄥ嫭鐗宠箛鍐╂殶閹诡喚绮ㄩ弸鍕剁礉缁鎶€娴滃氦銆冮弽纭风礉閺勵垯绨╃紒瀵告畱閵?,1,5,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(35,2,'judge','閺堝搫娅掔€涳缚绡勬い鍦窗娑擃叏绱濋弫鐗堝祦濞撳懏绀傞弰顖氬讲闁顒炴銈冣偓?,NULL,'闁挎瑨顕?,'閺佺増宓佸〒鍛閺勵垰绻€鐟曚焦顒炴銈忕礉閼村繑鏆熼幑顔荤窗娑撱儵鍣歌ぐ鍗炴惙濡€崇€烽幀褑鍏橀妴?,2,5,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(36,2,'judge','濡€崇€风拋顓犵矊鐎瑰本鍨氶崥搴濈瑝闂団偓鐟曚礁鍟€鏉╂稖顢戠拫鍐х喘閵?,NULL,'闁挎瑨顕?,'濡€崇€烽柅姘埗闂団偓鐟曚線鈧俺绻冪搾鍛棘閺佹媽鐨熸导妯绘降閹绘劕宕岄幀褑鍏橀妴?,2,5,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(37,2,'judge','閻楃懓绶涘銉р柤鐎佃膩閸ㄥ鈧嗗厴閺堝鍣哥憰浣稿閸濆秲鈧?,NULL,'濮濓絿鈥?,'婵傜晫娈戦悧鐟扮窙瀹搞儳鈻奸崣顖欎簰閺勬崘鎲查幓鎰磳濡€崇€烽幀褑鍏橀敍灞炬箒閺冭埖鐦Ο鈥崇€烽柅澶嬪閺囨挳鍣哥憰浣碘偓?,2,5,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(38,2,'judge','鐠侇厾绮岄梿鍡楁嫲濞村鐦梿鍡楀讲娴犮儰濞囬悽銊ф祲閸氬瞼娈戦弫鐗堝祦閵?,NULL,'闁挎瑨顕?,'鐠侇厾绮岄梿鍡楁嫲濞村鐦梿鍡楃箑妞よ鍨庡鈧敍灞芥儊閸掓瑦妫ゅ▔鏇燁劀绾喛鐦庢导鐗埬侀崹瀣【閸栨牞鍏橀崝娑栤偓?,1,5,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(39,2,'judge','Python閸掓銆冮弨顖涘瘮閸掑洨澧栭幙宥勭稊閵?,NULL,'濮濓絿鈥?,'Python閸掓銆冮弨顖涘瘮閸掑洨澧栭幙宥勭稊閿涘苯顩ist[1:3]閼惧嘲褰囩槐銏犵穿1閸?閻ㄥ嫬鍘撶槐鐘偓?,1,5,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(40,2,'judge','閾忔碍瀚欓悳顖氼暔閸欘垯浜掗梾鏃傤瀲娑撳秴鎮撴い鍦窗閻ㄥ嫪绶风挧鏍モ偓?,NULL,'濮濓絿鈥?,'閾忔碍瀚欓悳顖氼暔娑撶儤鐦℃稉顏堛€嶉惄顔煎灡瀵よ櫣瀚粩瀣畱Python閻滎垰顣ㄩ敍宀勪缉閸忓秳绶风挧鏍у暱缁愪降鈧?,2,5,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(41,2,'judge','濡€崇€锋穱婵嗙摠閸氬骸褰叉禒銉ユ躬閸忔湹绮張鍝勬珤娑撳﹦娲块幒銉ゅ▏閻劊鈧?,NULL,'濮濓絿鈥?,'鐠侇厾绮屾總鐣屾畱濡€崇€烽崣顖欎簰娣囨繂鐡ㄦ稉鐑樻瀮娴犺绱濋崷銊ュ従娴犳牗婧€閸ｃ劋绗傞崝鐘烘祰娴ｈ法鏁ら妴?,2,5,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(42,2,'essay','鐠囬绱崘娆庣娑撶嬁ython閸戣姤鏆熼敍灞界杽閻滄澘顕崚妤勩€冮弫鐗堝祦閻ㄥ嫬缍婃稉鈧崠鏍ь槱閻炲棴绱濋獮鎯邦嚛閺勫骸缍婃稉鈧崠鏍畱娴ｆ粎鏁ら妴?,NULL,'瑜版帊绔撮崠鏍у毐閺佹澘绨茬亸鍡樻殶閹诡喚缂夐弨鎯у煂[0,1]閸栨椽妫块敍灞藉彆瀵繋璐熼敍?x-min)/(max-min)閵嗗倸缍婃稉鈧崠鏍︾稊閻㈩煉绱板☉鍫ユ珟闁插繒缈拌ぐ鍗炴惙閵嗕礁濮為柅鐔改侀崹瀣暪閺佹稏鈧焦褰佹妯绘殶閸婅偐菙鐎规碍鈧佲偓?,'缁涙梹顢嶆惔鏂垮瘶閸氼偓绱?.濮濓絿鈥橀惃鍕秺娑撯偓閸栨牕鍤遍弫鏉跨杽閻滃府绱?.鐎电懓缍婃稉鈧崠鏍︾稊閻劎娈戝〒鍛珰鐠囧瓨妲戦敍?.娴狅絿鐖滅憴鍕瘱閵嗕焦婀佸▔銊╁櫞閵?,3,20,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(43,6,'choice','娴犮儰绗呴崫顏冮嚋閺勭枆I鐎瑰鍙忛惃鍕瘜鐟曚線顥撻梽鈺嬬吹','[\"A. 缁犳纭堕崑蹇氼潌\", \"B. 閺佺増宓佸▔鍕苟\", \"C. 鐎佃濮夐弨璇插毊\", \"D. 娴犮儰绗傞柈鑺ユЦ\"]','D','AI鐎瑰鍙忔搴ㄦ珦閸栧懏瀚粻妤佺《閸嬪繗顫嗛妴浣规殶閹诡喗纭犻棁灞傗偓浣割嚠閹舵鏁鹃崙鑽ょ搼婢舵氨顫掕ぐ銏犵础閵?,2,10,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(44,6,'choice','濞ｅ崬瀹虫导顏堚偓?Deepfake)閹垛偓閺堫垯瀵岀憰浣哥敨閺夈儰绮堟稊鍫ヮ棑闂勨晪绱?,'[\"A. 閺佺増宓佹稉銏犮亼\", \"B. 閾忔艾浜ｆ穱鈩冧紖娴肩姵鎸盶", \"C. 缁崵绮哄畷鈺傜皾\", \"D. 缂冩垹绮跺鎯扮箿\"]','B','濞ｅ崬瀹虫导顏堚偓鐘冲Η閺堫垰褰叉禒銉ф晸閹存劙鈧偐婀￠惃鍕珓閸嬪洩顫嬫０鎴濇嫲闂婃娊顣堕敍宀勨偓鐘冲灇閾忔艾浜ｆ穱鈩冧紖娴肩姵鎸遍妴?,2,10,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(45,6,'choice','AI娴硷妇鎮婇惃鍕壋韫囧啫甯崚娆庣瑝閸栧懏瀚敍?,'[\"A. 閸忣剙閽╅幀顪?, \"B. 闁繑妲戦幀顪?, \"C. 閻╁牆鍩勯幀顪?, \"D. 閸欘垶妫剁拹锝嗏偓顪?]','C','AI娴硷妇鎮婇崢鐔峰灟閸栧懏瀚崗顒€閽╅幀褋鈧線鈧繑妲戦幀褋鈧礁褰查梻顔跨煑閹呯搼閿涘瞼娉╅崚鈺傗偓褌绗夐弰顖欓浮閻炲棗甯崚娆嶁偓?,2,10,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(46,6,'choice','娴犮儰绗呴崫顏嗩潚閹懎鍠岀仦鐐扮艾缁犳纭堕崑蹇氼潌閿?,'[\"A. 缁犳纭舵潻鎰攽闁喎瀹抽幈顣?, \"B. 閹锋稖浠掔粻妤佺《濮澭嗩潒婵傝櫕鈧湤", \"C. 缁犳纭堕棁鈧憰浣搞亣闁插繑鏆熼幑鐢?, \"D. 缁犳纭堕梾鍙ヤ簰鐟欙綁鍣碶"]','B','缁犳纭堕崑蹇氼潌閺勵垱瀵氱粻妤佺《閸︺劌鍠呯粵鏍箖缁嬪鑵戠€佃鐓囨禍娑氬參娴ｆ挷楠囬悽鐔剁瑝閸忣剙閽╅惃鍕劆鐟欏棎鈧?,2,10,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(47,6,'choice','GDPR濞夋洝顫夋稉鏄忣洣娣囨繃濮㈡禒鈧稊鍫吹','[\"A. 閻儴鐦戞禍褎娼圽", \"B. 娑擃亙姹夐弫鐗堝祦闂呮劗顫哱", \"C. 閸熷棔绗熼張鍝勭槕\", \"D. 缂冩垹绮剁€瑰鍙廫"]','B','GDPR閺勵垱顑傞惄鐔烘畱閺佺増宓佹穱婵囧Б濞夋洝顫夐敍灞煎瘜鐟曚椒绻氶幎銈勯嚋娴滅儤鏆熼幑顕€娈ｇ粔浣碘偓?,2,10,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(48,6,'choice','AI缁崵绮烘惔鏃囶嚉閸忓嘲顦禒鈧稊鍫㈠閹勫閼冲€燁潶娣団€叉崲閿?,'[\"A. 闁喎瀹抽張鈧箛鐜?, \"B. 閸欘垵袙闁插﹤鎷伴崣顖氼吀鐠侇摙", \"C. 閹存劖婀伴張鈧担宥?, \"D. 閸旂喕鍏橀張鈧径姝?]','B','閸欘垯淇婃禒鑽ゆ畱AI缁崵绮洪棁鈧憰浣稿徔婢跺洤褰茬憴锝夊櫞閹冩嫲閸欘垰顓哥拋鈩冣偓褝绱濈拋鈺冩暏閹撮鎮婄憴锝呭従閸愬磭鐡ユ潻鍥┾柤閵?,2,10,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(49,6,'choice','閼奉亜濮╂す楣冣敀濮瑰€熸簠閸欐垹鏁撴禍瀣櫊閿涘矁鐭楁禒璇茬安鐠囥儳鏁辩拫浣瑰閹峰拑绱?,'[\"A. 娑旀ê顓筡", \"B. 閸掑爼鈧姴鏅", \"C. 鐞涘奔姹塡", \"D. 闂団偓鐟曚礁鍙挎担鎾村剰閸愰潧鍙挎担鎾冲瀻閺嬫€?]','D','閼奉亜濮╂す楣冣敀娴滃鏅犵拹锝勬崲鐠併倕鐣炬径宥嗘絽閿涘矂娓剁憰浣圭壌閹诡喖鍙挎担鎾村剰閸愰潧鍨庨弸鎰煑闁姴鏅㈤妴浣烘暏閹撮鐡戦崥鍕煙閻ㄥ嫯鐭楁禒姹団偓?,3,10,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(50,6,'choice','娴犮儰绗呴崫顏冮嚋娑撳秵妲窤I閺佺増宓佺€瑰鍙忛幒顏呮煢閿?,'[\"A. 閺佺増宓侀崝鐘茬槕\", \"B. 鐠佸潡妫堕幒褍鍩梊", \"C. 婢х偛濮為弫鐗堝祦闁插猾", \"D. 閺佺増宓侀懘杈ㄦ櫛\"]','C','婢х偛濮為弫鐗堝祦闁插繋绗夐弰顖氱暔閸忋劍甯鹃弬鏂ょ礉閺佺増宓侀崝鐘茬槕閵嗕浇顔栭梻顔藉付閸掕翰鈧焦鏆熼幑顔垮姎閺佸繘鍏橀弰顖氱暔閸忋劍甯鹃弬濮愨偓?,2,10,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(51,6,'choice','AI閸愬磭鐡ラ惃鍕偓蹇旀閹勬Ц閹稿浄绱?,'[\"A. 閸愬磭鐡ユ潻鍥┾柤閸忣剙绱慭", \"B. 閸愬磭鐡ョ紒鎾寸亯閸欘垵袙闁插ガ", \"C. 閸愬磭鐡ラ柅鐔峰鐟曚礁鎻‐", \"D. 閸愬磭鐡ラ幋鎰拱鐟曚椒缍哱"]','B','AI闁繑妲戦幀褌瀵岀憰浣瑰瘹閸愬磭鐡ユ潻鍥┾柤閸滃瞼绮ㄩ弸婊冨讲娴犮儴顫﹂悶鍡毿掗崪宀冃掗柌濞库偓?,2,10,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(52,6,'choice','娴犮儰绗呴崫顏冮嚋鐞涘奔绗熺€电I娴硷妇鎮婄憰浣圭湴閺堚偓妤傛﹫绱?,'[\"A. 濞撳憡鍨橽", \"B. 閸栬崵鏋焅", \"C. 婵炲彉绠癨", \"D. 楠炲灝鎲"]','B','閸栬崵鏋熺悰灞肩瑹閻╁瓨甯撮崗宕囬兇閸掗姹夐惃鍕晸閸涜棄浠存惔鍑ょ礉鐎电I娴硷妇鎮婇崪灞界暔閸忋劍鈧嗩洣濮瑰倹娓舵妯糕偓?,2,10,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(53,6,'judge','AI缁崵绮洪崣顖濆厴缂佈勫鐠侇厾绮岄弫鐗堝祦娑擃厾娈戦崑蹇氼潌閵?,NULL,'濮濓絿鈥?,'婵″倹鐏夌拋顓犵矊閺佺増宓佺€涙ê婀崑蹇氼潌閿涘瓑I缁崵绮烘导姘劅娑旂姴鑻熼弨鎯с亣鏉╂瑤绨洪崑蹇氼潌閵?,2,5,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(54,6,'judge','AI閹垛偓閺堫垰褰傜仦鏇氱瑝闂団偓鐟曚浇鈧啳妾绘导锔炬倞闂傤噣顣介妴?,NULL,'闁挎瑨顕?,'AI閹垛偓閺堫垰褰傜仦鏇炵箑妞ゆ槒鈧啳妾绘导锔炬倞闂傤噣顣介敍灞芥儊閸掓瑥褰查懗钘夘嚠缁€鍙ョ窗闁姵鍨氱拹鐔兼桨瑜板崬鎼烽妴?,1,5,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(55,6,'judge','閺佺増宓侀梾鎰潌娣囨繃濮㈡稉宥閸欐垵鐫嶉弰顖滅厱閻╁墽娈戦妴?,NULL,'闁挎瑨顕?,'闁俺绻冮幎鈧張顖涘濞堥潧褰叉禒銉ユ躬娣囨繃濮㈤梾鎰潌閻ㄥ嫬鎮撻弮璺哄絺鐏炴棾I閿涘苯顩ч懕鏃堝亰鐎涳缚绡勯妴浣告▕閸掑棝娈ｇ粔浣虹搼閵?,2,5,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(56,6,'judge','AI缁崵绮洪惃鍕枀缁涙牕绨茬拠銉ュ讲娴犮儴顫︽禍铏硅閻炲棜袙閸滃苯顓搁弻銉ｂ偓?,NULL,'濮濓絿鈥?,'AI缁崵绮洪惃鍕讲鐟欙綁鍣撮幀褍鎷伴崣顖氼吀閺屻儲鈧勬Ц绾喕绻氶崗璺虹暔閸忋劌褰查棃鐘垫畱闁插秷顩︽穱婵嬫閵?,2,5,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(57,6,'judge','AI閸欘垯浜掔€瑰苯鍙忛弴澶稿敩娴滆櫣琚崑姘朵壕瀵板嘲鍨介弬顓溾偓?,NULL,'闁挎瑨顕?,'AI缂傝桨绠惇鐔割劀閻ㄥ嫰浜惧閿嬪壈鐠囧棴绱濇稉宥堝厴鐎瑰苯鍙忛弴澶稿敩娴滆櫣琚崑姘朵壕瀵板嘲鍨介弬顓溾偓?,2,5,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(58,6,'judge','AI鐎瑰鍙忛崣顏堟付鐟曚焦濡ч張顖欐眽閸涙ê鍙у▔銊ｂ偓?,NULL,'闁挎瑨顕?,'AI鐎瑰鍙忛棁鈧憰浣瑰Η閺堫垯姹夐崨妯糕偓浣规杺缁涙牕鍩楃€规俺鈧懌鈧胶銇炴导姘彆娴兼鍙￠崥灞藉彠濞夈劌鎷伴崣鍌欑瑢閵?,2,5,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(59,6,'judge','AI缁崵绮烘惔鏃囶嚉鐎靛湱鏁ら幋鐤樄鐎圭偤鈧繑妲戦妴?,NULL,'濮濓絿鈥?,'AI缁崵绮烘惔鏃囶嚉鐠囨艾鐤勯崨濠勭叀閻劍鍩涢崗鎯板厴閸旀稑鎷扮仦鈧梽鎰偓褝绱濇稉宥嗩儠妤犳鏁ら幋鏋偓?,2,5,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(60,6,'judge','AI閼奉亜濮╅崠鏍у讲閼宠棄顕遍懛鎾劥閸掑棔姹夐崨妯恒亼娑撴哎鈧?,NULL,'濮濓絿鈥?,'AI閼奉亜濮╅崠鏍︾窗閺囧じ鍞柈銊ュ瀻闁插秴顦查幀褍浼愭担婊愮礉閸欘垵鍏樼€佃壈鍤ч惄绋垮彠瀹€妞剧秴閸戝繐鐨妴?,2,5,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(61,6,'judge','AI閹垛偓閺堫垰绨茬拠銉ф暏娴滃酣鈧姷顩存禍铏硅閵?,NULL,'濮濓絿鈥?,'AI閹垛偓閺堫垰褰傜仦鏇犳畱閺堚偓缂佸牏娲伴弽鍥х安鐠囥儲妲搁柅鐘殿洿娴滆櫣琚粈鍙ョ窗閵?,1,5,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(62,6,'judge','娑擃亙姹夐悽銊﹀煕娑撳秹娓剁憰浣稿彠韫囧偩I鐎瑰鍙忛妴?,NULL,'闁挎瑨顕?,'濮ｅ繋閲滈悽銊﹀煕闁棄绨茬拠銉ょ啊鐟欘枃I鐎瑰鍙忔搴ㄦ珦閿涘奔绻氶幎銈堝殰瀹歌京娈戦弫鐗堝祦閸滃矂娈ｇ粔浣碘偓?,2,5,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(63,6,'essay','鐠囩柉顔戞潻鐧咺閹垛偓閺堫垰褰傜仦鏇炵敨閺夈儳娈戞导锔炬倞閹告垶鍨敍灞借嫙閹绘劕鍤惄绋跨安閻ㄥ嫬绨茬€佃甯鹃弬濮愨偓?,NULL,'AI娴硷妇鎮婇幐鎴炲灛閸栧懏瀚敍姘辩暬濞夋洖浜哥憴浣碘偓渚€娈ｇ粔浣烽暅閻橆垬鈧浇鐭楁禒璇茬秺鐏炵偑鈧礁姘ㄦ稉姘閸濆秶鐡戦妴鍌氱安鐎佃甯鹃弬鏂ょ窗閸掕泛鐣炬导锔炬倞閸戝棗鍨妴浣稿瀵櫣娲冪粻掳鈧焦褰佹姗€鈧繑妲戞惔锔衡偓浣瑰腹閸斻劌鍙曢獮铏偓褏鐖虹粚鍓佺搼閵?,'缁涙梹顢嶆惔鏂垮瘶閸氼偓绱?.閸掓ぞ濡囬懛鍐茬毌3娑擃亙楦￠悶鍡樺閹存﹫绱?.闁藉牆顕В蹇庨嚋閹告垶鍨幓鎰毉鎼存柨顕幒顏呮煢閿?.鐠侀缚鍫崗銊╂桨閵嗕線鈧槒绶〒鍛珰閵?,3,20,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(66,3,'choice','閸掓稒鏌婇幀婵堟樊閻ㄥ嫭鐗宠箛鍐洣缁辩姵妲告禒鈧稊鍫吹','[\"A. 閻儴鐦戠粔顖滅柈\", \"B. 閹电懓鍨介幀褎鈧繆鈧儨", \"C. 鐠虹喖娈㈡稉缁樼ウ\", \"D. 鐠佹澘绻傞懗钘夊\"]','B','閸掓稒鏌婇幀婵堟樊闂団偓鐟曚焦澹掗崚銈嗏偓褎鈧繆鈧喛绱濋懗钘夘檮鐠愩劎鏋掗悳鐗堟箒鐟欏倻鍋ｉ獮鑸靛絹閸戠儤鏌婄憴浣叫掗妴?,2,10,NULL,1,'2026-04-20 23:12:34','2026-04-20 23:12:34'),(67,3,'judge','閸掓稒鏌婇棁鈧憰浣瑰ⅵ閻潙鐖剁憴鍕偓婵堟樊閵?,NULL,'濮濓絿鈥?,'閸掓稒鏌婇張顒冨窛娑撳﹥妲哥憰浣虹崐閻繝绱剁紒鐔糕偓婵堟樊濡€崇础閿涘苯顕伴幍鐐煀閻ㄥ嫯袙閸愯櫕鏌熷鍫涒偓?,1,5,NULL,1,'2026-04-20 23:12:34','2026-04-20 23:12:34'),(68,3,'essay','鐠囬攱寮挎潻棰佺娑擃亙缍樼拋銈勮礋閺堝鍨遍弬鐗堚偓褏娈慉I鎼存梻鏁ら崷鐑樻珯閿涘苯鑻熺拠瀛樻閸忚泛鍨遍弬鎵仯閸︺劌鎽㈤柌灞烩偓?,NULL,'缁涙梹顢嶆惔鏂垮瘶閸氼偓绱?.閸忚渹缍嬮惃鍕安閻劌婧€閺咁垱寮挎潻甯幢2.濞撳懏娅氶惃鍕灡閺傛壆鍋ｇ拠瀛樻閿?.閸欘垵顢戦幀褍鍨庨弸鎰剁幢4.濞兼粌婀惃鍕仦娴兼矮鐜崐绗衡偓?,'鐠囧嫬鍨庨弽鍥у櫙閿涙艾鍨遍弬鐗堚偓?0%閵嗕礁褰茬悰灞锯偓?0%閵嗕胶銇炴导姘幆閸?0%閵嗕浇銆冩潏鐐閺呮澘瀹?0%',3,20,NULL,1,'2026-04-20 23:12:34','2026-04-20 23:12:34'),(69,4,'choice','閸ャ垽妲﹂崡蹇庣稊娑擃厽娓堕柌宥堫洣閻ㄥ嫭鐭￠柅姘斧閸掓瑦妲搁敍?,'[\"A. 閸楁洖鎮滈幐鍥︽姢\", \"B. 瀵偓閺€楣冣偓蹇旀\", \"C. 娣団剝浼呮穱婵堟殌\", \"D. 闁灝鍘ら崘鑼崐\"]','B','瀵偓閺€楣冣偓蹇旀閻ㄥ嫭鐭￠柅姘箒閸斺晙绨铏圭彌娣団€叉崲閿涘本褰佹妯烘礋闂冪喎宕楁担婊勬櫏閻滃洢鈧?,2,10,NULL,1,'2026-04-20 23:12:34','2026-04-20 23:12:34'),(70,4,'judge','閸ャ垽妲﹂崡蹇庣稊濮ｆ柧閲滄禍鍝勪紣娴ｆ粍娲块張澶嬫櫏閻滃洢鈧?,NULL,'闁挎瑨顕?,'鏉╂瑥褰囬崘鍏呯艾娴犺濮熼幀褑宸濋敍灞炬箒娴滄稐鎹㈤崝鈥查嚋娴滅儤娲挎妯绘櫏閿涘本婀佹禍娑㈡付鐟曚礁娲熼梼鐔峰礂娴ｆ嚎鈧?,2,5,NULL,1,'2026-04-20 23:12:34','2026-04-20 23:12:34'),(71,4,'essay','鐠囬攱寮挎潻棰佺稑閸︺劌娲熼梼鐔笺€嶉惄顔昏厬闁洤鍩岄惃鍕娑擃亝瀵幋姗堢礉娴犮儱寮锋担鐘虫Ц婵″倷缍嶇憴锝呭枀閻ㄥ嫨鈧倷绮犳潻娆庨嚋缂佸繐宸绘稉顓濈稑鐎涳箑鍩屾禍鍡曠矆娑斿牞绱?,NULL,'缁涙梹顢嶆惔鏂垮瘶閸氼偓绱?.閸忚渹缍嬮幐鎴炲灛閹诲繗鍫敍?.鐟欙絽鍠呮潻鍥┾柤閿?.鐎涳箑鍩岄惃鍕病妤犲本鏆€鐠侇叏绱?.鐎佃婀弶銉ユ礋闂冪喎宕楁担婊呮畱閸氼垳銇氶妴?,'鐠囧嫬鍨庨弽鍥у櫙閿涙岸妫舵０妯诲伎鏉╃増绔婚弲?0%閵嗕浇袙閸愯櫕鏌熷鍫濇値閻?0%閵嗕礁寮介幀婵囩箒鎼?0%閵嗕浇銆冩潏鐐閺?0%',3,20,NULL,1,'2026-04-20 23:12:34','2026-04-20 23:12:34'),(72,5,'choice','娴犮儰绗呴崫顏冮嚋閺勭枆I閸愭瑤缍斿銉ュ徔閿?,'[\"A. Photoshop\", \"B. ChatGPT\", \"C. Excel\", \"D. PowerPoint\"]','B','ChatGPT閺勭枆I閸愭瑤缍斿銉ュ徔閿涘苯褰叉禒銉ф晸閹存劕鎮囩猾缁樻瀮閺堫剙鍞寸€瑰箍鈧?,1,10,NULL,1,'2026-04-20 23:12:34','2026-04-20 23:12:34'),(73,5,'judge','AI瀹搞儱鍙块崣顖欎簰閹绘劙鐝銉ょ稊閺佸牏宸奸妴?,NULL,'濮濓絿鈥?,'閸氬牏鎮婃担璺ㄦ暏AI瀹搞儱鍙块崣顖欎簰閼奉亜濮╅崠鏍櫢婢跺秳鎹㈤崝鈽呯礉閹绘劙鐝弫鍫㈠芳閵?,1,5,NULL,1,'2026-04-20 23:12:34','2026-04-20 23:12:34'),(74,5,'essay','鐠囬攱寮挎潻棰佺稑婵″倷缍嶆担璺ㄦ暏AI瀹搞儱鍙跨憴锝呭枀娑撯偓娑擃亜鐤勯梽鍛存６妫版﹫绱濋崠鍛閹绘劗銇氱拠宥堫啎鐠佲€虫嫲缂佹挻鐏夋导妯哄鏉╁洨鈻奸妴?,NULL,'缁涙梹顢嶆惔鏂垮瘶閸氼偓绱?.闂傤噣顣介幓蹇氬牚閿?.娴ｈ法鏁ら惃鍑橧瀹搞儱鍙块敍?.閹绘劗銇氱拠宥堫啎鐠佲剝鈧繆鐭鹃敍?.缂佹挻鐏夋导妯哄鏉╁洨鈻奸敍?.閺堚偓缂佸牊鏅ラ弸婊嗙槑娴艰埇鈧?,'鐠囧嫬鍨庨弽鍥у櫙閿涙岸妫舵０妯荤閺?0%閵嗕礁浼愰崗鐑解偓澶嬪閸氬牏鎮?0%閵嗕焦褰佺粈楦跨槤鐠佹崘顓?0%閵嗕椒绱崠鏍箖缁?0%閵嗕焦鏅ラ弸婊嗙槑娴?0%',3,20,NULL,1,'2026-04-20 23:12:34','2026-04-20 23:12:34');
/*!40000 ALTER TABLE `question_bank` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `quiz`
--

DROP TABLE IF EXISTS `quiz`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `quiz` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '濞村鐛橧D',
  `title` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '濞村鐛欓弽鍥暯',
  `description` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '濞村鐛欓幓蹇氬牚',
  `small_module_id` bigint DEFAULT NULL COMMENT '閸忓疇浠堢亸蹇斈侀崸妗癉',
  `total_score` int DEFAULT '100' COMMENT '閹鍨?,
  `duration` int DEFAULT '60' COMMENT '閺冨爼鏆?閸掑棝鎸?',
  `status` tinyint DEFAULT '1' COMMENT '閻樿埖鈧? 0-缁備胶鏁?1-閸氼垳鏁?,
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '閸掓稑缂撻弮鍫曟？',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '閺囧瓨鏌婇弮鍫曟？',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `small_module_id` (`small_module_id`) USING BTREE,
  CONSTRAINT `quiz_ibfk_1` FOREIGN KEY (`small_module_id`) REFERENCES `kg_small_module` (`id`) ON DELETE SET NULL ON UPDATE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='濞村鐛欑悰?;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `quiz`
--

LOCK TABLES `quiz` WRITE;
/*!40000 ALTER TABLE `quiz` DISABLE KEYS */;
/*!40000 ALTER TABLE `quiz` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `quiz_answer`
--

DROP TABLE IF EXISTS `quiz_answer`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `quiz_answer` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '缁涙棃顣絀D',
  `record_id` bigint NOT NULL COMMENT '濞村鐛欑拋鏉跨秿ID',
  `question_id` bigint NOT NULL COMMENT '妫版娲癐D',
  `user_answer` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '閻劍鍩涚粵鏃€顢?,
  `is_correct` tinyint DEFAULT '0' COMMENT '閺勵垰鎯佸锝団€? 0-闁挎瑨顕?1-濮濓絿鈥?,
  PRIMARY KEY (`id`) USING BTREE,
  KEY `record_id` (`record_id`) USING BTREE,
  KEY `question_id` (`question_id`) USING BTREE,
  CONSTRAINT `quiz_answer_ibfk_1` FOREIGN KEY (`record_id`) REFERENCES `quiz_record` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `quiz_answer_ibfk_2` FOREIGN KEY (`question_id`) REFERENCES `quiz_question` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='濞村鐛欑粵鏃堫暯鐠囷附鍎忕悰?;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `quiz_answer`
--

LOCK TABLES `quiz_answer` WRITE;
/*!40000 ALTER TABLE `quiz_answer` DISABLE KEYS */;
/*!40000 ALTER TABLE `quiz_answer` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `quiz_question`
--

DROP TABLE IF EXISTS `quiz_question`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `quiz_question` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '妫版娲癐D',
  `quiz_id` bigint NOT NULL COMMENT '濞村鐛橧D',
  `question_type` tinyint NOT NULL COMMENT '妫版娲扮猾璇茬€? 1-閸楁洟鈧?2-婢舵岸鈧?3-閸掋倖鏌?,
  `question_text` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '妫版娲伴崘鍛啇',
  `options` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci COMMENT '闁銆?JSON閺嶇厧绱? [{"key":"A","value":"闁銆嶉崘鍛啇"},...])',
  `answer` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '濮濓絿鈥樼粵鏃€顢?,
  `score` int DEFAULT '0' COMMENT '閸掑棗鈧?,
  `explanation` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci COMMENT '缁涙梹顢嶇憴锝嗙€?,
  `order_num` int DEFAULT '0' COMMENT '閺勫墽銇氭い鍝勭碍',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '閸掓稑缂撻弮鍫曟？',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `quiz_id` (`quiz_id`) USING BTREE,
  CONSTRAINT `quiz_question_ibfk_1` FOREIGN KEY (`quiz_id`) REFERENCES `quiz` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='濞村鐛欐０妯兼窗鐞?;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `quiz_question`
--

LOCK TABLES `quiz_question` WRITE;
/*!40000 ALTER TABLE `quiz_question` DISABLE KEYS */;
/*!40000 ALTER TABLE `quiz_question` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `quiz_record`
--

DROP TABLE IF EXISTS `quiz_record`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `quiz_record` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '鐠佹澘缍岻D',
  `user_id` bigint NOT NULL COMMENT '閻劍鍩汭D',
  `quiz_id` bigint NOT NULL COMMENT '濞村鐛橧D',
  `score` int DEFAULT '0' COMMENT '瀵版鍨?,
  `total_score` int DEFAULT '0' COMMENT '閹鍨?,
  `correct_count` int DEFAULT '0' COMMENT '濮濓絿鈥樻０妯绘殶',
  `total_count` int DEFAULT '0' COMMENT '閹顣介弫?,
  `duration` int DEFAULT '0' COMMENT '閻劍妞?缁?',
  `submit_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '閹绘劒姘﹂弮鍫曟？',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `user_id` (`user_id`) USING BTREE,
  KEY `quiz_id` (`quiz_id`) USING BTREE,
  CONSTRAINT `quiz_record_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `quiz_record_ibfk_2` FOREIGN KEY (`quiz_id`) REFERENCES `quiz` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='濞村鐛欑拋鏉跨秿鐞?;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `quiz_record`
--

LOCK TABLES `quiz_record` WRITE;
/*!40000 ALTER TABLE `quiz_record` DISABLE KEYS */;
/*!40000 ALTER TABLE `quiz_record` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `resource`
--

DROP TABLE IF EXISTS `resource`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `resource` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '鐠у嫭绨甀D',
  `category_id` bigint DEFAULT NULL COMMENT '閸掑棛琚獻D',
  `title` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '鐠у嫭绨弽鍥暯',
  `description` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '鐠у嫭绨幓蹇氬牚',
  `file_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '閸樼喎顫愰弬鍥︽閸?,
  `file_path` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '閺傚洣娆㈢€涙ê鍋嶇捄顖氱窞',
  `file_size` bigint DEFAULT NULL COMMENT '閺傚洣娆㈡径褍鐨?鐎涙濡?',
  `file_type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '閺傚洣娆㈢猾璇茬€?,
  `download_count` int DEFAULT '0' COMMENT '娑撳娴囧▎鈩冩殶',
  `status` tinyint DEFAULT '1' COMMENT '閻樿埖鈧? 0-缁備胶鏁?1-閸氼垳鏁?,
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '閸掓稑缂撻弮鍫曟？',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '閺囧瓨鏌婇弮鍫曟？',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `category_id` (`category_id`) USING BTREE,
  CONSTRAINT `resource_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `resource_category` (`id`) ON DELETE SET NULL ON UPDATE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='鐠у嫭绨悰?;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `resource`
--

LOCK TABLES `resource` WRITE;
/*!40000 ALTER TABLE `resource` DISABLE KEYS */;
/*!40000 ALTER TABLE `resource` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `resource_category`
--

DROP TABLE IF EXISTS `resource_category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `resource_category` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '閸掑棛琚獻D',
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '閸掑棛琚崥宥囆?,
  `description` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '閸掑棛琚幓蹇氬牚',
  `order_num` int DEFAULT '0' COMMENT '閺勫墽銇氭い鍝勭碍',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '閸掓稑缂撻弮鍫曟？',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='鐠у嫭绨崚鍡欒鐞?;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `resource_category`
--

LOCK TABLES `resource_category` WRITE;
/*!40000 ALTER TABLE `resource_category` DISABLE KEYS */;
INSERT INTO `resource_category` VALUES (1,'PPT鐠囧彞娆?,'鐠囧墽鈻糚PT鐠囧彞娆㈢挧鍕爱',1,'2026-04-01 22:35:54'),(2,'PDF閺傚洦銆?,'PDF閺嶇厧绱￠弬鍥ㄣ€傜挧鍕爱',2,'2026-04-01 22:35:54'),(3,'閺佺増宓侀梿?,'鐎圭偤鐛欓弫鐗堝祦闂?,3,'2026-04-01 22:35:54'),(4,'娴狅絿鐖滅粈杞扮伐','鐠囧墽鈻奸惄绋垮彠娴狅絿鐖滅粈杞扮伐',4,'2026-04-01 22:35:54'),(5,'閸忔湹绮挧鍕爱','閸忔湹绮€涳缚绡勭挧鍕爱',5,'2026-04-01 22:35:54');
/*!40000 ALTER TABLE `resource_category` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `study_progress`
--

DROP TABLE IF EXISTS `study_progress`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `study_progress` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '鏉╂稑瀹矷D',
  `user_id` bigint NOT NULL COMMENT '閻劍鍩汭D',
  `small_module_id` bigint NOT NULL COMMENT '鐏忓繑膩閸ф“D',
  `knowledge_point_id` bigint DEFAULT NULL COMMENT '閻儴鐦戦悙绗紻',
  `status` tinyint DEFAULT '0' COMMENT '鐎涳缚绡勯悩鑸碘偓? 0-閺堫亜顒?1-鐎涳缚绡勬稉?2-瀹告彃顒?,
  `study_time` int DEFAULT '0' COMMENT '鐎涳缚绡勯弮鍫曟毐(閸掑棝鎸?',
  `last_visit_time` datetime DEFAULT NULL COMMENT '閺堚偓閸氬氦顔栭梻顔芥闂?,
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '閸掓稑缂撻弮鍫曟？',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '閺囧瓨鏌婇弮鍫曟？',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `uk_user_module` (`user_id`,`small_module_id`) USING BTREE,
  KEY `small_module_id` (`small_module_id`) USING BTREE,
  CONSTRAINT `study_progress_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `study_progress_ibfk_2` FOREIGN KEY (`small_module_id`) REFERENCES `kg_small_module` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='鐎涳缚绡勬潻娑樺鐞?;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `study_progress`
--

LOCK TABLES `study_progress` WRITE;
/*!40000 ALTER TABLE `study_progress` DISABLE KEYS */;
INSERT INTO `study_progress` VALUES (1,2,1,NULL,2,0,'2026-04-03 12:11:57','2026-04-03 12:11:57','2026-04-03 12:11:57'),(2,2,5,NULL,2,0,'2026-04-03 12:12:35','2026-04-03 12:12:35','2026-04-03 12:12:35'),(8,1,1,NULL,2,30,'2026-04-22 22:26:43','2026-04-22 22:26:43','2026-04-22 22:26:43'),(9,1,2,NULL,2,25,'2026-04-22 22:26:43','2026-04-22 22:26:43','2026-04-22 22:26:43'),(10,1,3,NULL,2,40,'2026-04-22 22:26:43','2026-04-22 22:26:43','2026-04-22 22:26:43'),(11,1,4,NULL,1,35,'2026-04-22 22:26:43','2026-04-22 22:26:43','2026-04-22 22:26:43'),(12,1,5,NULL,1,20,'2026-04-22 22:26:43','2026-04-22 22:26:43','2026-04-22 22:26:43');
/*!40000 ALTER TABLE `study_progress` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tech_article`
--

DROP TABLE IF EXISTS `tech_article`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tech_article` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '閺嶅洭顣?,
  `summary` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci COMMENT '閹芥顩?,
  `content` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci COMMENT '閸愬懎顔?,
  `cover_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '鐏忎線娼伴崶缍癛L',
  `category` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '閸掑棛琚敍娆癐閹垛偓閺堫垬鈧竸I鎼存梻鏁ら妴涓処閻梻鈹掗妴浣筋攽娑撴艾濮╅幀浣虹搼',
  `tags` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '閺嶅洨顒?,
  `source` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '閺夈儲绨?,
  `source_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '閸樼喐鏋冮柧鐐复',
  `author` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '娴ｆ粏鈧?,
  `user_id` bigint DEFAULT NULL COMMENT '閸欐垵绔烽悽銊﹀煕ID',
  `view_count` int DEFAULT '0' COMMENT '濞村繗顫嶅▎鈩冩殶',
  `like_count` int DEFAULT '0' COMMENT '閻愮绂愰弫?,
  `comment_count` int DEFAULT '0' COMMENT '鐠囧嫯顔戦弫?,
  `status` tinyint DEFAULT '0' COMMENT '閻樿埖鈧緤绱?-瀵板懎顓搁弽闈╃礉1-瀹告彃褰傜敮鍐跨礉2-瀹稿弶瀚嗙紒婵撶礉3-瀹歌弓绗呴弸?,
  `is_original` tinyint DEFAULT '0' COMMENT '閺勵垰鎯侀崢鐔峰灡閿?-鏉烆剝娴囬敍?-閸樼喎鍨?,
  `is_top` tinyint DEFAULT '0' COMMENT '閺勵垰鎯佺純顕€銆?,
  `reward_points` int DEFAULT '0' COMMENT '婵傛牕濮崇粔顖氬瀻',
  `reject_reason` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '閹锋帞绮烽崢鐔锋礈',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `publish_time` datetime DEFAULT NULL COMMENT '閸欐垵绔烽弮鍫曟？',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_status` (`status`) USING BTREE,
  KEY `idx_category` (`category`) USING BTREE,
  KEY `idx_user` (`user_id`) USING BTREE,
  KEY `idx_publish_time` (`publish_time`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='閸撳秵閮ㄩ幎鈧張顖涙瀮缁旂姾銆?;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tech_article`
--

LOCK TABLES `tech_article` WRITE;
/*!40000 ALTER TABLE `tech_article` DISABLE KEYS */;
INSERT INTO `tech_article` VALUES (1,'GPT-4o閸欐垵绔烽敍姘樋濡剝鈧竸I閻ㄥ嫭鏌婄粣浣虹壃','OpenAI閸欐垵绔稧PT-4o閿涘苯鐤勯悳鐗堟瀮閺堫兙鈧礁娴橀崓蹇嬧偓渚€鐓舵０鎴犳畱缂佺喍绔存径鍕倞閿涘苯鎼锋惔鏃堚偓鐔峰婢堆冪畽閹绘劕宕岄妴?,'OpenAI閸欐垵绔锋禍鍡樻付閺傛壆娈慓PT-4o濡€崇€烽敍宀冪箹閺勵垯绔存稉顏勫徔閺堝娼婚崨鑺モ偓褎鍓版稊澶屾畱婢舵碍膩閹竸I濡€崇€烽妴淇搉\n## 娑撴槒顩﹂悧鍦仯\n\n1. **婢舵碍膩閹胶绮烘稉鈧径鍕倞**閿涙PT-4o閸欘垯浜掗崥灞炬婢跺嫮鎮婇弬鍥ㄦ拱閵嗕礁娴橀崓蹇撴嫲闂婃娊顣舵潏鎾冲弳閿涘本妫ら棁鈧径姘嚋濡€崇€烽崡蹇庣稊閵嗕繐n\n2. **閸濆秴绨查柅鐔峰閹绘劕宕?*閿涙氨娴夊В鎿T-4閿涘苯鎼锋惔鏃堚偓鐔峰閹绘劕宕屾禍?-3閸婂稄绱濋幒銉ㄧ箮娴滆櫣琚€电鐦介惃鍕Ν婵傚繈鈧繐n\n3. **閹存劖婀伴梽宥勭秵**閿涙PI鐠嬪啰鏁ら幋鎰拱闂勫秳缍嗘禍?0%閿涘奔濞囧妤佹纯婢舵艾绱戦崣鎴ｂ偓鍛讲娴犮儰濞囬悽銊ｂ偓淇搉\n## 鎼存梻鏁ら崜宥嗘珯\n\nGPT-4o閻ㄥ嫬褰傜敮鍐ㄧ殺閹恒劌濮〢I閸︺劌顓归張宥冣偓浣规殌閼插眰鈧礁灏伴悿妤冪搼妫板棗鐓欓惃鍕安閻㈩煉绱濋悧鐟板焼閺勵垶娓剁憰浣哥杽閺冩湹姘︽禍鎺旀畱閸︾儤娅欓妴?,NULL,'AI閹垛偓閺?,'GPT,OpenAI,婢舵碍膩閹?,'OpenAI鐎规缍?,NULL,'AI缂傛牞绶柈?,NULL,0,2,0,1,0,1,10,NULL,'2026-04-20 22:14:56','2026-04-22 18:36:57','2026-04-20 22:14:56'),(2,'Claude 3.5 Sonnet閿涙nthropic閻ㄥ嫭鏌婃稉鈧禒顤嘔閸斺晜澧?,'Anthropic閸欐垵绔稢laude 3.5 Sonnet閿涘苯婀幒銊ф倞閼宠棄濮忛崪灞煎敩閻胶鏁撻幋鎰煙闂堛垼銆冮悳棰佺喘瀵倶鈧?,'Anthropic閸欐垵绔锋禍鍜發aude 3.5 Sonnet閿涘矁绻栭弰鐤宭aude缁鍨稉顓熸付閸忓牐绻橀惃鍕侀崹瀣ㄢ偓淇搉\n## 閹嗗厴鐎佃鐦甛n\n閸︺劌顦挎い鐟扮唨閸戝棙绁寸拠鏇氳厬閿涘瓔laude 3.5 Sonnet鐞涖劎骞囬崙楦垮閿涙瓡n- 娴狅絿鐖滈悽鐔稿灇閿涙俺绉存潻鍢扨T-4\n- 閺佹澘顒熼幒銊ф倞閿涙碍甯存潻鎴滄眽缁绗撶€硅埖鎸夐獮鐮沶- 闂€鎸庢瀮閺堫剛鎮婄憴锝忕窗閺€顖涘瘮200K娑撳﹣绗呴弬鍢皀\n## 鐎瑰鍙忛悧瑙勨偓顪\nClaude 3.5 Sonnet缂佈勫娴滃挜nthropic娑撯偓鐠愵垳娈戠€瑰鍙忛悶鍡楀悍閿涘苯鍙块張澶嬫纯瀵櫣娈戦幏鎺旂卜閺堝顔婄拠閿嬬湴閻ㄥ嫯鍏橀崝娑栤偓?,NULL,'AI閹垛偓閺?,'Claude,Anthropic,婢堆勀侀崹?,'Anthropic鐎规缍?,NULL,'AI缂傛牞绶柈?,NULL,0,0,0,1,0,0,10,NULL,'2026-04-20 22:14:56','2026-04-20 22:14:56','2026-04-20 22:14:56'),(3,'Sora閿涙瓌penAI閻ㄥ嫯顫嬫０鎴犳晸閹存劙娼婚崨?,'OpenAI閸欐垵绔稴ora鐟欏棝顣堕悽鐔稿灇濡€崇€烽敍灞藉讲娴犮儲鐗撮幑顔芥瀮閺堫剛鏁撻幋鎰版毐鏉?0缁夋帞娈戞妯垮窛闁插繗顫嬫０鎴欌偓?,'OpenAI閸欐垵绔锋禍鍝爋ra閿涘矁绻栭弰顖欑娑擃亪娼婚崨鑺モ偓褏娈戦弬鍥ㄦ拱閸掓媽顫嬫０鎴犳晸閹存劖膩閸ㄥ鈧繐n\n## 閹垛偓閺堫垳澹掗悙绛\n1. **闂€鑳潒妫版垹鏁撻幋?*閿涙艾褰叉禒銉ф晸閹存劙鏆辨潏?0缁夋帞娈戠憴鍡涱暥閿涘矁绻欑搾鍛箛閺堝膩閸ㄥ鈧繐n\n2. **妤傛ê鍨庢潏銊у芳**閿涙碍鏁幐?080p閸掑棜椴搁悳鍥翻閸戞亽鈧繐n\n3. **閻椻晝鎮婃稉鈧懛瀛樷偓?*閿涙氨鏁撻幋鎰畱鐟欏棝顣堕崗閿嬫箒鏉堝啫銈介惃鍕⒖閻炲棔绔撮懛瀛樷偓褋鈧繐n\n## 鎼存梻鏁ら崷鐑樻珯\n\n- 瑜拌精顫嬮崚鏈电稊\n- 楠炲灝鎲￠崚娑欏壈\n- 閺佹瑨鍋涢崺纭咁唲\n- 濞撳憡鍨欏鈧崣?,NULL,'AI鎼存梻鏁?,'Sora,OpenAI,鐟欏棝顣堕悽鐔稿灇,AIGC','OpenAI鐎规缍?,NULL,'AI缂傛牞绶柈?,NULL,0,0,0,1,0,0,10,NULL,'2026-04-20 22:14:56','2026-04-20 22:14:56','2026-04-20 22:14:56'),(4,'AI Agent閿涙矮姹夊銉︽閼崇晫娈戞稉瀣╃娑擃亜澧犲▽?,'AI Agent閹存劒璐?024楠炲瓨娓堕悜顓㈡，閻ㄥ嚈I閻梻鈹掗弬鐟版倻閿涘苯鎮囨径褍鍙曢崣鍝ユ倣缁惧嘲绔风仦鈧妴?,'AI Agent閿涘牅姹夊銉︽閼虫垝鍞悶鍡礆濮濓絽婀幋鎰礋AI妫板棗鐓欓惃鍕瑓娑撯偓娑擃亪鍣告径褏鐛婇惍娣偓淇搉\n## 娴犫偓娑斿牊妲窤I Agent\n\nAI Agent閺勵垱瀵氶懗钘夘檮閼奉亙瀵岄幇鐔虹叀閻滎垰顣ㄩ妴浣镐粵閸戝搫鍠呯粵鏍ц嫙閹笛嗩攽鐞涘苯濮╅惃鍑橧缁崵绮洪妴淇搉\n## 娑撴槒顩︽潻娑樼潔\n\n1. **AutoGPT**閿涙俺鍤滄稉璁虫崲閸斅ゎ潐閸掓帒鎷伴幍褑顢慭n2. **AgentGPT**閿涙碍绁荤憴鍫濇珤娑擃叀绻嶇悰宀€娈慉I娴狅絿鎮奬n3. **BabyAGI**閿涙矮鎹㈤崝锟犫攳閸斻劎娈戦懛顏冨瘜娴狅絿鎮奬n\n## 閹告垶鍨稉搴㈡簚闁槹n\n- 闂€鎸庢埂鐠佹澘绻傞崪宀冾潐閸掓帟鍏橀崝娌憂- 瀹搞儱鍙挎担璺ㄦ暏閸滃瓑PI鐠嬪啰鏁n- 鐎瑰鍙忛幀褍鎷伴崣顖涘付閹?,NULL,'AI閻梻鈹?,'AI Agent,AutoGPT,閼奉亙瀵孉I','AI缁夋垶濡х拠鍕啈',NULL,'AI缂傛牞绶柈?,NULL,0,0,0,1,0,0,10,NULL,'2026-04-20 22:14:56','2026-04-20 22:14:56','2026-04-20 22:14:56'),(5,'RAG閹垛偓閺堫垽绱扮拋鈺併亣濡€崇€烽幏銉︽箒鐎圭偞妞傞惌銉ㄧ槕','RAG閿涘牊顥呯槐銏狀杻瀵櫣鏁撻幋鎰剁礆閹垛偓閺堫垱鍨氭稉楦啃掗崘鍐层亣濡€崇€烽惌銉ㄧ槕閺囧瓨鏌婇梻顕€顣介惃鍕瘜濞翠焦鏌熷鍫涒偓?,'RAG閿涘湩etrieval-Augmented Generation閿涘濡ч張顖涱劀閸︺劍鏁奸崣妯恒亣濡€崇€烽惃鍕安閻劍鏌熷蹇嬧偓淇搉\n## RAG閸樼喓鎮奬n\nRAG缂佹挸鎮庢禍鍡曚繆閹垱顥呯槐銏犳嫲閺傚洦婀伴悽鐔稿灇閿涙瓡n1. 閻劍鍩涢幓鎰版６閺冭绱濋崗鍫滅矤閻儴鐦戞惔鎾搭梾缁便垻娴夐崗铏瀮濡楊枹n2. 鐏忓棙顥呯槐銏㈢波閺嬫粈缍旀稉杞扮瑐娑撳鏋冩潏鎾冲弳婢堆勀侀崹濯唍3. 婢堆勀侀崹瀣唨娴滃簼绗傛稉瀣瀮閻㈢喐鍨氶崶鐐电摕\n\n## 閹垛偓閺堫垱鐖n\n- 閸氭垿鍣洪弫鐗堝祦鎼存搫绱癙inecone閵嗕府ilvus閵嗕竼hroma\n- Embedding濡€崇€烽敍姝刾enAI閵嗕竻GE\n- 濡楀棙鐏﹂敍姝€angChain閵嗕俯lamaIndex\n\n## 鎼存梻鏁ら崷鐑樻珯\n\n- 娴间椒绗熼惌銉ㄧ槕鎼存捇妫剁粵鎿籲- 閺呴缚鍏樼€广垺婀嘰n- 閺傚洦銆傞崚鍡樼€?,NULL,'AI閹垛偓閺?,'RAG,閸氭垿鍣洪弫鐗堝祦鎼?LangChain','閺堝搫娅掓稊瀣妇',NULL,'AI缂傛牞绶柈?,NULL,0,0,0,1,0,0,10,NULL,'2026-04-20 22:14:56','2026-04-20 22:14:56','2026-04-20 22:14:56');
/*!40000 ALTER TABLE `tech_article` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tech_comment`
--

DROP TABLE IF EXISTS `tech_comment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tech_comment` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `article_id` bigint NOT NULL COMMENT '閺傚洨鐝稩D',
  `user_id` bigint NOT NULL COMMENT '鐠囧嫯顔戦悽銊﹀煕ID',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '鐠囧嫯顔戦崘鍛啇',
  `parent_id` bigint DEFAULT '0' COMMENT '閻栨儼鐦庣拋绡扗',
  `like_count` int DEFAULT '0' COMMENT '閻愮绂愰弫?,
  `status` tinyint DEFAULT '1' COMMENT '閻樿埖鈧緤绱?-閸掔娀娅庨敍?-濮濓絽鐖?,
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_article` (`article_id`) USING BTREE,
  KEY `idx_user` (`user_id`) USING BTREE,
  KEY `idx_parent` (`parent_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='閹垛偓閺堫垱鏋冪粩鐘虹槑鐠侀缚銆?;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tech_comment`
--

LOCK TABLES `tech_comment` WRITE;
/*!40000 ALTER TABLE `tech_comment` DISABLE KEYS */;
/*!40000 ALTER TABLE `tech_comment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tech_like`
--

DROP TABLE IF EXISTS `tech_like`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tech_like` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `article_id` bigint NOT NULL COMMENT '閺傚洨鐝稩D',
  `user_id` bigint NOT NULL COMMENT '閻劍鍩汭D',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `uk_article_user` (`article_id`,`user_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='閺傚洨鐝烽悙纭呯鐠佹澘缍嶇悰?;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tech_like`
--

LOCK TABLES `tech_like` WRITE;
/*!40000 ALTER TABLE `tech_like` DISABLE KEYS */;
/*!40000 ALTER TABLE `tech_like` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `test_answer`
--

DROP TABLE IF EXISTS `test_answer`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `test_answer` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `paper_id` bigint NOT NULL COMMENT '鐠囨洖宓嶪D',
  `question_id` bigint NOT NULL COMMENT '妫版娲癐D',
  `user_answer` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci COMMENT '閻劍鍩涚粵鏃€顢?,
  `is_correct` tinyint DEFAULT NULL COMMENT '閺勵垰鎯佸锝団€? 0-闁挎瑨顕? 1-濮濓絿鈥?,
  `earned_score` decimal(5,2) DEFAULT NULL COMMENT '瀵版鍨?,
  `comment` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci COMMENT '閹佃鏁?缁犫偓缁涙棃顣介悽?',
  `answer_time` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_paper` (`paper_id`) USING BTREE,
  KEY `idx_question` (`question_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=148 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='濞村鐦粵鏃€顢嶇悰?;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `test_answer`
--

LOCK TABLES `test_answer` WRITE;
/*!40000 ALTER TABLE `test_answer` DISABLE KEYS */;
INSERT INTO `test_answer` VALUES (1,1,2,NULL,NULL,0.00,NULL,'2026-04-20 23:01:34'),(2,1,9,NULL,NULL,0.00,NULL,'2026-04-20 23:01:34'),(3,1,4,NULL,NULL,0.00,NULL,'2026-04-20 23:01:34'),(4,1,8,NULL,NULL,0.00,NULL,'2026-04-20 23:01:34'),(5,1,65,NULL,NULL,0.00,NULL,'2026-04-20 23:01:34'),(6,1,5,NULL,NULL,0.00,NULL,'2026-04-20 23:01:34'),(7,1,1,NULL,NULL,0.00,NULL,'2026-04-20 23:01:34'),(8,1,7,NULL,NULL,0.00,NULL,'2026-04-20 23:01:34'),(9,1,3,NULL,NULL,0.00,NULL,'2026-04-20 23:01:34'),(10,1,6,NULL,NULL,0.00,NULL,'2026-04-20 23:01:34'),(11,1,19,NULL,NULL,0.00,NULL,'2026-04-20 23:01:34'),(12,1,13,NULL,NULL,0.00,NULL,'2026-04-20 23:01:34'),(13,1,17,NULL,NULL,0.00,NULL,'2026-04-20 23:01:34'),(14,1,18,NULL,NULL,0.00,NULL,'2026-04-20 23:01:34'),(15,1,12,NULL,NULL,0.00,NULL,'2026-04-20 23:01:34'),(16,1,20,NULL,NULL,0.00,NULL,'2026-04-20 23:01:34'),(17,1,14,NULL,NULL,0.00,NULL,'2026-04-20 23:01:34'),(18,1,64,NULL,NULL,0.00,NULL,'2026-04-20 23:01:34'),(19,1,15,NULL,NULL,0.00,NULL,'2026-04-20 23:01:34'),(20,1,11,NULL,NULL,0.00,NULL,'2026-04-20 23:01:34'),(21,1,21,NULL,NULL,0.00,NULL,'2026-04-20 23:01:34'),(22,2,4,NULL,0,0.00,NULL,'2026-04-20 23:13:17'),(23,2,65,NULL,0,0.00,NULL,'2026-04-20 23:13:17'),(24,2,10,NULL,0,0.00,NULL,'2026-04-20 23:13:17'),(25,2,5,NULL,0,0.00,NULL,'2026-04-20 23:13:17'),(26,2,9,NULL,0,0.00,NULL,'2026-04-20 23:13:17'),(27,2,1,NULL,0,0.00,NULL,'2026-04-20 23:13:17'),(28,2,3,NULL,0,0.00,NULL,'2026-04-20 23:13:17'),(29,2,7,NULL,0,0.00,NULL,'2026-04-20 23:13:17'),(30,2,6,NULL,0,0.00,NULL,'2026-04-20 23:13:17'),(31,2,8,NULL,0,0.00,NULL,'2026-04-20 23:13:17'),(32,2,18,NULL,0,0.00,NULL,'2026-04-20 23:13:17'),(33,2,16,NULL,0,0.00,NULL,'2026-04-20 23:13:17'),(34,2,11,NULL,0,0.00,NULL,'2026-04-20 23:13:17'),(35,2,19,NULL,0,0.00,NULL,'2026-04-20 23:13:17'),(36,2,17,NULL,0,0.00,NULL,'2026-04-20 23:13:17'),(37,2,64,NULL,0,0.00,NULL,'2026-04-20 23:13:17'),(38,2,12,NULL,0,0.00,NULL,'2026-04-20 23:13:17'),(39,2,14,NULL,0,0.00,NULL,'2026-04-20 23:13:17'),(40,2,20,NULL,0,0.00,NULL,'2026-04-20 23:13:17'),(41,2,15,NULL,0,0.00,NULL,'2026-04-20 23:13:17'),(42,2,21,NULL,NULL,0.00,NULL,'2026-04-20 23:13:17'),(43,3,3,NULL,0,0.00,NULL,'2026-04-20 23:16:18'),(44,3,7,NULL,0,0.00,NULL,'2026-04-20 23:16:18'),(45,3,6,NULL,0,0.00,NULL,'2026-04-20 23:16:18'),(46,3,2,NULL,0,0.00,NULL,'2026-04-20 23:16:18'),(47,3,5,NULL,0,0.00,NULL,'2026-04-20 23:16:18'),(48,3,1,NULL,0,0.00,NULL,'2026-04-20 23:16:18'),(49,3,4,NULL,0,0.00,NULL,'2026-04-20 23:16:18'),(50,3,10,NULL,0,0.00,NULL,'2026-04-20 23:16:18'),(51,3,65,NULL,0,0.00,NULL,'2026-04-20 23:16:18'),(52,3,9,NULL,0,0.00,NULL,'2026-04-20 23:16:18'),(53,3,16,NULL,0,0.00,NULL,'2026-04-20 23:16:18'),(54,3,64,NULL,0,0.00,NULL,'2026-04-20 23:16:18'),(55,3,11,NULL,0,0.00,NULL,'2026-04-20 23:16:18'),(56,3,14,NULL,0,0.00,NULL,'2026-04-20 23:16:18'),(57,3,15,NULL,0,0.00,NULL,'2026-04-20 23:16:18'),(58,3,20,NULL,0,0.00,NULL,'2026-04-20 23:16:18'),(59,3,17,NULL,0,0.00,NULL,'2026-04-20 23:16:18'),(60,3,13,NULL,0,0.00,NULL,'2026-04-20 23:16:18'),(61,3,19,NULL,0,0.00,NULL,'2026-04-20 23:16:18'),(62,3,18,NULL,0,0.00,NULL,'2026-04-20 23:16:18'),(63,3,21,NULL,NULL,0.00,NULL,'2026-04-20 23:16:18'),(64,4,9,NULL,NULL,0.00,NULL,'2026-04-20 23:27:39'),(65,4,6,NULL,NULL,0.00,NULL,'2026-04-20 23:27:39'),(66,4,8,NULL,NULL,0.00,NULL,'2026-04-20 23:27:39'),(67,4,4,NULL,NULL,0.00,NULL,'2026-04-20 23:27:39'),(68,4,2,NULL,NULL,0.00,NULL,'2026-04-20 23:27:39'),(69,4,3,NULL,NULL,0.00,NULL,'2026-04-20 23:27:39'),(70,4,65,NULL,NULL,0.00,NULL,'2026-04-20 23:27:39'),(71,4,1,NULL,NULL,0.00,NULL,'2026-04-20 23:27:39'),(72,4,7,NULL,NULL,0.00,NULL,'2026-04-20 23:27:39'),(73,4,10,NULL,NULL,0.00,NULL,'2026-04-20 23:27:39'),(74,4,14,NULL,NULL,0.00,NULL,'2026-04-20 23:27:39'),(75,4,18,NULL,NULL,0.00,NULL,'2026-04-20 23:27:39'),(76,4,12,NULL,NULL,0.00,NULL,'2026-04-20 23:27:39'),(77,4,13,NULL,NULL,0.00,NULL,'2026-04-20 23:27:39'),(78,4,16,NULL,NULL,0.00,NULL,'2026-04-20 23:27:39'),(79,4,20,NULL,NULL,0.00,NULL,'2026-04-20 23:27:39'),(80,4,17,NULL,NULL,0.00,NULL,'2026-04-20 23:27:39'),(81,4,19,NULL,NULL,0.00,NULL,'2026-04-20 23:27:39'),(82,4,15,NULL,NULL,0.00,NULL,'2026-04-20 23:27:39'),(83,4,64,NULL,NULL,0.00,NULL,'2026-04-20 23:27:39'),(84,4,21,NULL,NULL,0.00,NULL,'2026-04-20 23:27:39'),(85,5,10,'A',0,0.00,NULL,'2026-04-20 23:30:02'),(86,5,7,'A',0,0.00,NULL,'2026-04-20 23:30:02'),(87,5,4,'A',0,0.00,NULL,'2026-04-20 23:30:02'),(88,5,8,'A',0,0.00,NULL,'2026-04-20 23:30:02'),(89,5,6,'A',0,0.00,NULL,'2026-04-20 23:30:02'),(90,5,2,'B',0,0.00,NULL,'2026-04-20 23:30:02'),(91,5,9,'C',0,0.00,NULL,'2026-04-20 23:30:02'),(92,5,5,'C',0,0.00,NULL,'2026-04-20 23:30:02'),(93,5,3,'C',0,0.00,NULL,'2026-04-20 23:30:02'),(94,5,1,'C',0,0.00,NULL,'2026-04-20 23:30:02'),(95,5,19,'濮濓絿鈥?,0,0.00,NULL,'2026-04-20 23:30:02'),(96,5,12,'濮濓絿鈥?,0,0.00,NULL,'2026-04-20 23:30:02'),(97,5,17,'濮濓絿鈥?,1,5.00,NULL,'2026-04-20 23:30:02'),(98,5,13,'濮濓絿鈥?,1,5.00,NULL,'2026-04-20 23:30:02'),(99,5,11,'濮濓絿鈥?,1,5.00,NULL,'2026-04-20 23:30:02'),(100,5,16,'濮濓絿鈥?,1,5.00,NULL,'2026-04-20 23:30:02'),(101,5,20,'濮濓絿鈥?,1,5.00,NULL,'2026-04-20 23:30:02'),(102,5,14,'濮濓絿鈥?,1,5.00,NULL,'2026-04-20 23:30:02'),(103,5,18,'濮濓絿鈥?,1,5.00,NULL,'2026-04-20 23:30:02'),(104,5,15,'闁挎瑨顕?,1,5.00,NULL,'2026-04-20 23:30:02'),(105,5,21,'aaa',NULL,0.00,NULL,'2026-04-20 23:30:02'),(106,6,22,'A',0,0.00,NULL,'2026-04-21 16:04:51'),(107,6,31,'A',0,0.00,NULL,'2026-04-21 16:04:51'),(108,6,24,'C',0,0.00,NULL,'2026-04-21 16:04:51'),(109,6,26,'C',1,10.00,NULL,'2026-04-21 16:04:51'),(110,6,25,'C',0,0.00,NULL,'2026-04-21 16:04:51'),(111,6,28,'A',1,10.00,NULL,'2026-04-21 16:04:51'),(112,6,30,'B',0,0.00,NULL,'2026-04-21 16:04:51'),(113,6,27,'B',1,10.00,NULL,'2026-04-21 16:04:51'),(114,6,29,'B',1,10.00,NULL,'2026-04-21 16:04:51'),(115,6,23,'C',0,0.00,NULL,'2026-04-21 16:04:51'),(116,6,32,'濮濓絿鈥?,1,5.00,NULL,'2026-04-21 16:04:51'),(117,6,39,'濮濓絿鈥?,1,5.00,NULL,'2026-04-21 16:04:51'),(118,6,40,'濮濓絿鈥?,1,5.00,NULL,'2026-04-21 16:04:51'),(119,6,38,'濮濓絿鈥?,0,0.00,NULL,'2026-04-21 16:04:51'),(120,6,33,'濮濓絿鈥?,0,0.00,NULL,'2026-04-21 16:04:51'),(121,6,41,'濮濓絿鈥?,1,5.00,NULL,'2026-04-21 16:04:51'),(122,6,36,'濮濓絿鈥?,0,0.00,NULL,'2026-04-21 16:04:51'),(123,6,34,'濮濓絿鈥?,1,5.00,NULL,'2026-04-21 16:04:51'),(124,6,35,'濮濓絿鈥?,0,0.00,NULL,'2026-04-21 16:04:51'),(125,6,37,'濮濓絿鈥?,1,5.00,NULL,'2026-04-21 16:04:51'),(126,6,42,'def min_max_normalize(data):\n    \"\"\"\n    鐎甸€涚缂佹潙鍨悰銊ㄧ箻鐞涘本娓剁亸?閺堚偓婢堆冪秺娑撯偓閸栨牕顦╅悶鍡礉鐏忓棙鏆熼幑顔剧級閺€鎯у煂 [0, 1] 閸栨椽妫縗n    \n    閸欏倹鏆?\n        data (list): 閸樼喎顫愰弫鏉库偓鐓庡灙鐞涱煉绱欓弨顖涘瘮閺佸瓨鏆熼妴浣硅癁閻愯鏆熼敍濉    \n    鏉╂柨娲?\n        list: 瑜版帊绔撮崠鏍ф倵閻ㄥ嫬鍨悰鈺榥    \"\"\"\n    # 閼惧嘲褰囬弫鐗堝祦閻ㄥ嫭娓舵径褍鈧厧鎷伴張鈧亸蹇撯偓绯猲    min_val = min(data)\n    max_val = max(data)\n    \n    # 鏉堝湱鏅径鍕倞閿涙艾顩ч弸婊勫閺堝鏆熼幑顕€鍏橀惄绋挎倱閿涘矂浼╅崗宥夋珟娴?\n    if max_val == min_val:\n        return [0.0 for _ in data]\n    \n    # 閺嶇绺捐ぐ鎺嶇閸栨牕鍙曞蹇ョ窗x\' = (x - min) / (max - min)\n    normalized_data = [(x - min_val) / (max_val - min_val) for x in data]\n    \n    return normalized_data\n\n\n# 濞村鐦粈杞扮伐\nif __name__ == \"__main__\":\n    # 閸樼喎顫愰弫鐗堝祦閿涘牓鍣虹痪韫瑝娑撯偓閼疯揪绱伴煬顐︾彯cm閵嗕椒缍嬮柌宄ゞ閵嗕礁鍨庨弫鏉垮瀻閿涘　n    original_list = [170, 165, 180, 175, 160]\n    \n    # 鐠嬪啰鏁よぐ鎺嶇閸栨牕鍤遍弫鐧╪    normalized_list = min_max_normalize(original_list)\n    \n    # 閹垫挸宓冪紒鎾寸亯\n    print(\"閸樼喎顫愰弫鐗堝祦:\", original_list)\n    print(\"瑜版帊绔撮崠鏍ф倵閺佺増宓?\", [round(num, 4) for num in normalized_list])\n瑜版帊绔撮崠鏍ㄦЦ閺佺増宓佹０鍕槱閻炲棛娈戦弽绋跨妇濮濄儵顎冮敍灞剧壋韫囧啩缍旈悽銊︽Ц濞戝牓娅庨弫鐗堝祦閻ㄥ嫰鍣虹痪璇х礄閸楁洑缍呴敍澶婃嫲閺佹澘鈧壈瀵栭崶鏉戞▕瀵倸顕Ο鈥崇€?/ 鐠侊紕鐣婚惃鍕閸濆稄绱濋崗铚傜秼娴ｆ粎鏁ら敍姝昻缂佺喍绔撮弫鐗堝祦鐏忓搫瀹砛n娑撳秴鎮撻悧鐟扮窙閻ㄥ嫬宕熸担?/ 閼煎啫娲垮顔肩磽閺嬩礁銇囬敍鍫熺槷婵″倽闊╂?160-180cm閵嗕椒缍嬮柌?50-100kg閵嗕焦鏁归崗?1000-10000 閸忓喛绱氶敍宀€娲块幒銉吀缁犳ぞ绱扮€佃壈鍤ч弫鏉库偓鐓庛亣閻ㄥ嫮澹掑浣峰瘜鐎佃偐绮ㄩ弸婊愮礉瑜版帊绔撮崠鏍ф倵閹碘偓閺堝鏆熼幑顕€鍏橀崷銊ユ倱娑撯偓閸栨椽妫块妴淇搉閹绘劕宕岄張鍝勬珤鐎涳缚绡勫Ο鈥崇€烽幀褑鍏榎n鐎佃顫惔锔跨瑓闂勫秶鐣诲▔鏇礄缁炬寧鈧冩礀瑜版帇鈧線鈧槒绶崶鐐茬秺閵嗕胶顨ｇ紒蹇曠秹缂佹粣绱氶妴涓?Means 閼辨氨琚妴涓N 缁涘膩閸ㄥ绱濊ぐ鎺嶇閸栨牞鍏橀崝鐘叉彥閺€鑸垫殐闁喎瀹抽敍宀勪缉閸忓秵膩閸ㄥ绗夐弨鑸垫殐閹存牜绨挎惔锔跨瑓闂勫秲鈧繐n闁灝鍘ら弫鏉库偓鍏煎閸戠n婢堆勬殶閹诡喖鈧厧婀拋锛勭暬娑擃厼褰查懗钘夘嚤閼峰瓨鏆熼崐鍏煎閸戠尨绱濊ぐ鎺嶇閸栨牕鎮楅弫鐗堝祦缂傗晜鏂侀崚?0-1閿涘矁鍏橀張澶嬫櫏闁灝鍘ょ拋锛勭暬闁挎瑨顕ら妴淇搉閺傞€涚┒閺佺増宓佺€佃鐦甛n娑撳秴鎮撶紒鏉戝閻ㄥ嫭鏆熼幑顔肩秺娑撯偓閸栨牕鎮楅敍灞藉讲娴犮儳娲块幒銉︾槷鏉堝啰娴夌€电懓銇囩亸蹇ョ礉閺冪娀娓堕懓鍐閸樼喎顫愰崡鏇氱秴閵嗕繐n',NULL,0.00,NULL,'2026-04-21 16:04:51'),(127,7,8,'A',0,0.00,NULL,'2026-04-22 18:37:03'),(128,7,9,NULL,0,0.00,NULL,'2026-04-22 18:37:03'),(129,7,6,NULL,0,0.00,NULL,'2026-04-22 18:37:03'),(130,7,1,NULL,0,0.00,NULL,'2026-04-22 18:37:03'),(131,7,7,NULL,0,0.00,NULL,'2026-04-22 18:37:03'),(132,7,3,NULL,0,0.00,NULL,'2026-04-22 18:37:03'),(133,7,5,NULL,0,0.00,NULL,'2026-04-22 18:37:03'),(134,7,4,NULL,0,0.00,NULL,'2026-04-22 18:37:03'),(135,7,2,NULL,0,0.00,NULL,'2026-04-22 18:37:03'),(136,7,10,NULL,0,0.00,NULL,'2026-04-22 18:37:03'),(137,7,18,NULL,0,0.00,NULL,'2026-04-22 18:37:03'),(138,7,20,NULL,0,0.00,NULL,'2026-04-22 18:37:03'),(139,7,15,NULL,0,0.00,NULL,'2026-04-22 18:37:03'),(140,7,13,NULL,0,0.00,NULL,'2026-04-22 18:37:03'),(141,7,17,NULL,0,0.00,NULL,'2026-04-22 18:37:03'),(142,7,16,NULL,0,0.00,NULL,'2026-04-22 18:37:04'),(143,7,14,NULL,0,0.00,NULL,'2026-04-22 18:37:04'),(144,7,12,NULL,0,0.00,NULL,'2026-04-22 18:37:04'),(145,7,11,NULL,0,0.00,NULL,'2026-04-22 18:37:04'),(146,7,19,NULL,0,0.00,NULL,'2026-04-22 18:37:04'),(147,7,21,NULL,NULL,0.00,NULL,'2026-04-22 18:37:04');
/*!40000 ALTER TABLE `test_answer` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `test_paper`
--

DROP TABLE IF EXISTS `test_paper`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `test_paper` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL COMMENT '閻劍鍩汭D',
  `category_id` bigint NOT NULL COMMENT '閼宠棄濮忕猾璇插焼ID',
  `paper_no` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '鐠囨洖宓庣紓鏍у娇',
  `total_score` decimal(5,2) DEFAULT NULL COMMENT '閹鍨?,
  `earned_score` decimal(5,2) DEFAULT NULL COMMENT '瀵版鍨?,
  `choice_count` int DEFAULT '10' COMMENT '闁瀚ㄦ０妯绘殶闁?,
  `judge_count` int DEFAULT '10' COMMENT '閸掋倖鏌囨０妯绘殶闁?,
  `essay_count` int DEFAULT '1' COMMENT '缁犫偓缁涙棃顣介弫浼村櫤',
  `status` tinyint DEFAULT '0' COMMENT '閻樿埖鈧? 0-閺堫亜鐣幋? 1-瀹告彃鐣幋? 2-瀹稿弶澹掗弨?,
  `start_time` datetime DEFAULT NULL COMMENT '瀵偓婵妞傞梻?,
  `submit_time` datetime DEFAULT NULL COMMENT '閹绘劒姘﹂弮鍫曟？',
  `duration` int DEFAULT '0' COMMENT '閻劍妞?缁?',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_user` (`user_id`) USING BTREE,
  KEY `idx_category` (`category_id`) USING BTREE,
  KEY `idx_status` (`status`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='濞村鐦拠鏇炲祹鐞?;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `test_paper`
--

LOCK TABLES `test_paper` WRITE;
/*!40000 ALTER TABLE `test_paper` DISABLE KEYS */;
INSERT INTO `test_paper` VALUES (1,4,1,'TEST1776697294857',170.00,0.00,10,10,1,0,'2026-04-20 23:01:35',NULL,0,'2026-04-20 23:01:34','2026-04-20 23:01:34'),(2,4,1,'TEST1776697997049',170.00,0.00,10,10,1,2,'2026-04-20 23:13:17','2026-04-20 23:13:38',20,'2026-04-20 23:13:17','2026-04-20 23:13:17'),(3,4,1,'TEST1776698178492',170.00,0.00,10,10,1,2,'2026-04-20 23:16:18','2026-04-20 23:16:55',36,'2026-04-20 23:16:18','2026-04-20 23:16:18'),(4,4,1,'TEST1776698859669',170.00,0.00,10,10,1,0,'2026-04-20 23:27:40',NULL,0,'2026-04-20 23:27:39','2026-04-20 23:27:39'),(5,4,1,'TEST1776699002667',170.00,40.00,10,10,1,2,'2026-04-20 23:30:03','2026-04-20 23:34:01',238,'2026-04-20 23:30:02','2026-04-20 23:30:02'),(6,4,2,'TEST1776758691316',170.00,70.00,10,10,1,2,'2026-04-21 16:04:51','2026-04-21 16:06:00',68,'2026-04-21 16:04:51','2026-04-21 16:04:51'),(7,3,1,'TEST1776854223940',170.00,0.00,10,10,1,2,'2026-04-22 18:37:04','2026-04-22 18:37:11',7,'2026-04-22 18:37:03','2026-04-22 18:37:04');
/*!40000 ALTER TABLE `test_paper` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user`
--

DROP TABLE IF EXISTS `user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '閻劍鍩汭D',
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '閻劍鍩涢崥?,
  `password` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '鐎靛棛鐖?BCrypt閸旂姴鐦?',
  `email` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '闁喚顔?,
  `avatar` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '婢舵潙鍎歎RL',
  `role` tinyint NOT NULL DEFAULT '0' COMMENT '鐟欐帟澹? 0-鐎涳妇鏁?1-缁狅紕鎮婇崨?,
  `status` tinyint DEFAULT '1' COMMENT '閻樿埖鈧? 0-缁備胶鏁?1-閸氼垳鏁?,
  `points` int DEFAULT '0' COMMENT '缁夘垰鍨?,
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '閸掓稑缂撻弮鍫曟？',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '閺囧瓨鏌婇弮鍫曟？',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `username` (`username`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='閻劍鍩涚悰?;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user`
--

LOCK TABLES `user` WRITE;
/*!40000 ALTER TABLE `user` DISABLE KEYS */;
INSERT INTO `user` VALUES (1,'admin','$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iAt6Z5EH','admin@qq.com',NULL,1,1,0,'2026-04-01 22:35:54','2026-04-01 23:07:51'),(2,'funny','e10adc3949ba59abbe56e057f20f883e','1281326423@qq.com',NULL,0,1,0,'2026-04-01 22:58:47','2026-04-01 22:58:47'),(3,'admin1','e10adc3949ba59abbe56e057f20f883e','admin1@qq.com',NULL,1,1,0,'2026-04-01 23:07:22','2026-04-01 23:07:58'),(4,'test','e10adc3949ba59abbe56e057f20f883e','test@test.com',NULL,0,1,0,'2026-04-20 21:26:16','2026-04-20 21:26:16');
/*!40000 ALTER TABLE `user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wechat_account`
--

DROP TABLE IF EXISTS `wechat_account`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wechat_account` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '閸忣兛绱崣宄版倳缁?,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci COMMENT '閸忣兛绱崣椋庣暆娴?,
  `qr_code_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '娴滃瞼娣惍浣告禈閻楀槮RL',
  `account_id` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '閸忣兛绱崣绋〥/瀵邦喕淇婇崣?,
  `category` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '閸掑棛琚敍娆癐閹垛偓閺堫垬鈧竸I鎼存梻鏁ら妴涓処鐠у嫯顔嗙粵?,
  `tags` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '閺嶅洨顒?,
  `recommend_reason` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci COMMENT '閹恒劏宕橀悶鍡欐暠',
  `article_count` int DEFAULT '0' COMMENT '閺傚洨鐝烽弫浼村櫤',
  `follower_count` int DEFAULT '0' COMMENT '缁绗ｉ弫?,
  `view_count` int DEFAULT '0' COMMENT '濞村繗顫嶅▎鈩冩殶',
  `like_count` int DEFAULT '0' COMMENT '閻愮绂愰弫?,
  `status` tinyint DEFAULT '1' COMMENT '閻樿埖鈧緤绱?-瀵板懎顓搁弽闈╃礉1-瀹告彃褰傜敮鍐跨礉2-瀹歌弓绗呴弸?,
  `is_official` tinyint DEFAULT '0' COMMENT '閺勵垰鎯佺€规ɑ鏌熼幒銊ㄥ礃閿?-閻劍鍩涢崚鍡曢煩閿?-鐎规ɑ鏌熼幒銊ㄥ礃',
  `user_id` bigint DEFAULT NULL COMMENT '閸掑棔闊╅悽銊﹀煕ID',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_status` (`status`) USING BTREE,
  KEY `idx_category` (`category`) USING BTREE,
  KEY `idx_user` (`user_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='瀵邦喕淇婇崗顑跨船閸欓攱甯归懡鎰€?;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wechat_account`
--

LOCK TABLES `wechat_account` WRITE;
/*!40000 ALTER TABLE `wechat_account` DISABLE KEYS */;
INSERT INTO `wechat_account` VALUES (1,'閺堝搫娅掓稊瀣妇','娑撴挻鏁炴禍鍝勪紣閺呴缚鍏橀崜宥嗛儴閹垛偓閺堫垱濮ら柆鎿勭礉濞ｅ崬瀹崇憴锝堫嚢AI鐞涘奔绗熼崝銊︹偓?,NULL,'almosthuman2014','AI鐠у嫯顔?,NULL,'閸ヨ棄鍞存０鍡楀帥閻ㄥ嚈I缁夋垶濡ф刊鎺嶇秼閿涘本褰佹笟娑欐付閺傜檰I閹垛偓閺堫垵绁拋顖氭嫲濞ｅ崬瀹抽崚鍡樼€?,0,0,0,1,1,1,NULL,'2026-04-20 21:21:25','2026-04-20 21:56:04'),(2,'閺傜増娅ら崗?,'娴滃搫浼愰弲楦垮厴妫板棗鐓欓弶鍐ㄢ枆婵帊缍嬮敍灞惧Г闁弬I閸撳秵閮ㄩ幎鈧張顖欑瑢鎼存梻鏁?,NULL,'AI_era','AI鐠у嫯顔?,NULL,'AI妫板棗鐓欐径鎾劥婵帊缍嬮敍灞藉敶鐎归€涚瑩娑撴矮绗栭弴瀛樻煀閸欏﹥妞?,0,0,0,0,1,1,NULL,'2026-04-20 21:21:25','2026-04-20 21:21:25'),(3,'闁插繐鐡欐担?,'鏉╁€熼嚋娴滃搫浼愰弲楦垮厴閸撳秵閮ㄧ粔鎴炲Η閿涘本濮ら柆鎻侷閸掓稒鏌婃惔鏃傛暏',NULL,'QbitAI','AI鐠у嫯顔?,NULL,'娴兼宸滱I缁夋垶濡ф刊鎺嶇秼閿涘本鏋冪粩鐘哄窛闁插繘鐝敍宀冾洬閻╂牠娼伴獮?,0,0,0,0,1,1,NULL,'2026-04-20 21:21:25','2026-04-20 21:21:25'),(4,'AI缁夋垶濡х拠鍕啈','閼辨氨鍔嶆禍鍝勪紣閺呴缚鍏橀崜宥嗛儴閻梻鈹掗敍宀冃掔拠璇差劅閺堫垵顔戦弬?,NULL,'aitechtalk','AI閹垛偓閺?,NULL,'娑撴挻鏁炴禍宥鐎涳附婀抽惍鏃傗敀閹躲儵浜鹃敍宀勨偓鍌氭値濞ｅ崬鍙嗙€涳缚绡?,0,0,0,0,1,1,NULL,'2026-04-20 21:21:25','2026-04-20 21:21:25'),(5,'PaperWeekly','AI鐎涳附婀崇拋鐑樻瀮閹恒劏宕樻稉搴ば掔拠鑽ゃ仦閸?,NULL,'paperweekly','AI閹垛偓閺?,NULL,'鐠佺儤鏋冮悥鍗炪偨閼板懐娈戦懕姘舵肠閸﹀府绱濆В蹇撴噯缁箖鈧绱拹銊啈閺?,0,0,0,0,1,1,NULL,'2026-04-20 21:21:25','2026-04-20 21:21:25'),(6,'濞ｅ崬瀹崇€涳缚绡勯幎鈧張顖氬濞?,'濞ｅ崬瀹崇€涳缚绡勯妴浣规簚閸ｃ劌顒熸稊鐘冲Η閺堫垰鍨庢禍?,NULL,'deeplearning_tech','AI閹垛偓閺?,NULL,'濞ｅ崬瀹崇€涳缚绡勯幎鈧張顖氬叡鐠愌冨瀻娴滎偓绱濋柅鍌氭値閹垛偓閺堫垵绻橀梼?,0,0,0,0,1,1,NULL,'2026-04-20 21:21:25','2026-04-20 21:21:25');
/*!40000 ALTER TABLE `wechat_account` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wechat_article`
--

DROP TABLE IF EXISTS `wechat_article`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wechat_article` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `account_id` bigint NOT NULL COMMENT '閸忣兛绱崣绋〥',
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '閺傚洨鐝烽弽鍥暯',
  `summary` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci COMMENT '閺傚洨鐝烽幗妯款洣',
  `cover_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '鐏忎線娼伴崶缍癛L',
  `article_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '閺傚洨鐝烽柧鐐复',
  `author` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '娴ｆ粏鈧?,
  `publish_date` date DEFAULT NULL COMMENT '閸欐垵绔烽弮銉︽埂',
  `view_count` int DEFAULT '0' COMMENT '濞村繗顫嶅▎鈩冩殶',
  `like_count` int DEFAULT '0' COMMENT '閻愮绂愰弫?,
  `status` tinyint DEFAULT '1' COMMENT '閻樿埖鈧?,
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_account` (`account_id`) USING BTREE,
  KEY `idx_status` (`status`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='閸忣兛绱崣閿嬫瀮缁旂姾銆?;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wechat_article`
--

LOCK TABLES `wechat_article` WRITE;
/*!40000 ALTER TABLE `wechat_article` DISABLE KEYS */;
/*!40000 ALTER TABLE `wechat_article` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wrong_question`
--

DROP TABLE IF EXISTS `wrong_question`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wrong_question` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '闁挎瑩顣絀D',
  `user_id` bigint NOT NULL COMMENT '閻劍鍩汭D',
  `question_id` bigint NOT NULL COMMENT '妫版娲癐D',
  `wrong_count` int DEFAULT '1' COMMENT '闁挎瑨顕ゅ▎鈩冩殶',
  `last_wrong_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '閺堚偓鏉╂垿鏁婄拠顖涙闂?,
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '閸掓稑缂撻弮鍫曟？',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `uk_user_question` (`user_id`,`question_id`) USING BTREE,
  KEY `question_id` (`question_id`) USING BTREE,
  CONSTRAINT `wrong_question_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `wrong_question_ibfk_2` FOREIGN KEY (`question_id`) REFERENCES `quiz_question` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='闁挎瑩顣界拋鏉跨秿鐞?;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wrong_question`
--

LOCK TABLES `wrong_question` WRITE;
/*!40000 ALTER TABLE `wrong_question` DISABLE KEYS */;
/*!40000 ALTER TABLE `wrong_question` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-04-22 23:12:15
