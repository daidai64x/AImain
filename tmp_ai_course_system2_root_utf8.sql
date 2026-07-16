mysqldump : mysqldump: [Warning] Using a password on the command line interface
 can be insecure.
所在位置 行:1 字符: 5
+ & { mysqldump -uroot -p123456 --databases ai_course_system > d:\aicou ...
+     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
    + CategoryInfo          : NotSpecified: (mysqldump: [War...an be insecure. 
   :String) [], RemoteException
    + FullyQualifiedErrorId : NativeCommandError
 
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
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '鍏憡ID',
  `title` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '鍏憡鏍囬',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci COMMENT '鍏憡鍐呭',
  `cover_image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '灏侀潰鍥剧墖',
  `is_top` tinyint DEFAULT '0' COMMENT '鏄惁缃《: 0-鍚?1-鏄?,
  `view_count` int DEFAULT '0' COMMENT '娴忚娆℃暟',
  `status` tinyint DEFAULT '1' COMMENT '鐘舵€? 0-鑽夌 1-鍙戝竷',
  `publish_time` datetime DEFAULT NULL COMMENT '鍙戝竷鏃堕棿',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '鍒涘缓鏃堕棿',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '鏇存柊鏃堕棿',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='鍏憡琛?;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `announcement`
--

LOCK TABLES `announcement` WRITE;
/*!40000 ALTER TABLE `announcement` DISABLE KEYS */;
INSERT INTO `announcement` VALUES (1,'娆㈣繋瀛︿範銆婁汉宸ユ櫤鑳藉熀纭€銆嬭绋?,'娆㈣繋鍚勪綅鍚屽閫変慨銆婁汉宸ユ櫤鑳藉熀纭€銆嬭绋嬶紒鏈绋嬪皢甯﹂澶у娣卞叆浜嗚В浜哄伐鏅鸿兘鐨勫熀鏈蹇点€佹牳蹇冩妧鏈拰搴旂敤棰嗗煙銆俓n\n## 璇剧▼鐗硅壊\n- AI鐭ヨ瘑鍥捐氨瀵艰埅瀛︿範\n- 鍦ㄧ嚎浠ｇ爜杩愯瀹炶返\n- AI鏅鸿兘鍔╂暀绛旂枒\n\n绁濆ぇ瀹跺涔犳剦蹇紒',NULL,1,1,1,'2026-04-01 22:35:54','2026-04-01 22:35:54','2026-04-01 22:35:54');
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
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '鑳藉姏鍚嶇О',
  `code` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '鑳藉姏浠ｇ爜',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci COMMENT '鑳藉姏鎻忚堪',
  `weight` decimal(5,2) DEFAULT '1.00' COMMENT '鏉冮噸',
  `icon` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '鍥炬爣',
  `color` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '棰滆壊',
  `sort_order` int DEFAULT '0' COMMENT '鎺掑簭',
  `status` tinyint DEFAULT '1' COMMENT '鐘舵€?,
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `uk_code` (`code`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='璇勬祴鑳藉姏绫诲埆琛?;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `assessment_category`
--

LOCK TABLES `assessment_category` WRITE;
/*!40000 ALTER TABLE `assessment_category` DISABLE KEYS */;
INSERT INTO `assessment_category` VALUES (1,'涓撲笟鐭ヨ瘑鑳藉姏','professional_knowledge','瀵逛汉宸ユ櫤鑳藉熀纭€鐞嗚銆佺畻娉曞師鐞嗐€佹ā鍨嬫灦鏋勭瓑涓撲笟鐭ヨ瘑鐨勬帉鎻＄▼搴?,1.00,'el-icon-reading','#409EFF',1,1,'2026-04-20 19:06:30','2026-04-20 19:06:30'),(2,'瀹炶返搴旂敤鑳藉姏','practical_application','杩愮敤鎵€瀛︾煡璇嗚В鍐冲疄闄呴棶棰樸€佸畬鎴愰」鐩紑鍙戠殑鑳藉姏',1.20,'el-icon-s-platform','#67C23A',2,1,'2026-04-20 19:06:30','2026-04-20 19:06:30'),(3,'楂橀樁鍒涙柊鑳藉姏','advanced_innovation','鐙珛鎬濊€冦€佸垱鏂版€濈淮銆佽В鍐冲鏉傞棶棰樼殑鑳藉姏',1.50,'el-icon-magic-stick','#E6A23C',3,1,'2026-04-20 19:06:30','2026-04-20 19:06:30'),(4,'缁煎悎绱犲吇鑳藉姏','comprehensive_quality','鍥㈤槦鍗忎綔銆佹矡閫氳〃杈俱€侀」鐩鐞嗙瓑缁煎悎绱犲吇',1.00,'el-icon-user','#F56C6C',4,1,'2026-04-20 19:06:30','2026-04-20 19:06:30'),(5,'AI搴旂敤鑳藉姏','ai_application','浣跨敤AI宸ュ叿瑙ｅ喅瀹為檯闂鐨勮兘鍔?,1.30,'el-icon-cpu','#909399',5,1,'2026-04-20 19:06:30','2026-04-20 19:06:30'),(6,'AI瀹夊叏涓庝鸡鐞?,'ai_ethics','瀵笰I瀹夊叏椋庨櫓銆佷鸡鐞嗛棶棰樼殑璁ょ煡鍜屽簲瀵硅兘鍔?,1.10,'el-icon-warning','#b37feb',6,1,'2026-04-20 19:06:30','2026-04-20 19:06:30');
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
  `category_id` bigint NOT NULL COMMENT '鑳藉姏绫诲埆ID',
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '璇勬祴椤瑰悕绉?,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci COMMENT '璇勬祴椤规弿杩?,
  `max_score` int DEFAULT '100' COMMENT '鏈€楂樺垎',
  `weight` decimal(5,2) DEFAULT '1.00' COMMENT '鏉冮噸',
  `sort_order` int DEFAULT '0' COMMENT '鎺掑簭',
  `status` tinyint DEFAULT '1' COMMENT '鐘舵€?,
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_category` (`category_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='璇勬祴椤硅〃';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `assessment_item`
--

LOCK TABLES `assessment_item` WRITE;
/*!40000 ALTER TABLE `assessment_item` DISABLE KEYS */;
INSERT INTO `assessment_item` VALUES (1,1,'鐞嗚鐭ヨ瘑娴嬮獙','鍩虹鐞嗚鐭ヨ瘑鐨勬祴楠屾垚缁?,100,1.00,1,1,'2026-04-20 19:06:30','2026-04-20 19:06:30'),(2,1,'鐭ヨ瘑鍥捐氨瀹屾垚搴?,'鐭ヨ瘑鍥捐氨瀛︿範瀹屾垚鎯呭喌',100,0.80,2,1,'2026-04-20 19:06:30','2026-04-20 19:06:30'),(3,1,'姒傚康鐞嗚В','瀵规牳蹇冩蹇电殑鐞嗚В绋嬪害',100,0.90,3,1,'2026-04-20 19:06:30','2026-04-20 19:06:30'),(4,2,'浠ｇ爜瀹炶返','鍦ㄧ嚎缂栫▼缁冧範鎴愮哗',100,1.20,1,1,'2026-04-20 19:06:30','2026-04-20 19:06:30'),(5,2,'椤圭洰瀹屾垚','瀹炶返椤圭洰瀹屾垚鎯呭喌',100,1.00,2,1,'2026-04-20 19:06:30','2026-04-20 19:06:30'),(6,2,'闂瑙ｅ喅','瑙ｅ喅瀹為檯闂鐨勮兘鍔?,100,1.10,3,1,'2026-04-20 19:06:30','2026-04-20 19:06:30'),(7,3,'鍒涙柊鎬濈淮','鍒涙柊鏂规璁捐鑳藉姏',100,1.00,1,1,'2026-04-20 19:06:30','2026-04-20 19:06:30'),(8,3,'鐮旂┒鑳藉姏','鐙珛鐮旂┒鍜屾帰绱㈣兘鍔?,100,1.00,2,1,'2026-04-20 19:06:30','2026-04-20 19:06:30'),(9,3,'绔炶禌鎴愮哗','瀛︾绔炶禌鑾峰鎯呭喌',100,1.20,3,1,'2026-04-20 19:06:30','2026-04-20 19:06:30'),(10,4,'鍥㈤槦鍗忎綔','鍥㈤槦鍚堜綔琛ㄧ幇',100,1.00,1,1,'2026-04-20 19:06:30','2026-04-20 19:06:30'),(11,4,'娌熼€氳〃杈?,'琛ㄨ揪鍜屾矡閫氳兘鍔?,100,0.90,2,1,'2026-04-20 19:06:30','2026-04-20 19:06:30'),(12,4,'瀛︿範鎬佸害','瀛︿範绉瀬鎬у拰涓诲姩鎬?,100,0.80,3,1,'2026-04-20 19:06:30','2026-04-20 19:06:30'),(13,5,'AI宸ュ叿浣跨敤','鐔熺粌浣跨敤鍚勭被AI宸ュ叿',100,1.00,1,1,'2026-04-20 19:06:30','2026-04-20 19:06:30'),(14,5,'AI鍔╂暀浜掑姩','涓嶢I鍔╂暀鐨勪簰鍔ㄨ川閲?,100,0.80,2,1,'2026-04-20 19:06:30','2026-04-20 19:06:30'),(15,5,'AI椤圭洰瀹炶返','AI鐩稿叧椤圭洰瀹炶返缁忛獙',100,1.20,3,1,'2026-04-20 19:06:30','2026-04-20 19:06:30'),(16,6,'瀹夊叏鎰忚瘑','AI瀹夊叏椋庨櫓璁ょ煡',100,1.00,1,1,'2026-04-20 19:06:30','2026-04-20 19:06:30'),(17,6,'浼︾悊鍒ゆ柇','AI浼︾悊闂鍒ゆ柇鑳藉姏',100,1.00,2,1,'2026-04-20 19:06:30','2026-04-20 19:06:30'),(18,6,'鍚堣搴旂敤','鍚堣浣跨敤AI鐨勮兘鍔?,100,0.90,3,1,'2026-04-20 19:06:30','2026-04-20 19:06:30');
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
  `user_id` bigint NOT NULL COMMENT '鐢ㄦ埛ID',
  `total_score` decimal(5,2) DEFAULT NULL COMMENT '缁煎悎鎬诲垎',
  `overall_rank` int DEFAULT NULL COMMENT '缁煎悎鎺掑悕',
  `total_users` int DEFAULT NULL COMMENT '鍙備笌鎺掑悕鎬讳汉鏁?,
  `assess_period` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '璇勬祴鍛ㄦ湡: weekly/monthly/all',
  `period_start` date DEFAULT NULL COMMENT '鍛ㄦ湡寮€濮嬫棩鏈?,
  `period_end` date DEFAULT NULL COMMENT '鍛ㄦ湡缁撴潫鏃ユ湡',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_user` (`user_id`) USING BTREE,
  KEY `idx_period` (`assess_period`,`period_start`) USING BTREE,
  KEY `idx_rank` (`overall_rank`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='璇勬祴鎺掑悕琛?;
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
  `user_id` bigint NOT NULL COMMENT '鐢ㄦ埛ID',
  `category_id` bigint NOT NULL COMMENT '鑳藉姏绫诲埆ID',
  `item_id` bigint NOT NULL COMMENT '璇勬祴椤笽D',
  `score` decimal(5,2) DEFAULT NULL COMMENT '寰楀垎',
  `max_score` decimal(5,2) DEFAULT '100.00' COMMENT '婊″垎',
  `source` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '寰楀垎鏉ユ簮: quiz/code/progress/manual',
  `source_id` bigint DEFAULT NULL COMMENT '鏉ユ簮ID',
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '澶囨敞',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_user` (`user_id`) USING BTREE,
  KEY `idx_category` (`category_id`) USING BTREE,
  KEY `idx_user_category` (`user_id`,`category_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='璇勬祴璁板綍琛?;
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
  `user_id` bigint NOT NULL COMMENT '鐢ㄦ埛ID',
  `category_id` bigint NOT NULL COMMENT '鑳藉姏绫诲埆ID',
  `total_score` decimal(5,2) DEFAULT NULL COMMENT '鎬诲垎',
  `max_score` decimal(5,2) DEFAULT '100.00' COMMENT '婊″垎',
  `level` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '绛夌骇: A/B/C/D/E',
  `rank_in_category` int DEFAULT NULL COMMENT '璇ヨ兘鍔涙帓鍚?,
  `total_users` int DEFAULT NULL COMMENT '鍙備笌鎺掑悕鎬讳汉鏁?,
  `last_assess_time` datetime DEFAULT NULL COMMENT '鏈€鍚庤瘎娴嬫椂闂?,
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `uk_user_category` (`user_id`,`category_id`) USING BTREE,
  KEY `idx_user` (`user_id`) USING BTREE,
  KEY `idx_category` (`category_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='璇勬祴姹囨€昏〃';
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
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '璁板綍ID',
  `user_id` bigint NOT NULL COMMENT '鐢ㄦ埛ID',
  `session_id` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '浼氳瘽ID',
  `role` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '瑙掕壊: user/assistant',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '娑堟伅鍐呭',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '鍒涘缓鏃堕棿',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `user_id` (`user_id`) USING BTREE,
  CONSTRAINT `chat_history_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=37 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='AI鑱婂ぉ璁板綍琛?;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `chat_history`
--

LOCK TABLES `chat_history` WRITE;
/*!40000 ALTER TABLE `chat_history` DISABLE KEYS */;
INSERT INTO `chat_history` VALUES (1,2,'session_1775055710819_56t9gjkqb','user','浣犲ソ锛屾垜鎯冲涔犳繁搴﹀涔?,'2026-04-01 23:02:02'),(2,2,'session_1775055710819_56t9gjkqb','assistant','娣卞害瀛︿範锛圖eep Learning锛夋槸鏈哄櫒瀛︿範鐨勪竴涓瓙棰嗗煙锛屽畠浣跨敤澶氬眰绁炵粡缃戠粶鏉ュ涔犳暟鎹殑灞傛鍖栬〃绀恒€傛繁搴﹀涔犲湪鍥惧儚璇嗗埆銆佽闊宠瘑鍒€佽嚜鐒惰瑷€澶勭悊绛夐鍩熷彇寰椾簡绐佺牬鎬ц繘灞曘€傚父瑙佺殑娣卞害瀛︿範妯″瀷鍖呮嫭锛欳NN锛堝嵎绉缁忕綉缁滐級銆丷NN锛堝惊鐜缁忕綉缁滐級銆乀ransformer绛夈€?,'2026-04-01 23:02:02'),(3,2,'session_1775187718492_8hk9wuopq','user','k-means浠€涔堟剰鎬?,'2026-04-03 11:42:12'),(4,2,'session_1775187718492_8hk9wuopq','assistant','杩欐槸涓€涓緢濂界殑闂锛佷綔涓篈I璇剧▼鍔╂暀锛屾垜涓昏鍙互甯綘瑙ｇ瓟浠ヤ笅鏂归潰鐨勯棶棰橈細\n\n- 浜哄伐鏅鸿兘鍩虹姒傚康\n- 鏈哄櫒瀛︿範绠楁硶鍘熺悊\n- 娣卞害瀛︿範涓庣缁忕綉缁淺n- 鐭ヨ瘑鍥捐氨鎶€鏈痋n- 澶ц瑷€妯″瀷\n- Python缂栫▼涓庝唬鐮佺ず渚媆n\n璇峰皾璇曢棶鎴戣繖浜涙柟闈㈢殑闂锛屾垜浼氬敖鍔涗负浣犺В绛旓紒','2026-04-03 11:42:12'),(5,2,'session_1775187718492_8hk9wuopq','user','Python缂栫▼涓庝唬鐮佺ず渚?,'2026-04-03 11:42:34'),(6,2,'session_1775187718492_8hk9wuopq','assistant','Python鏄汉宸ユ櫤鑳介鍩熸渶娴佽鐨勭紪绋嬭瑷€涔嬩竴銆傚畠鍏锋湁绠€娲佹槗璇荤殑璇硶銆佷赴瀵岀殑绉戝璁＄畻搴擄紙濡侼umPy銆丳andas锛夊拰鏈哄櫒瀛︿範妗嗘灦锛堝TensorFlow銆丳yTorch锛夈€侾ython閫傚悎鐢ㄤ簬鏁版嵁澶勭悊銆佹ā鍨嬭缁冦€佺畻娉曞疄鐜扮瓑浠诲姟銆?,'2026-04-03 11:42:34'),(7,2,'session_1775187718492_8hk9wuopq','user','浣犳槸浠€涔堝師鐞?,'2026-04-03 11:44:18'),(8,2,'session_1775187718492_8hk9wuopq','assistant','杩欐槸涓€涓緢濂界殑闂锛佷綔涓篈I璇剧▼鍔╂暀锛屾垜涓昏鍙互甯綘瑙ｇ瓟浠ヤ笅鏂归潰鐨勯棶棰橈細\n\n- 浜哄伐鏅鸿兘鍩虹姒傚康\n- 鏈哄櫒瀛︿範绠楁硶鍘熺悊\n- 娣卞害瀛︿範涓庣缁忕綉缁淺n- 鐭ヨ瘑鍥捐氨鎶€鏈痋n- 澶ц瑷€妯″瀷\n- Python缂栫▼涓庝唬鐮佺ず渚媆n\n璇峰皾璇曢棶鎴戣繖浜涙柟闈㈢殑闂锛屾垜浼氬敖鍔涗负浣犺В绛旓紒','2026-04-03 11:44:18'),(9,2,'session_1775557791068_usjzr5bcz','user','浣犲ソ','2026-04-07 18:29:58'),(10,2,'session_1775557791068_usjzr5bcz','assistant','浣犲ソ锛佹垜鏄疉I璇剧▼鍔╂暀锛屽緢楂樺叴涓轰綘鏈嶅姟銆備綘鍙互闂垜鍏充簬浜哄伐鏅鸿兘銆佹満鍣ㄥ涔犮€佹繁搴﹀涔犮€佺煡璇嗗浘璋辩瓑鏂归潰鐨勯棶棰橈紝鎴戜細灏藉姏涓轰綘瑙ｇ瓟銆?,'2026-04-07 18:29:58'),(11,2,'session_1775557791068_usjzr5bcz','user','浣犳槸浠€涔堟ā鍨?,'2026-04-07 18:30:05'),(12,2,'session_1775557791068_usjzr5bcz','assistant','杩欐槸涓€涓緢濂界殑闂锛佷綔涓篈I璇剧▼鍔╂暀锛屾垜涓昏鍙互甯綘瑙ｇ瓟浠ヤ笅鏂归潰鐨勯棶棰橈細\n\n- 浜哄伐鏅鸿兘鍩虹姒傚康\n- 鏈哄櫒瀛︿範绠楁硶鍘熺悊\n- 娣卞害瀛︿範涓庣缁忕綉缁淺n- 鐭ヨ瘑鍥捐氨鎶€鏈痋n- 澶ц瑷€妯″瀷\n- Python缂栫▼涓庝唬鐮佺ず渚媆n\n璇峰皾璇曢棶鎴戣繖浜涙柟闈㈢殑闂锛屾垜浼氬敖鍔涗负浣犺В绛旓紒','2026-04-07 18:30:05'),(13,2,'session_1775574727521_3utxb08q7','user','璧峰洿澧?,'2026-04-07 23:12:11'),(14,2,'session_1775574755257_sh1tftkh1','user','浣犲ソ','2026-04-07 23:12:38'),(15,2,'session_1775574755257_sh1tftkh1','assistant','浣犲ソ锛佸緢楂樺叴鑳藉府鍔╀綘銆傝闂湁浠€涔堥棶棰樻垜鍙互甯綘瑙ｇ瓟鍚楋紵','2026-04-07 23:12:46'),(16,2,'session_1775574727521_3utxb08q7','assistant','\"璧峰洿澧橽" 杩欎釜鐭鍙兘鏉ユ簮浜庝腑鍥界殑寤虹瓚鏂囧寲涓紝瀹冮€氬父鐢ㄦ潵褰㈠浜轰滑瀵逛簬鏌愮浜嬬墿鎴栫幇璞＄殑鍧氬浐鍜屽潥瀹氭€佸害銆傚湪鐜颁唬绀句細锛岃繖涓煭璇篃鍙兘鎸囦竴浜涗汉瀵瑰鐣屻€佺ぞ浼氫簨浠舵垨鍏朵粬鏂归潰鎸佹湁杈冨己鐨勫畨鍏ㄦ劅鎴栭槻寰″績鐞嗐€俓n\n渚嬪锛屽湪鏀挎不銆佸啗浜嬮鍩燂紝浜轰滑鍙兘浼氳鈥滆捣鍥村鈥濇潵褰㈠瀵规斂搴滄斂绛栨垨鏌愪簺閲嶅ぇ浜嬩欢鎸佷繚瀹堢珛鍦虹殑鎬佸害锛岃涓哄簲璇ヤ繚鎸佷竴瀹氱殑璺濈鑰屼笉鍙備笌鍏朵腑鐨勮璁烘垨鑰呰鍔ㄣ€傚湪浜洪檯鍏崇郴涓紝鈥滆捣鍥村鈥濆彲鑳芥剰鍛崇潃涓€绉嶅浜轰笌浜轰箣闂村叧绯荤殑淇濇姢鍜岃皑鎱庡寰呯殑鏂瑰紡銆俓n\n璇锋彁渚涙洿澶氱殑涓婁笅鏂囦俊鎭紝浠ヤ究鎴戠粰鍑烘洿鍑嗙‘鐨勫洖绛斻€?,'2026-04-07 23:12:50'),(17,2,'session_1775574778914_34dneg69p','user','浣犲ソ','2026-04-07 23:13:02'),(18,2,'session_1775574778914_34dneg69p','assistant','浣犲ソ锛佸緢楂樺叴瑙佸埌浣犮€傛湁浠€涔堥棶棰樻垜鍙互甯姪浣犺В绛斿悧锛?,'2026-04-07 23:13:05'),(19,2,'session_1775574778914_34dneg69p','user','浣犳槸浠€涔堟ā鍨?,'2026-04-07 23:13:12'),(20,2,'session_1775574778914_34dneg69p','assistant','鎴戞槸鐢遍樋閲屼簯鐮斿彂鐨勮秴澶ц妯¤瑷€妯″瀷銆傛垜鍙€氫箟鍗冮棶锛屾槸闃块噷浜戞帹鍑虹殑涓€绉嶉€氱敤鍨嬮璁粌璇█妯″瀷銆?,'2026-04-07 23:13:13'),(21,4,'session_1776697247153','user','瀛︿範璺嚎瑙勫垝','2026-04-20 23:01:01'),(22,4,'session_1776697247153','assistant','杩欐槸涓€涓緢濂界殑闂锛佷綔涓篈I璇剧▼鍔╂暀锛屾垜涓昏鍙互甯綘瑙ｇ瓟浠ヤ笅鏂归潰鐨勯棶棰橈細\n\n- 浜哄伐鏅鸿兘鍩虹姒傚康\n- 鏈哄櫒瀛︿範绠楁硶鍘熺悊\n- 娣卞害瀛︿範涓庣缁忕綉缁淺n- 鐭ヨ瘑鍥捐氨鎶€鏈痋n- 澶ц瑷€妯″瀷\n- Python缂栫▼涓庝唬鐮佺ず渚媆n\n璇峰皾璇曢棶鎴戣繖浜涙柟闈㈢殑闂锛屾垜浼氬敖鍔涗负浣犺В绛旓紒','2026-04-20 23:01:01'),(23,4,'session_1776697247153','user','浜哄伐鏅鸿兘鍩虹姒傚康','2026-04-20 23:01:07'),(24,4,'session_1776697247153','assistant','浜哄伐鏅鸿兘锛圓rtificial Intelligence锛岀畝绉癆I锛夋槸璁＄畻鏈虹瀛︾殑涓€涓垎鏀紝鏃ㄥ湪鐮旂┒鍜屽紑鍙戣兘澶熸ā鎷熴€佸欢浼稿拰鎵╁睍浜虹被鏅鸿兘鐨勭悊璁恒€佹柟娉曘€佹妧鏈拰搴旂敤绯荤粺銆備汉宸ユ櫤鑳界殑涓昏鐮旂┒棰嗗煙鍖呮嫭锛氭満鍣ㄥ涔犮€佹繁搴﹀涔犮€佽嚜鐒惰瑷€澶勭悊銆佽绠楁満瑙嗚銆佷笓瀹剁郴缁熺瓑銆?,'2026-04-20 23:01:07'),(25,4,'session_1776697247153','user','浠€涔堟槸鏈哄櫒瀛︿範锛?,'2026-04-20 23:01:15'),(26,4,'session_1776697247153','assistant','鏈哄櫒瀛︿範锛圡achine Learning锛夋槸浜哄伐鏅鸿兘鐨勬牳蹇冪爺绌堕鍩熶箣涓€锛屽畠浣胯绠楁満绯荤粺鑳藉浠庢暟鎹腑鑷姩瀛︿範鍜屾敼杩涳紝鑰屾棤闇€杩涜鏄庣‘鐨勭紪绋嬨€備富瑕佺被鍨嬪寘鎷細\n1. 鐩戠潱瀛︿範锛氫娇鐢ㄦ爣璁版暟鎹繘琛岃缁僜n2. 鏃犵洃鐫ｅ涔狅細浠庢湭鏍囪鏁版嵁涓彂鐜版ā寮廫n3. 寮哄寲瀛︿範锛氶€氳繃涓庣幆澧冧氦浜掑涔犳渶浼樼瓥鐣?,'2026-04-20 23:01:15'),(27,4,'session_1776697247153','user','濡備綍閫夋嫨鍚堥€傜殑鏈哄櫒瀛︿範绠楁硶锛?,'2026-04-20 23:01:18'),(28,4,'session_1776697247153','assistant','鏈哄櫒瀛︿範锛圡achine Learning锛夋槸浜哄伐鏅鸿兘鐨勬牳蹇冪爺绌堕鍩熶箣涓€锛屽畠浣胯绠楁満绯荤粺鑳藉浠庢暟鎹腑鑷姩瀛︿範鍜屾敼杩涳紝鑰屾棤闇€杩涜鏄庣‘鐨勭紪绋嬨€備富瑕佺被鍨嬪寘鎷細\n1. 鐩戠潱瀛︿範锛氫娇鐢ㄦ爣璁版暟鎹繘琛岃缁僜n2. 鏃犵洃鐫ｅ涔狅細浠庢湭鏍囪鏁版嵁涓彂鐜版ā寮廫n3. 寮哄寲瀛︿範锛氶€氳繃涓庣幆澧冧氦浜掑涔犳渶浼樼瓥鐣?,'2026-04-20 23:01:18'),(29,3,'session_1776856000569','user','鐢熸垚鍥剧墖','2026-04-22 19:06:41'),(30,3,'session_1776856000569','assistant','璇锋彁渚涘叿浣撶殑鍥惧儚鎻忚堪锛屾垜鍙互甯綘鐢熸垚鍥剧墖銆備緥濡傦細\n- 鐢熸垚涓€寮犱汉宸ユ櫤鑳芥満鍣ㄤ汉鐨勫浘鐗嘰n- 鐢讳竴涓缁忕綉缁滅ず鎰忓浘\n- 鐢熸垚涓€寮犳暟鎹垎鏋愬浘琛ㄧ殑鍥剧墖\n- 鐢讳竴鍙彲鐖辩殑鐚挭\n\n鏀寔鐨勯鏍硷細鍐欏疄銆佸姩婕€佹彃鐢汇€佹补鐢汇€佺礌鎻忋€佹按褰┿€?D銆佸儚绱犻銆佽禌鍗氭湅鍏嬨€佸鍙n','2026-04-22 19:06:41'),(31,3,'session_1776856059652','user','鐢熸垚鍥剧墖','2026-04-22 19:07:40'),(32,3,'session_1776856059652','assistant','璇锋彁渚涘叿浣撶殑鍥惧儚鎻忚堪锛屾垜鍙互甯綘鐢熸垚鍥剧墖銆備緥濡傦細\n- 鐢熸垚涓€寮犱汉宸ユ櫤鑳芥満鍣ㄤ汉鐨勫浘鐗嘰n- 鐢讳竴涓缁忕綉缁滅ず鎰忓浘\n- 鐢熸垚涓€寮犳暟鎹垎鏋愬浘琛ㄧ殑鍥剧墖\n- 鐢讳竴鍙彲鐖辩殑鐚挭\n\n鏀寔鐨勯鏍硷細鍐欏疄銆佸姩婕€佹彃鐢汇€佹补鐢汇€佺礌鎻忋€佹按褰┿€?D銆佸儚绱犻銆佽禌鍗氭湅鍏嬨€佸鍙n','2026-04-22 19:07:40'),(33,3,'session_1776856069157','user','鐢熸垚鍥剧墖','2026-04-22 19:07:49'),(34,3,'session_1776856069157','assistant','璇锋彁渚涘叿浣撶殑鍥惧儚鎻忚堪锛屾垜鍙互甯綘鐢熸垚鍥剧墖銆備緥濡傦細\n- 鐢熸垚涓€寮犱汉宸ユ櫤鑳芥満鍣ㄤ汉鐨勫浘鐗嘰n- 鐢讳竴涓缁忕綉缁滅ず鎰忓浘\n- 鐢熸垚涓€寮犳暟鎹垎鏋愬浘琛ㄧ殑鍥剧墖\n- 鐢讳竴鍙彲鐖辩殑鐚挭\n\n鏀寔鐨勯鏍硷細鍐欏疄銆佸姩婕€佹彃鐢汇€佹补鐢汇€佺礌鎻忋€佹按褰┿€?D銆佸儚绱犻銆佽禌鍗氭湅鍏嬨€佸鍙n','2026-04-22 19:07:49'),(35,3,'session_1776856081779','user','鐢熸垚鍥剧墖','2026-04-22 19:08:02'),(36,3,'session_1776856081779','assistant','璇锋彁渚涘叿浣撶殑鍥惧儚鎻忚堪锛屾垜鍙互甯綘鐢熸垚鍥剧墖銆備緥濡傦細\n- 鐢熸垚涓€寮犱汉宸ユ櫤鑳芥満鍣ㄤ汉鐨勫浘鐗嘰n- 鐢讳竴涓缁忕綉缁滅ず鎰忓浘\n- 鐢熸垚涓€寮犳暟鎹垎鏋愬浘琛ㄧ殑鍥剧墖\n- 鐢讳竴鍙彲鐖辩殑鐚挭\n\n鏀寔鐨勯鏍硷細鍐欏疄銆佸姩婕€佹彃鐢汇€佹补鐢汇€佺礌鎻忋€佹按褰┿€?D銆佸儚绱犻銆佽禌鍗氭湅鍏嬨€佸鍙n','2026-04-22 19:08:02');
/*!40000 ALTER TABLE `chat_history` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `code_record`
--

DROP TABLE IF EXISTS `code_record`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `code_record` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '璁板綍ID',
  `user_id` bigint NOT NULL COMMENT '鐢ㄦ埛ID',
  `title` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '浠ｇ爜鏍囬',
  `code` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '浠ｇ爜鍐呭',
  `language` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '缂栫▼璇█',
  `description` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '浠ｇ爜鎻忚堪',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '鍒涘缓鏃堕棿',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '鏇存柊鏃堕棿',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `user_id` (`user_id`) USING BTREE,
  CONSTRAINT `code_record_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='浠ｇ爜淇濆瓨璁板綍琛?;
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
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '娑撳鏁璉D',
  `name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '缁旂偠绂岄崥宥囆?,
  `level` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'national' COMMENT '缁旂偠绂岀痪褍鍩嗛敍姝痑tional-閸ヨ棄?缁狙嶇礉provincial-閻胶楠囬敍瀹籧hool-閺嶏紕楠?,
  `organizer` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '娑撹濮欓崡鏇氱秴',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci COMMENT '缁旂偠绂岀粻?绮?,
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci COMMENT '缁旂偠绂岄崘鍛?鐠囷附鍎?,
  `requirements` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci COMMENT '閸欏倽绂岀憰浣圭湴',
  `awards` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci COMMENT '婵傛牠銆嶇拋鍓х枂',
  `registration_start` datetime DEFAULT NULL COMMENT '閹躲儱鎮曞??閺冨爼妫?,
  `registration_end` datetime DEFAULT NULL COMMENT '閹躲儱鎮曢幋??閺冨爼妫?,
  `competition_start` datetime DEFAULT NULL COMMENT '濮ｆ棁绂屽??閺冨爼妫?,
  `competition_end` datetime DEFAULT NULL COMMENT '濮ｆ棁绂岀紒鎾存将閺冨爼妫?,
  `status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT 'upcoming' COMMENT '閻樿埖?閿涙pcoming-閸楀啿鐨㈠??閿涘egistering-閹躲儱鎮曟稉?绱漮ngoing-鏉╂稖?娑?绱漞nded-瀹歌尙绮ㄩ弶',
  `cover_image` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '鐏忎線娼伴崶鍓уURL',
  `attachment_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '闂勫嫪娆RL',
  `view_count` int DEFAULT '0' COMMENT '濞村繗?濞嗏剝鏆?,
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '閸掓稑缂撻弮鍫曟？',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '閺囧瓨鏌婇弮鍫曟？',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='鐎涳妇?缁旂偠绂岀悰';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `competition`
--

LOCK TABLES `competition` WRITE;
/*!40000 ALTER TABLE `competition` DISABLE KEYS */;
INSERT INTO `competition` VALUES (1,'鍏ㄥ浗澶у鐢熶汉宸ユ櫤鑳藉垱鏂板ぇ璧?,'national','鏁欒偛閮?,'闈㈠悜鍏ㄥ浗楂樻牎澶у鐢熺殑AI绔炶禌',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'registering',NULL,NULL,3,'2026-04-21 17:02:05','2026-04-22 23:02:00'),(2,'钃濇ˉ鏉叏鍥借蒋浠跺ぇ璧?,'national','宸ヤ俊閮?,'杞欢鍜屼俊鎭妧鏈珵璧?,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'ongoing',NULL,NULL,0,'2026-04-21 17:02:05','2026-04-21 17:02:05'),(3,'鐪佺骇AI鍒涙柊澶ц禌','provincial','鐪佹暀鑲插巺','鐪佺骇浜哄伐鏅鸿兘绔炶禌',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'upcoming',NULL,NULL,0,'2026-04-21 17:02:05','2026-04-21 17:02:05'),(4,'鏍＄骇绋嬪簭璁捐澶ц禌','school','璁＄畻鏈哄闄?,'鏍＄骇缂栫▼绔炶禌',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'registering',NULL,NULL,0,'2026-04-21 17:02:05','2026-04-21 17:02:05');
/*!40000 ALTER TABLE `competition` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `discussion_post`
--

DROP TABLE IF EXISTS `discussion_post`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `discussion_post` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '甯栧瓙ID',
  `user_id` bigint NOT NULL COMMENT '鐢ㄦ埛ID',
  `small_module_id` bigint DEFAULT NULL COMMENT '鍏宠仈灏忔ā鍧桰D',
  `title` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '甯栧瓙鏍囬',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci COMMENT '甯栧瓙鍐呭',
  `view_count` int DEFAULT '0' COMMENT '娴忚娆℃暟',
  `reply_count` int DEFAULT '0' COMMENT '鍥炲娆℃暟',
  `is_top` tinyint DEFAULT '0' COMMENT '鏄惁缃《',
  `status` tinyint DEFAULT '1' COMMENT '鐘舵€? 0-绂佺敤 1-姝ｅ父',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '鍒涘缓鏃堕棿',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '鏇存柊鏃堕棿',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `user_id` (`user_id`) USING BTREE,
  KEY `small_module_id` (`small_module_id`) USING BTREE,
  CONSTRAINT `discussion_post_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `discussion_post_ibfk_2` FOREIGN KEY (`small_module_id`) REFERENCES `kg_small_module` (`id`) ON DELETE SET NULL ON UPDATE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='璁ㄨ鍖哄笘瀛愯〃';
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
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '鍥炲ID',
  `post_id` bigint NOT NULL COMMENT '甯栧瓙ID',
  `user_id` bigint NOT NULL COMMENT '鐢ㄦ埛ID',
  `parent_id` bigint DEFAULT NULL COMMENT '鐖跺洖澶岻D(鐢ㄤ簬妤间腑妤?',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci COMMENT '鍥炲鍐呭',
  `like_count` int DEFAULT '0' COMMENT '鐐硅禐鏁?,
  `status` tinyint DEFAULT '1' COMMENT '鐘舵€? 0-绂佺敤 1-姝ｅ父',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '鍒涘缓鏃堕棿',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `post_id` (`post_id`) USING BTREE,
  KEY `user_id` (`user_id`) USING BTREE,
  KEY `parent_id` (`parent_id`) USING BTREE,
  CONSTRAINT `discussion_reply_ibfk_1` FOREIGN KEY (`post_id`) REFERENCES `discussion_post` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `discussion_reply_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `discussion_reply_ibfk_3` FOREIGN KEY (`parent_id`) REFERENCES `discussion_reply` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='璁ㄨ鍖哄洖澶嶈〃';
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
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '澶фā鍧桰D',
  `root_id` bigint DEFAULT '1' COMMENT '鎵€灞炴牴鑺傜偣ID',
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '妯″潡鍚嶇О',
  `description` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '妯″潡鎻忚堪',
  `icon` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '鍥炬爣',
  `color` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '鑺傜偣棰滆壊',
  `order_num` int DEFAULT '0' COMMENT '鏄剧ず椤哄簭',
  `status` tinyint DEFAULT '1' COMMENT '鐘舵€? 0-绂佺敤 1-鍚敤',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '鍒涘缓鏃堕棿',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '鏇存柊鏃堕棿',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='鐭ヨ瘑鍥捐氨澶фā鍧楄〃';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `kg_big_module`
--

LOCK TABLES `kg_big_module` WRITE;
/*!40000 ALTER TABLE `kg_big_module` DISABLE KEYS */;
INSERT INTO `kg_big_module` VALUES (1,1,'浜哄伐鏅鸿兘姒傝','浜哄伐鏅鸿兘鐨勫熀鏈蹇点€佸彂灞曞巻鍙插拰搴旂敤棰嗗煙','el-icon-cpu','#409EFF',1,1,'2026-04-01 22:35:54','2026-04-01 22:35:54'),(2,1,'鐭ヨ瘑琛ㄧず涓庣煡璇嗗浘璋?,'鐭ヨ瘑琛ㄧず鏂规硶鍜岀煡璇嗗浘璋辨瀯寤烘妧鏈?,'el-icon-connection','#67C23A',2,1,'2026-04-01 22:35:54','2026-04-01 22:35:54'),(3,1,'鏈哄櫒瀛︿範','鏈哄櫒瀛︿範鐨勫熀鏈師鐞嗗拰甯哥敤绠楁硶','el-icon-data-analysis','#E6A23C',3,1,'2026-04-01 22:35:54','2026-04-01 22:35:54'),(4,1,'娣卞害瀛︿範鍩虹','绁炵粡缃戠粶鍜屾繁搴﹀涔犵殑鏍稿績姒傚康','el-icon-cpu','#F56C6C',4,1,'2026-04-01 22:35:54','2026-04-01 22:35:54'),(5,1,'澶ц瑷€妯″瀷','澶ц瑷€妯″瀷鐨勫師鐞嗗拰搴旂敤','el-icon-chat-dot-round','#909399',5,1,'2026-04-01 22:35:54','2026-04-01 22:35:54');
/*!40000 ALTER TABLE `kg_big_module` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `kg_knowledge_point`
--

DROP TABLE IF EXISTS `kg_knowledge_point`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `kg_knowledge_point` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '鐭ヨ瘑鐐笽D',
  `small_module_id` bigint NOT NULL COMMENT '鎵€灞炲皬妯″潡ID',
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '鐭ヨ瘑鐐瑰悕绉?,
  `description` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '鐭ヨ瘑鐐规弿杩?,
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci COMMENT '璇︾粏鍐呭(Markdown鏍煎紡)',
  `resource_type` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '鐠у嫭绨猾璇茬€烽敍姝穒deo-鐟欏棝?閿涘roject-妞ゅ湱娲伴敍瀹抩cument-閺傚洦銆傞敍瀹紀ol-瀹搞儱鍙块敍瀹憃urse-鐠囧墽鈻?,
  `video_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '瑙嗛閾炬帴',
  `video_title` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '瑙嗛鏍囬',
  `resource_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '鐩稿叧璧勬簮閾炬帴',
  `external_links` text COLLATE utf8mb4_general_ci COMMENT '婢舵牠鍎撮柧鐐复JSON閿涙瓟{"title":"","url":"","description":"","icon":"","rating":5}]',
  `introduction` text COLLATE utf8mb4_general_ci COMMENT '娑?娴嗘い鍏哥矙缂佸秴鍞寸€?,
  `evaluation` text COLLATE utf8mb4_general_ci COMMENT '鐠囧嫪鐜稉搴＄紦鐠?,
  `code_example` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci COMMENT '浠ｇ爜绀轰緥',
  `difficulty` tinyint DEFAULT '1' COMMENT '闅惧害: 1-鍏ラ棬 2-鍩虹 3-杩涢樁 4-楂樼骇',
  `order_num` int DEFAULT '0' COMMENT '鏄剧ず椤哄簭',
  `status` tinyint DEFAULT '1' COMMENT '鐘舵€? 0-绂佺敤 1-鍚敤',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  KEY `small_module_id` (`small_module_id`) USING BTREE,
  CONSTRAINT `kg_knowledge_point_ibfk_1` FOREIGN KEY (`small_module_id`) REFERENCES `kg_small_module` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=38 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='鐭ヨ瘑鐐硅〃';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `kg_knowledge_point`
--

LOCK TABLES `kg_knowledge_point` WRITE;
/*!40000 ALTER TABLE `kg_knowledge_point` DISABLE KEYS */;
INSERT INTO `kg_knowledge_point` VALUES (1,2,'k-means绠楁硶',NULL,'## K-means鑱氱被\n\n### 绠楁硶姝ラ\n\n1. **鍒濆鍖?*锛氶殢鏈洪€夋嫨K涓腑蹇冪偣锛堣川蹇冿級\n\n2. **鍒嗛厤**锛氬皢姣忎釜鏁版嵁鐐瑰垎閰嶅埌鏈€杩戠殑璐ㄥ績\n```\nc = arg min ||x - 渭||\n```\n\n3. **鏇存柊**锛氶噸鏂拌绠楁瘡涓皣鐨勮川蹇僜n```\n渭j = (1/|Cj|) * 危 x\n```\n\n4. **杩唬**锛氶噸澶嶆楠?-3鐩村埌鏀舵暃\n\n### 鐩爣鍑芥暟\n鏈€灏忓寲绨囧唴骞虫柟璇樊锛歕n```\nJ = 危 ||x - 渭j||虏\n```\n\n### sklearn瀹炵幇\n```python\nfrom sklearn.cluster import KMeans\n\nkmeans = KMeans(n_clusters=3, random_state=42)\nlabels = kmeans.fit_predict(X)\ncenters = kmeans.cluster_centers_\n```\n\n### 閫夋嫨K鍊糪n1. **鑲橀儴娉曞垯(Elbow Method)**\n2. **杞粨绯绘暟(Silhouette Score)**\n','document',NULL,NULL,NULL,'[{\"title\":\"寰呮坊鍔燶",\"url\":\"#\",\"description\":\"鏆傛棤澶栭儴璧勬簮閾炬帴锛屽緟绠＄悊鍛樻坊鍔燶",\"icon\":\"el-icon-warning\",\"rating\":0,\"tag\":\"寰呮坊鍔燶",\"featured\":false}]','## 浠€涔堟槸K-means鑱氱被\n\nK-means鏄渶甯哥敤鐨勬棤鐩戠潱瀛︿範鑱氱被绠楁硶涔嬩竴锛岄€氳繃杩唬灏嗘暟鎹垝鍒嗕负K涓皣銆俓n\n### 绠楁硶姝ラ\n\n1. **鍒濆鍖?*锛氶殢鏈洪€夋嫨K涓腑蹇冪偣锛堣川蹇冿級\n2. **鍒嗛厤**锛氬皢姣忎釜鏁版嵁鐐瑰垎閰嶅埌鏈€杩戠殑璐ㄥ績\n3. **鏇存柊**锛氶噸鏂拌绠楁瘡涓皣鐨勮川蹇僜n4. **杩唬**锛氶噸澶嶇洿鍒版敹鏁沑n\n### 鐩爣鍑芥暟\n\n鏈€灏忓寲绨囧唴骞虫柟璇樊锛歕n$$J = sum_{j=1}^{K} sum_{i in C_j} ||x^{(i)} - mu_j||^2$$\n\n### 閫夋嫨K鍊糪n\n1. **鑲橀儴娉曞垯(Elbow Method)**锛氳瀵熸嫄鐐筡n2. **杞粨绯绘暟(Silhouette Score)**锛氳　閲忚仛绫昏川閲?,'### 瀛︿範闅惧害\n\n**闅惧害**锛氬叆闂ㄧ骇\n\n### 瀛︿範寤鸿\n\n1. **姒傚康鐞嗚В**锛氬厛鐞嗚В鑱氱被鐨勫熀鏈€濇兂\n2. **浠ｇ爜瀹炵幇**锛氭帹鑽愪娇鐢╯klearn搴撳疄鐜癨n3. **瀹炶返搴旂敤**锛氬湪鐪熷疄鏁版嵁闆嗕笂缁冧範\n\n### 鎺ㄨ崘璧勬簮\n\n寰呮坊鍔?,NULL,1,0,1,'2026-04-02 22:50:31','2026-04-22 20:55:35'),(2,6,'浜哄伐鏅鸿兘鐨勫畾涔?,'鐞嗚В浜哄伐鏅鸿兘鐨勫熀鏈畾涔?,'## 浜哄伐鏅鸿兘鐨勫畾涔塡n\n浜哄伐鏅鸿兘鏄绠楁満绉戝鐨勪竴涓垎鏀紝鏃ㄥ湪鍒涢€犺兘澶熸ā鎷熴€佸欢浼稿拰鎵╁睍浜虹被鏅鸿兘鐨勭郴缁熴€俓n\n### 寮轰汉宸ユ櫤鑳?vs 寮变汉宸ユ櫤鑳絓n\n- **寮变汉宸ユ櫤鑳?*锛氫笓娉ㄤ簬鐗瑰畾浠诲姟鐨勬櫤鑳界郴缁燂紙濡傝闊冲姪鎵嬶級\n- **寮轰汉宸ユ櫤鑳?*锛氬叿鏈夐€氱敤鏅鸿兘鐨勭郴缁燂紙濡備汉绫荤骇鍒殑AI锛塡n\n### 鏍稿績鐩爣\n\n1. 鐭ヨ瘑鎺ㄧ悊锛氭ā鎷熶汉绫荤殑閫昏緫鎺ㄧ悊鑳藉姏\n2. 鑷姩瀛︿範锛氫粠鏁版嵁涓嚜鍔ㄨ幏鍙栫煡璇哱n3. 鏅鸿兘浜や簰锛氳嚜鐒跺湴涓庝汉绫昏繘琛屼氦娴乗n\n### 鎶€鏈垎鏀痋n\n| 鍒嗘敮 | 鎻忚堪 | 搴旂敤 |\n|------|------|------|\n| 鏈哄櫒瀛︿範 | 浠庢暟鎹腑瀛︿範 | 鎺ㄨ崘绯荤粺銆侀娴嬪垎鏋?|\n| 璁＄畻鏈鸿瑙?| 鐞嗚В鍜屽鐞嗗浘鍍?| 浜鸿劯璇嗗埆銆佽嚜鍔ㄩ┚椹?|\n| 鑷劧璇█澶勭悊 | 鐞嗚В鍜岀敓鎴愯瑷€ | 鏈哄櫒缈昏瘧銆佽亰澶╂満鍣ㄤ汉 |\n| 鏈哄櫒浜哄 | 鏅鸿兘鏈哄櫒浜?| 宸ヤ笟鏈哄櫒浜恒€佹湇鍔℃満鍣ㄤ汉 |\n','course',NULL,NULL,NULL,'[{\"title\":\"寰呮坊鍔燶",\"url\":\"#\",\"description\":\"鏆傛棤澶栭儴璧勬簮閾炬帴锛屽緟绠＄悊鍛樻坊鍔燶",\"icon\":\"el-icon-warning\",\"rating\":0,\"tag\":\"寰呮坊鍔燶",\"featured\":false}]','## 浠€涔堟槸浜哄伐鏅鸿兘\n\n浜哄伐鏅鸿兘锛圓rtificial Intelligence锛夋槸鐮旂┒寮€鍙戠敤浜庢ā鎷熴€佸欢浼稿拰鎵╁睍浜虹殑鏅鸿兘鐨勭悊璁恒€佹柟娉曘€佹妧鏈強搴旂敤绯荤粺鐨勪竴闂ㄦ柊鐨勬妧鏈瀛︺€俓n\n### 寮哄急浜哄伐鏅鸿兘\n\n- **寮变汉宸ユ櫤鑳?*锛氫笓娉ㄤ簬鐗瑰畾浠诲姟锛屽璇煶鍔╂墜銆佸浘鍍忚瘑鍒玕n- **寮轰汉宸ユ櫤鑳?*锛氬叿鏈夐€氱敤鏅鸿兘锛岃兘鍍忎汉绫讳竴鏍锋€濊€冨拰鎺ㄧ悊锛堢洰鍓嶄粛鏄爺绌剁洰鏍囷級\n\n### 鏍稿績鐩爣\n\n1. 鐭ヨ瘑鎺ㄧ悊锛氭ā鎷熶汉绫荤殑閫昏緫鎺ㄧ悊鑳藉姏\n2. 鑷姩瀛︿範锛氫粠鏁版嵁涓嚜鍔ㄨ幏鍙栫煡璇哱n3. 鏅鸿兘浜や簰锛氳嚜鐒跺湴涓庝汉绫昏繘琛屼氦娴乗n\n### 鎶€鏈垎鏀痋n\n鏈哄櫒瀛︿範銆佽绠楁満瑙嗚銆佽嚜鐒惰瑷€澶勭悊銆佹満鍣ㄤ汉瀛︾瓑','### 瀛︿範闅惧害\n\n**闅惧害**锛氬叆闂ㄧ骇\n\n### 瀛︿範寤鸿\n\n1. **閫傚悎浜虹兢**锛氶浂鍩虹瀛︿範鑰咃紝瀵笰I鎰熷叴瓒ｇ殑浠讳綍浜篭n2. **瀛︿範璺嚎**锛氬缓璁厛閫氳繃瑙嗛璇剧▼浜嗚ВAI鏁翠綋杞粨\n\n### 鎺ㄨ崘璧勬簮\n\n寰呮坊鍔?,NULL,1,1,1,'2026-04-22 19:30:21','2026-04-22 20:55:35'),(3,6,'浜哄伐鏅鸿兘鐨勫彂灞曞巻绋?,'浜嗚ВAI浠庤癁鐢熷埌鐜板湪鐨勫巻鍙?,'## 浜哄伐鏅鸿兘鍙戝睍鍘嗙▼\n\n### 钀岃娊鏈燂紙1940-1956锛塡n- **1943骞?*锛歁cCulloch鍜孭itts鎻愬嚭绁炵粡鍏冩ā鍨媆n- **1950骞?*锛氬浘鐏靛彂琛ㄣ€婅绠楁満鍣ㄤ笌鏅鸿兘銆嬶紝鎻愬嚭鍥剧伒娴嬭瘯\n- **1956骞?*锛氳揪鐗硅寘鏂細璁紝AI姒傚康姝ｅ紡璇炵敓\n\n### 绗竴娆℃氮娼紙1956-1974锛塡n- 绗﹀彿涓讳箟鐩涜\n- 閫氱敤闂姹傝В鍣紙GPS锛塡n- ELIZA鑱婂ぉ绋嬪簭\n- **灞€闄?*锛氳绠楄兘鍔涗笉瓒砛n\n### 绗簩娆℃氮娼紙1980-1987锛塡n- **涓撳绯荤粺**鍏磋捣\n- 鏃ユ湰绗簲浠ｈ绠楁満璁″垝\n- 绁炵粡缃戠粶鐮旂┒缁х画鍙戝睍\n\n### 绗笁娆℃氮娼紙1993-鑷充粖锛塡n- **1997骞?*锛欼BM娣辫摑鎴樿儨鍥介檯璞℃鍐犲啗\n- **2011骞?*锛欼BM娌冩．鍦↗eopardy鑾疯儨\n- **2016骞?*锛欰lphaGo鎴樿儨鏉庝笘鐭砛n- **2020骞磋嚦浠?*锛氬ぇ璇█妯″瀷绐佺牬鎬ц繘灞昞n\n### 鏈潵瓒嬪娍\n\n1. 閫氱敤浜哄伐鏅鸿兘锛圓GI锛夌爺绌禱n2. 鍙В閲夾I\n3. AI瀹夊叏涓庡榻怽n4. 澶氭ā鎬丄I绯荤粺\n','document',NULL,NULL,NULL,'[{\"title\":\"寰呮坊鍔燶",\"url\":\"#\",\"description\":\"鏆傛棤澶栭儴璧勬簮閾炬帴锛屽緟绠＄悊鍛樻坊鍔燶",\"icon\":\"el-icon-warning\",\"rating\":0,\"tag\":\"寰呮坊鍔燶",\"featured\":false}]','## 浜哄伐鏅鸿兘鍙戝睍鍘嗙▼\n\n### 钀岃娊鏈燂紙1940-1956锛塡n\n- 1943骞达細McCulloch鍜孭itts鎻愬嚭绁炵粡鍏冩ā鍨媆n- 1950骞达細鍥剧伒鍙戣〃銆婅绠楁満鍣ㄤ笌鏅鸿兘銆媆n- 1956骞达細杈剧壒鑼呮柉浼氳锛孉I姝ｅ紡璇炵敓\n\n### 涓夋娴疆\n\n- **绗竴娆?1956-1974)**锛氱鍙蜂富涔夌洓琛孿n- **绗簩娆?1980-1987)**锛氫笓瀹剁郴缁熷叴璧穃n- **绗笁娆?1993-鑷充粖)**锛氭繁搴﹀涔犵獊鐮存€ц繘灞?,'### 瀛︿範闅惧害\n\n**闅惧害**锛氬叆闂ㄧ骇\n\n### 瀛︿範寤鸿\n\n杩欓儴鍒嗗唴瀹归€傚悎浣滀负鍘嗗彶鑳屾櫙浜嗚В锛屼笉闇€瑕佹繁鍏ョ爺绌剁粏鑺傘€俓n\n### 鎺ㄨ崘璧勬簮\n\n寰呮坊鍔?,NULL,1,2,1,'2026-04-22 19:30:21','2026-04-22 20:55:35'),(4,6,'浜哄伐鏅鸿兘鐨勭爺绌堕鍩?,'浜嗚ВAI鐨勪富瑕佺爺绌舵柟鍚?,'## 浜哄伐鏅鸿兘鐮旂┒棰嗗煙\n\n### 涓昏鐮旂┒鏂瑰悜\n\n#### 1. 鏈哄櫒瀛︿範 (Machine Learning)\n璁╄绠楁満浠庢暟鎹腑鑷姩瀛︿範鐨勭瀛n\n#### 2. 娣卞害瀛︿範 (Deep Learning)\n浣跨敤澶氬眰绁炵粡缃戠粶杩涜鐗瑰緛瀛︿範\n\n#### 3. 璁＄畻鏈鸿瑙?(Computer Vision)\n浣挎満鍣ㄨ兘澶熺湅鎳傚浘鍍忓拰瑙嗛\n- 鍥惧儚鍒嗙被銆佺洰鏍囨娴嬨€佽涔夊垎鍓瞈n- 搴旂敤锛氫汉鑴歌瘑鍒€佽嚜鍔ㄩ┚椹躲€佸尰瀛﹀奖鍍廫n\n#### 4. 鑷劧璇█澶勭悊 (NLP)\n浣挎満鍣ㄨ兘澶熺悊瑙ｅ拰鐢熸垚浜虹被璇█\n- 鏈哄櫒缈昏瘧銆佹儏鎰熷垎鏋愩€侀棶绛旂郴缁焅n- 澶ц瑷€妯″瀷锛圠LM锛塡n\n#### 5. 璇煶璇嗗埆 (Speech Recognition)\n灏嗚闊宠浆鎹负鏂囨湰\n- 璇煶鍔╂墜銆佸疄鏃剁炕璇慭n\n#### 6. 鏈哄櫒浜哄 (Robotics)\n璁捐鍜屾帶鍒舵櫤鑳芥満鍣ㄤ汉\n- 宸ヤ笟鏈哄櫒浜恒€佹湇鍔℃満鍣ㄤ汉銆佹棤浜烘満\n\n#### 7. 鐭ヨ瘑鍥捐氨 (Knowledge Graph)\n缁撴瀯鍖栬〃绀哄疄浣撳強鍏跺叧绯籠n- 鎼滅储寮曟搸銆侀棶绛旂郴缁焅n\n#### 8. 鎺ㄨ崘绯荤粺 (Recommendation System)\n涓€у寲鍐呭鎺ㄨ崘\n- 鐢靛晢鎺ㄨ崘銆佽棰戞帹鑽怽n',NULL,NULL,NULL,NULL,'[{\"title\":\"寰呮坊鍔燶",\"url\":\"#\",\"description\":\"鏆傛棤澶栭儴璧勬簮閾炬帴锛屽緟绠＄悊鍛樻坊鍔燶",\"icon\":\"el-icon-warning\",\"rating\":0,\"tag\":\"寰呮坊鍔燶",\"featured\":false}]','## 浜哄伐鏅鸿兘鐮旂┒棰嗗煙\n\n### 涓昏鐮旂┒鏂瑰悜\n\n1. **鏈哄櫒瀛︿範**锛氫粠鏁版嵁涓嚜鍔ㄥ涔燶n2. **娣卞害瀛︿範**锛氬灞傜缁忕綉缁滅壒寰佸涔燶n3. **璁＄畻鏈鸿瑙?*锛氳鏈哄櫒鐪嬫噦鍥惧儚鍜岃棰慭n4. **鑷劧璇█澶勭悊**锛氱悊瑙ｅ拰鐢熸垚浜虹被璇█\n5. **璇煶璇嗗埆**锛氬皢璇煶杞崲涓烘枃鏈琝n6. **鏈哄櫒浜哄**锛氳璁″拰鎺у埗鏅鸿兘鏈哄櫒浜篭n7. **鐭ヨ瘑鍥捐氨**锛氱粨鏋勫寲琛ㄧず瀹炰綋鍏崇郴\n8. **鎺ㄨ崘绯荤粺**锛氫釜鎬у寲鍐呭鎺ㄨ崘','### 瀛︿範闅惧害\n\n**闅惧害**锛氬叆闂ㄧ骇\n\n### 瀛︿範寤鸿\n\n浜嗚В鍚勪釜鐮旂┒棰嗗煙鐨勫熀鏈蹇碉紝鍚庣画鍙互閫夋嫨鎰熷叴瓒ｇ殑鏂瑰悜娣卞叆瀛︿範銆俓n\n### 鎺ㄨ崘璧勬簮\n\n寰呮坊鍔?,NULL,1,3,1,'2026-04-22 19:30:21','2026-04-22 20:55:35'),(5,6,'浜哄伐鏅鸿兘鐨勫簲鐢ㄥ満鏅?,'浜嗚ВAI鍦ㄥ悇琛屼笟鐨勫疄闄呭簲鐢?,'## AI搴旂敤鍦烘櫙\n\n### 鍖荤枟鍋ュ悍\n- **鍖诲褰卞儚璇婃柇**锛歑鍏夈€丆T銆丮RI鍒嗘瀽\n- **鑽墿鐮斿彂**锛氬姞閫熸柊鑽彂鐜癨n- **杈呭姪璇婃柇**锛氱棁鐘跺垎鏋愬拰鐤剧梾棰勬祴\n- **鎵嬫湳鏈哄櫒浜?*锛氱簿鍑嗘墜鏈緟鍔‐n\n### 閲戣瀺鏈嶅姟\n- **椋庢帶妯″瀷**锛氫俊鐢ㄨ瘎浼般€佸弽娆鸿瘓\n- **鏅鸿兘鎶曢【**锛氫釜鎬у寲鎶曡祫寤鸿\n- **绠楁硶浜ゆ槗**锛氶珮棰戜氦鏄撶瓥鐣n- **瀹㈡埛鏈嶅姟**锛氭櫤鑳藉鏈峔n\n### 浜ら€氬嚭琛孿n- **鑷姩椹鹃┒**锛歀4/L5绾ф棤浜洪┚椹禱n- **鏅鸿兘浜ら€?*锛氫俊鍙蜂紭鍖栥€佹嫢鍫甸娴媆n- **璺緞瑙勫垝**锛氬疄鏃跺鑸紭鍖朶n\n### 鏁欒偛棰嗗煙\n- **鏅鸿兘杈呭**锛氫釜鎬у寲瀛︿範鎺ㄨ崘\n- **浣滀笟鎵规敼**锛氳嚜鍔ㄨ瘎鍒嗗拰鍙嶉\n- **瀛︿範鍒嗘瀽**锛氶璀﹀拰骞查\n\n### 鍒堕€犱笟\n- **璐ㄩ噺妫€娴?*锛氳瑙夌己闄锋娴媆n- **棰勬祴鎬х淮鎶?*锛氳澶囨晠闅滈璀n- **鏌旀€х敓浜?*锛氭櫤鑳芥帓浜n',NULL,NULL,NULL,NULL,'[{\"title\":\"寰呮坊鍔燶",\"url\":\"#\",\"description\":\"鏆傛棤澶栭儴璧勬簮閾炬帴锛屽緟绠＄悊鍛樻坊鍔燶",\"icon\":\"el-icon-warning\",\"rating\":0,\"tag\":\"寰呮坊鍔燶",\"featured\":false}]','## AI搴旂敤鍦烘櫙\n\n### 鍖荤枟鍋ュ悍\n\n- 鍖诲褰卞儚璇婃柇锛圶鍏夈€丆T銆丮RI鍒嗘瀽锛塡n- 鑽墿鐮斿彂锛氬姞閫熸柊鑽彂鐜癨n- 杈呭姪璇婃柇锛氱棁鐘跺垎鏋愬拰鐤剧梾棰勬祴\n\n### 閲戣瀺鏈嶅姟\n\n- 椋庢帶妯″瀷锛氫俊鐢ㄨ瘎浼般€佸弽娆鸿瘓\n- 鏅鸿兘鎶曢【锛氫釜鎬у寲鎶曡祫寤鸿\n- 绠楁硶浜ゆ槗锛氶珮棰戜氦鏄撶瓥鐣n\n### 浜ら€氬嚭琛孿n\n- 鑷姩椹鹃┒锛歀4/L5绾ф棤浜洪┚椹禱n- 鏅鸿兘浜ら€氾細淇″彿浼樺寲銆佹嫢鍫甸娴媆n\n### 鍏朵粬棰嗗煙\n\n鏁欒偛銆佸埗閫犱笟銆佸ū涔愬獟浣撱€佸畨鍏ㄧ洃鎺х瓑','### 瀛︿範闅惧害\n\n**闅惧害**锛氬叆闂ㄧ骇\n\n### 瀛︿範寤鸿\n\n杩欓儴鍒嗗唴瀹归€傚悎浣滀负浜嗚В鎬у涔狅紝瀹為檯搴旂敤涓渶瑕佺粨鍚堝叿浣撻鍩熸繁鍏ョ爺绌躲€俓n\n### 鎺ㄨ崘璧勬簮\n\n寰呮坊鍔?,NULL,1,4,1,'2026-04-22 19:30:21','2026-04-22 20:55:35'),(6,6,'浜哄伐鏅鸿兘鐨勪鸡鐞嗕笌鎸戞垬','浜嗚ВAI鍙戝睍甯︽潵鐨勪鸡鐞嗛棶棰?,'## AI浼︾悊涓庢寫鎴榎n\n### 浼︾悊闂\n\n1. **闅愮淇濇姢**锛氭暟鎹敹闆嗗拰浣跨敤杈圭晫\n2. **绠楁硶鍋忚**锛氬叕骞虫€у拰姝ц闂\n3. **璐ｄ换褰掑睘**锛欰I鍐崇瓥澶辫鐨勮矗浠昏瀹歕n4. **灏变笟褰卞搷**锛氳嚜鍔ㄥ寲瀵瑰氨涓氱殑鍐插嚮\n5. **姝﹀櫒鍖栭闄?*锛欰I鍐涗簨搴旂敤\n\n### 鎶€鏈寫鎴榎n\n1. **鍙В閲婃€?*锛氭繁搴﹀涔犵殑榛戠洅闂\n2. **瀹夊叏鎬?*锛氬鎶楁牱鏈敾鍑籠n3. **鏁版嵁渚濊禆**锛氶珮璐ㄩ噺鏁版嵁闇€姹俓n4. **璁＄畻鎴愭湰**锛氳缁冭祫婧愭秷鑰梊n5. **娉涘寲鑳藉姏**锛氳法棰嗗煙閫傚簲鎬n\n### 瀹夊叏椋庨櫓\n\n- **瀵归綈闂**锛氱‘淇滱I鐩爣涓庝汉绫荤洰鏍囦竴鑷碶n- **鑳藉姏鎺у埗**锛氶槻姝I瓒呰秺浜虹被鎺у埗\n- **婊ョ敤闃茶寖**锛氶槻姝I鐢ㄤ簬鏈夊鐩殑\n\n### 绀句細褰卞搷\n\n1. **鏁板瓧楦挎矡**锛欰I鍙戝睍涓嶅潎琛n2. **淇℃伅鑼ф埧**锛氱畻娉曟帹鑽愬悓璐ㄥ寲\n3. **娣卞害浼€?*锛氳櫄鍋囦俊鎭硾婊n',NULL,NULL,NULL,NULL,'[{\"title\":\"寰呮坊鍔燶",\"url\":\"#\",\"description\":\"鏆傛棤澶栭儴璧勬簮閾炬帴锛屽緟绠＄悊鍛樻坊鍔燶",\"icon\":\"el-icon-warning\",\"rating\":0,\"tag\":\"寰呮坊鍔燶",\"featured\":false}]','## AI浼︾悊涓庢寫鎴榎n\n### 浼︾悊闂\n\n1. **闅愮淇濇姢**锛氭暟鎹敹闆嗗拰浣跨敤杈圭晫\n2. **绠楁硶鍋忚**锛氬叕骞虫€у拰姝ц闂\n3. **璐ｄ换褰掑睘**锛欰I鍐崇瓥澶辫鐨勮矗浠昏瀹歕n4. **灏变笟褰卞搷**锛氳嚜鍔ㄥ寲瀵瑰氨涓氱殑鍐插嚮\n\n### 鎶€鏈寫鎴榎n\n1. **鍙В閲婃€?*锛氭繁搴﹀涔犵殑榛戠洅闂\n2. **瀹夊叏鎬?*锛氬鎶楁牱鏈敾鍑籠n3. **鏁版嵁渚濊禆**锛氶珮璐ㄩ噺鏁版嵁闇€姹俓n\n### 绀句細褰卞搷\n\n- 鏁板瓧楦挎矡锛欰I鍙戝睍涓嶅潎琛n- 淇℃伅鑼ф埧锛氱畻娉曟帹鑽愬悓璐ㄥ寲\n- 娣卞害浼€狅細铏氬亣淇℃伅娉涙互','### 瀛︿範闅惧害\n\n**闅惧害**锛氬叆闂ㄧ骇\n\n### 瀛︿範寤鸿\n\n杩欓儴鍒嗗唴瀹归€傚悎浣滀负琛ュ厖鐭ヨ瘑浜嗚В锛孉I浼︾悊鏃ョ泭閲嶈锛屽缓璁叧娉ㄣ€俓n\n### 鎺ㄨ崘璧勬簮\n\n寰呮坊鍔?,NULL,2,5,1,'2026-04-22 19:30:21','2026-04-22 20:55:35'),(7,7,'鏈哄櫒瀛︿範姒傝堪','鐞嗚В鏈哄櫒瀛︿範鐨勫畾涔夊拰宸ヤ綔鍘熺悊','## 鏈哄櫒瀛︿範姒傝堪\n\n### 瀹氫箟\n鏈哄櫒瀛︿範鏄鑳介€氳繃缁忛獙鑷姩鏀硅繘鐨勮绠楁満绠楁硶鐨勭爺绌躲€俓n\n### 缁勬垚瑕佺礌\n1. **鏁版嵁**锛氳缁冩牱鏈琝n2. **妯″瀷**锛氬涔犵殑鍋囪绌洪棿\n3. **绠楁硶**锛氫紭鍖栨柟娉昞n4. **璇勪及鎸囨爣**锛氳　閲忔ā鍨嬫€ц兘\n\n### 宸ヤ綔娴佺▼\n```\n鏁版嵁鏀堕泦 鈫?鏁版嵁棰勫鐞?鈫?鐗瑰緛宸ョ▼ 鈫?妯″瀷璁粌 鈫?妯″瀷璇勪及 鈫?閮ㄧ讲\n```\n\n### 閲嶈姒傚康\n- **鐗瑰緛(Feature)**锛氳緭鍏ュ彉閲廫n- **鏍囩(Label)**锛氳緭鍑虹洰鏍嘰n- **璁粌闆?Training Set)**锛氬涔犵敤鐨勬暟鎹甛n- **娴嬭瘯闆?Test Set)**锛氳瘎浼扮敤鐨勬暟鎹甛n- **娉涘寲鑳藉姏(Generalization)**锛氬鏂版暟鎹殑閫傚簲鑳藉姏\n','document',NULL,NULL,NULL,'[{\"title\":\"鍚存仼杈炬満鍣ㄥ涔狅紙涓枃锛塡",\"url\":\"https://www.bilibili.com/video/BV1owrpYKEtP/\",\"description\":\"2025骞村叕璁ゆ渶濂界殑鏈哄櫒瀛︿範璇剧▼锛屽惔鎭╄揪鎺堣锛岄厤鏈変腑鏂囧瓧骞曘€佽浠躲€佷唬鐮佸拰瀹炴垬椤圭洰\",\"icon\":\"el-icon-video-camera\",\"rating\":5,\"tag\":\"瑙嗛璇剧▼\",\"featured\":true},{\"title\":\"鑿滈笩鏁欑▼鏈哄櫒瀛︿範\",\"url\":\"https://www.runoob.com/ml/ml-tutorial.html\",\"description\":\"闈炲父閫傚悎鍒濆鑰咃紝鍐呭閫氫織鏄撴噦锛岄厤鏈夊畬鏁寸殑浠ｇ爜绀轰緥\",\"icon\":\"el-icon-document\",\"rating\":5,\"tag\":\"鍦ㄧ嚎鏁欑▼\",\"featured\":false}]','## 浠€涔堟槸鏈哄櫒瀛︿範\n\n鏈哄櫒瀛︿範锛圡achine Learning锛夋槸浜哄伐鏅鸿兘锛圓I锛夌殑涓€涓垎鏀紝瀹冧娇璁＄畻鏈虹郴缁熻兘澶熷埄鐢ㄦ暟鎹拰绠楁硶鑷姩瀛︿範鍜屾敼杩涘叾鎬ц兘銆俓n\n### 鏈哄櫒瀛︿範涓庝紶缁熺紪绋嬬殑鍖哄埆\n\n| 浼犵粺缂栫▼ | 鏈哄櫒瀛︿範 |\n|----------|----------|\n| 绋嬪簭鍛樼紪鍐欐槑纭殑瑙勫垯 | 璁＄畻鏈轰粠鏁版嵁涓涔犺鍒?|\n| 閫傜敤浜庨棶棰樻槑纭€佽鍒欐竻鏅扮殑鎯呭喌 | 閫傜敤浜庡鏉傘€佽鍒欓毦浠ユ槑纭殑鎯呭喌 |\n| 渚嬪瓙锛氱紪鍐欒绠楀櫒绋嬪簭 | 渚嬪瓙锛氳瘑鍒瀮鍦鹃偖浠剁殑绋嬪簭 |\n\n### 鏈哄櫒瀛︿範鐨勪笁澶ц绱燶n\n1. **鏁版嵁**锛氭満鍣ㄥ涔犵殑鐕冩枡锛岃川閲忚秺楂樸€佹暟閲忚秺澶氱殑鏁版嵁锛岄€氬父鑳借妯″瀷瀛﹀緱瓒婂ソ\n   - 璁粌鏁版嵁锛氱敤鏉ユ暀妯″瀷鐨勬暟鎹甛n   - 娴嬭瘯鏁版嵁锛氱敤鏉ユ楠屾ā鍨嬪涔犳晥鏋滅殑鏁版嵁\n   - 鐪熷疄鏁版嵁锛氭ā鍨嬪湪瀹為檯搴旂敤涓亣鍒扮殑鏂版暟鎹甛n\n2. **绠楁硶**锛氭満鍣ㄥ涔犵殑瀛︿範鏂规硶锛屼笉鍚岀殑绠楁硶閫傜敤浜庝笉鍚岀被鍨嬬殑闂\n   - 鐩戠潱瀛︿範锛氭湁鏍囧噯绛旀鐨勫涔燶n   - 鏃犵洃鐫ｅ涔狅細娌℃湁鏍囧噯绛旀锛岃嚜宸辨壘瑙勫緥\n   - 寮哄寲瀛︿範锛氶€氳繃璇曢敊鍜屽鍔辨潵瀛︿範\n\n3. **妯″瀷**锛氬涔犵殑缁撴灉锛屽氨鍍忓鐢熷鍒扮殑鐭ヨ瘑涓€鏍穃n   - 璁粌杩囩▼锛氱畻娉曚粠鏁版嵁涓涔犺寰媆n   - 鎺ㄧ悊杩囩▼锛氫娇鐢ㄥ鍒扮殑瑙勫緥鍋氶娴媆n\n### 搴旂敤棰嗗煙\n\n鏈哄櫒瀛︿範宸茬粡骞挎硾搴旂敤浜庢帹鑽愮郴缁熴€佸浘鍍忚瘑鍒€佽闊宠瘑鍒€侀噾铻嶅垎鏋愩€佽嚜鍔ㄩ┚椹剁瓑浼楀棰嗗煙銆?,'### 瀛︿範闅惧害\n\n**闅惧害**锛氬叆闂ㄧ骇\n\n### 鎺ㄨ崘璧勬簮\n\n**瑙嗛璇剧▼**锛堟帹鑽愪紭鍏堬級锛歕n- 鍚存仼杈炬満鍣ㄥ涔犺绋嬶紙鍝斿摡鍝斿摡锛? 2025骞村叕璁ゆ渶濂界殑鏈哄櫒瀛︿範璇剧▼锛岄厤鏈変腑鏂囧瓧骞曘€佽浠躲€佷唬鐮佸拰瀹炴垬椤圭洰\n\n**鍦ㄧ嚎鏁欑▼**锛歕n- 鑿滈笩鏁欑▼鏈哄櫒瀛︿範 - 闈炲父閫傚悎鍒濆鑰咃紝鍐呭閫氫織鏄撴噦锛岄厤鏈夊畬鏁寸殑浠ｇ爜绀轰緥\n\n### 瀛︿範寤鸿\n\n1. **鍏堢湅瑙嗛**锛氬缓璁厛瑙傜湅鍚存仼杈捐绋嬶紝寤虹珛姒傚康鎬х悊瑙n2. **鍋氱粌涔?*锛氭瘡瀛﹀畬涓€鑺傝棰戝悗锛屽畬鎴愬搴旂殑浠ｇ爜浣滀笟鍜岃鍚庝範棰榎n3. **鍙傝€冩暀绋?*锛氫娇鐢ㄨ彍楦熸暀绋嬭繘琛屽揩閫熸煡闃呭拰缁冧範\n4. **鍋氶」鐩?*锛氬熀纭€瀹屾垚鍚庯紝鎺ㄨ崘灏濊瘯Kaggle鍏ラ棬姣旇禌濡俆itanic鐢熷瓨棰勬祴\n\n### 璇剧▼鍐呭\n\n鍚存仼杈炬満鍣ㄥ涔犺绋嬫兜鐩栵細\n- 鐩戠潱瀛︿範锛堢嚎鎬у洖褰掋€侀€昏緫鍥炲綊銆佺缁忕綉缁滐級\n- 鏃犵洃鐫ｅ涔狅紙鑱氱被銆侀檷缁达級\n- 涓撻锛堝喅绛栨爲銆乆GBoost銆佹帹鑽愮郴缁燂級\n- 娣卞害瀛︿範鍩虹\n- 鏈哄櫒瀛︿範寮€鍙戞渶浣冲疄璺?,NULL,1,1,1,'2026-04-22 19:30:21','2026-04-22 20:51:53'),(8,7,'鐩戠潱瀛︿範璇﹁В','鏈夋爣绛炬暟鎹殑瀛︿範鏂规硶','## 鐩戠潱瀛︿範\n\n### 姒傚康\n鐩戠潱瀛︿範浣跨敤宸叉爣娉ㄧ殑璁粌鏁版嵁瀛︿範杈撳叆鍒拌緭鍑虹殑鏄犲皠鍏崇郴銆俓n\n### 鍒嗙被闂\n棰勬祴绂绘暎鏍囩\n- 浜屽垎绫伙細鏄?鍚︺€佸瀮鍦鹃偖浠?姝ｅ父閭欢\n- 澶氬垎绫伙細鍥剧墖鍒嗙被銆佺柧鐥呰瘖鏂璡n\n### 鍥炲綊闂\n棰勬祴杩炵画鍊糪n- 鎴夸环棰勬祴銆佽偂绁ㄤ环鏍笺€佹俯搴﹂娴媆n\n### 甯哥敤绠楁硶\n\n| 绠楁硶 | 绫诲瀷 | 閫傜敤鍦烘櫙 |\n|------|------|----------|\n| 绾挎€у洖褰?| 鍥炲綊 | 杩炵画鍊奸娴?|\n| 閫昏緫鍥炲綊 | 鍒嗙被 | 浜屽垎绫婚棶棰?|\n| 鍐崇瓥鏍?| 鍒嗙被/鍥炲綊 | 瑙勫垯鍙В閲婃€?|\n| 闅忔満妫灄 | 鍒嗙被/鍥炲綊 | 闆嗘垚瀛︿範 |\n| SVM | 鍒嗙被 | 楂樼淮鏁版嵁 |\n| 绁炵粡缃戠粶 | 鍒嗙被/鍥炲綊 | 澶嶆潅妯″紡 |\n','document',NULL,NULL,NULL,'[{\"title\":\"寰呮坊鍔燶",\"url\":\"#\",\"description\":\"鏆傛棤澶栭儴璧勬簮閾炬帴锛屽緟绠＄悊鍛樻坊鍔燶",\"icon\":\"el-icon-warning\",\"rating\":0,\"tag\":\"寰呮坊鍔燶",\"featured\":false}]','## 鐩戠潱瀛︿範璇﹁В\n\n### 姒傚康\n\n浣跨敤宸叉爣娉ㄧ殑璁粌鏁版嵁瀛︿範杈撳叆鍒拌緭鍑虹殑鏄犲皠鍏崇郴銆俓n\n### 鍒嗙被闂\n\n棰勬祴绂绘暎鏍囩\n- 浜屽垎绫伙細鏄?鍚︺€佸瀮鍦鹃偖浠?姝ｅ父閭欢\n- 澶氬垎绫伙細鍥剧墖鍒嗙被銆佺柧鐥呰瘖鏂璡n\n### 鍥炲綊闂\n\n棰勬祴杩炵画鍊糪n- 鎴夸环棰勬祴銆佽偂绁ㄤ环鏍笺€佹俯搴﹂娴媆n\n### 甯哥敤绠楁硶\n\n| 绠楁硶 | 绫诲瀷 | 閫傜敤鍦烘櫙 |\n|------|------|----------|\n| 绾挎€у洖褰?| 鍥炲綊 | 杩炵画鍊奸娴?|\n| 閫昏緫鍥炲綊 | 鍒嗙被 | 浜屽垎绫婚棶棰?|\n| 鍐崇瓥鏍?| 鍒嗙被/鍥炲綊 | 瑙勫垯鍙В閲婃€?|\n| SVM | 鍒嗙被 | 楂樼淮鏁版嵁 |','### 瀛︿範闅惧害\n\n**闅惧害**锛氬熀纭€\n\n### 瀛︿範寤鸿\n\n1. **绠楁硶閫夋嫨**锛氭牴鎹棶棰樼被鍨嬮€夋嫨鍚堥€傜畻娉昞n2. **璇勪及鎸囨爣**锛氬垎绫荤敤鍑嗙‘鐜囥€佺簿纭巼銆佸彫鍥炵巼锛涘洖褰掔敤MSE銆丷虏\n\n### 鎺ㄨ崘璧勬簮\n\n寰呮坊鍔?,NULL,1,2,1,'2026-04-22 19:30:21','2026-04-22 20:55:35'),(9,7,'鏃犵洃鐫ｅ涔犺瑙?,'鏃犳爣绛炬暟鎹殑瀛︿範鏂规硶','## 鏃犵洃鐫ｅ涔燶n\n### 姒傚康\n鏃犵洃鐫ｅ涔犱粠鏈爣娉ㄧ殑鏁版嵁涓彂鐜版ā寮忓拰缁撴瀯銆俓n\n### 鑱氱被(Clustering)\n灏嗙浉浼兼牱鏈垎鍒板悓涓€绨嘰n- K-means\n- 灞傛鑱氱被\n- DBSCAN\n\n### 闄嶇淮(Dimensionality Reduction)\n鍑忓皯鐗瑰緛鏁伴噺鍚屾椂淇濈暀淇℃伅\n- PCA\n- t-SNE\n- UMAP\n\n### 寮傚父妫€娴?Anomaly Detection)\n璇嗗埆寮傚父鏁版嵁鐐筡n- Isolation Forest\n- One-Class SVM\n\n### 鍏宠仈瑙勫垯(Association Rule)\n鍙戠幇鏁版嵁椤逛箣闂寸殑鍏崇郴\n- Apriori\n- FP-Growth\n','document',NULL,NULL,NULL,'[{\"title\":\"寰呮坊鍔燶",\"url\":\"#\",\"description\":\"鏆傛棤澶栭儴璧勬簮閾炬帴锛屽緟绠＄悊鍛樻坊鍔燶",\"icon\":\"el-icon-warning\",\"rating\":0,\"tag\":\"寰呮坊鍔燶",\"featured\":false}]','## 鏃犵洃鐫ｅ涔犺瑙n\n### 姒傚康\n\n浠庢湭鏍囨敞鐨勬暟鎹腑鍙戠幇妯″紡鍜岀粨鏋勩€俓n\n### 涓昏浠诲姟\n\n1. **鑱氱被**锛氬皢鐩镐技鏍锋湰鍒嗗埌鍚屼竴绨嘰n   - K-means銆佸眰娆¤仛绫汇€丏BSCAN\n\n2. **闄嶇淮**锛氬噺灏戠壒寰佹暟閲忓悓鏃朵繚鐣欎俊鎭痋n   - PCA銆乼-SNE銆乁MAP\n\n3. **寮傚父妫€娴?*锛氳瘑鍒紓甯告暟鎹偣\n\n4. **鍏宠仈瑙勫垯**锛氬彂鐜版暟鎹」涔嬮棿鐨勫叧绯?,'### 瀛︿範闅惧害\n\n**闅惧害**锛氳繘闃禱n\n### 瀛︿範寤鸿\n\n1. **鑱氱被鍏ラ棬**锛欿-means鏄渶绠€鍗曞疄鐢ㄧ殑鑱氱被绠楁硶\n2. **闄嶇淮蹇呭**锛歅CA鏄熀纭€锛屽繀椤绘帉鎻n\n### 鎺ㄨ崘璧勬簮\n\n寰呮坊鍔?,NULL,2,3,1,'2026-04-22 19:30:21','2026-04-22 20:55:35'),(10,7,'妯″瀷璇勪及鎸囨爣','琛￠噺妯″瀷鎬ц兘鐨勬柟娉?,'## 妯″瀷璇勪及鎸囨爣\n\n### 鍒嗙被鎸囨爣\n\n#### 鍑嗙‘鐜?(Accuracy)\n姝ｇ‘棰勬祴鐨勬瘮渚媆n```\nAccuracy = (TP + TN) / (TP + TN + FP + FN)\n```\n\n#### 绮剧‘鐜?(Precision)\n棰勬祴涓烘渚嬩腑瀹為檯涓烘渚嬬殑姣斾緥\n```\nPrecision = TP / (TP + FP)\n```\n\n#### 鍙洖鐜?(Recall)\n瀹為檯姝ｄ緥涓姝ｇ‘棰勬祴鐨勬瘮渚媆n```\nRecall = TP / (TP + FN)\n```\n\n#### F1鍒嗘暟\n绮剧‘鐜囧拰鍙洖鐜囩殑璋冨拰骞冲潎\n```\nF1 = 2 * (Precision * Recall) / (Precision + Recall)\n```\n\n### 鍥炲綊鎸囨爣\n\n#### 鍧囨柟璇樊 (MSE)\n```\nMSE = (1/n) * 危(y_actual - y_pred)虏\n```\n\n#### 骞冲潎缁濆璇樊 (MAE)\n```\nMAE = (1/n) * 危|y_actual - y_pred|\n```\n\n#### R虏 鍐冲畾绯绘暟\n琛￠噺妯″瀷瀵规暟鎹殑鎷熷悎绋嬪害\n',NULL,NULL,NULL,NULL,'[{\"title\":\"寰呮坊鍔燶",\"url\":\"#\",\"description\":\"鏆傛棤澶栭儴璧勬簮閾炬帴锛屽緟绠＄悊鍛樻坊鍔燶",\"icon\":\"el-icon-warning\",\"rating\":0,\"tag\":\"寰呮坊鍔燶",\"featured\":false}]','## 妯″瀷璇勪及鎸囨爣\n\n### 鍒嗙被鎸囨爣\n\n#### 鍑嗙‘鐜?(Accuracy)\n姝ｇ‘棰勬祴鐨勬瘮渚媆n\n#### 绮剧‘鐜?(Precision)\n棰勬祴涓烘渚嬩腑瀹為檯涓烘渚嬬殑姣斾緥\n\n#### 鍙洖鐜?(Recall)\n瀹為檯姝ｄ緥涓姝ｇ‘棰勬祴鐨勬瘮渚媆n\n#### F1鍒嗘暟\n绮剧‘鐜囧拰鍙洖鐜囩殑璋冨拰骞冲潎\n\n### 鍥炲綊鎸囨爣\n\n- **MSE**锛氬潎鏂硅宸甛n- **MAE**锛氬钩鍧囩粷瀵硅宸甛n- **R虏**锛氬喅瀹氱郴鏁?,'### 瀛︿範闅惧害\n\n**闅惧害**锛氬熀纭€\n\n### 瀛︿範寤鸿\n\n杩欎簺璇勪及鎸囨爣鏄ā鍨嬭瘎浼扮殑鍩虹锛屽繀椤绘帉鎻°€俓n\n### 鎺ㄨ崘璧勬簮\n\n寰呮坊鍔?,NULL,2,4,1,'2026-04-22 19:30:21','2026-04-22 20:55:35'),(11,7,'杩囨嫙鍚堜笌娆犳嫙鍚?,'鐞嗚В妯″瀷璁粌涓殑甯歌闂','## 杩囨嫙鍚堜笌娆犳嫙鍚圽n\n### 娆犳嫙鍚?(Underfitting)\n妯″瀷杩囦簬绠€鍗曪紝鏃犳硶鎹曟崏鏁版嵁涓殑妯″紡\n\n**琛ㄧ幇**锛歕n- 璁粌闆嗗拰娴嬭瘯闆嗘€ц兘閮藉樊\n- 楂樺亸宸?High Bias)\n\n**瑙ｅ喅鏂规硶**锛歕n1. 澧炲姞妯″瀷澶嶆潅搴n2. 澧炲姞鐗瑰緛\n3. 鍑忓皯姝ｅ垯鍖朶n\n### 杩囨嫙鍚?(Overfitting)\n妯″瀷杩囦簬澶嶆潅锛岃浣忎簡璁粌鏁版嵁鐨勫櫔澹癨n\n**琛ㄧ幇**锛歕n- 璁粌闆嗘€ц兘濂斤紝娴嬭瘯闆嗘€ц兘宸甛n- 楂樻柟宸?High Variance)\n\n**瑙ｅ喅鏂规硶**锛歕n1. 澧炲姞璁粌鏁版嵁\n2. 鍑忓皯妯″瀷澶嶆潅搴n3. 姝ｅ垯鍖?L1/L2)\n4. Dropout\n5. 鏃╁仠(Early Stopping)\n6. 浜ゅ弶楠岃瘉\n\n### 鍋忓樊-鏂瑰樊鏉冭　 (Bias-Variance Tradeoff)\n```\n鎬昏宸?= 鍋忓樊虏 + 鏂瑰樊 + 涓嶅彲绾﹁宸甛n```\n',NULL,NULL,NULL,NULL,'[{\"title\":\"寰呮坊鍔燶",\"url\":\"#\",\"description\":\"鏆傛棤澶栭儴璧勬簮閾炬帴锛屽緟绠＄悊鍛樻坊鍔燶",\"icon\":\"el-icon-warning\",\"rating\":0,\"tag\":\"寰呮坊鍔燶",\"featured\":false}]','## 杩囨嫙鍚堜笌娆犳嫙鍚圽n\n### 娆犳嫙鍚?(Underfitting)\n\n妯″瀷杩囦簬绠€鍗曪紝鏃犳硶鎹曟崏鏁版嵁涓殑妯″紡\n\n**琛ㄧ幇**锛氳缁冮泦鍜屾祴璇曢泦鎬ц兘閮藉樊\n\n**瑙ｅ喅鏂规硶**锛歕n1. 澧炲姞妯″瀷澶嶆潅搴n2. 澧炲姞鐗瑰緛\n3. 鍑忓皯姝ｅ垯鍖朶n\n### 杩囨嫙鍚?(Overfitting)\n\n妯″瀷杩囦簬澶嶆潅锛岃浣忎簡璁粌鏁版嵁鐨勫櫔澹癨n\n**琛ㄧ幇**锛氳缁冮泦鎬ц兘濂斤紝娴嬭瘯闆嗘€ц兘宸甛n\n**瑙ｅ喅鏂规硶**锛歕n1. 澧炲姞璁粌鏁版嵁\n2. 鍑忓皯妯″瀷澶嶆潅搴n3. 姝ｅ垯鍖?L1/L2)\n4. Dropout\n5. 鏃╁仠\n\n### 鍋忓樊-鏂瑰樊鏉冭　\n\n鎬昏宸?= 鍋忓樊虏 + 鏂瑰樊 + 涓嶅彲绾﹁宸?,'### 瀛︿範闅惧害\n\n**闅惧害**锛氳繘闃禱n\n### 瀛︿範寤鸿\n\n鐞嗚В杩囨嫙鍚堝拰娆犳嫙鍚堢殑姒傚康瀵逛簬妯″瀷璋冧紭闈炲父閲嶈銆俓n\n### 鎺ㄨ崘璧勬簮\n\n寰呮坊鍔?,NULL,2,5,1,'2026-04-22 19:30:21','2026-04-22 20:55:35'),(12,7,'鐗瑰緛宸ョ▼','鏁版嵁棰勫鐞嗗拰鐗瑰緛澶勭悊','鐗瑰緛宸ョ▼锛氭暟鎹澶勭悊鍖呮嫭缂哄け鍊煎鐞嗐€佸紓甯稿€煎鐞嗗拰鏁版嵁鏍囧噯鍖栵紱鐗瑰緛鍙樻崲鍖呮嫭瀵规暟鍙樻崲銆丅ox-Cox鍙樻崲鍜屽垎妗讹紱鐗瑰緛閫夋嫨鍖呮嫭杩囨护娉曘€佸寘瑁呮硶鍜屽祵鍏ユ硶锛涚壒寰佹彁鍙栧寘鎷琍CA銆丼VD鍜屾枃鏈壒寰乀F-IDF銆?,NULL,NULL,NULL,NULL,'[{\"title\":\"寰呮坊鍔燶",\"url\":\"#\",\"description\":\"鏆傛棤澶栭儴璧勬簮閾炬帴锛屽緟绠＄悊鍛樻坊鍔燶",\"icon\":\"el-icon-warning\",\"rating\":0,\"tag\":\"寰呮坊鍔燶",\"featured\":false}]','## 鐗瑰緛宸ョ▼\n\n### 鏁版嵁棰勫鐞哱n\n1. **缂哄け鍊煎鐞?*\n   - 鍒犻櫎銆佸潎鍊煎～鍏呫€侀娴嬫ā鍨嬪～鍏匼n\n2. **寮傚父鍊煎鐞?*\n   - 缁熻鏂规硶锛?蟽鍘熷垯锛夈€両QR鏂规硶\n\n3. **鏁版嵁鏍囧噯鍖?*\n   - Min-Max褰掍竴鍖朶n   - Z-score鏍囧噯鍖朶n\n### 鐗瑰緛鍙樻崲\n\n1. 瀵规暟鍙樻崲锛氬鐞嗗亸鎬佸垎甯僜n2. Box-Cox鍙樻崲锛氭鎬佸寲\n3. 鍒嗘《(Binning)锛氱鏁ｅ寲杩炵画鍙橀噺\n\n### 鐗瑰緛閫夋嫨\n\n1. 杩囨护娉曪細鐩稿叧绯绘暟銆佸崱鏂规楠孿n2. 鍖呰娉曪細閫掑綊鐗瑰緛娑堥櫎\n3. 宓屽叆娉曪細L1姝ｅ垯鍖栥€佹爲妯″瀷鐗瑰緛閲嶈鎬?,'### 瀛︿範闅惧害\n\n**闅惧害**锛氳繘闃禱n\n### 瀛︿範寤鸿\n\n鐗瑰緛宸ョ▼鏄満鍣ㄥ涔犱腑闈炲父閲嶈鐨勪竴鐜紝鐩存帴褰卞搷妯″瀷鎬ц兘銆俓n\n### 鎺ㄨ崘璧勬簮\n\n寰呮坊鍔?,NULL,3,6,1,'2026-04-22 19:30:21','2026-04-22 20:55:35'),(13,7,'绁炵粡缃戠粶鍩虹','鐞嗚В绁炵粡缃戠粶鐨勫熀鏈師鐞?,'绁炵粡缃戠粶鍩虹锛氱缁忓厓妯″瀷鍖呮嫭杈撳叆銆佹潈閲嶃€佸亸缃拰婵€娲诲嚱鏁般€傚父鐢ㄦ縺娲诲嚱鏁板寘鎷琒igmoid銆乀anh銆丷eLU鍜孡eaky ReLU銆傜綉缁滅粨鏋勫寘鎷緭鍏ュ眰銆侀殣钘忓眰鍜岃緭鍑哄眰銆傚涔犳満鍒跺寘鎷墠鍚戜紶鎾€佹崯澶卞嚱鏁板拰鍙嶅悜浼犳挱銆?,NULL,NULL,NULL,NULL,'[{\"title\":\"寰呮坊鍔燶",\"url\":\"#\",\"description\":\"鏆傛棤澶栭儴璧勬簮閾炬帴锛屽緟绠＄悊鍛樻坊鍔燶",\"icon\":\"el-icon-warning\",\"rating\":0,\"tag\":\"寰呮坊鍔燶",\"featured\":false}]','## 绁炵粡缃戠粶鍩虹\n\n### 绁炵粡鍏冩ā鍨媆n\n- 杈撳叆锛歺鈧? x鈧? ..., x鈧橽n- 鏉冮噸锛歸鈧? w鈧? ..., w鈧橽n- 鍋忕疆锛歜\n- 婵€娲诲嚱鏁帮細蟽\n- 杈撳嚭锛歽 = 蟽(危w岬岬?+ b)\n\n### 甯哥敤婵€娲诲嚱鏁癨n\n| 鍑芥暟 | 鍏紡 | 鐗圭偣 |\n|------|------|------|\n| Sigmoid | 1/(1+e鈦凰? | 杈撳嚭0-1锛屾槗楗卞拰 |\n| Tanh | (e耍-e鈦凰?/(e耍+e鈦凰? | 杈撳嚭-1鍒? |\n| ReLU | max(0,x) | 璁＄畻蹇紝姊害娑堝け灏?|\n\n### 缃戠粶缁撴瀯\n\n1. 杈撳叆灞傦細鎺ユ敹鐗瑰緛\n2. 闅愯棌灞傦細鐗瑰緛鎻愬彇\n3. 杈撳嚭灞傦細棰勬祴缁撴灉','### 瀛︿範闅惧害\n\n**闅惧害**锛氳繘闃禱n\n### 瀛︿範寤鸿\n\n鐞嗚В绁炵粡缃戠粶鐨勫熀鏈師鐞嗘槸瀛︿範娣卞害瀛︿範鐨勫熀纭€銆俓n\n### 鎺ㄨ崘璧勬簮\n\n寰呮坊鍔?,NULL,2,7,1,'2026-04-22 19:30:21','2026-04-22 20:55:35'),(14,8,'娣卞害瀛︿範姒傝堪','浜嗚В娣卞害瀛︿範鐨勫彂灞曞拰搴旂敤','## 娣卞害瀛︿範姒傝堪\n\n### 浠€涔堟槸娣卞害瀛︿範\n娣卞害瀛︿範鏄娇鐢ㄥ叿鏈夊涓殣钘忓眰鐨勭缁忕綉缁滄潵瀛︿範鏁版嵁鐨勫眰娆″寲琛ㄧず銆俓n\n### 鍙戝睍鍘嗙▼\n1. **1943骞?*锛氱缁忓厓妯″瀷璇炵敓\n2. **1986骞?*锛氬弽鍚戜紶鎾畻娉昞n3. **2006骞?*锛氭繁搴︿俊蹇电綉缁滐紝娣卞害瀛︿範姝ｅ紡鎻愬嚭\n4. **2012骞?*锛欰lexNet鍦↖mageNet绔炶禌绐佺牬\n5. **2017骞?*锛歍ransformer鏋舵瀯\n6. **2020骞磋嚦浠?*锛氬ぇ璇█妯″瀷鐖嗗彂\n\n### 鏍稿績浼樺娍\n1. **鑷姩鐗瑰緛瀛︿範**锛氭棤闇€鎵嬪伐璁捐鐗瑰緛\n2. **绔埌绔涔?*锛氱洿鎺ヤ粠鍘熷鏁版嵁鍒拌緭鍑篭n3. **閫氱敤鎬?*锛氬彲搴旂敤浜庡绉嶄换鍔n4. **鍙墿灞曟€?*锛氭暟鎹秺澶氭€ц兘瓒婂ソ\n\n### 搴旂敤棰嗗煙\n- 璁＄畻鏈鸿瑙夛紙鍥惧儚鍒嗙被銆佺洰鏍囨娴嬶級\n- 鑷劧璇█澶勭悊锛堟満鍣ㄧ炕璇戙€佹枃鏈敓鎴愶級\n- 璇煶璇嗗埆锛堣闊冲姪鎵嬨€佸０绾硅瘑鍒級\n','document',NULL,NULL,NULL,'[{\"title\":\"寰呮坊鍔燶",\"url\":\"#\",\"description\":\"鏆傛棤澶栭儴璧勬簮閾炬帴锛屽緟绠＄悊鍛樻坊鍔燶",\"icon\":\"el-icon-warning\",\"rating\":0,\"tag\":\"寰呮坊鍔燶",\"featured\":false}]','娣卞害瀛︿範鏄娇鐢ㄥ叿鏈夊涓殣钘忓眰鐨勭缁忕綉缁滄潵瀛︿範鏁版嵁鐨勫眰娆″寲琛ㄧず',NULL,NULL,1,1,1,'2026-04-22 19:30:21','2026-04-22 20:56:46'),(15,8,'鍗风Н绁炵粡缃戠粶CNN','鍥惧儚澶勭悊鐨勬牳蹇冪綉缁滅粨鏋?,'## 鍗风Н绁炵粡缃戠粶(CNN)\n\n### 鍩烘湰缁撴瀯\n1. **鍗风Н灞?Convolutional Layer)**\n   - 鍗风Н鏍?Filter/Kernel)\n   - 姝ラ暱(Stride)\n   - 濉厖(Padding)\n   - 鐗瑰緛鍥?Feature Map)\n\n2. **姹犲寲灞?Pooling Layer)**\n   - 鏈€澶ф睜鍖?Max Pooling)\n   - 骞冲潎姹犲寲(Average Pooling)\n\n3. **鍏ㄨ繛鎺ュ眰(Fully Connected Layer)**\n   - 鍒嗙被鍣╘n\n### 缁忓吀缃戠粶\n\n| 缃戠粶 | 骞翠唤 | 鍒涙柊鐐?|\n|------|------|--------|\n| LeNet | 1998 | 鏃╂湡CNN缁撴瀯 |\n| AlexNet | 2012 | Dropout銆丷eLU |\n| VGG | 2014 | 灏忓嵎绉牳鍫嗗彔 |\n| ResNet | 2015 | 娈嬪樊杩炴帴 |\n| EfficientNet | 2019 | 澶嶅悎缂╂斁 |\n','course',NULL,NULL,NULL,'[{\"title\":\"寰呮坊鍔燶",\"url\":\"#\",\"description\":\"鏆傛棤澶栭儴璧勬簮閾炬帴锛屽緟绠＄悊鍛樻坊鍔燶",\"icon\":\"el-icon-warning\",\"rating\":0,\"tag\":\"寰呮坊鍔燶",\"featured\":false}]','鍗风Н绁炵粡缃戠粶鏄笓闂ㄧ敤浜庡鐞嗗浘鍍忕殑绁炵粡缃戠粶锛屽寘鍚嵎绉眰銆佹睜鍖栧眰銆佸叏杩炴帴灞?,NULL,NULL,2,2,1,'2026-04-22 19:30:21','2026-04-22 20:56:46'),(16,8,'寰幆绁炵粡缃戠粶RNN','搴忓垪鏁版嵁澶勭悊鐨勭綉缁滅粨鏋?,'## 寰幆绁炵粡缃戠粶(RNN)\n\n### 鍩烘湰缁撴瀯\n- 鏃堕棿姝?timestep)锛歍\n- 闅愯棌鐘舵€侊細h\n- 杈撳叆锛歺\n- 杈撳嚭锛歰\n\n### 鍓嶅悜璁＄畻\n```\nh = f(W路h + U路x + b)\no = g(V路h + c)\n```\n\n### 闂\n1. **姊害娑堝け**锛氶暱搴忓垪渚濊禆闂\n2. **姊害鐖嗙偢**锛氳缁冧笉绋冲畾\n\n### 鏀硅繘鍙樹綋\n\n| 鍙樹綋 | 鏀硅繘 |\n|------|------|\n| LSTM | 闂ㄦ帶鏈哄埗锛岄暱鏈熶緷璧?|\n| GRU | 绠€鍖栭棬鎺э紝璁粌鏇村揩 |\n| Bi-RNN | 鍙屽悜淇℃伅 |\n\n### 搴旂敤鍦烘櫙\n- 鏈哄櫒缈昏瘧\n- 鏂囨湰鐢熸垚\n- 璇煶璇嗗埆\n- 鏃堕棿搴忓垪棰勬祴\n','document',NULL,NULL,NULL,'[{\"title\":\"寰呮坊鍔燶",\"url\":\"#\",\"description\":\"鏆傛棤澶栭儴璧勬簮閾炬帴锛屽緟绠＄悊鍛樻坊鍔燶",\"icon\":\"el-icon-warning\",\"rating\":0,\"tag\":\"寰呮坊鍔燶",\"featured\":false}]','## 寰幆绁炵粡缃戠粶(RNN)\n\n### 鍩烘湰缁撴瀯\n\n- 鏃堕棿姝?timestep)锛歍\n- 闅愯棌鐘舵€侊細h\n- 杈撳叆锛歺\n- 杈撳嚭锛歰\n\n### 鍓嶅悜璁＄畻\n\n$$h_t = f(W cdot h_{t-1} + U cdot x_t + b)$$\n\n### 闂\n\n1. **姊害娑堝け**锛氶暱搴忓垪渚濊禆闂\n2. **姊害鐖嗙偢**锛氳缁冧笉绋冲畾\n\n### 鏀硅繘鍙樹綋\n\n| 鍙樹綋 | 鏀硅繘 |\n|------|------|\n| LSTM | 闂ㄦ帶鏈哄埗锛岄暱鏈熶緷璧?|\n| GRU | 绠€鍖栭棬鎺э紝璁粌鏇村揩 |','### 瀛︿範闅惧害\n\n**闅惧害**锛氳繘闃禱n\n### 瀛︿範寤鸿\n\n1. **鍩虹姒傚康**锛氱悊瑙ｅ簭鍒楁暟鎹鐞嗙殑鍩烘湰鎬濇兂\n2. **LSTM/GRU**锛氭爣鍑哛NN鏈夋搴︽秷澶遍棶棰橈紝LSTM鍜孏RU鏄敼杩涚増鏈琝n\n### 鎺ㄨ崘璧勬簮\n\n寰呮坊鍔?,NULL,2,3,1,'2026-04-22 19:30:21','2026-04-22 20:55:35'),(17,8,'Transformer鏋舵瀯','鐜颁唬NLP鐨勬牳蹇冩灦鏋?,'## Transformer鏋舵瀯\n\n### 鏍稿績缁勪欢\n\n#### 1. 鑷敞鎰忓姏鏈哄埗(Self-Attention)\n```\nAttention(Q, K, V) = softmax(QK / 鈭歞) 脳 V\n```\n- Q(Query)锛氭煡璇㈠悜閲廫n- K(Key)锛氶敭鍚戦噺\n- V(Value)锛氬€煎悜閲廫n\n#### 2. 澶氬ご娉ㄦ剰鍔?Multi-Head Attention)\n骞惰璁＄畻澶氫釜娉ㄦ剰鍔沑n\n#### 3. 浣嶇疆缂栫爜(Positional Encoding)\n- 姝ｅ鸡/浣欏鸡缂栫爜\n- 鍙涔犵殑浣嶇疆宓屽叆\n\n#### 4. 鍓嶉缃戠粶(FFN)\n```\nFFN(x) = max(0, xW鈧?+ b鈧?W鈧?+ b鈧俓n```\n\n### 缁忓吀妯″瀷\n1. **BERT**锛氬弻鍚戠紪鐮佸櫒锛屾帺鐮佽瑷€妯″瀷\n2. **GPT**锛氬崟鍚戣В鐮佸櫒锛岃嚜鍥炲綊鐢熸垚\n3. **T5**锛欵ncoder-Decoder鏋舵瀯\n4. **ViT**锛歏ision Transformer\n','course',NULL,NULL,NULL,'[{\"title\":\"寰呮坊鍔燶",\"url\":\"#\",\"description\":\"鏆傛棤澶栭儴璧勬簮閾炬帴锛屽緟绠＄悊鍛樻坊鍔燶",\"icon\":\"el-icon-warning\",\"rating\":0,\"tag\":\"寰呮坊鍔燶",\"featured\":false}]','Transformer鏄熀浜庢敞鎰忓姏鏈哄埗鐨勬灦鏋勶紝鏄疊ERT銆丟PT绛夊ぇ妯″瀷鐨勫熀纭€',NULL,NULL,3,4,1,'2026-04-22 19:30:21','2026-04-22 20:56:46'),(18,8,'浼樺寲绠楁硶','绁炵粡缃戠粶璁粌鐨勪紭鍖栨柟娉?,'## 浼樺寲绠楁硶\n\n### 姊害涓嬮檷鍙樹綋\n\n#### 鎵归噺姊害涓嬮檷(BGD)\n- 浣跨敤鍏ㄩ儴鏁版嵁\n- 鏀舵暃绋冲畾锛屼絾鎱n\n#### 闅忔満姊害涓嬮檷(SGD)\n- 浣跨敤鍗曚釜鏍锋湰\n- 鏀舵暃蹇紝浣嗛渿鑽n\n#### 灏忔壒閲忔搴︿笅闄?Mini-Batch GD)\n- 浣跨敤涓€鎵规暟鎹甛n- 骞宠　鏁堢巼鍜岀ǔ瀹氭€n\n### 楂樼骇浼樺寲鍣╘n\n| 绠楁硶 | 鏇存柊瑙勫垯 | 鐗圭偣 |\n|------|----------|------|\n| SGD | 胃 = 胃 - 畏鈭嘗 | 绠€鍗曟湁鏁?|\n| Momentum | v = 纬v + 畏鈭嘗 | 鍔犻€熸敹鏁?|\n| AdaGrad | 胃 = 胃 - 畏/鈭?G+蔚)鈭嘗 | 鑷€傚簲瀛︿範鐜?|\n| RMSProp | 浣跨敤鎸囨暟琛板噺 | 澶勭悊闈炲钩绋抽棶棰?|\n| Adam | Momentum + RMSProp | 榛樿鏈€浼?|\n\n### 瀛︿範鐜囩瓥鐣n1. **鍥哄畾瀛︿範鐜?*\n2. **瀛︿範鐜囪“鍑?*\n3. **Warmup**\n4. **浣欏鸡閫€鐏?*\n','document',NULL,NULL,NULL,'[{\"title\":\"寰呮坊鍔燶",\"url\":\"#\",\"description\":\"鏆傛棤澶栭儴璧勬簮閾炬帴锛屽緟绠＄悊鍛樻坊鍔燶",\"icon\":\"el-icon-warning\",\"rating\":0,\"tag\":\"寰呮坊鍔燶",\"featured\":false}]','## 浼樺寲绠楁硶\n\n### 姊害涓嬮檷鍙樹綋\n\n- **BGD**锛氫娇鐢ㄥ叏閮ㄦ暟鎹紝鏀舵暃绋冲畾浣嗘參\n- **SGD**锛氫娇鐢ㄥ崟涓牱鏈紝鏀舵暃蹇絾闇囪崱\n- **Mini-Batch GD**锛氫娇鐢ㄤ竴鎵规暟鎹紝骞宠　鏁堢巼鍜岀ǔ瀹氭€n\n### 楂樼骇浼樺寲鍣╘n\n| 绠楁硶 | 鐗圭偣 |\n|------|------|\n| SGD | 绠€鍗曟湁鏁?|\n| Momentum | 鍔犻€熸敹鏁?|\n| AdaGrad | 鑷€傚簲瀛︿範鐜?|\n| RMSProp | 澶勭悊闈炲钩绋抽棶棰?|\n| Adam | 榛樿鏈€浼?|\n\n### 瀛︿範鐜囩瓥鐣n\n1. 鍥哄畾瀛︿範鐜嘰n2. 瀛︿範鐜囪“鍑廫n3. Warmup\n4. 浣欏鸡閫€鐏?,'### 瀛︿範闅惧害\n\n**闅惧害**锛氬熀纭€鍒拌繘闃禱n\n### 瀛︿範寤鸿\n\n1. **鍏ラ棬**锛氫粠SGD寮€濮媆n2. **宸ョ▼瀹炶返**锛氬ぇ澶氭暟鎯呭喌涓婣dam鏁堟灉寰堝ソ\n\n### 鎺ㄨ崘璧勬簮\n\n寰呮坊鍔?,NULL,2,5,1,'2026-04-22 19:30:21','2026-04-22 20:55:35'),(19,8,'鐢熸垚瀵规姉缃戠粶GAN','鐢熸垚妯″瀷鐨勬牳蹇冩柟娉?,'## 鐢熸垚瀵规姉缃戠粶(GAN)\n\n### 鍩烘湰鍘熺悊\nGAN鐢变袱涓綉缁滅粍鎴愶細\n- **鐢熸垚鍣?Generator)**锛氱敓鎴愬亣鏍锋湰\n- **鍒ゅ埆鍣?Discriminator)**锛氬尯鍒嗙湡鍋囨牱鏈琝n\n### 瀵规姉璁粌\n```\nmin_G max_D E[log D(x)] + E[log(1-D(G(z)))]\n```\n\n### 璁粌杩囩▼\n1. 鍥哄畾鐢熸垚鍣紝璁粌鍒ゅ埆鍣╘n2. 鍥哄畾鍒ゅ埆鍣紝璁粌鐢熸垚鍣╘n3. 浜ゆ浛杩唬\n\n### 缁忓吀GAN鍙樹綋\n\n| 妯″瀷 | 鍒涙柊 |\n|------|------|\n| DCGAN | 娣卞害鍗风НGAN |\n| WGAN | Wasserstein璺濈 |\n| CGAN | 鏉′欢鐢熸垚 |\n| StyleGAN | 椋庢牸鎺у埗 |\n| CycleGAN | 鍩熻縼绉?|\n\n### 搴旂敤\n- 鍥惧儚鐢熸垚\n- 鍥惧儚缈昏瘧\n- 瓒呭垎杈ㄧ巼\n- 鍥惧儚缂栬緫\n- 鏁版嵁澧炲己\n',NULL,NULL,NULL,NULL,'[{\"title\":\"寰呮坊鍔燶",\"url\":\"#\",\"description\":\"鏆傛棤澶栭儴璧勬簮閾炬帴锛屽緟绠＄悊鍛樻坊鍔燶",\"icon\":\"el-icon-warning\",\"rating\":0,\"tag\":\"寰呮坊鍔燶",\"featured\":false}]','## 鐢熸垚瀵规姉缃戠粶(GAN)\n\n### 鍩烘湰鍘熺悊\n\nGAN鐢变袱涓綉缁滅粍鎴愶細\n- **鐢熸垚鍣?Generator)**锛氱敓鎴愬亣鏍锋湰\n- **鍒ゅ埆鍣?Discriminator)**锛氬尯鍒嗙湡鍋囨牱鏈琝n\n### 瀵规姉璁粌\n\n$$min_G max_D E[log D(x)] + E[log(1-D(G(z)))]$$\n\n### 缁忓吀GAN鍙樹綋\n\n| 妯″瀷 | 鍒涙柊 |\n|------|------|\n| DCGAN | 娣卞害鍗风НGAN |\n| WGAN | Wasserstein璺濈 |\n| StyleGAN | 椋庢牸鎺у埗 |\n| CycleGAN | 鍩熻縼绉?|','### 瀛︿範闅惧害\n\n**闅惧害**锛氶珮绾n\n### 瀛︿範寤鸿\n\nGAN鏄敓鎴愭ā鍨嬬殑鏍稿績锛岀悊瑙ｅ叾鍘熺悊瀵逛簬鐢熸垚寮廇I瀛︿範寰堥噸瑕併€俓n\n### 鎺ㄨ崘璧勬簮\n\n寰呮坊鍔?,NULL,3,6,1,'2026-04-22 19:30:21','2026-04-22 20:55:35'),(20,9,'NLP姒傝堪','浜嗚ВNLP鐨勫彂灞曞拰搴旂敤','## 鑷劧璇█澶勭悊姒傝堪\n\n### 浠€涔堟槸NLP\n鑷劧璇█澶勭悊鏄绠楁満绉戝鍜屼汉宸ユ櫤鑳界殑浜ゅ弶棰嗗煙锛岀爺绌跺浣曞疄鐜颁汉鏈鸿嚜鐒惰瑷€浜や簰銆俓n\n### NLP浠诲姟鍒嗙被\n\n#### 鍩虹浠诲姟\n- 鍒嗚瘝(Word Segmentation)\n- 璇嶆€ф爣娉?POS Tagging)\n- 鍛藉悕瀹炰綋璇嗗埆(NER)\n- 渚濆瓨鍙ユ硶鍒嗘瀽\n\n#### 楂樺眰浠诲姟\n- 鏂囨湰鍒嗙被\n- 鎯呮劅鍒嗘瀽\n- 鏈哄櫒缈昏瘧\n- 闂瓟绯荤粺\n- 鏂囨湰鎽樿\n- 瀵硅瘽绯荤粺\n\n### 鎶€鏈鏋禱n```\n鏂囨湰 鈫?鍒嗚瘝 鈫?璇嶆€ф爣娉?鈫?鍛藉悕瀹炰綋璇嗗埆 鈫?鍙ユ硶鍒嗘瀽 鈫?璇箟鍒嗘瀽 鈫?浠诲姟杈撳嚭\n```\n','document',NULL,NULL,NULL,'[{\"title\":\"寰呮坊鍔燶",\"url\":\"#\",\"description\":\"鏆傛棤澶栭儴璧勬簮閾炬帴锛屽緟绠＄悊鍛樻坊鍔燶",\"icon\":\"el-icon-warning\",\"rating\":0,\"tag\":\"寰呮坊鍔燶",\"featured\":false}]','鑷劧璇█澶勭悊鏄璁＄畻鏈虹悊瑙ｅ拰鐢熸垚浜虹被璇█鐨勬妧鏈?,NULL,NULL,1,1,1,'2026-04-22 19:30:21','2026-04-22 20:56:46'),(21,9,'璇嶅悜閲忚〃绀?,'灏嗘枃鏈浆鎹负鏁板€艰〃绀?,'## 璇嶅悜閲忚〃绀篭n\n### 涓轰粈涔堥渶瑕佽瘝鍚戦噺\n璁＄畻鏈烘棤娉曠洿鎺ュ鐞嗘枃鏈紝闇€瑕佸皢鏂囨湰杞崲涓烘暟鍊煎悜閲忋€俓n\n### 鍙戝睍鍘嗙▼\n1. **绂绘暎琛ㄧず**锛歄ne-Hot缂栫爜\n2. **鍒嗗竷寮忚〃绀?*锛氳瘝宓屽叆(Word Embedding)\n3. **涓婁笅鏂囪〃绀?*锛氶璁粌妯″瀷\n\n### One-Hot缂栫爜\n- 璇嶈〃澶у皬涓篤\n- 姣忎釜璇嶈〃绀轰负V缁村悜閲廫n- 鍙湁瀵瑰簲浣嶇疆涓?锛屽叾浠栦负0\n\n**闂**锛氱淮搴︾伨闅俱€佽涔夐缚娌焅n\n### Word2Vec\nGoogle 2013骞存彁鍑虹殑璇嶅悜閲忔ā鍨媆n\n#### Skip-gram\n浠庝腑蹇冭瘝棰勬祴涓婁笅鏂嘰n\n#### CBOW\n浠庝笂涓嬫枃棰勬祴涓績璇峔n\n### 棰勮缁冭瑷€妯″瀷\n\n| 妯″瀷 | 鐗圭偣 |\n|------|------|\n| ELMo | 鍙屽悜LSTM |\n| BERT | 鍙屽悜涓婁笅鏂囨帺鐮?|\n| GPT | 鍗曞悜鑷洖褰?|\n| RoBERTa | 浼樺寲BERT |\n','document',NULL,NULL,NULL,'[{\"title\":\"寰呮坊鍔燶",\"url\":\"#\",\"description\":\"鏆傛棤澶栭儴璧勬簮閾炬帴锛屽緟绠＄悊鍛樻坊鍔燶",\"icon\":\"el-icon-warning\",\"rating\":0,\"tag\":\"寰呮坊鍔燶",\"featured\":false}]','## 璇嶅悜閲忚〃绀篭n\n### 涓轰粈涔堥渶瑕佽瘝鍚戦噺\n\n璁＄畻鏈烘棤娉曠洿鎺ュ鐞嗘枃鏈紝闇€瑕佸皢鏂囨湰杞崲涓烘暟鍊煎悜閲忋€俓n\n### 鍙戝睍鍘嗙▼\n\n1. **绂绘暎琛ㄧず**锛歄ne-Hot缂栫爜\n2. **鍒嗗竷寮忚〃绀?*锛氳瘝宓屽叆(Word Embedding)\n3. **涓婁笅鏂囪〃绀?*锛氶璁粌妯″瀷\n\n### Word2Vec\n\nGoogle 2013骞存彁鍑虹殑璇嶅悜閲忔ā鍨媆n- Skip-gram锛氫粠涓績璇嶉娴嬩笂涓嬫枃\n- CBOW锛氫粠涓婁笅鏂囬娴嬩腑蹇冭瘝\n\n### 棰勮缁冭瑷€妯″瀷\n\nBERT銆丟PT绛?,'### 瀛︿範闅惧害\n\n**闅惧害**锛氳繘闃禱n\n### 瀛︿範寤鸿\n\n1. **Word2Vec**锛氱悊瑙BOW鍜孲kip-gram涓ょ妯″瀷\n2. **棰勮缁冩ā鍨?*锛欱ERT鏄繀椤绘帉鎻＄殑姒傚康\n\n### 鎺ㄨ崘璧勬簮\n\n寰呮坊鍔?,NULL,2,2,1,'2026-04-22 19:30:21','2026-04-22 20:55:35'),(22,9,'鏂囨湰鍒嗙被','灏嗘枃鏈垎閰嶅埌棰勫畾涔夌被鍒?,'## 鏂囨湰鍒嗙被\n\n### 浠诲姟瀹氫箟\n缁欏畾鏂囨湰锛岄娴嬪叾鎵€灞炵被鍒玕n\n### 搴旂敤鍦烘櫙\n- 鍨冨溇閭欢妫€娴媆n- 鎯呮劅鍒嗘瀽\n- 鏂伴椈鍒嗙被\n- 鎰忓浘璇嗗埆\n\n### 浼犵粺鏂规硶\n1. **TF-IDF + 鍒嗙被鍣?*\n   - SVM\n   - 鏈寸礌璐濆彾鏂痋n   - 閫昏緫鍥炲綊\n\n2. **鐗瑰緛宸ョ▼**\n   - 璇嶈妯″瀷(BOW)\n   - N-gram鐗瑰緛\n   - 璇嶆€х壒寰乗n\n### 娣卞害瀛︿範鏂规硶\n\n#### CNN for Text\n```\nEmbedding 鈫?Conv 鈫?Pooling 鈫?FC 鈫?Output\n```\n\n#### RNN for Text\n```\nEmbedding 鈫?LSTM/GRU 鈫?FC 鈫?Output\n```\n\n#### Attention\n```\nEmbedding 鈫?Self-Attention 鈫?FC 鈫?Output\n```\n','document',NULL,NULL,NULL,'[{\"title\":\"寰呮坊鍔燶",\"url\":\"#\",\"description\":\"鏆傛棤澶栭儴璧勬簮閾炬帴锛屽緟绠＄悊鍛樻坊鍔燶",\"icon\":\"el-icon-warning\",\"rating\":0,\"tag\":\"寰呮坊鍔燶",\"featured\":false}]','鎶婃枃鏈垎閰嶅埌棰勫畾涔夌被鍒殑浠诲姟锛屽簲鐢ㄥ寘鎷瀮鍦鹃偖浠舵娴嬨€佹儏鎰熷垎鏋?,NULL,NULL,1,3,1,'2026-04-22 19:30:21','2026-04-22 20:56:46'),(23,9,'搴忓垪鍒板簭鍒楁ā鍨?,'澶勭悊搴忓垪鐢熸垚浠诲姟','## 搴忓垪鍒板簭鍒?Seq2Seq)妯″瀷\n\n### 浠诲姟瀹氫箟\n杈撳叆涓€涓簭鍒楋紝杈撳嚭鍙︿竴涓簭鍒梊n\n### 搴旂敤鍦烘櫙\n- 鏈哄櫒缈昏瘧锛氫綘濂?鈫?Hello\n- 鏂囨湰鎽樿锛氶暱鏂?鈫?鐭枃\n- 瀵硅瘽绯荤粺锛氶棶 鈫?绛擻n- 璇煶璇嗗埆锛氳闊?鈫?鏂囨湰\n\n### 鍩烘湰鏋舵瀯\n```\nEncoder 鈫?Context 鈫?Decoder\n```\n\n### Encoder\n澶勭悊杈撳叆搴忓垪锛岀敓鎴愪笂涓嬫枃鍚戦噺\n- RNN/LSTM/GRU\n- Transformer Encoder\n\n### Decoder\n鍩轰簬涓婁笅鏂囧悜閲忕敓鎴愯緭鍑哄簭鍒梊n- RNN/LSTM/GRU\n- Transformer Decoder\n\n### 娉ㄦ剰鍔涙満鍒禱n- 璁〥ecoder鍏虫敞杈撳叆鐨勭浉鍏抽儴鍒哱n- 瑙ｅ喅闀垮簭鍒椾俊鎭涪澶遍棶棰榎n',NULL,NULL,NULL,NULL,'[{\"title\":\"寰呮坊鍔燶",\"url\":\"#\",\"description\":\"鏆傛棤澶栭儴璧勬簮閾炬帴锛屽緟绠＄悊鍛樻坊鍔燶",\"icon\":\"el-icon-warning\",\"rating\":0,\"tag\":\"寰呮坊鍔燶",\"featured\":false}]','## 搴忓垪鍒板簭鍒?Seq2Seq)妯″瀷\n\n### 浠诲姟瀹氫箟\n\n杈撳叆涓€涓簭鍒楋紝杈撳嚭鍙︿竴涓簭鍒梊n\n### 搴旂敤鍦烘櫙\n\n- 鏈哄櫒缈昏瘧锛氫綘濂?鈫?Hello\n- 鏂囨湰鎽樿锛氶暱鏂?鈫?鐭枃\n- 瀵硅瘽绯荤粺锛氶棶 鈫?绛擻n\n### 鍩烘湰鏋舵瀯\n\n```\nEncoder 鈫?Context 鈫?Decoder\n```\n\n### 娉ㄦ剰鍔涙満鍒禱n\n- 璁〥ecoder鍏虫敞杈撳叆鐨勭浉鍏抽儴鍒哱n- 瑙ｅ喅闀垮簭鍒椾俊鎭涪澶遍棶棰?,'### 瀛︿範闅惧害\n\n**闅惧害**锛氳繘闃禱n\n### 瀛︿範寤鸿\n\nSeq2Seq鏄疦LP涓潪甯搁噸瑕佺殑妯″瀷鏋舵瀯锛屾槸Transformer鐨勫熀纭€銆俓n\n### 鎺ㄨ崘璧勬簮\n\n寰呮坊鍔?,NULL,2,4,1,'2026-04-22 19:30:21','2026-04-22 20:55:35'),(24,10,'鐭ヨ瘑鍥捐氨姒傝堪','鐞嗚В鐭ヨ瘑鍥捐氨鐨勫熀鏈蹇?,'## 鐭ヨ瘑鍥捐氨姒傝堪\n\n### 浠€涔堟槸鐭ヨ瘑鍥捐氨\n鐭ヨ瘑鍥捐氨鏄敤鍥剧粨鏋勮〃绀虹煡璇嗙殑璇箟缃戠粶锛岀敱鑺傜偣锛堝疄浣擄級鍜岃竟锛堝叧绯伙級缁勬垚銆俓n\n### 鏍稿績鍏冪礌\n1. **瀹炰綋(Entity)**\n   - 鐜板疄涓栫晫鐨勪簨鐗‐n   - 濡傦細浜恒€佸湴鐐广€佺粍缁囥€佹蹇礬n\n2. **鍏崇郴(Relation)**\n   - 瀹炰綋涔嬮棿鐨勮仈绯籠n   - 濡傦細浣嶄簬銆佸睘浜庛€侀厤鍋禱n\n3. **灞炴€?Attribute)**\n   - 瀹炰綋鐨勭壒寰乗n   - 濡傦細濮撳悕銆佸勾榫勩€侀鑹瞈n\n4. **涓夊厓缁?Triple)**\n   - 鐭ヨ瘑鐨勫熀鏈崟鍏僜n   - (澶村疄浣? 鍏崇郴, 灏惧疄浣?\n\n### 琛ㄧず绀轰緥\n```\n(寮犱笁, 灞呬綇浜? 鍖椾含)\n(鍖椾含, 浣嶄簬, 涓浗)\n(寮犱笁, 閰嶅伓, 鏉庡洓)\n```\n','document',NULL,NULL,NULL,'[{\"title\":\"寰呮坊鍔燶",\"url\":\"#\",\"description\":\"鏆傛棤澶栭儴璧勬簮閾炬帴锛屽緟绠＄悊鍛樻坊鍔燶",\"icon\":\"el-icon-warning\",\"rating\":0,\"tag\":\"寰呮坊鍔燶",\"featured\":false}]','鐢ㄥ浘缁撴瀯琛ㄧず鐭ヨ瘑鐨勮涔夌綉缁滐紝鐢卞疄浣撱€佸叧绯汇€佷笁鍏冪粍缁勬垚',NULL,NULL,1,1,1,'2026-04-22 19:30:21','2026-04-22 20:56:46'),(25,10,'鐭ヨ瘑鍥捐氨鏋勫缓','浠庢暟鎹腑鏋勫缓鐭ヨ瘑鍥捐氨','## 鐭ヨ瘑鍥捐氨鏋勫缓\n\n### 鏋勫缓娴佺▼\n```\n鏁版嵁鏀堕泦 鈫?鐭ヨ瘑鎶藉彇 鈫?鐭ヨ瘑铻嶅悎 鈫?鐭ヨ瘑瀛樺偍 鈫?搴旂敤鏈嶅姟\n```\n\n### 1. 鐭ヨ瘑鎶藉彇\n浠庝笉鍚屾潵婧愭娊鍙栫煡璇哱n\n#### 瀹炰綋鎶藉彇(NER)\n- 搴忓垪鏍囨敞鏂规硶\n- BERT-CRF\n\n#### 鍏崇郴鎶藉彇\n- 鐩戠潱瀛︿範鏂规硶\n- 杩滅▼鐩戠潱鏂规硶\n- 鑱斿悎鎶藉彇\n\n### 2. 鐭ヨ瘑铻嶅悎\n鏁村悎鏉ヨ嚜涓嶅悓鏉ユ簮鐨勭煡璇哱n\n#### 瀹炰綋瀵归綈\n- 鐩镐技搴﹁绠梊n- 琛ㄧず瀛︿範\n\n#### 鍐茬獊妫€娴媆n- 鎶曠エ绛栫暐\n- 缃俊搴﹀姞鏉僜n\n### 3. 鐭ヨ瘑瀛樺偍\n\n#### RDF鍥炬暟鎹簱\n- Apache Jena\n- Virtuoso\n\n#### 灞炴€у浘鏁版嵁搴揬n- Neo4j\n- Neptune\n',NULL,NULL,NULL,NULL,'[{\"title\":\"寰呮坊鍔燶",\"url\":\"#\",\"description\":\"鏆傛棤澶栭儴璧勬簮閾炬帴锛屽緟绠＄悊鍛樻坊鍔燶",\"icon\":\"el-icon-warning\",\"rating\":0,\"tag\":\"寰呮坊鍔燶",\"featured\":false}]','## 鐭ヨ瘑鍥捐氨鏋勫缓\n\n### 鏋勫缓娴佺▼\n\n鏁版嵁鏀堕泦 鈫?鐭ヨ瘑鎶藉彇 鈫?鐭ヨ瘑铻嶅悎 鈫?鐭ヨ瘑瀛樺偍 鈫?搴旂敤鏈嶅姟\n\n### 1. 鐭ヨ瘑鎶藉彇\n\n- **瀹炰綋鎶藉彇(NER)**锛氬簭鍒楁爣娉ㄦ柟娉曘€丅ERT-CRF\n- **鍏崇郴鎶藉彇**锛氱洃鐫ｅ涔犮€佽繙绋嬬洃鐫ｆ柟娉昞n\n### 2. 鐭ヨ瘑铻嶅悎\n\n- **瀹炰綋瀵归綈**锛氱浉浼煎害璁＄畻\n- **鍐茬獊妫€娴?*锛氭姇绁ㄧ瓥鐣n\n### 3. 鐭ヨ瘑瀛樺偍\n\n- RDF鍥炬暟鎹簱锛欰pache Jena\n- 灞炴€у浘鏁版嵁搴擄細Neo4j','### 瀛︿範闅惧害\n\n**闅惧害**锛氶珮绾n\n### 瀛︿範寤鸿\n\n鐭ヨ瘑鍥捐氨鏋勫缓娑夊強澶氫釜鎶€鏈幆鑺傦紝闇€瑕佹湁涓€瀹氱殑NLP鍩虹銆俓n\n### 鎺ㄨ崘璧勬簮\n\n寰呮坊鍔?,NULL,3,2,1,'2026-04-22 19:30:21','2026-04-22 20:55:35'),(26,10,'鐭ヨ瘑琛ㄧず瀛︿範','灏嗙煡璇嗗祵鍏ュ埌鍚戦噺绌洪棿','## 鐭ヨ瘑琛ㄧず瀛︿範\n\n### 浠€涔堟槸鐭ヨ瘑琛ㄧず瀛︿範\n灏嗙煡璇嗗浘璋变腑鐨勫疄浣撳拰鍏崇郴鏄犲皠鍒颁綆缁寸瀵嗗悜閲忕┖闂淬€俓n\n### 缁忓吀妯″瀷\n\n#### TransE\n鏍稿績鎬濇兂锛歨 + r 鈮?t\n```\n璺濈 = ||h + r - t||\n```\n\n閫傜敤涓€瀵逛竴鍏崇郴\n\n#### TransH\n璁╁疄浣撳湪涓嶅悓鍏崇郴涓嬫湁涓嶅悓琛ㄧず\n\n#### TransR\n瀹炰綋鍜屽叧绯诲湪涓嶅悓绌洪棿\n\n#### TransD\n鍔ㄦ€佹槧灏勭煩闃礬n\n### 璇勪及浠诲姟\n\n#### 閾炬帴棰勬祴\n棰勬祴缂哄け鐨勪笁鍏冪粍\n- 棰勬祴澶村疄浣擄細(? , r , t)\n- 棰勬祴灏惧疄浣擄細(h , r , ?)\n\n#### 涓夊厓缁勫垎绫籠n鍒ゆ柇涓夊厓缁勬槸鍚︽纭甛n',NULL,NULL,NULL,NULL,'[{\"title\":\"寰呮坊鍔燶",\"url\":\"#\",\"description\":\"鏆傛棤澶栭儴璧勬簮閾炬帴锛屽緟绠＄悊鍛樻坊鍔燶",\"icon\":\"el-icon-warning\",\"rating\":0,\"tag\":\"寰呮坊鍔燶",\"featured\":false}]','## 鐭ヨ瘑琛ㄧず瀛︿範\n\n### 浠€涔堟槸鐭ヨ瘑琛ㄧず瀛︿範\n\n灏嗙煡璇嗗浘璋变腑鐨勫疄浣撳拰鍏崇郴鏄犲皠鍒颁綆缁寸瀵嗗悜閲忕┖闂淬€俓n\n### 缁忓吀妯″瀷\n\n#### TransE\n\n鏍稿績鎬濇兂锛歨 + r 鈮?t\n\n閫傜敤涓€瀵逛竴鍏崇郴\n\n#### TransH\n\n璁╁疄浣撳湪涓嶅悓鍏崇郴涓嬫湁涓嶅悓琛ㄧず\n\n#### TransR\n\n瀹炰綋鍜屽叧绯诲湪涓嶅悓绌洪棿\n\n### 璇勪及浠诲姟\n\n- 閾炬帴棰勬祴\n- 涓夊厓缁勫垎绫?,'### 瀛︿範闅惧害\n\n**闅惧害**锛氶珮绾n\n### 瀛︿範寤鸿\n\n鐭ヨ瘑琛ㄧず瀛︿範鏄煡璇嗗浘璋遍鍩熺殑鏍稿績鐮旂┒鏂瑰悜銆俓n\n### 鎺ㄨ崘璧勬簮\n\n寰呮坊鍔?,NULL,3,3,1,'2026-04-22 19:30:21','2026-04-22 20:55:35'),(27,11,'AI浼︾悊姒傝堪','浜嗚ВAI浼︾悊鐨勫熀鏈蹇?,'## AI浼︾悊姒傝堪\n\n### 浠€涔堟槸AI浼︾悊\nAI浼︾悊鏄爺绌禔I寮€鍙戝拰浣跨敤杩囩▼涓亾寰烽棶棰樼殑瀛︾銆俓n\n### 鏍稿績鍘熷垯\n\n#### 1. 鏈夌泭鎬?Beneficence)\n- AI搴旇閫犵浜虹被\n- 淇冭繘浜虹被绂忕\n\n#### 2. 闈炰激瀹虫€?Non-maleficence)\n- 涓嶄激瀹充汉绫籠n- 灏婇噸浜虹被鏉冨埄\n\n#### 3. 鑷富鎬?Autonomy)\n- 灏婇噸浜虹被鍐崇瓥鏉僜n- 浜虹被淇濇寔鎺у埗\n\n#### 4. 鍏鎬?Justice)\n- 鍏钩鍒嗛厤鍒╃泭\n- 閬垮厤姝ц鍜屽亸瑙乗n\n#### 5. 鍙В閲婃€?Explainability)\n- AI鍐崇瓥鍙悊瑙n- 杩囩▼閫忔槑\n\n### 浼︾悊鍥板\n1. **鐢佃溅闅鹃**锛氳嚜鍔ㄩ┚椹跺喅绛朶n2. **闅愮vs渚垮埄**锛氭暟鎹娇鐢ㄨ竟鐣孿n3. **灏变笟vs鏁堢巼**锛氳嚜鍔ㄥ寲褰卞搷\n','document',NULL,NULL,NULL,'[{\"title\":\"寰呮坊鍔燶",\"url\":\"#\",\"description\":\"鏆傛棤澶栭儴璧勬簮閾炬帴锛屽緟绠＄悊鍛樻坊鍔燶",\"icon\":\"el-icon-warning\",\"rating\":0,\"tag\":\"寰呮坊鍔燶",\"featured\":false}]','鐮旂┒AI寮€鍙戝拰浣跨敤杩囩▼涓殑閬撳痉闂锛屽寘鎷殣绉併€佸亸瑙併€佽矗浠?,NULL,NULL,1,1,1,'2026-04-22 19:30:21','2026-04-22 20:56:46'),(28,11,'绠楁硶鍋忚涓庡叕骞?,'鐞嗚В鍜岃В鍐矨I鍏钩鎬ч棶棰?,'## 绠楁硶鍋忚涓庡叕骞砛n\n### 浠€涔堟槸绠楁硶鍋忚\nAI绯荤粺鍦ㄥ喅绛栦腑瀵规煇浜涚兢浣撲骇鐢熺郴缁熸€т笉鍏钩銆俓n\n### 鍋忚鏉ユ簮\n\n#### 1. 鏁版嵁鍋忚\n- 璁粌鏁版嵁涓嶅钩琛n- 鍘嗗彶鍋忚寤剁画\n- 鏍囨敞璐ㄩ噺宸紓\n\n#### 2. 绠楁硶鍋忚\n- 鐗瑰緛閫夋嫨鍋忓樊\n- 妯″瀷鍋囪鍋忓樊\n- 浼樺寲鐩爣鍋忓樊\n\n### 鍏钩鎬у畾涔塡n\n#### 浜哄彛缁熻瀛﹀叕骞砛n瀵逛笉鍚岀兢浣撳簲鏈夌浉鍚岄娴嬬巼\n\n#### 鍧囩瓑鏈轰細\n瀵圭浉鍚屾潯浠剁殑涓綋搴旀湁鐩稿悓棰勬祴\n\n#### 鏍″噯鍏钩\n棰勬祴姒傜巼搴斾笌瀹為檯姒傜巼涓€鑷碶n\n### 瑙ｅ喅鏂规\n\n#### 鏁版嵁灞傞潰\n1. 鏁版嵁骞宠　鍜屽寮篭n2. 鍋忚妫€娴嬪拰淇\n3. 鍏钩鎬ф暟鎹敹闆哱n\n#### 绠楁硶灞傞潰\n1. 鍏钩鎬х害鏉熶紭鍖朶n2. 瀵规姉鍘诲亸瑙乗n3. 澶氫换鍔″涔燶n',NULL,NULL,NULL,NULL,'[{\"title\":\"寰呮坊鍔燶",\"url\":\"#\",\"description\":\"鏆傛棤澶栭儴璧勬簮閾炬帴锛屽緟绠＄悊鍛樻坊鍔燶",\"icon\":\"el-icon-warning\",\"rating\":0,\"tag\":\"寰呮坊鍔燶",\"featured\":false}]','## 绠楁硶鍋忚涓庡叕骞砛n\n### 浠€涔堟槸绠楁硶鍋忚\n\nAI绯荤粺鍦ㄥ喅绛栦腑瀵规煇浜涚兢浣撲骇鐢熺郴缁熸€т笉鍏钩銆俓n\n### 鍋忚鏉ユ簮\n\n1. **鏁版嵁鍋忚**锛氳缁冩暟鎹笉骞宠　銆佸巻鍙插亸瑙佸欢缁璡n2. **绠楁硶鍋忚**锛氱壒寰侀€夋嫨鍋忓樊銆佷紭鍖栫洰鏍囧亸宸甛n\n### 鍏钩鎬у畾涔塡n\n- **浜哄彛缁熻瀛﹀叕骞?*锛氬涓嶅悓缇や綋搴旀湁鐩稿悓棰勬祴鐜嘰n- **鍧囩瓑鏈轰細**锛氬鐩稿悓鏉′欢鐨勪釜浣撳簲鏈夌浉鍚岄娴媆n\n### 瑙ｅ喅鏂规\n\n- 鏁版嵁灞傞潰锛氭暟鎹钩琛″拰澧炲己\n- 绠楁硶灞傞潰锛氬叕骞虫€х害鏉熶紭鍖?,'### 瀛︿範闅惧害\n\n**闅惧害**锛氳繘闃禱n\n### 瀛︿範寤鸿\n\nAI鍏钩鎬ф棩鐩婇噸瑕侊紝寤鸿浜嗚В鐩稿叧姒傚康鍜屾柟娉曘€俓n\n### 鎺ㄨ崘璧勬簮\n\n寰呮坊鍔?,NULL,2,2,1,'2026-04-22 19:30:21','2026-04-22 20:55:35'),(29,11,'AI瀹夊叏涓庡鎶楁敾鍑?,'浜嗚ВAI瀹夊叏濞佽儊鍜岄槻鎶?,'## AI瀹夊叏涓庡鎶楁敾鍑籠n\n### 瀵规姉鏀诲嚮绫诲瀷\n\n#### 1. 瀵规姉鏍锋湰(Adversarial Examples)\n鍦ㄨ緭鍏ヤ腑娣诲姞浜虹被闅句互瀵熻鐨勬壈鍔紝瀵艰嚧妯″瀷閿欒\n\n```\nx_adv = x + 蔚路sign(鈭嘷x J(胃, x, y))\n```\n\n#### 2. 鏁版嵁鎶曟瘨(Data Poisoning)\n鍦ㄨ缁冩暟鎹腑妞嶅叆鎭舵剰鏍锋湰\n\n#### 3. 妯″瀷鍊掑簱(Model Inversion)\n浠庢ā鍨嬭緭鍑烘仮澶嶈缁冩暟鎹甛n\n#### 4. 妯″瀷鍔寔(Model Hijacking)\n灏嗘伓鎰忛€昏緫娉ㄥ叆妯″瀷\n\n### 闃插尽鏂规硶\n\n#### 1. 瀵规姉璁粌(Adversarial Training)\n鍦ㄨ缁冧腑鍔犲叆瀵规姉鏍锋湰\n\n#### 2. 杈撳叆棰勫鐞哱n- 鐗瑰緛鍘嬬缉\n- 闅忔満鍖朶n- 杈撳叆楠岃瘉\n\n#### 3. 妯″瀷鍔犲浐\n- 钂搁闃插尽\n- 姝ｅ垯鍖朶n- 闆嗘垚鏂规硶\n',NULL,NULL,NULL,NULL,'[{\"title\":\"寰呮坊鍔燶",\"url\":\"#\",\"description\":\"鏆傛棤澶栭儴璧勬簮閾炬帴锛屽緟绠＄悊鍛樻坊鍔燶",\"icon\":\"el-icon-warning\",\"rating\":0,\"tag\":\"寰呮坊鍔燶",\"featured\":false}]','## AI瀹夊叏涓庡鎶楁敾鍑籠n\n### 瀵规姉鏀诲嚮绫诲瀷\n\n1. **瀵规姉鏍锋湰**锛氬湪杈撳叆涓坊鍔犻毦浠ュ療瑙夌殑鎵板姩锛屽鑷存ā鍨嬮敊璇痋n2. **鏁版嵁鎶曟瘨**锛氬湪璁粌鏁版嵁涓鍏ユ伓鎰忔牱鏈琝n3. **妯″瀷鍊掑簱**锛氫粠妯″瀷杈撳嚭鎭㈠璁粌鏁版嵁\n\n### 闃插尽鏂规硶\n\n1. **瀵规姉璁粌**锛氬湪璁粌涓姞鍏ュ鎶楁牱鏈琝n2. **杈撳叆棰勫鐞?*锛氱壒寰佸帇缂┿€侀殢鏈哄寲\n3. **妯″瀷鍔犲浐**锛氳捀棣忛槻寰°€佹鍒欏寲','### 瀛︿範闅惧害\n\n**闅惧害**锛氶珮绾n\n### 瀛︿範寤鸿\n\nAI瀹夊叏鏄綋鍓嶇爺绌剁儹鐐癸紝瀵逛簬瀹為檯搴旂敤闈炲父閲嶈銆俓n\n### 鎺ㄨ崘璧勬簮\n\n寰呮坊鍔?,NULL,3,3,1,'2026-04-22 19:30:21','2026-04-22 20:55:35'),(30,11,'AI鍙В閲婃€?,'鐞嗚В鍜屼娇鐢ˋI鍙В閲婃€ф妧鏈?,'## AI鍙В閲婃€n\n### 涓轰粈涔堥渶瑕佸彲瑙ｉ噴鎬n\n1. **璋冭瘯鍜屾敼杩?*锛氱悊瑙ｆā鍨嬮敊璇師鍥燶n2. **淇′换寤虹珛**锛氱敤鎴蜂俊浠籄I鍐崇瓥\n3. **鍚堣瑕佹眰**锛氭硶瑙勮姹傝В閲奬n4. **鍏钩鎬?*锛氭娴嬪亸瑙乗n5. **鐭ヨ瘑鍙戠幇**锛氫粠妯″瀷涓彁鍙栫煡璇哱n\n### 鍙В閲婃€у垎绫籠n\n#### 浜嬪墠瑙ｉ噴(Intrinsic)\n妯″瀷鏈韩鍙В閲奬n- 鍐崇瓥鏍慭n- 绾挎€у洖褰抃n- 瑙勫垯瀛︿範\n\n#### 浜嬪悗瑙ｉ噴(Post-hoc)\n璁粌鍚庢坊鍔犺В閲奬n- 鐗瑰緛閲嶈鎬n- 娉ㄦ剰鍔涘彲瑙嗗寲\n- 浠ｇ悊妯″瀷\n\n### 鎶€鏈柟娉昞n\n#### 1. 鐗瑰緛閲嶈鎬n- SHAP鍊糪n- LIME\n- Permutation Importance\n\n#### 2. 娉ㄦ剰鍔涘彲瑙嗗寲\n- NLP涓殑娉ㄦ剰鍔涙潈閲峔n- 璁＄畻鏈鸿瑙変腑鐨勭儹鍔涘浘\n','document',NULL,NULL,NULL,'[{\"title\":\"寰呮坊鍔燶",\"url\":\"#\",\"description\":\"鏆傛棤澶栭儴璧勬簮閾炬帴锛屽緟绠＄悊鍛樻坊鍔燶",\"icon\":\"el-icon-warning\",\"rating\":0,\"tag\":\"寰呮坊鍔燶",\"featured\":false}]','璁〢I鍐崇瓥杩囩▼鍙悊瑙ｅ拰鍙拷婧殑鏂规硶锛屽寘鎷琒HAP銆丩IME绛?,NULL,NULL,2,4,1,'2026-04-22 19:30:21','2026-04-22 20:56:46'),(31,11,'闅愮淇濇姢涓庤仈閭﹀涔?,'AI闅愮淇濇姢鎶€鏈?,'## 闅愮淇濇姢涓庤仈閭﹀涔燶n\n### 闅愮濞佽儊\n\n#### 1. 鏁版嵁娉勯湶\n- 璁粌鏁版嵁鍖呭惈鏁忔劅淇℃伅\n- 妯″瀷璁板繂璁粌鏁版嵁\n\n#### 2. 鎴愬憳鎺ㄦ柇鏀诲嚮\n鍒ゆ柇鏍锋湰鏄惁鍦ㄨ缁冮泦涓璡n\n#### 3. 妯″瀷鍙嶆紨\n浠庢ā鍨嬫仮澶嶈缁冩牱鏈琝n\n### 闅愮淇濇姢鎶€鏈痋n\n#### 1. 宸垎闅愮(Differential Privacy)\n鍦ㄦ暟鎹垨璁＄畻涓坊鍔犲櫔澹癨n\n#### 2. 鑱旈偊瀛︿範(Federated Learning)\n鍒嗗竷寮忚缁冿紝淇濇姢鏁版嵁鏈湴鍖朶n```\n瀹㈡埛绔缁?鈫?鏈湴鏇存柊 鈫?鍙傛暟鑱氬悎 鈫?鍏ㄥ眬妯″瀷\n```\n\n#### 3. 瀹夊叏澶氭柟璁＄畻(MPC)\n澶氭柟鍗忎綔璁＄畻锛屼笉鏆撮湶鍘熷鏁版嵁\n\n#### 4. 鍚屾€佸姞瀵哱n瀵瑰姞瀵嗘暟鎹洿鎺ヨ绠梊n\n### 鑱旈偊瀛︿範妗嗘灦\n- TensorFlow Federated\n- PySyft\n- FATE\n',NULL,NULL,NULL,NULL,'[{\"title\":\"寰呮坊鍔燶",\"url\":\"#\",\"description\":\"鏆傛棤澶栭儴璧勬簮閾炬帴锛屽緟绠＄悊鍛樻坊鍔燶",\"icon\":\"el-icon-warning\",\"rating\":0,\"tag\":\"寰呮坊鍔燶",\"featured\":false}]','## 闅愮淇濇姢涓庤仈閭﹀涔燶n\n### 闅愮濞佽儊\n\n1. **鏁版嵁娉勯湶**锛氳缁冩暟鎹寘鍚晱鎰熶俊鎭痋n2. **鎴愬憳鎺ㄦ柇鏀诲嚮**锛氬垽鏂牱鏈槸鍚﹀湪璁粌闆嗕腑\n3. **妯″瀷鍙嶆紨**锛氫粠妯″瀷鎭㈠璁粌鏍锋湰\n\n### 闅愮淇濇姢鎶€鏈痋n\n1. **宸垎闅愮**锛氬湪鏁版嵁鎴栬绠椾腑娣诲姞鍣０\n2. **鑱旈偊瀛︿範**锛氬垎甯冨紡璁粌锛屼繚鎶ゆ暟鎹湰鍦板寲\n3. **瀹夊叏澶氭柟璁＄畻**锛氬鏂瑰崗浣滆绠楋紝涓嶆毚闇插師濮嬫暟鎹甛n\n### 鑱旈偊瀛︿範妗嗘灦\n\nTensorFlow Federated銆丳ySyft銆丗ATE','### 瀛︿範闅惧害\n\n**闅惧害**锛氶珮绾n\n### 瀛︿範寤鸿\n\n闅愮淇濇姢鏄疉I鍙戝睍鐨勯噸瑕佹柟鍚戯紝鐗瑰埆鏄湪鍖荤枟銆侀噾铻嶇瓑棰嗗煙銆俓n\n### 鎺ㄨ崘璧勬簮\n\n寰呮坊鍔?,NULL,3,5,1,'2026-04-22 19:30:21','2026-04-22 20:55:35'),(32,1,'鍐崇瓥鏍?,'鐞嗚В鍐崇瓥鏍戠畻娉曠殑鍘熺悊','## 鍐崇瓥鏍慭n\n### 姒傚康\n鍐崇瓥鏍戞槸涓€绉嶇敤浜庡垎绫诲拰鍥炲綊鐨勭洃鐫ｅ涔犵畻娉曪紝閫氳繃鏍戝舰缁撴瀯杩涜鍐崇瓥銆俓n\n### 鍒掑垎鏍囧噯\n\n#### 淇℃伅澧炵泭\n琛￠噺鐔电殑鍑忓皯閲廫n```\nGain(S, A) = H(S) - H(S|A)\n```\n\n#### 鍩哄凹绯绘暟\n琛￠噺鏁版嵁鐨勪笉绾害\n```\nGini(S) = 1 - 危 pi虏\n```\n\n### 甯哥敤绠楁硶\n- **ID3**锛氫娇鐢ㄤ俊鎭鐩奬n- **C4.5**锛氫娇鐢ㄤ俊鎭鐩婄巼\n- **CART**锛氫娇鐢ㄥ熀灏肩郴鏁癨n\n### 鍓灊鏂规硶\n1. **棰勫壀鏋?*锛氭彁鍓嶅仠姝㈡爲鐨勭敓闀縗n2. **鍚庡壀鏋?*锛氱敓鎴愬畬鏁存爲鍚庡壀鏋漒n\n### sklearn瀹炵幇\n```python\nfrom sklearn.tree import DecisionTreeClassifier\n\nclf = DecisionTreeClassifier(max_depth=5)\nclf.fit(X_train, y_train)\n```\n','document',NULL,NULL,NULL,'[{\"title\":\"寰呮坊鍔燶",\"url\":\"#\",\"description\":\"鏆傛棤澶栭儴璧勬簮閾炬帴锛屽緟绠＄悊鍛樻坊鍔燶",\"icon\":\"el-icon-warning\",\"rating\":0,\"tag\":\"寰呮坊鍔燶",\"featured\":false}]','閫氳繃鏍戝舰缁撴瀯杩涜鍐崇瓥鐨勭畻娉曪紝鍒掑垎鏍囧噯鏈変俊鎭鐩婂拰鍩哄凹绯绘暟',NULL,NULL,2,3,1,'2026-04-22 19:32:04','2026-04-22 20:56:46'),(33,1,'鏀寔鍚戦噺鏈?,'鐞嗚ВSVM绠楁硶鍘熺悊','## 鏀寔鍚戦噺鏈?SVM)\n\n### 姒傚康\n鏀寔鍚戦噺鏈篠VM鏄竴绉嶅己澶х殑鍒嗙被绠楁硶锛岄€氳繃瀵绘壘鏈€浼樿秴骞抽潰杩涜鍒嗙被銆俓n\n### 鏍稿嚱鏁癨n浣縎VM鑳藉澶勭悊闈炵嚎鎬ч棶棰橈細\n\n| 鏍稿嚱鏁?| 鍏紡 | 鐗圭偣 |\n|--------|------|------|\n| 绾挎€ф牳 | K(x, y) = x*y | 绠€鍗曢珮鏁?|\n| 澶氶」寮忔牳 | K(x, y) = (ax*y + b)^d | 鐏垫椿缁村害 |\n| RBF鏍?| K(x, y) = exp(-||x-y||虏/2蟽虏) | 搴旂敤鏈€骞?|\n\n### 杞棿闅擻n鍏佽涓€瀹氱▼搴︾殑鍒嗙被閿欒锛屽寮烘ā鍨嬬殑椴佹鎬с€俓n\n### sklearn瀹炵幇\n```python\nfrom sklearn.svm import SVC\n\nclf = SVC(kernel=\'rbf\', C=1.0)\nclf.fit(X_train, y_train)\n```\n\n### 閫傜敤鍦烘櫙\n- 灏忔牱鏈€侀珮缁存暟鎹甛n- 鍥惧儚鍒嗙被\n- 鏂囨湰鍒嗙被\n','document',NULL,NULL,NULL,'[{\"title\":\"寰呮坊鍔燶",\"url\":\"#\",\"description\":\"鏆傛棤澶栭儴璧勬簮閾炬帴锛屽緟绠＄悊鍛樻坊鍔燶",\"icon\":\"el-icon-warning\",\"rating\":0,\"tag\":\"寰呮坊鍔燶",\"featured\":false}]','閫氳繃瀵绘壘鏈€浼樿秴骞抽潰杩涜鍒嗙被鐨勭畻娉曪紝鏍稿嚱鏁板鐞嗛潪绾挎€ч棶棰?,NULL,NULL,3,4,1,'2026-04-22 19:32:04','2026-04-22 20:56:46'),(34,3,'椹皵鍙か鍐崇瓥杩囩▼','鐞嗚ВMDP鍩烘湰姒傚康','## 椹皵鍙か鍐崇瓥杩囩▼(MDP)\n\n### 鏍稿績瑕佺礌\n- **鐘舵€侀泦鍚?S**锛氭墍鏈夊彲鑳界殑鐘舵€乗n- **鍔ㄤ綔闆嗗悎 A**锛氭墍鏈夊彲鑳界殑鍔ㄤ綔\n- **杞Щ姒傜巼 P**锛氱姸鎬佽浆绉荤殑姒傜巼\n- **濂栧姳鍑芥暟 R**锛氶噰鍙栧姩浣滃悗鐨勫鍔盶n- **鎶樻墸鍥犲瓙 纬**锛氭湭鏉ュ鍔辩殑閲嶈鎬n\n### 绛栫暐\n绛栫暐蟺瀹氫箟浜嗗湪姣忎釜鐘舵€佷笅閫夋嫨鍔ㄤ綔鐨勬柟寮忥細\n```\n蟺(a|s) = P(at = a | st = s)\n```\n\n### 鐩爣\n鏈€浼樺寲绱鎶樻墸濂栧姳鐨勬湡鏈涳細\n```\nG = 危 纬^t * Rt\n```\n\n### 椹皵鍙か鎬ц川\n鏈潵鍙笌褰撳墠鐘舵€佹湁鍏筹紝涓庤繃鍘绘棤鍏炽€俓n',NULL,NULL,NULL,NULL,'[{\"title\":\"寰呮坊鍔燶",\"url\":\"#\",\"description\":\"鏆傛棤澶栭儴璧勬簮閾炬帴锛屽緟绠＄悊鍛樻坊鍔燶",\"icon\":\"el-icon-warning\",\"rating\":0,\"tag\":\"寰呮坊鍔燶",\"featured\":false}]','## 椹皵鍙か鍐崇瓥杩囩▼(MDP)\n\n### 鏍稿績瑕佺礌\n\n- **鐘舵€侀泦鍚?S**锛氭墍鏈夊彲鑳界殑鐘舵€乗n- **鍔ㄤ綔闆嗗悎 A**锛氭墍鏈夊彲鑳界殑鍔ㄤ綔\n- **杞Щ姒傜巼 P**锛氱姸鎬佽浆绉荤殑姒傜巼\n- **濂栧姳鍑芥暟 R**锛氶噰鍙栧姩浣滃悗鐨勫鍔盶n- **鎶樻墸鍥犲瓙 纬**锛氭湭鏉ュ鍔辩殑閲嶈鎬n\n### 鐩爣\n\n鏈€浼樺寲绱鎶樻墸濂栧姳鐨勬湡鏈沑n\n### 椹皵鍙か鎬ц川\n\n鏈潵鍙笌褰撳墠鐘舵€佹湁鍏筹紝涓庤繃鍘绘棤鍏?,'### 瀛︿範闅惧害\n\n**闅惧害**锛氶珮绾n\n### 瀛︿範寤鸿\n\nMDP鏄己鍖栧涔犵殑鏁板鍩虹锛岄渶瑕佷竴瀹氱殑鏁板鍩虹銆俓n\n### 鎺ㄨ崘璧勬簮\n\n寰呮坊鍔?,NULL,3,1,1,'2026-04-22 19:32:04','2026-04-22 20:55:35'),(35,3,'娣卞害Q缃戠粶DQN','鐞嗚ВDQN绠楁硶鍘熺悊','## 娣卞害Q缃戠粶(DQN)\n\n### 鏍稿績鎬濇兂\n灏嗘繁搴﹀涔犱笌Q-Learning缁撳悎锛屼娇鐢ㄧ缁忕綉缁滆繎浼糛鍊煎嚱鏁般€俓n\n### 鍏抽敭鎶€鏈痋n\n#### 1. 缁忛獙鍥炴斁(Experience Replay)\n瀛樺偍缁忛獙鍒板洖鏀剧紦鍐插尯锛岄殢鏈洪噰鏍凤紝鎵撶牬鏁版嵁鐩稿叧鎬с€俓n\n#### 2. 鐩爣缃戠粶(Target Network)\n瀹氭湡鏇存柊鐩爣缃戠粶鐨勫弬鏁帮紝鎻愰珮鏀舵暃鎬с€俓n\n### 绠楁硶姝ラ\n1. 鍒濆鍖朡缃戠粶鍜岀洰鏍囩綉缁淺n2. 灏嗙粡楠屽瓨鍏ュ洖鏀剧紦鍐插尯\n3. 浠庣紦鍐插尯闅忔満閲囨牱\n4. 璁＄畻TD鐩爣骞舵洿鏂癚缃戠粶\n5. 瀹氭湡鏇存柊鐩爣缃戠粶\n\n### 搴旂敤\n- Atari娓告垙\n- 鏈哄櫒浜烘帶鍒禱n- 鑷姩椹鹃┒\n',NULL,NULL,NULL,NULL,'[{\"title\":\"寰呮坊鍔燶",\"url\":\"#\",\"description\":\"鏆傛棤澶栭儴璧勬簮閾炬帴锛屽緟绠＄悊鍛樻坊鍔燶",\"icon\":\"el-icon-warning\",\"rating\":0,\"tag\":\"寰呮坊鍔燶",\"featured\":false}]','## 娣卞害Q缃戠粶(DQN)\n\n### 鏍稿績鎬濇兂\n\n灏嗘繁搴﹀涔犱笌Q-Learning缁撳悎锛屼娇鐢ㄧ缁忕綉缁滆繎浼糛鍊煎嚱鏁般€俓n\n### 鍏抽敭鎶€鏈痋n\n1. **缁忛獙鍥炴斁**锛氬瓨鍌ㄧ粡楠屽埌鍥炴斁缂撳啿鍖猴紝闅忔満閲囨牱锛屾墦鐮存暟鎹浉鍏虫€n2. **鐩爣缃戠粶**锛氬畾鏈熸洿鏂扮洰鏍囩綉缁滅殑鍙傛暟锛屾彁楂樻敹鏁涙€n\n### 搴旂敤\n\nAtari娓告垙銆佹満鍣ㄤ汉鎺у埗銆佽嚜鍔ㄩ┚椹?,'### 瀛︿範闅惧害\n\n**闅惧害**锛氶珮绾n\n### 瀛︿範寤鸿\n\nDQN鏄繁搴﹀己鍖栧涔犵殑鍏ラ棬妯″瀷锛屽缓璁粨鍚堝疄璺靛涔犮€俓n\n### 鎺ㄨ崘璧勬簮\n\n寰呮坊鍔?,NULL,3,2,1,'2026-04-22 19:32:04','2026-04-22 20:55:35'),(36,4,'娣锋穯鐭╅樀','鐞嗚В娣锋穯鐭╅樀姒傚康','## 娣锋穯鐭╅樀\n\n### 鍩烘湰姒傚康\n娣锋穯鐭╅樀鏄垎绫荤粨鏋滅殑鍙鍖栬〃鏍硷細\n\n|  | 棰勬祴姝ｄ緥 | 棰勬祴璐熶緥 |\n|--|----------|----------|\n| **瀹為檯姝ｄ緥** | TP | FN |\n| **瀹為檯璐熶緥** | FP | TN |\n\n### 鎸囨爣璁＄畻\n\n#### 鍑嗙‘鐜嘰n```\nAccuracy = (TP + TN) / Total\n```\n\n#### 绮剧‘鐜嘰n```\nPrecision = TP / (TP + FP)\n```\n\n#### 鍙洖鐜嘰n```\nRecall = TP / (TP + FN)\n```\n\n#### F1鍒嗘暟\n```\nF1 = 2 * Precision * Recall / (Precision + Recall)\n```\n\n### 閫傜敤鍦烘櫙\n瀵逛簬涓嶅钩琛℃暟鎹泦锛屾贩娣嗙煩闃电壒鍒湁鐢ㄣ€俓n','document',NULL,NULL,NULL,'[{\"title\":\"寰呮坊鍔燶",\"url\":\"#\",\"description\":\"鏆傛棤澶栭儴璧勬簮閾炬帴锛屽緟绠＄悊鍛樻坊鍔燶",\"icon\":\"el-icon-warning\",\"rating\":0,\"tag\":\"寰呮坊鍔燶",\"featured\":false}]','鍒嗙被缁撴灉鐨勫彲瑙嗗寲琛ㄦ牸锛屽寘鍚玊P/TN/FP/FN鍥涗釜鎸囨爣',NULL,NULL,1,1,1,'2026-04-22 19:32:04','2026-04-22 20:56:46'),(37,4,'浜ゅ弶楠岃瘉','鐞嗚В妯″瀷楠岃瘉鏂规硶','## 浜ゅ弶楠岃瘉\n\n### K鎶樹氦鍙夐獙璇乗n灏嗘暟鎹垎涓篕浠斤紝杞祦浣跨敤鍏朵腑涓€浠戒綔涓洪獙璇侀泦锛歕n\n```\n[1] [2] [3] [4] [5]\n T  T  T  T  V   鈫?绗?鎶榎n T  T  T  V  T   鈫?绗?鎶榎n T  T  V  T  T   鈫?绗?鎶榎n T  V  T  T  T   鈫?绗?鎶榎n V  T  T  T  T   鈫?绗?鎶榎n```\n\n### 鐣欎竴浜ゅ弶楠岃瘉\nK绛変簬鏍锋湰鏁扮殑鐗规畩鎯呭喌锛屾瘡娆″彧鐣欎竴涓牱鏈綔涓洪獙璇併€俓n\n### 浼樼偣\n1. 鍏呭垎鍒╃敤鏈夐檺鏁版嵁\n2. 鍑忓皬璇勪及鍋忓樊\n3. 鎻愰珮妯″瀷绋冲畾鎬n\n### sklearn瀹炵幇\n```python\nfrom sklearn.model_selection import cross_val_score\n\nscores = cross_val_score(model, X, y, cv=5)\n```\n','document',NULL,NULL,NULL,'[{\"title\":\"寰呮坊鍔燶",\"url\":\"#\",\"description\":\"鏆傛棤澶栭儴璧勬簮閾炬帴锛屽緟绠＄悊鍛樻坊鍔燶",\"icon\":\"el-icon-warning\",\"rating\":0,\"tag\":\"寰呮坊鍔燶",\"featured\":false}]','璇勪及妯″瀷娉涘寲鑳藉姏鐨勬柟娉曪紝K鎶樹氦鍙夐獙璇佸厖鍒嗗埄鐢ㄦ暟鎹?,NULL,NULL,2,2,1,'2026-04-22 19:32:04','2026-04-22 20:56:46');
/*!40000 ALTER TABLE `kg_knowledge_point` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `kg_learning_roadmap`
--

DROP TABLE IF EXISTS `kg_learning_roadmap`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `kg_learning_roadmap` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '娑撳鏁璉D',
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '鐠?鍤庨崥宥囆?,
  `description` text COLLATE utf8mb4_unicode_ci COMMENT '鐠?鍤庨幓蹇氬牚',
  `icon` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '閸ョ偓鐖ｇ猾璇叉倳',
  `color` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '娑撳?妫版粏澹?,
  `bg_color` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '閼冲本娅欐０婊嗗',
  `order_num` int DEFAULT '0' COMMENT '閹烘帒绨惔蹇撳娇',
  `status` tinyint DEFAULT '1' COMMENT '閻樿埖?閿?-缁備胶鏁ら敍?-閸?鏁?,
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='鐎涳缚绡勭捄?鍤庣悰';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `kg_learning_roadmap`
--

LOCK TABLES `kg_learning_roadmap` WRITE;
/*!40000 ALTER TABLE `kg_learning_roadmap` DISABLE KEYS */;
INSERT INTO `kg_learning_roadmap` VALUES (1,'Python缂栫▼鍩虹','Python鍩虹璇硶涓庢牳蹇冩蹇?,'el-icon-edit','#409EFF','#ecf5ff',1,1,'2026-04-22 21:37:37','2026-04-22 21:37:37'),(2,'Python杩涢樁鎶€鑳?,'Python楂樼骇鐗规€т笌宸ョ▼瀹炶返','el-icon-s-tools','#67C23A','#f0f9eb',2,1,'2026-04-22 21:37:37','2026-04-22 21:37:37'),(3,'鏁版嵁澶勭悊涓庡垎鏋?,'鏁版嵁绉戝宸ュ叿涓庣粺璁″垎鏋?,'el-icon-data-analysis','#E6A23C','#fdf6ec',3,1,'2026-04-22 21:37:37','2026-04-22 21:37:37'),(4,'鏈哄櫒瀛︿範','浼犵粺鏈哄櫒瀛︿範绠楁硶涓庡簲鐢?,'el-icon-s-marketing','#F56C6C','#fef0f0',4,1,'2026-04-22 21:37:37','2026-04-22 21:37:37'),(5,'娣卞害瀛︿範','绁炵粡缃戠粶涓庢繁搴﹀涔犳鏋?,'el-icon-s-grid','#909399','#f4f4f5',5,1,'2026-04-22 21:37:37','2026-04-22 21:37:37'),(6,'AI搴旂敤瀹炶返','AI鎶€鏈湪鍚勯鍩熺殑搴旂敤','el-icon-s-platform','#b37feb','#f9f0ff',6,1,'2026-04-22 21:37:37','2026-04-22 21:37:37'),(7,'AI澶фā鍨嬪簲鐢?,'澶ц瑷€妯″瀷涓嶢gent寮€鍙?,'el-icon-cpu','#36d1dc','#ecf8f8',7,1,'2026-04-22 21:37:37','2026-04-22 21:37:37');
/*!40000 ALTER TABLE `kg_learning_roadmap` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `kg_resource_submission`
--

DROP TABLE IF EXISTS `kg_resource_submission`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `kg_resource_submission` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '娑撳鏁璉D',
  `knowledge_point_id` bigint NOT NULL COMMENT '閻儴鐦戦悙绗紻',
  `user_id` bigint DEFAULT NULL COMMENT '閹绘劒姘﹂悽銊﹀煕ID',
  `user_name` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '閹绘劒姘﹂悽銊﹀煕閸?,
  `title` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '鐠у嫭绨弽鍥?',
  `url` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '鐠у嫭绨柧鐐复',
  `description` text COLLATE utf8mb4_unicode_ci COMMENT '鐠у嫭绨幓蹇氬牚',
  `content` text COLLATE utf8mb4_unicode_ci COMMENT '鐠у嫭绨崘鍛?閿涘湣arkdown閺嶇厧绱￠敍',
  `reason` text COLLATE utf8mb4_unicode_ci COMMENT '閹绘劒姘﹂悶鍡欐暠',
  `status` tinyint DEFAULT '0' COMMENT '閻樿埖?閿?-瀵板懎?閺嶉潻绱?-瀹告煡鍣扮痪绛圭礉2-瀹稿弶瀚嗙紒',
  `reviewer_id` bigint DEFAULT NULL COMMENT '鐎光剝鐗虫禍绡扗',
  `reviewer_name` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '鐎光剝鐗虫禍鍝?閸?,
  `review_comment` text COLLATE utf8mb4_unicode_ci COMMENT '鐎光剝鐗抽幇蹇?',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '閸掓稑缂撻弮鍫曟？',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '閺囧瓨鏌婇弮鍫曟？',
  PRIMARY KEY (`id`),
  KEY `idx_knowledge_point_id` (`knowledge_point_id`),
  KEY `idx_user_id` (`user_id`),
  KEY `idx_status` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='閻儴鐦戦悙鐟?娑旂姾绁┃鎰絹娴溿倛銆?;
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
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '娑撳鏁璉D',
  `topic_id` bigint NOT NULL COMMENT '娑撳?ID',
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '閻儴鐦戦悙鐟版倳缁?,
  `order_num` int DEFAULT '0' COMMENT '閹烘帒绨惔蹇撳娇',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_topic_id` (`topic_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='鐎涳缚绡勭捄?鍤庨惌銉ㄧ槕閻愮銆?;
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
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '娑撳鏁璉D',
  `roadmap_id` bigint NOT NULL COMMENT '鐠?鍤嶪D',
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '娑撳?閸氬秶袨',
  `order_num` int DEFAULT '0' COMMENT '閹烘帒绨惔蹇撳娇',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_roadmap_id` (`roadmap_id`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='鐎涳缚绡勭捄?鍤庢稉濠?鐞?;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `kg_roadmap_topic`
--

LOCK TABLES `kg_roadmap_topic` WRITE;
/*!40000 ALTER TABLE `kg_roadmap_topic` DISABLE KEYS */;
INSERT INTO `kg_roadmap_topic` VALUES (1,1,'Python鍏ラ棬',1,'2026-04-22 21:37:37','2026-04-22 21:37:37'),(2,1,'鏁版嵁缁撴瀯',2,'2026-04-22 21:37:37','2026-04-22 21:37:37'),(3,1,'鍑芥暟杩涢樁',3,'2026-04-22 21:37:37','2026-04-22 21:37:37'),(4,1,'闈㈠悜瀵硅薄',4,'2026-04-22 21:37:37','2026-04-22 21:37:37'),(5,1,'寮傚父涓庢枃浠?,5,'2026-04-22 21:37:37','2026-04-22 21:37:37'),(6,2,'妯″潡涓庡寘',1,'2026-04-22 21:37:37','2026-04-22 21:37:37'),(7,2,'骞跺彂缂栫▼',2,'2026-04-22 21:37:37','2026-04-22 21:37:37'),(8,2,'娴嬭瘯涓庤皟璇?,3,'2026-04-22 21:37:37','2026-04-22 21:37:37'),(9,2,'缃戠粶缂栫▼',4,'2026-04-22 21:37:37','2026-04-22 21:37:37'),(10,3,'NumPy',1,'2026-04-22 21:37:37','2026-04-22 21:37:37'),(11,3,'Pandas',2,'2026-04-22 21:37:37','2026-04-22 21:37:37'),(12,3,'鏁版嵁鍙鍖?,3,'2026-04-22 21:37:37','2026-04-22 21:37:37'),(13,3,'缁熻鍒嗘瀽',4,'2026-04-22 21:37:37','2026-04-22 21:37:37'),(14,4,'鐩戠潱瀛︿範',1,'2026-04-22 21:37:37','2026-04-22 21:37:37'),(15,4,'鏃犵洃鐫ｅ涔?,2,'2026-04-22 21:37:37','2026-04-22 21:37:37'),(16,4,'妯″瀷璇勪及',3,'2026-04-22 21:37:37','2026-04-22 21:37:37'),(17,4,'鐗瑰緛宸ョ▼',4,'2026-04-22 21:37:37','2026-04-22 21:37:37'),(18,5,'绁炵粡缃戠粶鍩虹',1,'2026-04-22 21:37:37','2026-04-22 21:37:37'),(19,5,'TensorFlow/PyTorch',2,'2026-04-22 21:37:37','2026-04-22 21:37:37'),(20,5,'鍗风Н绁炵粡缃戠粶',3,'2026-04-22 21:37:37','2026-04-22 21:37:37'),(21,5,'寰幆绁炵粡缃戠粶',4,'2026-04-22 21:37:37','2026-04-22 21:37:37'),(22,5,'Transformer',5,'2026-04-22 21:37:37','2026-04-22 21:37:37'),(23,6,'璁＄畻鏈鸿瑙?,1,'2026-04-22 21:37:37','2026-04-22 21:37:37'),(24,6,'鑷劧璇█澶勭悊',2,'2026-04-22 21:37:37','2026-04-22 21:37:37'),(25,6,'AI妯″瀷閮ㄧ讲',3,'2026-04-22 21:37:37','2026-04-22 21:37:37'),(26,6,'AI杈呭姪缂栫▼',4,'2026-04-22 21:37:37','2026-04-22 21:37:37'),(27,7,'澶фā鍨嬪熀纭€',1,'2026-04-22 21:37:37','2026-04-22 21:37:37'),(28,7,'RAG鎶€鏈?,2,'2026-04-22 21:37:37','2026-04-22 21:37:37'),(29,7,'Agent寮€鍙?,3,'2026-04-22 21:37:37','2026-04-22 21:37:37'),(30,7,'琛屼笟搴旂敤',4,'2026-04-22 21:37:37','2026-04-22 21:37:37');
/*!40000 ALTER TABLE `kg_roadmap_topic` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `kg_root`
--

DROP TABLE IF EXISTS `kg_root`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `kg_root` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '鏍硅妭鐐笽D',
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '鍚嶇О',
  `description` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '鎻忚堪',
  `icon` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '鍥炬爣',
  `color` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '#667eea' COMMENT '棰滆壊',
  `status` tinyint DEFAULT '1' COMMENT '鐘舵€? 0-绂佺敤 1-鍚敤',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='鐭ヨ瘑鍥捐氨鏍硅妭鐐硅〃';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `kg_root`
--

LOCK TABLES `kg_root` WRITE;
/*!40000 ALTER TABLE `kg_root` DISABLE KEYS */;
INSERT INTO `kg_root` VALUES (1,'浜哄伐鏅鸿兘','浜哄伐鏅鸿兘璇剧▼鐭ヨ瘑浣撶郴','el-icon-cpu','#667eea',1,'2026-04-02 17:56:12','2026-04-02 17:56:12');
/*!40000 ALTER TABLE `kg_root` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `kg_small_module`
--

DROP TABLE IF EXISTS `kg_small_module`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `kg_small_module` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '灏忔ā鍧桰D',
  `big_module_id` bigint NOT NULL COMMENT '鎵€灞炲ぇ妯″潡ID',
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '妯″潡鍚嶇О',
  `description` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '妯″潡鎻忚堪',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci COMMENT '璇︾粏鍐呭(Markdown鏍煎紡)',
  `video_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '鏁欏瑙嗛URL',
  `video_title` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '瑙嗛鏍囬',
  `order_num` int DEFAULT '0' COMMENT '鏄剧ず椤哄簭',
  `status` tinyint DEFAULT '1' COMMENT '鐘舵€? 0-绂佺敤 1-鍚敤',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '鍒涘缓鏃堕棿',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '鏇存柊鏃堕棿',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `big_module_id` (`big_module_id`) USING BTREE,
  CONSTRAINT `kg_small_module_ibfk_1` FOREIGN KEY (`big_module_id`) REFERENCES `kg_big_module` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='鐭ヨ瘑鍥捐氨灏忔ā鍧楄〃';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `kg_small_module`
--

LOCK TABLES `kg_small_module` WRITE;
/*!40000 ALTER TABLE `kg_small_module` DISABLE KEYS */;
INSERT INTO `kg_small_module` VALUES (1,3,'鐩戠潱瀛︿範','鐩戠潱瀛︿範鐨勫熀鏈蹇靛拰甯哥敤绠楁硶','## 鐩戠潱瀛︿範\n\n鐩戠潱瀛︿範鏄満鍣ㄥ涔犱腑鏈€甯歌鐨勭被鍨嬶紝瀹冧娇鐢ㄥ甫鏈夋爣绛剧殑璁粌鏁版嵁鏉ュ涔犳槧灏勫嚱鏁般€俓n\n### 涓昏绠楁硶\n- 绾挎€у洖褰抃n- 閫昏緫鍥炲綊\n- 鍐崇瓥鏍慭n- 鏀寔鍚戦噺鏈篭n- 绁炵粡缃戠粶',NULL,NULL,1,1,'2026-04-01 22:35:54','2026-04-01 22:35:54'),(2,3,'鏃犵洃鐫ｅ涔?,'鏃犵洃鐫ｅ涔犵殑鍩烘湰姒傚康鍜屽父鐢ㄧ畻娉?,'## 鏃犵洃鐫ｅ涔燶n\n鏃犵洃鐫ｅ涔犱娇鐢ㄦ病鏈夋爣绛剧殑鏁版嵁鏉ュ彂鐜版暟鎹腑鐨勬ā寮忓拰缁撴瀯銆俓n\n### 涓昏绠楁硶\n- K-means鑱氱被\n- 灞傛鑱氱被\n- 涓绘垚鍒嗗垎鏋?PCA)\n- 鍏宠仈瑙勫垯',NULL,NULL,2,1,'2026-04-01 22:35:54','2026-04-01 22:35:54'),(3,3,'寮哄寲瀛︿範','寮哄寲瀛︿範鐨勫熀鏈蹇靛拰甯哥敤绠楁硶','## 寮哄寲瀛︿範\n\n寮哄寲瀛︿範鏄竴绉嶉€氳繃涓庣幆澧冧氦浜掓潵瀛︿範鏈€浼樼瓥鐣ョ殑鏈哄櫒瀛︿範鏂规硶銆俓n\n### 鏍稿績姒傚康\n- 鏅鸿兘浣?Agent)\n- 鐜(Environment)\n- 濂栧姳(Reward)\n- 鐘舵€?State)\n- 鍔ㄤ綔(Action)',NULL,NULL,3,1,'2026-04-01 22:35:54','2026-04-01 22:35:54'),(4,3,'妯″瀷璇勪及','鏈哄櫒瀛︿範妯″瀷鐨勮瘎浼版柟娉曞拰鎸囨爣','## 妯″瀷璇勪及\n\n妯″瀷璇勪及鏄満鍣ㄥ涔犱腑闈炲父閲嶈鐨勪竴鐜紝鐢ㄤ簬璇勪及妯″瀷鐨勬€ц兘銆俓n\n### 璇勪及鎸囨爣\n- 鍑嗙‘鐜?Accuracy)\n- 绮剧‘鐜?Precision)\n- 鍙洖鐜?Recall)\n- F1鍒嗘暟\n- AUC-ROC',NULL,NULL,4,1,'2026-04-01 22:35:54','2026-04-01 22:35:54'),(5,1,'浜哄伐鏅鸿兘鐨勫彂灞曞巻鍙?,'浜哄伐鏅鸿兘鐨勫彂灞曞巻鍙?,'浜哄伐鏅鸿兘鐨勫彂灞曞巻鍙?,NULL,NULL,5,1,'2026-04-02 16:39:26','2026-04-02 16:39:26'),(6,1,'浜哄伐鏅鸿兘鍩虹姒傚康','浜哄伐鏅鸿兘鐨勫熀鏈蹇典笌鍙戝睍鍘嗙▼','浜哄伐鏅鸿兘鍩虹姒傚康浠嬬粛锛屽寘鎷畾涔夈€佸彂灞曞巻绋嬨€佺爺绌堕鍩熴€佸簲鐢ㄥ満鏅拰浼︾悊鎸戞垬',NULL,NULL,6,1,'2026-04-22 19:30:21','2026-04-22 19:30:21'),(7,3,'鏈哄櫒瀛︿範鍩虹','鏈哄櫒瀛︿範鐨勫熀鏈蹇靛拰绠楁硶鍒嗙被','鏈哄櫒瀛︿範鍩虹浠嬬粛锛屽寘鎷杩般€佺洃鐫ｅ涔犮€佹棤鐩戠潱瀛︿範銆佹ā鍨嬭瘎浼般€佽繃鎷熷悎澶勭悊銆佺壒寰佸伐绋嬪拰绁炵粡缃戠粶鍩虹',NULL,NULL,5,1,'2026-04-22 19:30:21','2026-04-22 19:30:21'),(8,3,'娣卞害瀛︿範鍩虹','娣卞害绁炵粡缃戠粶鐨勫熀鏈蹇?,'娣卞害瀛︿範鍩虹浠嬬粛锛屽寘鎷杩般€丆NN銆丷NN銆乀ransformer銆佷紭鍖栫畻娉曞拰GAN',NULL,NULL,6,1,'2026-04-22 19:30:21','2026-04-22 19:30:21'),(9,3,'鑷劧璇█澶勭悊','NLP鐨勫熀鏈蹇靛拰鎶€鏈?,'鑷劧璇█澶勭悊浠嬬粛锛屽寘鎷杩般€佽瘝鍚戦噺銆佹枃鏈垎绫诲拰Seq2Seq妯″瀷',NULL,NULL,7,1,'2026-04-22 19:30:21','2026-04-22 19:30:21'),(10,3,'鐭ヨ瘑鍥捐氨','缁撴瀯鍖栫煡璇嗚〃绀轰笌搴旂敤','鐭ヨ瘑鍥捐氨浠嬬粛锛屽寘鎷杩般€佹瀯寤哄拰琛ㄧず瀛︿範',NULL,NULL,8,1,'2026-04-22 19:30:21','2026-04-22 19:30:21'),(11,1,'AI浼︾悊涓庡畨鍏?,'浜哄伐鏅鸿兘浼︾悊鍜屽畨鍏ㄩ棶棰?,'AI浼︾悊涓庡畨鍏ㄤ粙缁嶏紝鍖呮嫭姒傝堪銆佺畻娉曞亸瑙併€丄I瀹夊叏鍜屽彲瑙ｉ噴鎬?,NULL,NULL,7,1,'2026-04-22 19:30:21','2026-04-22 19:30:21');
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
  `category_id` bigint NOT NULL COMMENT '鑳藉姏绫诲埆ID',
  `question_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '棰樼洰绫诲瀷: choice/judge/essay',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '棰樼洰鍐呭',
  `options` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci COMMENT '閫夐」(JSON鏍煎紡锛岄€夋嫨棰樼敤)',
  `answer` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci COMMENT '绛旀',
  `analysis` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci COMMENT '瑙ｆ瀽',
  `difficulty` int DEFAULT '1' COMMENT '闅惧害: 1-5',
  `score` int DEFAULT '10' COMMENT '鍒嗗€?,
  `tags` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '鏍囩',
  `status` tinyint DEFAULT '1' COMMENT '鐘舵€?,
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_category` (`category_id`) USING BTREE,
  KEY `idx_type` (`question_type`) USING BTREE,
  KEY `idx_difficulty` (`difficulty`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=75 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='棰樺簱琛?;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `question_bank`
--

LOCK TABLES `question_bank` WRITE;
/*!40000 ALTER TABLE `question_bank` DISABLE KEYS */;
INSERT INTO `question_bank` VALUES (1,1,'choice','浜哄伐鏅鸿兘鐨勮嫳鏂囩缉鍐欐槸浠€涔堬紵','[\"A. AI\", \"B. AR\", \"C. VR\", \"D. IoT\"]','A','AI鏄疉rtificial Intelligence鐨勭缉鍐欙紝鎰忎负浜哄伐鏅鸿兘銆?,1,10,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(2,1,'choice','浠ヤ笅鍝釜涓嶅睘浜庢満鍣ㄥ涔犵殑涓夊ぇ绫诲瀷锛?,'[\"A. 鐩戠潱瀛︿範\", \"B. 鏃犵洃鐫ｅ涔燶", \"C. 寮哄寲瀛︿範\", \"D. 娣卞害瀛︿範\"]','D','鏈哄櫒瀛︿範鐨勪笁澶х被鍨嬫槸鐩戠潱瀛︿範銆佹棤鐩戠潱瀛︿範鍜屽己鍖栧涔犮€傛繁搴﹀涔犳槸涓€绉嶅疄鐜版満鍣ㄥ涔犵殑鎶€鏈€?,2,10,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(3,1,'choice','绁炵粡缃戠粶鐨勫熀鏈崟鍏冩槸浠€涔堬紵','[\"A. 鍗风Н鏍竆", \"B. 绁炵粡鍏僜", \"C. 姹犲寲灞俓", \"D. 鍏ㄨ繛鎺ュ眰\"]','B','绁炵粡缃戠粶鐨勫熀鏈崟鍏冩槸绁炵粡鍏冿紙鎰熺煡鍣級锛屾ā鎷熺敓鐗╃缁忓厓鐨勫伐浣滄柟寮忋€?,1,10,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(4,1,'choice','浠ヤ笅鍝釜婵€娲诲嚱鏁板彲浠ヨВ鍐虫搴︽秷澶遍棶棰橈紵','[\"A. Sigmoid\", \"B. Tanh\", \"C. ReLU\", \"D. 浠ヤ笂閮戒笉鑳絓"]','C','ReLU鍑芥暟鍦ㄦ鍖洪棿瀵兼暟鎭掍负1锛屽彲浠ユ湁鏁堢紦瑙ｆ搴︽秷澶遍棶棰樸€?,2,10,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(5,1,'choice','鍐崇瓥鏍戠畻娉曚腑锛屼俊鎭鐩婄敤浜庝粈涔堬紵','[\"A. 鍓灊\", \"B. 閫夋嫨鏈€浼樼壒寰乗", \"C. 闃叉杩囨嫙鍚圽", \"D. 鎻愰珮鍑嗙‘鐜嘰"]','B','淇℃伅澧炵泭鐢ㄤ簬閫夋嫨鏈€浼樼殑鍒嗚鐗瑰緛锛屼俊鎭鐩婅秺澶э紝鐗瑰緛瀵瑰垎绫荤殑璐＄尞瓒婂ぇ銆?,2,10,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(6,1,'choice','K-means绠楁硶鐨凨浠ｈ〃浠€涔堬紵','[\"A. 杩唬娆℃暟\", \"B. 鑱氱被涓績鏁伴噺\", \"C. 鏁版嵁缁村害\", \"D. 鏍锋湰鏁伴噺\"]','B','K-means涓殑K琛ㄧず鑱氱被涓績鐨勬暟閲忥紝鍗虫渶缁堝皢鏁版嵁鍒嗘垚K涓皣銆?,1,10,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(7,1,'choice','浠ヤ笅鍝釜涓嶆槸娣卞害瀛︿範妗嗘灦锛?,'[\"A. TensorFlow\", \"B. PyTorch\", \"C. Keras\", \"D. NumPy\"]','D','NumPy鏄疨ython鐨勭瀛﹁绠楀簱锛屼笉鏄繁搴﹀涔犳鏋躲€?,1,10,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(8,1,'choice','鍗风Н绁炵粡缃戠粶(CNN)涓昏鐢ㄤ簬澶勭悊浠€涔堢被鍨嬬殑鏁版嵁锛?,'[\"A. 鏃堕棿搴忓垪\", \"B. 鍥惧儚\", \"C. 鏂囨湰\", \"D. 闊抽\"]','B','CNN鏈€鍒濇槸涓哄浘鍍忓鐞嗚璁＄殑锛岄€氳繃鍗风Н鎿嶄綔鎻愬彇鍥惧儚鐨勭┖闂寸壒寰併€?,1,10,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(9,1,'choice','姊害涓嬮檷绠楁硶涓紝瀛︿範鐜囪繃澶т細瀵艰嚧浠€涔堥棶棰橈紵','[\"A. 鏀舵暃杩囨參\", \"B. 鏃犳硶鏀舵暃\", \"C. 杩囨嫙鍚圽", \"D. 娆犳嫙鍚圽"]','B','瀛︿範鐜囪繃澶у彲鑳藉鑷存搴︿笅闄嶅湪鏈€浼樿В闄勮繎闇囪崱鐢氳嚦鍙戞暎锛屾棤娉曟敹鏁涖€?,2,10,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(10,1,'choice','鑷劧璇█澶勭悊(NLP)涓紝璇嶅悜閲忕殑浣滅敤鏄粈涔堬紵','[\"A. 鍒嗚瘝\", \"B. 灏嗚瘝璇槧灏勪负鍚戦噺琛ㄧず\", \"C. 璇硶鍒嗘瀽\", \"D. 鎯呮劅鍒嗘瀽\"]','B','璇嶅悜閲忓皢璇嶈鏄犲皠鍒拌繛缁悜閲忕┖闂达紝鍙互鎹曟崏璇嶈涔嬮棿鐨勮涔夊叧绯汇€?,2,10,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(11,1,'judge','鏈哄櫒瀛︿範鏄汉宸ユ櫤鑳界殑涓€涓瓙棰嗗煙銆?,NULL,'姝ｇ‘','鏈哄櫒瀛︿範鏄汉宸ユ櫤鑳界殑鏍稿績瀛愰鍩熶箣涓€锛屾槸瀹炵幇浜哄伐鏅鸿兘鐨勯噸瑕佹柟娉曘€?,1,5,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(12,1,'judge','娣卞害瀛︿範灏辨槸鏈哄櫒瀛︿範銆?,NULL,'閿欒','娣卞害瀛︿範鏄満鍣ㄥ涔犵殑涓€涓垎鏀紝浣跨敤澶氬眰绁炵粡缃戠粶杩涜鐗瑰緛瀛︿範锛屼笉鑳界瓑鍚屼簬鏈哄櫒瀛︿範銆?,2,5,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(13,1,'judge','鐩戠潱瀛︿範闇€瑕佹爣娉ㄦ暟鎹€?,NULL,'姝ｇ‘','鐩戠潱瀛︿範浣跨敤甯︽湁鏍囩鐨勮缁冩暟鎹繘琛屽涔狅紝妯″瀷閫氳繃鏍囩鏉ヨ皟鏁村弬鏁般€?,1,5,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(14,1,'judge','鏃犵洃鐫ｅ涔犲彲浠ュ彂鐜版暟鎹腑鐨勯殣钘忔ā寮忋€?,NULL,'姝ｇ‘','鏃犵洃鐫ｅ涔犱笉闇€瑕佹爣绛撅紝鍙互鍙戠幇鏁版嵁涓殑鍐呭湪缁撴瀯鍜屾ā寮忋€?,1,5,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(15,1,'judge','绁炵粡缃戠粶灞傛暟瓒婂锛屾ā鍨嬫€ц兘涓€瀹氳秺濂姐€?,NULL,'閿欒','杩囨繁鐨勭綉缁滃彲鑳藉鑷存搴︽秷澶便€佽繃鎷熷悎绛夐棶棰橈紝闇€瑕佸悎鐞嗚璁＄綉缁滅粨鏋勩€?,2,5,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(16,1,'judge','杩囨嫙鍚堟槸鎸囨ā鍨嬪湪璁粌闆嗕笂琛ㄧ幇濂戒絾鍦ㄦ祴璇曢泦涓婅〃鐜板樊銆?,NULL,'姝ｇ‘','杩囨嫙鍚堟槸鎸囨ā鍨嬭繃搴﹀涔犺缁冩暟鎹殑鐗瑰緛锛屾硾鍖栬兘鍔涘樊銆?,1,5,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(17,1,'judge','姝ｅ垯鍖栧彲浠ラ槻姝㈣繃鎷熷悎銆?,NULL,'姝ｇ‘','姝ｅ垯鍖栭€氳繃娣诲姞鎯╃綒椤归檺鍒舵ā鍨嬪鏉傚害锛屽彲浠ユ湁鏁堥槻姝㈣繃鎷熷悎銆?,2,5,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(18,1,'judge','浜ゅ弶楠岃瘉鍙互鎻愰珮妯″瀷鐨勬硾鍖栬兘鍔涖€?,NULL,'姝ｇ‘','浜ゅ弶楠岃瘉閫氳繃澶氭璁粌鍜岄獙璇侊紝鍙互鏇村噯纭湴璇勪及妯″瀷鎬ц兘锛屽府鍔╅€夋嫨鏈€浼樻ā鍨嬨€?,2,5,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(19,1,'judge','姊害涓嬮檷鍙兘鐢ㄤ簬鍑镐紭鍖栭棶棰樸€?,NULL,'閿欒','姊害涓嬮檷鍙互鐢ㄤ簬闈炲嚫浼樺寲闂锛屼絾鍙兘鏀舵暃鍒板眬閮ㄦ渶浼樿€岄潪鍏ㄥ眬鏈€浼樸€?,3,5,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(20,1,'judge','鏁版嵁褰掍竴鍖栧彲浠ュ姞閫熸ā鍨嬫敹鏁涖€?,NULL,'姝ｇ‘','褰掍竴鍖栦娇涓嶅悓鐗瑰緛澶勪簬鍚屼竴閲忕骇锛屽彲浠ュ姞閫熸搴︿笅闄嶇殑鏀舵暃杩囩▼銆?,2,5,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(21,1,'essay','璇风畝杩扮洃鐫ｅ涔犲拰鏃犵洃鐫ｅ涔犵殑鍖哄埆锛屽苟鍚勪妇涓€涓簲鐢ㄥ満鏅€?,NULL,'鐩戠潱瀛︿範浣跨敤鏍囨敞鏁版嵁璁粌妯″瀷锛岄€傜敤浜庡垎绫诲拰鍥炲綊浠诲姟锛涙棤鐩戠潱瀛︿範浣跨敤鏈爣娉ㄦ暟鎹彂鐜版暟鎹唴鍦ㄧ粨鏋勶紝閫傜敤浜庤仛绫诲拰闄嶇淮銆傚簲鐢ㄥ満鏅細鐩戠潱瀛︿範-鍨冨溇閭欢鍒嗙被锛涙棤鐩戠潱瀛︿範-瀹㈡埛鍒嗙兢銆?,'绛旀搴斿寘鍚細1.鐩戠潱瀛︿範瀹氫箟鍜岀壒鐐癸紱2.鏃犵洃鐫ｅ涔犲畾涔夊拰鐗圭偣锛?.涓よ€呯殑涓昏鍖哄埆锛?.鍚勪妇涓€涓悎鐞嗙殑搴旂敤鍦烘櫙銆?,3,20,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(22,2,'choice','Python涓敤浜庢満鍣ㄥ涔犵殑甯哥敤搴撴槸锛?,'[\"A. NumPy\", \"B. Pandas\", \"C. Scikit-learn\", \"D. 浠ヤ笂閮芥槸\"]','D','NumPy銆丳andas鍜孲cikit-learn閮芥槸Python涓父鐢ㄧ殑鏈哄櫒瀛︿範搴撱€?,1,10,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(23,2,'choice','浠ヤ笅鍝釜鏄疨ython鐨勬暟鎹彲瑙嗗寲搴擄紵','[\"A. TensorFlow\", \"B. Matplotlib\", \"C. Django\", \"D. Flask\"]','B','Matplotlib鏄疨ython鏈€甯哥敤鐨勬暟鎹彲瑙嗗寲搴撱€?,1,10,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(24,2,'choice','Jupyter Notebook鐨勪富瑕佺敤閫旀槸锛?,'[\"A. 缃戠珯寮€鍙慭", \"B. 鏁版嵁鍒嗘瀽鍜屽彲瑙嗗寲\", \"C. 娓告垙寮€鍙慭", \"D. 绉诲姩搴旂敤寮€鍙慭"]','B','Jupyter Notebook鏄氦浜掑紡缂栫▼鐜锛屼富瑕佺敤浜庢暟鎹垎鏋愩€佸彲瑙嗗寲鍜屾満鍣ㄥ涔犲疄楠屻€?,1,10,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(25,2,'choice','Pandas涓敤浜庤鍙朇SV鏂囦欢鐨勫嚱鏁版槸锛?,'[\"A. read_csv()\", \"B. load_csv()\", \"C. import_csv()\", \"D. open_csv()\"]','A','Pandas浣跨敤read_csv()鍑芥暟璇诲彇CSV鏂囦欢銆?,1,10,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(26,2,'choice','浠ヤ笅鍝釜涓嶆槸Python鐨勫惊鐜鍙ワ紵','[\"A. for\", \"B. while\", \"C. do-while\", \"D. 浠ヤ笂閮戒笉鏄痋"]','C','Python涓病鏈塪o-while寰幆璇彞锛屽彧鏈塮or鍜寃hile寰幆銆?,1,10,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(27,2,'choice','NumPy鏁扮粍鐨勪富瑕佷紭鍔挎槸锛?,'[\"A. 瀛樺偍浠绘剰绫诲瀷鏁版嵁\", \"B. 楂樻晥鐨勬暟鍊艰绠梊", \"C. 鏀寔鍥惧舰鐣岄潰\", \"D. 缃戠粶缂栫▼\"]','B','NumPy鏁扮粍鏀寔鍚戦噺鍖栨搷浣滐紝鏁板€艰绠楁晥鐜囪繙楂樹簬Python鍒楄〃銆?,2,10,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(28,2,'choice','鏈哄櫒瀛︿範椤圭洰涓紝鏁版嵁棰勫鐞嗛€氬父鍖呮嫭鍝簺姝ラ锛?,'[\"A. 鏁版嵁娓呮礂鍜岀壒寰佸伐绋媆", \"B. 妯″瀷璁粌\", \"C. 妯″瀷閮ㄧ讲\", \"D. 闇€姹傚垎鏋怽"]','A','鏁版嵁棰勫鐞嗕富瑕佸寘鎷暟鎹竻娲椼€佺己澶卞€煎鐞嗐€佺壒寰佺紪鐮併€佸綊涓€鍖栫瓑姝ラ銆?,2,10,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(29,2,'choice','Scikit-learn涓紝fit()鏂规硶鐨勪綔鐢ㄦ槸锛?,'[\"A. 棰勬祴\", \"B. 璁粌妯″瀷\", \"C. 璇勪及妯″瀷\", \"D. 淇濆瓨妯″瀷\"]','B','fit()鏂规硶鐢ㄤ簬璁粌妯″瀷锛屽涔犳暟鎹腑鐨勬ā寮忓拰鍙傛暟銆?,1,10,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(30,2,'choice','浠ヤ笅鍝釜鎸囨爣鐢ㄤ簬璇勪及鍒嗙被妯″瀷锛?,'[\"A. MSE\", \"B. MAE\", \"C. 鍑嗙‘鐜嘰", \"D. R虏\"]','C','鍑嗙‘鐜囨槸鍒嗙被妯″瀷鐨勫父鐢ㄨ瘎浼版寚鏍囷紝MSE銆丮AE銆丷虏鏄洖褰掓ā鍨嬬殑璇勪及鎸囨爣銆?,2,10,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(31,2,'choice','浜ゅ弶楠岃瘉鐨勪富瑕佺洰鐨勬槸锛?,'[\"A. 澧炲姞璁粌鏁版嵁\", \"B. 鏇村噯纭瘎浼版ā鍨嬫€ц兘\", \"C. 鍔犲揩璁粌閫熷害\", \"D. 鍑忓皯鐗瑰緛鏁伴噺\"]','B','浜ゅ弶楠岃瘉閫氳繃澶氭璁粌鍜岄獙璇侊紝鏇村噯纭湴璇勪及妯″瀷鐨勬硾鍖栬兘鍔涖€?,2,10,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(32,2,'judge','Python鏄竴绉嶈В閲婂瀷璇█銆?,NULL,'姝ｇ‘','Python鏄В閲婂瀷璇█锛屼唬鐮侀€愯瑙ｉ噴鎵ц锛屼笉闇€瑕佺紪璇戙€?,1,5,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(33,2,'judge','NumPy鏁扮粍鍙互瀛樺偍涓嶅悓绫诲瀷鐨勬暟鎹€?,NULL,'閿欒','NumPy鏁扮粍瑕佹眰鎵€鏈夊厓绱犵被鍨嬬浉鍚岋紝杩欐槸鍏堕珮鏁堣绠楃殑鍓嶆彁銆?,2,5,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(34,2,'judge','Pandas鐨凞ataFrame鏄簩缁存暟鎹粨鏋勩€?,NULL,'姝ｇ‘','DataFrame鏄疨andas鐨勬牳蹇冩暟鎹粨鏋勶紝绫讳技浜庤〃鏍硷紝鏄簩缁寸殑銆?,1,5,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(35,2,'judge','鏈哄櫒瀛︿範椤圭洰涓紝鏁版嵁娓呮礂鏄彲閫夋楠ゃ€?,NULL,'閿欒','鏁版嵁娓呮礂鏄繀瑕佹楠わ紝鑴忔暟鎹細涓ラ噸褰卞搷妯″瀷鎬ц兘銆?,2,5,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(36,2,'judge','妯″瀷璁粌瀹屾垚鍚庝笉闇€瑕佸啀杩涜璋冧紭銆?,NULL,'閿欒','妯″瀷閫氬父闇€瑕侀€氳繃瓒呭弬鏁拌皟浼樻潵鎻愬崌鎬ц兘銆?,2,5,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(37,2,'judge','鐗瑰緛宸ョ▼瀵规ā鍨嬫€ц兘鏈夐噸瑕佸奖鍝嶃€?,NULL,'姝ｇ‘','濂界殑鐗瑰緛宸ョ▼鍙互鏄捐憲鎻愬崌妯″瀷鎬ц兘锛屾湁鏃舵瘮妯″瀷閫夋嫨鏇撮噸瑕併€?,2,5,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(38,2,'judge','璁粌闆嗗拰娴嬭瘯闆嗗彲浠ヤ娇鐢ㄧ浉鍚岀殑鏁版嵁銆?,NULL,'閿欒','璁粌闆嗗拰娴嬭瘯闆嗗繀椤诲垎寮€锛屽惁鍒欐棤娉曟纭瘎浼版ā鍨嬫硾鍖栬兘鍔涖€?,1,5,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(39,2,'judge','Python鍒楄〃鏀寔鍒囩墖鎿嶄綔銆?,NULL,'姝ｇ‘','Python鍒楄〃鏀寔鍒囩墖鎿嶄綔锛屽list[1:3]鑾峰彇绱㈠紩1鍒?鐨勫厓绱犮€?,1,5,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(40,2,'judge','铏氭嫙鐜鍙互闅旂涓嶅悓椤圭洰鐨勪緷璧栥€?,NULL,'姝ｇ‘','铏氭嫙鐜涓烘瘡涓」鐩垱寤虹嫭绔嬬殑Python鐜锛岄伩鍏嶄緷璧栧啿绐併€?,2,5,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(41,2,'judge','妯″瀷淇濆瓨鍚庡彲浠ュ湪鍏朵粬鏈哄櫒涓婄洿鎺ヤ娇鐢ㄣ€?,NULL,'姝ｇ‘','璁粌濂界殑妯″瀷鍙互淇濆瓨涓烘枃浠讹紝鍦ㄥ叾浠栨満鍣ㄤ笂鍔犺浇浣跨敤銆?,2,5,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(42,2,'essay','璇风紪鍐欎竴涓狿ython鍑芥暟锛屽疄鐜板鍒楄〃鏁版嵁鐨勫綊涓€鍖栧鐞嗭紝骞惰鏄庡綊涓€鍖栫殑浣滅敤銆?,NULL,'褰掍竴鍖栧嚱鏁板簲灏嗘暟鎹缉鏀惧埌[0,1]鍖洪棿锛屽叕寮忎负锛?x-min)/(max-min)銆傚綊涓€鍖栦綔鐢細娑堥櫎閲忕翰褰卞搷銆佸姞閫熸ā鍨嬫敹鏁涖€佹彁楂樻暟鍊肩ǔ瀹氭€с€?,'绛旀搴斿寘鍚細1.姝ｇ‘鐨勫綊涓€鍖栧嚱鏁板疄鐜帮紱2.瀵瑰綊涓€鍖栦綔鐢ㄧ殑娓呮櫚璇存槑锛?.浠ｇ爜瑙勮寖銆佹湁娉ㄩ噴銆?,3,20,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(43,6,'choice','浠ヤ笅鍝釜鏄疉I瀹夊叏鐨勪富瑕侀闄╋紵','[\"A. 绠楁硶鍋忚\", \"B. 鏁版嵁娉勯湶\", \"C. 瀵规姉鏀诲嚮\", \"D. 浠ヤ笂閮芥槸\"]','D','AI瀹夊叏椋庨櫓鍖呮嫭绠楁硶鍋忚銆佹暟鎹硠闇层€佸鎶楁敾鍑荤瓑澶氱褰㈠紡銆?,2,10,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(44,6,'choice','娣卞害浼€?Deepfake)鎶€鏈富瑕佸甫鏉ヤ粈涔堥闄╋紵','[\"A. 鏁版嵁涓㈠け\", \"B. 铏氬亣淇℃伅浼犳挱\", \"C. 绯荤粺宕╂簝\", \"D. 缃戠粶寤惰繜\"]','B','娣卞害浼€犳妧鏈彲浠ョ敓鎴愰€肩湡鐨勮櫄鍋囪棰戝拰闊抽锛岄€犳垚铏氬亣淇℃伅浼犳挱銆?,2,10,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(45,6,'choice','AI浼︾悊鐨勬牳蹇冨師鍒欎笉鍖呮嫭锛?,'[\"A. 鍏钩鎬", \"B. 閫忔槑鎬", \"C. 鐩堝埄鎬", \"D. 鍙棶璐ｆ€"]','C','AI浼︾悊鍘熷垯鍖呮嫭鍏钩鎬с€侀€忔槑鎬с€佸彲闂矗鎬х瓑锛岀泩鍒╂€т笉鏄鸡鐞嗗師鍒欍€?,2,10,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(46,6,'choice','浠ヤ笅鍝鎯呭喌灞炰簬绠楁硶鍋忚锛?,'[\"A. 绠楁硶杩愯閫熷害鎱", \"B. 鎷涜仒绠楁硶姝ц濂虫€", \"C. 绠楁硶闇€瑕佸ぇ閲忔暟鎹甛", \"D. 绠楁硶闅句互瑙ｉ噴\"]','B','绠楁硶鍋忚鏄寚绠楁硶鍦ㄥ喅绛栬繃绋嬩腑瀵规煇浜涚兢浣撲骇鐢熶笉鍏钩鐨勬瑙嗐€?,2,10,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(47,6,'choice','GDPR娉曡涓昏淇濇姢浠€涔堬紵','[\"A. 鐭ヨ瘑浜ф潈\", \"B. 涓汉鏁版嵁闅愮\", \"C. 鍟嗕笟鏈哄瘑\", \"D. 缃戠粶瀹夊叏\"]','B','GDPR鏄鐩熺殑鏁版嵁淇濇姢娉曡锛屼富瑕佷繚鎶や釜浜烘暟鎹殣绉併€?,2,10,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(48,6,'choice','AI绯荤粺搴旇鍏峰浠€涔堢壒鎬ф墠鑳借淇′换锛?,'[\"A. 閫熷害鏈€蹇玕", \"B. 鍙В閲婂拰鍙璁", \"C. 鎴愭湰鏈€浣嶾", \"D. 鍔熻兘鏈€澶歕"]','B','鍙俊浠荤殑AI绯荤粺闇€瑕佸叿澶囧彲瑙ｉ噴鎬у拰鍙璁℃€э紝璁╃敤鎴风悊瑙ｅ叾鍐崇瓥杩囩▼銆?,2,10,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(49,6,'choice','鑷姩椹鹃┒姹借溅鍙戠敓浜嬫晠锛岃矗浠诲簲璇ョ敱璋佹壙鎷咃紵','[\"A. 涔樺\", \"B. 鍒堕€犲晢\", \"C. 琛屼汉\", \"D. 闇€瑕佸叿浣撴儏鍐靛叿浣撳垎鏋怽"]','D','鑷姩椹鹃┒浜嬫晠璐ｄ换璁ゅ畾澶嶆潅锛岄渶瑕佹牴鎹叿浣撴儏鍐靛垎鏋愬埗閫犲晢銆佺敤鎴风瓑鍚勬柟鐨勮矗浠汇€?,3,10,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(50,6,'choice','浠ヤ笅鍝釜涓嶆槸AI鏁版嵁瀹夊叏鎺柦锛?,'[\"A. 鏁版嵁鍔犲瘑\", \"B. 璁块棶鎺у埗\", \"C. 澧炲姞鏁版嵁閲廫", \"D. 鏁版嵁鑴辨晱\"]','C','澧炲姞鏁版嵁閲忎笉鏄畨鍏ㄦ帾鏂斤紝鏁版嵁鍔犲瘑銆佽闂帶鍒躲€佹暟鎹劚鏁忛兘鏄畨鍏ㄦ帾鏂姐€?,2,10,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(51,6,'choice','AI鍐崇瓥鐨勯€忔槑鎬ф槸鎸囷紵','[\"A. 鍐崇瓥杩囩▼鍏紑\", \"B. 鍐崇瓥缁撴灉鍙В閲奬", \"C. 鍐崇瓥閫熷害瑕佸揩\", \"D. 鍐崇瓥鎴愭湰瑕佷綆\"]','B','AI閫忔槑鎬т富瑕佹寚鍐崇瓥杩囩▼鍜岀粨鏋滃彲浠ヨ鐞嗚В鍜岃В閲娿€?,2,10,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(52,6,'choice','浠ヤ笅鍝釜琛屼笟瀵笰I浼︾悊瑕佹眰鏈€楂橈紵','[\"A. 娓告垙\", \"B. 鍖荤枟\", \"C. 濞变箰\", \"D. 骞垮憡\"]','B','鍖荤枟琛屼笟鐩存帴鍏崇郴鍒颁汉鐨勭敓鍛藉仴搴凤紝瀵笰I浼︾悊鍜屽畨鍏ㄦ€ц姹傛渶楂樸€?,2,10,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(53,6,'judge','AI绯荤粺鍙兘缁ф壙璁粌鏁版嵁涓殑鍋忚銆?,NULL,'姝ｇ‘','濡傛灉璁粌鏁版嵁瀛樺湪鍋忚锛孉I绯荤粺浼氬涔犲苟鏀惧ぇ杩欎簺鍋忚銆?,2,5,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(54,6,'judge','AI鎶€鏈彂灞曚笉闇€瑕佽€冭檻浼︾悊闂銆?,NULL,'閿欒','AI鎶€鏈彂灞曞繀椤昏€冭檻浼︾悊闂锛屽惁鍒欏彲鑳藉绀句細閫犳垚璐熼潰褰卞搷銆?,1,5,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(55,6,'judge','鏁版嵁闅愮淇濇姢涓嶢I鍙戝睍鏄煕鐩剧殑銆?,NULL,'閿欒','閫氳繃鎶€鏈墜娈靛彲浠ュ湪淇濇姢闅愮鐨勫悓鏃跺彂灞旳I锛屽鑱旈偊瀛︿範銆佸樊鍒嗛殣绉佺瓑銆?,2,5,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(56,6,'judge','AI绯荤粺鐨勫喅绛栧簲璇ュ彲浠ヨ浜虹被鐞嗚В鍜屽鏌ャ€?,NULL,'姝ｇ‘','AI绯荤粺鐨勫彲瑙ｉ噴鎬у拰鍙鏌ユ€ф槸纭繚鍏跺畨鍏ㄥ彲闈犵殑閲嶈淇濋殰銆?,2,5,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(57,6,'judge','AI鍙互瀹屽叏鏇夸唬浜虹被鍋氶亾寰峰垽鏂€?,NULL,'閿欒','AI缂轰箯鐪熸鐨勯亾寰锋剰璇嗭紝涓嶈兘瀹屽叏鏇夸唬浜虹被鍋氶亾寰峰垽鏂€?,2,5,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(58,6,'judge','AI瀹夊叏鍙渶瑕佹妧鏈汉鍛樺叧娉ㄣ€?,NULL,'閿欒','AI瀹夊叏闇€瑕佹妧鏈汉鍛樸€佹斂绛栧埗瀹氳€呫€佺ぞ浼氬叕浼楀叡鍚屽叧娉ㄥ拰鍙備笌銆?,2,5,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(59,6,'judge','AI绯荤粺搴旇瀵圭敤鎴疯瘹瀹為€忔槑銆?,NULL,'姝ｇ‘','AI绯荤粺搴旇璇氬疄鍛婄煡鐢ㄦ埛鍏惰兘鍔涘拰灞€闄愭€э紝涓嶆楠楃敤鎴枫€?,2,5,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(60,6,'judge','AI鑷姩鍖栧彲鑳藉鑷撮儴鍒嗕汉鍛樺け涓氥€?,NULL,'姝ｇ‘','AI鑷姩鍖栦細鏇夸唬閮ㄥ垎閲嶅鎬у伐浣滐紝鍙兘瀵艰嚧鐩稿叧宀椾綅鍑忓皯銆?,2,5,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(61,6,'judge','AI鎶€鏈簲璇ョ敤浜庨€犵浜虹被銆?,NULL,'姝ｇ‘','AI鎶€鏈彂灞曠殑鏈€缁堢洰鏍囧簲璇ユ槸閫犵浜虹被绀句細銆?,1,5,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(62,6,'judge','涓汉鐢ㄦ埛涓嶉渶瑕佸叧蹇傾I瀹夊叏銆?,NULL,'閿欒','姣忎釜鐢ㄦ埛閮藉簲璇ヤ簡瑙I瀹夊叏椋庨櫓锛屼繚鎶よ嚜宸辩殑鏁版嵁鍜岄殣绉併€?,2,5,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(63,6,'essay','璇疯杩癆I鎶€鏈彂灞曞甫鏉ョ殑浼︾悊鎸戞垬锛屽苟鎻愬嚭鐩稿簲鐨勫簲瀵规帾鏂姐€?,NULL,'AI浼︾悊鎸戞垬鍖呮嫭锛氱畻娉曞亸瑙併€侀殣绉佷镜鐘€佽矗浠诲綊灞炪€佸氨涓氬奖鍝嶇瓑銆傚簲瀵规帾鏂斤細鍒跺畾浼︾悊鍑嗗垯銆佸姞寮虹洃绠°€佹彁楂橀€忔槑搴︺€佹帹鍔ㄥ叕骞虫€х爺绌剁瓑銆?,'绛旀搴斿寘鍚細1.鍒椾妇鑷冲皯3涓鸡鐞嗘寫鎴橈紱2.閽堝姣忎釜鎸戞垬鎻愬嚭搴斿鎺柦锛?.璁鸿堪鍏ㄩ潰銆侀€昏緫娓呮櫚銆?,3,20,NULL,1,'2026-04-20 19:06:59','2026-04-20 19:06:59'),(66,3,'choice','鍒涙柊鎬濈淮鐨勬牳蹇冭绱犳槸浠€涔堬紵','[\"A. 鐭ヨ瘑绉疮\", \"B. 鎵瑰垽鎬ф€濊€僜", \"C. 璺熼殢涓绘祦\", \"D. 璁板繂鑳藉姏\"]','B','鍒涙柊鎬濈淮闇€瑕佹壒鍒ゆ€ф€濊€冿紝鑳藉璐ㄧ枒鐜版湁瑙傜偣骞舵彁鍑烘柊瑙佽В銆?,2,10,NULL,1,'2026-04-20 23:12:34','2026-04-20 23:12:34'),(67,3,'judge','鍒涙柊闇€瑕佹墦鐮村父瑙勬€濈淮銆?,NULL,'姝ｇ‘','鍒涙柊鏈川涓婃槸瑕佺獊鐮翠紶缁熸€濈淮妯″紡锛屽鎵炬柊鐨勮В鍐虫柟妗堛€?,1,5,NULL,1,'2026-04-20 23:12:34','2026-04-20 23:12:34'),(68,3,'essay','璇锋弿杩颁竴涓綘璁や负鏈夊垱鏂版€х殑AI搴旂敤鍦烘櫙锛屽苟璇存槑鍏跺垱鏂扮偣鍦ㄥ摢閲屻€?,NULL,'绛旀搴斿寘鍚細1.鍏蜂綋鐨勫簲鐢ㄥ満鏅弿杩帮紱2.娓呮櫚鐨勫垱鏂扮偣璇存槑锛?.鍙鎬у垎鏋愶紱4.娼滃湪鐨勭ぞ浼氫环鍊笺€?,'璇勫垎鏍囧噯锛氬垱鏂版€?0%銆佸彲琛屾€?0%銆佺ぞ浼氫环鍊?0%銆佽〃杈炬竻鏅板害20%',3,20,NULL,1,'2026-04-20 23:12:34','2026-04-20 23:12:34'),(69,4,'choice','鍥㈤槦鍗忎綔涓渶閲嶈鐨勬矡閫氬師鍒欐槸锛?,'[\"A. 鍗曞悜鎸囦护\", \"B. 寮€鏀鹃€忔槑\", \"C. 淇℃伅淇濈暀\", \"D. 閬垮厤鍐茬獊\"]','B','寮€鏀鹃€忔槑鐨勬矡閫氭湁鍔╀簬寤虹珛淇′换锛屾彁楂樺洟闃熷崗浣滄晥鐜囥€?,2,10,NULL,1,'2026-04-20 23:12:34','2026-04-20 23:12:34'),(70,4,'judge','鍥㈤槦鍗忎綔姣斾釜浜哄伐浣滄洿鏈夋晥鐜囥€?,NULL,'閿欒','杩欏彇鍐充簬浠诲姟鎬ц川锛屾湁浜涗换鍔′釜浜烘洿楂樻晥锛屾湁浜涢渶瑕佸洟闃熷崗浣溿€?,2,5,NULL,1,'2026-04-20 23:12:34','2026-04-20 23:12:34'),(71,4,'essay','璇锋弿杩颁綘鍦ㄥ洟闃熼」鐩腑閬囧埌鐨勪竴涓寫鎴橈紝浠ュ強浣犳槸濡備綍瑙ｅ喅鐨勩€備粠杩欎釜缁忓巻涓綘瀛﹀埌浜嗕粈涔堬紵',NULL,'绛旀搴斿寘鍚細1.鍏蜂綋鎸戞垬鎻忚堪锛?.瑙ｅ喅杩囩▼锛?.瀛﹀埌鐨勭粡楠屾暀璁紱4.瀵规湭鏉ュ洟闃熷崗浣滅殑鍚ず銆?,'璇勫垎鏍囧噯锛氶棶棰樻弿杩版竻鏅?0%銆佽В鍐虫柟妗堝悎鐞?0%銆佸弽鎬濇繁搴?0%銆佽〃杈炬竻鏅?0%',3,20,NULL,1,'2026-04-20 23:12:34','2026-04-20 23:12:34'),(72,5,'choice','浠ヤ笅鍝釜鏄疉I鍐欎綔宸ュ叿锛?,'[\"A. Photoshop\", \"B. ChatGPT\", \"C. Excel\", \"D. PowerPoint\"]','B','ChatGPT鏄疉I鍐欎綔宸ュ叿锛屽彲浠ョ敓鎴愬悇绫绘枃鏈唴瀹广€?,1,10,NULL,1,'2026-04-20 23:12:34','2026-04-20 23:12:34'),(73,5,'judge','AI宸ュ叿鍙互鎻愰珮宸ヤ綔鏁堢巼銆?,NULL,'姝ｇ‘','鍚堢悊浣跨敤AI宸ュ叿鍙互鑷姩鍖栭噸澶嶄换鍔★紝鎻愰珮鏁堢巼銆?,1,5,NULL,1,'2026-04-20 23:12:34','2026-04-20 23:12:34'),(74,5,'essay','璇锋弿杩颁綘濡備綍浣跨敤AI宸ュ叿瑙ｅ喅涓€涓疄闄呴棶棰橈紝鍖呮嫭鎻愮ず璇嶈璁″拰缁撴灉浼樺寲杩囩▼銆?,NULL,'绛旀搴斿寘鍚細1.闂鎻忚堪锛?.浣跨敤鐨凙I宸ュ叿锛?.鎻愮ず璇嶈璁℃€濊矾锛?.缁撴灉浼樺寲杩囩▼锛?.鏈€缁堟晥鏋滆瘎浼般€?,'璇勫垎鏍囧噯锛氶棶棰樻竻鏅?0%銆佸伐鍏烽€夋嫨鍚堢悊20%銆佹彁绀鸿瘝璁捐30%銆佷紭鍖栬繃绋?0%銆佹晥鏋滆瘎浼?0%',3,20,NULL,1,'2026-04-20 23:12:34','2026-04-20 23:12:34');
/*!40000 ALTER TABLE `question_bank` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `quiz`
--

DROP TABLE IF EXISTS `quiz`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `quiz` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '娴嬮獙ID',
  `title` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '娴嬮獙鏍囬',
  `description` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '娴嬮獙鎻忚堪',
  `small_module_id` bigint DEFAULT NULL COMMENT '鍏宠仈灏忔ā鍧桰D',
  `total_score` int DEFAULT '100' COMMENT '鎬诲垎',
  `duration` int DEFAULT '60' COMMENT '鏃堕暱(鍒嗛挓)',
  `status` tinyint DEFAULT '1' COMMENT '鐘舵€? 0-绂佺敤 1-鍚敤',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '鍒涘缓鏃堕棿',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '鏇存柊鏃堕棿',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `small_module_id` (`small_module_id`) USING BTREE,
  CONSTRAINT `quiz_ibfk_1` FOREIGN KEY (`small_module_id`) REFERENCES `kg_small_module` (`id`) ON DELETE SET NULL ON UPDATE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='娴嬮獙琛?;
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
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '绛旈ID',
  `record_id` bigint NOT NULL COMMENT '娴嬮獙璁板綍ID',
  `question_id` bigint NOT NULL COMMENT '棰樼洰ID',
  `user_answer` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '鐢ㄦ埛绛旀',
  `is_correct` tinyint DEFAULT '0' COMMENT '鏄惁姝ｇ‘: 0-閿欒 1-姝ｇ‘',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `record_id` (`record_id`) USING BTREE,
  KEY `question_id` (`question_id`) USING BTREE,
  CONSTRAINT `quiz_answer_ibfk_1` FOREIGN KEY (`record_id`) REFERENCES `quiz_record` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `quiz_answer_ibfk_2` FOREIGN KEY (`question_id`) REFERENCES `quiz_question` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='娴嬮獙绛旈璇︽儏琛?;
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
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '棰樼洰ID',
  `quiz_id` bigint NOT NULL COMMENT '娴嬮獙ID',
  `question_type` tinyint NOT NULL COMMENT '棰樼洰绫诲瀷: 1-鍗曢€?2-澶氶€?3-鍒ゆ柇',
  `question_text` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '棰樼洰鍐呭',
  `options` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci COMMENT '閫夐」(JSON鏍煎紡: [{"key":"A","value":"閫夐」鍐呭"},...])',
  `answer` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '姝ｇ‘绛旀',
  `score` int DEFAULT '0' COMMENT '鍒嗗€?,
  `explanation` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci COMMENT '绛旀瑙ｆ瀽',
  `order_num` int DEFAULT '0' COMMENT '鏄剧ず椤哄簭',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '鍒涘缓鏃堕棿',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `quiz_id` (`quiz_id`) USING BTREE,
  CONSTRAINT `quiz_question_ibfk_1` FOREIGN KEY (`quiz_id`) REFERENCES `quiz` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='娴嬮獙棰樼洰琛?;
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
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '璁板綍ID',
  `user_id` bigint NOT NULL COMMENT '鐢ㄦ埛ID',
  `quiz_id` bigint NOT NULL COMMENT '娴嬮獙ID',
  `score` int DEFAULT '0' COMMENT '寰楀垎',
  `total_score` int DEFAULT '0' COMMENT '鎬诲垎',
  `correct_count` int DEFAULT '0' COMMENT '姝ｇ‘棰樻暟',
  `total_count` int DEFAULT '0' COMMENT '鎬婚鏁?,
  `duration` int DEFAULT '0' COMMENT '鐢ㄦ椂(绉?',
  `submit_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '鎻愪氦鏃堕棿',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `user_id` (`user_id`) USING BTREE,
  KEY `quiz_id` (`quiz_id`) USING BTREE,
  CONSTRAINT `quiz_record_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `quiz_record_ibfk_2` FOREIGN KEY (`quiz_id`) REFERENCES `quiz` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='娴嬮獙璁板綍琛?;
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
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '璧勬簮ID',
  `category_id` bigint DEFAULT NULL COMMENT '鍒嗙被ID',
  `title` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '璧勬簮鏍囬',
  `description` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '璧勬簮鎻忚堪',
  `file_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '鍘熷鏂囦欢鍚?,
  `file_path` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '鏂囦欢瀛樺偍璺緞',
  `file_size` bigint DEFAULT NULL COMMENT '鏂囦欢澶у皬(瀛楄妭)',
  `file_type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '鏂囦欢绫诲瀷',
  `download_count` int DEFAULT '0' COMMENT '涓嬭浇娆℃暟',
  `status` tinyint DEFAULT '1' COMMENT '鐘舵€? 0-绂佺敤 1-鍚敤',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '鍒涘缓鏃堕棿',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '鏇存柊鏃堕棿',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `category_id` (`category_id`) USING BTREE,
  CONSTRAINT `resource_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `resource_category` (`id`) ON DELETE SET NULL ON UPDATE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='璧勬簮琛?;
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
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '鍒嗙被ID',
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '鍒嗙被鍚嶇О',
  `description` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '鍒嗙被鎻忚堪',
  `order_num` int DEFAULT '0' COMMENT '鏄剧ず椤哄簭',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '鍒涘缓鏃堕棿',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='璧勬簮鍒嗙被琛?;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `resource_category`
--

LOCK TABLES `resource_category` WRITE;
/*!40000 ALTER TABLE `resource_category` DISABLE KEYS */;
INSERT INTO `resource_category` VALUES (1,'PPT璇句欢','璇剧▼PPT璇句欢璧勬簮',1,'2026-04-01 22:35:54'),(2,'PDF鏂囨。','PDF鏍煎紡鏂囨。璧勬簮',2,'2026-04-01 22:35:54'),(3,'鏁版嵁闆?,'瀹為獙鏁版嵁闆?,3,'2026-04-01 22:35:54'),(4,'浠ｇ爜绀轰緥','璇剧▼鐩稿叧浠ｇ爜绀轰緥',4,'2026-04-01 22:35:54'),(5,'鍏朵粬璧勬簮','鍏朵粬瀛︿範璧勬簮',5,'2026-04-01 22:35:54');
/*!40000 ALTER TABLE `resource_category` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `study_progress`
--

DROP TABLE IF EXISTS `study_progress`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `study_progress` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '杩涘害ID',
  `user_id` bigint NOT NULL COMMENT '鐢ㄦ埛ID',
  `small_module_id` bigint NOT NULL COMMENT '灏忔ā鍧桰D',
  `knowledge_point_id` bigint DEFAULT NULL COMMENT '鐭ヨ瘑鐐笽D',
  `status` tinyint DEFAULT '0' COMMENT '瀛︿範鐘舵€? 0-鏈 1-瀛︿範涓?2-宸插',
  `study_time` int DEFAULT '0' COMMENT '瀛︿範鏃堕暱(鍒嗛挓)',
  `last_visit_time` datetime DEFAULT NULL COMMENT '鏈€鍚庤闂椂闂?,
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '鍒涘缓鏃堕棿',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '鏇存柊鏃堕棿',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `uk_user_module` (`user_id`,`small_module_id`) USING BTREE,
  KEY `small_module_id` (`small_module_id`) USING BTREE,
  CONSTRAINT `study_progress_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `study_progress_ibfk_2` FOREIGN KEY (`small_module_id`) REFERENCES `kg_small_module` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='瀛︿範杩涘害琛?;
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
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '鏍囬',
  `summary` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci COMMENT '鎽樿',
  `content` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci COMMENT '鍐呭',
  `cover_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '灏侀潰鍥綰RL',
  `category` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '鍒嗙被锛欰I鎶€鏈€丄I搴旂敤銆丄I鐮旂┒銆佽涓氬姩鎬佺瓑',
  `tags` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '鏍囩',
  `source` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '鏉ユ簮',
  `source_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '鍘熸枃閾炬帴',
  `author` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '浣滆€?,
  `user_id` bigint DEFAULT NULL COMMENT '鍙戝竷鐢ㄦ埛ID',
  `view_count` int DEFAULT '0' COMMENT '娴忚娆℃暟',
  `like_count` int DEFAULT '0' COMMENT '鐐硅禐鏁?,
  `comment_count` int DEFAULT '0' COMMENT '璇勮鏁?,
  `status` tinyint DEFAULT '0' COMMENT '鐘舵€侊細0-寰呭鏍革紝1-宸插彂甯冿紝2-宸叉嫆缁濓紝3-宸蹭笅鏋?,
  `is_original` tinyint DEFAULT '0' COMMENT '鏄惁鍘熷垱锛?-杞浇锛?-鍘熷垱',
  `is_top` tinyint DEFAULT '0' COMMENT '鏄惁缃《',
  `reward_points` int DEFAULT '0' COMMENT '濂栧姳绉垎',
  `reject_reason` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '鎷掔粷鍘熷洜',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `publish_time` datetime DEFAULT NULL COMMENT '鍙戝竷鏃堕棿',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_status` (`status`) USING BTREE,
  KEY `idx_category` (`category`) USING BTREE,
  KEY `idx_user` (`user_id`) USING BTREE,
  KEY `idx_publish_time` (`publish_time`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='鍓嶆部鎶€鏈枃绔犺〃';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tech_article`
--

LOCK TABLES `tech_article` WRITE;
/*!40000 ALTER TABLE `tech_article` DISABLE KEYS */;
INSERT INTO `tech_article` VALUES (1,'GPT-4o鍙戝竷锛氬妯℃€丄I鐨勬柊绐佺牬','OpenAI鍙戝竷GPT-4o锛屽疄鐜版枃鏈€佸浘鍍忋€侀煶棰戠殑缁熶竴澶勭悊锛屽搷搴旈€熷害澶у箙鎻愬崌銆?,'OpenAI鍙戝竷浜嗘渶鏂扮殑GPT-4o妯″瀷锛岃繖鏄竴涓叿鏈夐潻鍛芥€ф剰涔夌殑澶氭ā鎬丄I妯″瀷銆俓n\n## 涓昏鐗圭偣\n\n1. **澶氭ā鎬佺粺涓€澶勭悊**锛欸PT-4o鍙互鍚屾椂澶勭悊鏂囨湰銆佸浘鍍忓拰闊抽杈撳叆锛屾棤闇€澶氫釜妯″瀷鍗忎綔銆俓n\n2. **鍝嶅簲閫熷害鎻愬崌**锛氱浉姣擥PT-4锛屽搷搴旈€熷害鎻愬崌浜?-3鍊嶏紝鎺ヨ繎浜虹被瀵硅瘽鐨勮妭濂忋€俓n\n3. **鎴愭湰闄嶄綆**锛欰PI璋冪敤鎴愭湰闄嶄綆浜?0%锛屼娇寰楁洿澶氬紑鍙戣€呭彲浠ヤ娇鐢ㄣ€俓n\n## 搴旂敤鍓嶆櫙\n\nGPT-4o鐨勫彂甯冨皢鎺ㄥ姩AI鍦ㄥ鏈嶃€佹暀鑲层€佸尰鐤楃瓑棰嗗煙鐨勫簲鐢紝鐗瑰埆鏄渶瑕佸疄鏃朵氦浜掔殑鍦烘櫙銆?,NULL,'AI鎶€鏈?,'GPT,OpenAI,澶氭ā鎬?,'OpenAI瀹樼綉',NULL,'AI缂栬緫閮?,NULL,0,2,0,1,0,1,10,NULL,'2026-04-20 22:14:56','2026-04-22 18:36:57','2026-04-20 22:14:56'),(2,'Claude 3.5 Sonnet锛欰nthropic鐨勬柊涓€浠I鍔╂墜','Anthropic鍙戝竷Claude 3.5 Sonnet锛屽湪鎺ㄧ悊鑳藉姏鍜屼唬鐮佺敓鎴愭柟闈㈣〃鐜颁紭寮傘€?,'Anthropic鍙戝竷浜咰laude 3.5 Sonnet锛岃繖鏄疌laude绯诲垪涓渶鍏堣繘鐨勬ā鍨嬨€俓n\n## 鎬ц兘瀵规瘮\n\n鍦ㄥ椤瑰熀鍑嗘祴璇曚腑锛孋laude 3.5 Sonnet琛ㄧ幇鍑鸿壊锛歕n- 浠ｇ爜鐢熸垚锛氳秴杩嘒PT-4\n- 鏁板鎺ㄧ悊锛氭帴杩戜汉绫讳笓瀹舵按骞砛n- 闀挎枃鏈悊瑙ｏ細鏀寔200K涓婁笅鏂嘰n\n## 瀹夊叏鐗规€n\nClaude 3.5 Sonnet缁ф壙浜咥nthropic涓€璐殑瀹夊叏鐞嗗康锛屽叿鏈夋洿寮虹殑鎷掔粷鏈夊璇锋眰鐨勮兘鍔涖€?,NULL,'AI鎶€鏈?,'Claude,Anthropic,澶фā鍨?,'Anthropic瀹樼綉',NULL,'AI缂栬緫閮?,NULL,0,0,0,1,0,0,10,NULL,'2026-04-20 22:14:56','2026-04-20 22:14:56','2026-04-20 22:14:56'),(3,'Sora锛歄penAI鐨勮棰戠敓鎴愰潻鍛?,'OpenAI鍙戝竷Sora瑙嗛鐢熸垚妯″瀷锛屽彲浠ユ牴鎹枃鏈敓鎴愰暱杈?0绉掔殑楂樿川閲忚棰戙€?,'OpenAI鍙戝竷浜哠ora锛岃繖鏄竴涓潻鍛芥€х殑鏂囨湰鍒拌棰戠敓鎴愭ā鍨嬨€俓n\n## 鎶€鏈壒鐐筡n\n1. **闀胯棰戠敓鎴?*锛氬彲浠ョ敓鎴愰暱杈?0绉掔殑瑙嗛锛岃繙瓒呯幇鏈夋ā鍨嬨€俓n\n2. **楂樺垎杈ㄧ巼**锛氭敮鎸?080p鍒嗚鲸鐜囪緭鍑恒€俓n\n3. **鐗╃悊涓€鑷存€?*锛氱敓鎴愮殑瑙嗛鍏锋湁杈冨ソ鐨勭墿鐞嗕竴鑷存€с€俓n\n## 搴旂敤鍦烘櫙\n\n- 褰辫鍒朵綔\n- 骞垮憡鍒涙剰\n- 鏁欒偛鍩硅\n- 娓告垙寮€鍙?,NULL,'AI搴旂敤','Sora,OpenAI,瑙嗛鐢熸垚,AIGC','OpenAI瀹樼綉',NULL,'AI缂栬緫閮?,NULL,0,0,0,1,0,0,10,NULL,'2026-04-20 22:14:56','2026-04-20 22:14:56','2026-04-20 22:14:56'),(4,'AI Agent锛氫汉宸ユ櫤鑳界殑涓嬩竴涓墠娌?,'AI Agent鎴愪负2024骞存渶鐑棬鐨凙I鐮旂┒鏂瑰悜锛屽悇澶у叕鍙哥悍绾峰竷灞€銆?,'AI Agent锛堜汉宸ユ櫤鑳戒唬鐞嗭級姝ｅ湪鎴愪负AI棰嗗煙鐨勪笅涓€涓噸澶х獊鐮淬€俓n\n## 浠€涔堟槸AI Agent\n\nAI Agent鏄寚鑳藉鑷富鎰熺煡鐜銆佸仛鍑哄喅绛栧苟鎵ц琛屽姩鐨凙I绯荤粺銆俓n\n## 涓昏杩涘睍\n\n1. **AutoGPT**锛氳嚜涓讳换鍔¤鍒掑拰鎵ц\n2. **AgentGPT**锛氭祻瑙堝櫒涓繍琛岀殑AI浠ｇ悊\n3. **BabyAGI**锛氫换鍔￠┍鍔ㄧ殑鑷富浠ｇ悊\n\n## 鎸戞垬涓庢満閬嘰n\n- 闀挎湡璁板繂鍜岃鍒掕兘鍔沑n- 宸ュ叿浣跨敤鍜孉PI璋冪敤\n- 瀹夊叏鎬у拰鍙帶鎬?,NULL,'AI鐮旂┒','AI Agent,AutoGPT,鑷富AI','AI绉戞妧璇勮',NULL,'AI缂栬緫閮?,NULL,0,0,0,1,0,0,10,NULL,'2026-04-20 22:14:56','2026-04-20 22:14:56','2026-04-20 22:14:56'),(5,'RAG鎶€鏈細璁╁ぇ妯″瀷鎷ユ湁瀹炴椂鐭ヨ瘑','RAG锛堟绱㈠寮虹敓鎴愶級鎶€鏈垚涓鸿В鍐冲ぇ妯″瀷鐭ヨ瘑鏇存柊闂鐨勪富娴佹柟妗堛€?,'RAG锛圧etrieval-Augmented Generation锛夋妧鏈鍦ㄦ敼鍙樺ぇ妯″瀷鐨勫簲鐢ㄦ柟寮忋€俓n\n## RAG鍘熺悊\n\nRAG缁撳悎浜嗕俊鎭绱㈠拰鏂囨湰鐢熸垚锛歕n1. 鐢ㄦ埛鎻愰棶鏃讹紝鍏堜粠鐭ヨ瘑搴撴绱㈢浉鍏虫枃妗n2. 灏嗘绱㈢粨鏋滀綔涓轰笂涓嬫枃杈撳叆澶фā鍨媆n3. 澶фā鍨嬪熀浜庝笂涓嬫枃鐢熸垚鍥炵瓟\n\n## 鎶€鏈爤\n\n- 鍚戦噺鏁版嵁搴擄細Pinecone銆丮ilvus銆丆hroma\n- Embedding妯″瀷锛歄penAI銆丅GE\n- 妗嗘灦锛歀angChain銆丩lamaIndex\n\n## 搴旂敤鍦烘櫙\n\n- 浼佷笟鐭ヨ瘑搴撻棶绛擻n- 鏅鸿兘瀹㈡湇\n- 鏂囨。鍒嗘瀽',NULL,'AI鎶€鏈?,'RAG,鍚戦噺鏁版嵁搴?LangChain','鏈哄櫒涔嬪績',NULL,'AI缂栬緫閮?,NULL,0,0,0,1,0,0,10,NULL,'2026-04-20 22:14:56','2026-04-20 22:14:56','2026-04-20 22:14:56');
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
  `article_id` bigint NOT NULL COMMENT '鏂囩珷ID',
  `user_id` bigint NOT NULL COMMENT '璇勮鐢ㄦ埛ID',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '璇勮鍐呭',
  `parent_id` bigint DEFAULT '0' COMMENT '鐖惰瘎璁篒D',
  `like_count` int DEFAULT '0' COMMENT '鐐硅禐鏁?,
  `status` tinyint DEFAULT '1' COMMENT '鐘舵€侊細0-鍒犻櫎锛?-姝ｅ父',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_article` (`article_id`) USING BTREE,
  KEY `idx_user` (`user_id`) USING BTREE,
  KEY `idx_parent` (`parent_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='鎶€鏈枃绔犺瘎璁鸿〃';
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
  `article_id` bigint NOT NULL COMMENT '鏂囩珷ID',
  `user_id` bigint NOT NULL COMMENT '鐢ㄦ埛ID',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `uk_article_user` (`article_id`,`user_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='鏂囩珷鐐硅禐璁板綍琛?;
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
  `paper_id` bigint NOT NULL COMMENT '璇曞嵎ID',
  `question_id` bigint NOT NULL COMMENT '棰樼洰ID',
  `user_answer` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci COMMENT '鐢ㄦ埛绛旀',
  `is_correct` tinyint DEFAULT NULL COMMENT '鏄惁姝ｇ‘: 0-閿欒, 1-姝ｇ‘',
  `earned_score` decimal(5,2) DEFAULT NULL COMMENT '寰楀垎',
  `comment` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci COMMENT '鎵规敞(绠€绛旈鐢?',
  `answer_time` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_paper` (`paper_id`) USING BTREE,
  KEY `idx_question` (`question_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=148 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='娴嬭瘯绛旀琛?;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `test_answer`
--

LOCK TABLES `test_answer` WRITE;
/*!40000 ALTER TABLE `test_answer` DISABLE KEYS */;
INSERT INTO `test_answer` VALUES (1,1,2,NULL,NULL,0.00,NULL,'2026-04-20 23:01:34'),(2,1,9,NULL,NULL,0.00,NULL,'2026-04-20 23:01:34'),(3,1,4,NULL,NULL,0.00,NULL,'2026-04-20 23:01:34'),(4,1,8,NULL,NULL,0.00,NULL,'2026-04-20 23:01:34'),(5,1,65,NULL,NULL,0.00,NULL,'2026-04-20 23:01:34'),(6,1,5,NULL,NULL,0.00,NULL,'2026-04-20 23:01:34'),(7,1,1,NULL,NULL,0.00,NULL,'2026-04-20 23:01:34'),(8,1,7,NULL,NULL,0.00,NULL,'2026-04-20 23:01:34'),(9,1,3,NULL,NULL,0.00,NULL,'2026-04-20 23:01:34'),(10,1,6,NULL,NULL,0.00,NULL,'2026-04-20 23:01:34'),(11,1,19,NULL,NULL,0.00,NULL,'2026-04-20 23:01:34'),(12,1,13,NULL,NULL,0.00,NULL,'2026-04-20 23:01:34'),(13,1,17,NULL,NULL,0.00,NULL,'2026-04-20 23:01:34'),(14,1,18,NULL,NULL,0.00,NULL,'2026-04-20 23:01:34'),(15,1,12,NULL,NULL,0.00,NULL,'2026-04-20 23:01:34'),(16,1,20,NULL,NULL,0.00,NULL,'2026-04-20 23:01:34'),(17,1,14,NULL,NULL,0.00,NULL,'2026-04-20 23:01:34'),(18,1,64,NULL,NULL,0.00,NULL,'2026-04-20 23:01:34'),(19,1,15,NULL,NULL,0.00,NULL,'2026-04-20 23:01:34'),(20,1,11,NULL,NULL,0.00,NULL,'2026-04-20 23:01:34'),(21,1,21,NULL,NULL,0.00,NULL,'2026-04-20 23:01:34'),(22,2,4,NULL,0,0.00,NULL,'2026-04-20 23:13:17'),(23,2,65,NULL,0,0.00,NULL,'2026-04-20 23:13:17'),(24,2,10,NULL,0,0.00,NULL,'2026-04-20 23:13:17'),(25,2,5,NULL,0,0.00,NULL,'2026-04-20 23:13:17'),(26,2,9,NULL,0,0.00,NULL,'2026-04-20 23:13:17'),(27,2,1,NULL,0,0.00,NULL,'2026-04-20 23:13:17'),(28,2,3,NULL,0,0.00,NULL,'2026-04-20 23:13:17'),(29,2,7,NULL,0,0.00,NULL,'2026-04-20 23:13:17'),(30,2,6,NULL,0,0.00,NULL,'2026-04-20 23:13:17'),(31,2,8,NULL,0,0.00,NULL,'2026-04-20 23:13:17'),(32,2,18,NULL,0,0.00,NULL,'2026-04-20 23:13:17'),(33,2,16,NULL,0,0.00,NULL,'2026-04-20 23:13:17'),(34,2,11,NULL,0,0.00,NULL,'2026-04-20 23:13:17'),(35,2,19,NULL,0,0.00,NULL,'2026-04-20 23:13:17'),(36,2,17,NULL,0,0.00,NULL,'2026-04-20 23:13:17'),(37,2,64,NULL,0,0.00,NULL,'2026-04-20 23:13:17'),(38,2,12,NULL,0,0.00,NULL,'2026-04-20 23:13:17'),(39,2,14,NULL,0,0.00,NULL,'2026-04-20 23:13:17'),(40,2,20,NULL,0,0.00,NULL,'2026-04-20 23:13:17'),(41,2,15,NULL,0,0.00,NULL,'2026-04-20 23:13:17'),(42,2,21,NULL,NULL,0.00,NULL,'2026-04-20 23:13:17'),(43,3,3,NULL,0,0.00,NULL,'2026-04-20 23:16:18'),(44,3,7,NULL,0,0.00,NULL,'2026-04-20 23:16:18'),(45,3,6,NULL,0,0.00,NULL,'2026-04-20 23:16:18'),(46,3,2,NULL,0,0.00,NULL,'2026-04-20 23:16:18'),(47,3,5,NULL,0,0.00,NULL,'2026-04-20 23:16:18'),(48,3,1,NULL,0,0.00,NULL,'2026-04-20 23:16:18'),(49,3,4,NULL,0,0.00,NULL,'2026-04-20 23:16:18'),(50,3,10,NULL,0,0.00,NULL,'2026-04-20 23:16:18'),(51,3,65,NULL,0,0.00,NULL,'2026-04-20 23:16:18'),(52,3,9,NULL,0,0.00,NULL,'2026-04-20 23:16:18'),(53,3,16,NULL,0,0.00,NULL,'2026-04-20 23:16:18'),(54,3,64,NULL,0,0.00,NULL,'2026-04-20 23:16:18'),(55,3,11,NULL,0,0.00,NULL,'2026-04-20 23:16:18'),(56,3,14,NULL,0,0.00,NULL,'2026-04-20 23:16:18'),(57,3,15,NULL,0,0.00,NULL,'2026-04-20 23:16:18'),(58,3,20,NULL,0,0.00,NULL,'2026-04-20 23:16:18'),(59,3,17,NULL,0,0.00,NULL,'2026-04-20 23:16:18'),(60,3,13,NULL,0,0.00,NULL,'2026-04-20 23:16:18'),(61,3,19,NULL,0,0.00,NULL,'2026-04-20 23:16:18'),(62,3,18,NULL,0,0.00,NULL,'2026-04-20 23:16:18'),(63,3,21,NULL,NULL,0.00,NULL,'2026-04-20 23:16:18'),(64,4,9,NULL,NULL,0.00,NULL,'2026-04-20 23:27:39'),(65,4,6,NULL,NULL,0.00,NULL,'2026-04-20 23:27:39'),(66,4,8,NULL,NULL,0.00,NULL,'2026-04-20 23:27:39'),(67,4,4,NULL,NULL,0.00,NULL,'2026-04-20 23:27:39'),(68,4,2,NULL,NULL,0.00,NULL,'2026-04-20 23:27:39'),(69,4,3,NULL,NULL,0.00,NULL,'2026-04-20 23:27:39'),(70,4,65,NULL,NULL,0.00,NULL,'2026-04-20 23:27:39'),(71,4,1,NULL,NULL,0.00,NULL,'2026-04-20 23:27:39'),(72,4,7,NULL,NULL,0.00,NULL,'2026-04-20 23:27:39'),(73,4,10,NULL,NULL,0.00,NULL,'2026-04-20 23:27:39'),(74,4,14,NULL,NULL,0.00,NULL,'2026-04-20 23:27:39'),(75,4,18,NULL,NULL,0.00,NULL,'2026-04-20 23:27:39'),(76,4,12,NULL,NULL,0.00,NULL,'2026-04-20 23:27:39'),(77,4,13,NULL,NULL,0.00,NULL,'2026-04-20 23:27:39'),(78,4,16,NULL,NULL,0.00,NULL,'2026-04-20 23:27:39'),(79,4,20,NULL,NULL,0.00,NULL,'2026-04-20 23:27:39'),(80,4,17,NULL,NULL,0.00,NULL,'2026-04-20 23:27:39'),(81,4,19,NULL,NULL,0.00,NULL,'2026-04-20 23:27:39'),(82,4,15,NULL,NULL,0.00,NULL,'2026-04-20 23:27:39'),(83,4,64,NULL,NULL,0.00,NULL,'2026-04-20 23:27:39'),(84,4,21,NULL,NULL,0.00,NULL,'2026-04-20 23:27:39'),(85,5,10,'A',0,0.00,NULL,'2026-04-20 23:30:02'),(86,5,7,'A',0,0.00,NULL,'2026-04-20 23:30:02'),(87,5,4,'A',0,0.00,NULL,'2026-04-20 23:30:02'),(88,5,8,'A',0,0.00,NULL,'2026-04-20 23:30:02'),(89,5,6,'A',0,0.00,NULL,'2026-04-20 23:30:02'),(90,5,2,'B',0,0.00,NULL,'2026-04-20 23:30:02'),(91,5,9,'C',0,0.00,NULL,'2026-04-20 23:30:02'),(92,5,5,'C',0,0.00,NULL,'2026-04-20 23:30:02'),(93,5,3,'C',0,0.00,NULL,'2026-04-20 23:30:02'),(94,5,1,'C',0,0.00,NULL,'2026-04-20 23:30:02'),(95,5,19,'姝ｇ‘',0,0.00,NULL,'2026-04-20 23:30:02'),(96,5,12,'姝ｇ‘',0,0.00,NULL,'2026-04-20 23:30:02'),(97,5,17,'姝ｇ‘',1,5.00,NULL,'2026-04-20 23:30:02'),(98,5,13,'姝ｇ‘',1,5.00,NULL,'2026-04-20 23:30:02'),(99,5,11,'姝ｇ‘',1,5.00,NULL,'2026-04-20 23:30:02'),(100,5,16,'姝ｇ‘',1,5.00,NULL,'2026-04-20 23:30:02'),(101,5,20,'姝ｇ‘',1,5.00,NULL,'2026-04-20 23:30:02'),(102,5,14,'姝ｇ‘',1,5.00,NULL,'2026-04-20 23:30:02'),(103,5,18,'姝ｇ‘',1,5.00,NULL,'2026-04-20 23:30:02'),(104,5,15,'閿欒',1,5.00,NULL,'2026-04-20 23:30:02'),(105,5,21,'aaa',NULL,0.00,NULL,'2026-04-20 23:30:02'),(106,6,22,'A',0,0.00,NULL,'2026-04-21 16:04:51'),(107,6,31,'A',0,0.00,NULL,'2026-04-21 16:04:51'),(108,6,24,'C',0,0.00,NULL,'2026-04-21 16:04:51'),(109,6,26,'C',1,10.00,NULL,'2026-04-21 16:04:51'),(110,6,25,'C',0,0.00,NULL,'2026-04-21 16:04:51'),(111,6,28,'A',1,10.00,NULL,'2026-04-21 16:04:51'),(112,6,30,'B',0,0.00,NULL,'2026-04-21 16:04:51'),(113,6,27,'B',1,10.00,NULL,'2026-04-21 16:04:51'),(114,6,29,'B',1,10.00,NULL,'2026-04-21 16:04:51'),(115,6,23,'C',0,0.00,NULL,'2026-04-21 16:04:51'),(116,6,32,'姝ｇ‘',1,5.00,NULL,'2026-04-21 16:04:51'),(117,6,39,'姝ｇ‘',1,5.00,NULL,'2026-04-21 16:04:51'),(118,6,40,'姝ｇ‘',1,5.00,NULL,'2026-04-21 16:04:51'),(119,6,38,'姝ｇ‘',0,0.00,NULL,'2026-04-21 16:04:51'),(120,6,33,'姝ｇ‘',0,0.00,NULL,'2026-04-21 16:04:51'),(121,6,41,'姝ｇ‘',1,5.00,NULL,'2026-04-21 16:04:51'),(122,6,36,'姝ｇ‘',0,0.00,NULL,'2026-04-21 16:04:51'),(123,6,34,'姝ｇ‘',1,5.00,NULL,'2026-04-21 16:04:51'),(124,6,35,'姝ｇ‘',0,0.00,NULL,'2026-04-21 16:04:51'),(125,6,37,'姝ｇ‘',1,5.00,NULL,'2026-04-21 16:04:51'),(126,6,42,'def min_max_normalize(data):\n    \"\"\"\n    瀵逛竴缁村垪琛ㄨ繘琛屾渶灏?鏈€澶у綊涓€鍖栧鐞嗭紝灏嗘暟鎹缉鏀惧埌 [0, 1] 鍖洪棿\n    \n    鍙傛暟:\n        data (list): 鍘熷鏁板€煎垪琛紙鏀寔鏁存暟銆佹诞鐐规暟锛塡n    \n    杩斿洖:\n        list: 褰掍竴鍖栧悗鐨勫垪琛╘n    \"\"\"\n    # 鑾峰彇鏁版嵁鐨勬渶澶у€煎拰鏈€灏忓€糪n    min_val = min(data)\n    max_val = max(data)\n    \n    # 杈圭晫澶勭悊锛氬鏋滄墍鏈夋暟鎹兘鐩稿悓锛岄伩鍏嶉櫎浠?\n    if max_val == min_val:\n        return [0.0 for _ in data]\n    \n    # 鏍稿績褰掍竴鍖栧叕寮忥細x\' = (x - min) / (max - min)\n    normalized_data = [(x - min_val) / (max_val - min_val) for x in data]\n    \n    return normalized_data\n\n\n# 娴嬭瘯绀轰緥\nif __name__ == \"__main__\":\n    # 鍘熷鏁版嵁锛堥噺绾蹭笉涓€鑷达細韬珮cm銆佷綋閲峩g銆佸垎鏁板垎锛塡n    original_list = [170, 165, 180, 175, 160]\n    \n    # 璋冪敤褰掍竴鍖栧嚱鏁癨n    normalized_list = min_max_normalize(original_list)\n    \n    # 鎵撳嵃缁撴灉\n    print(\"鍘熷鏁版嵁:\", original_list)\n    print(\"褰掍竴鍖栧悗鏁版嵁:\", [round(num, 4) for num in normalized_list])\n褰掍竴鍖栨槸鏁版嵁棰勫鐞嗙殑鏍稿績姝ラ锛屾牳蹇冧綔鐢ㄦ槸娑堥櫎鏁版嵁鐨勯噺绾诧紙鍗曚綅锛夊拰鏁板€艰寖鍥村樊寮傚妯″瀷 / 璁＄畻鐨勫奖鍝嶏紝鍏蜂綋浣滅敤锛歕n缁熶竴鏁版嵁灏哄害\n涓嶅悓鐗瑰緛鐨勫崟浣?/ 鑼冨洿宸紓鏋佸ぇ锛堟瘮濡傝韩楂?160-180cm銆佷綋閲?50-100kg銆佹敹鍏?1000-10000 鍏冿級锛岀洿鎺ヨ绠椾細瀵艰嚧鏁板€煎ぇ鐨勭壒寰佷富瀵肩粨鏋滐紝褰掍竴鍖栧悗鎵€鏈夋暟鎹兘鍦ㄥ悓涓€鍖洪棿銆俓n鎻愬崌鏈哄櫒瀛︿範妯″瀷鎬ц兘\n瀵规搴︿笅闄嶇畻娉曪紙绾挎€у洖褰掋€侀€昏緫鍥炲綊銆佺缁忕綉缁滐級銆並-Means 鑱氱被銆並NN 绛夋ā鍨嬶紝褰掍竴鍖栬兘鍔犲揩鏀舵暃閫熷害锛岄伩鍏嶆ā鍨嬩笉鏀舵暃鎴栫簿搴︿笅闄嶃€俓n閬垮厤鏁板€兼孩鍑篭n澶ф暟鎹€煎湪璁＄畻涓彲鑳藉鑷存暟鍊兼孩鍑猴紝褰掍竴鍖栧悗鏁版嵁缂╂斁鍒?0-1锛岃兘鏈夋晥閬垮厤璁＄畻閿欒銆俓n鏂逛究鏁版嵁瀵规瘮\n涓嶅悓缁村害鐨勬暟鎹綊涓€鍖栧悗锛屽彲浠ョ洿鎺ユ瘮杈冪浉瀵瑰ぇ灏忥紝鏃犻渶鑰冭檻鍘熷鍗曚綅銆俓n',NULL,0.00,NULL,'2026-04-21 16:04:51'),(127,7,8,'A',0,0.00,NULL,'2026-04-22 18:37:03'),(128,7,9,NULL,0,0.00,NULL,'2026-04-22 18:37:03'),(129,7,6,NULL,0,0.00,NULL,'2026-04-22 18:37:03'),(130,7,1,NULL,0,0.00,NULL,'2026-04-22 18:37:03'),(131,7,7,NULL,0,0.00,NULL,'2026-04-22 18:37:03'),(132,7,3,NULL,0,0.00,NULL,'2026-04-22 18:37:03'),(133,7,5,NULL,0,0.00,NULL,'2026-04-22 18:37:03'),(134,7,4,NULL,0,0.00,NULL,'2026-04-22 18:37:03'),(135,7,2,NULL,0,0.00,NULL,'2026-04-22 18:37:03'),(136,7,10,NULL,0,0.00,NULL,'2026-04-22 18:37:03'),(137,7,18,NULL,0,0.00,NULL,'2026-04-22 18:37:03'),(138,7,20,NULL,0,0.00,NULL,'2026-04-22 18:37:03'),(139,7,15,NULL,0,0.00,NULL,'2026-04-22 18:37:03'),(140,7,13,NULL,0,0.00,NULL,'2026-04-22 18:37:03'),(141,7,17,NULL,0,0.00,NULL,'2026-04-22 18:37:03'),(142,7,16,NULL,0,0.00,NULL,'2026-04-22 18:37:04'),(143,7,14,NULL,0,0.00,NULL,'2026-04-22 18:37:04'),(144,7,12,NULL,0,0.00,NULL,'2026-04-22 18:37:04'),(145,7,11,NULL,0,0.00,NULL,'2026-04-22 18:37:04'),(146,7,19,NULL,0,0.00,NULL,'2026-04-22 18:37:04'),(147,7,21,NULL,NULL,0.00,NULL,'2026-04-22 18:37:04');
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
  `user_id` bigint NOT NULL COMMENT '鐢ㄦ埛ID',
  `category_id` bigint NOT NULL COMMENT '鑳藉姏绫诲埆ID',
  `paper_no` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '璇曞嵎缂栧彿',
  `total_score` decimal(5,2) DEFAULT NULL COMMENT '鎬诲垎',
  `earned_score` decimal(5,2) DEFAULT NULL COMMENT '寰楀垎',
  `choice_count` int DEFAULT '10' COMMENT '閫夋嫨棰樻暟閲?,
  `judge_count` int DEFAULT '10' COMMENT '鍒ゆ柇棰樻暟閲?,
  `essay_count` int DEFAULT '1' COMMENT '绠€绛旈鏁伴噺',
  `status` tinyint DEFAULT '0' COMMENT '鐘舵€? 0-鏈畬鎴? 1-宸插畬鎴? 2-宸叉壒鏀?,
  `start_time` datetime DEFAULT NULL COMMENT '寮€濮嬫椂闂?,
  `submit_time` datetime DEFAULT NULL COMMENT '鎻愪氦鏃堕棿',
  `duration` int DEFAULT '0' COMMENT '鐢ㄦ椂(绉?',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_user` (`user_id`) USING BTREE,
  KEY `idx_category` (`category_id`) USING BTREE,
  KEY `idx_status` (`status`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='娴嬭瘯璇曞嵎琛?;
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
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '鐢ㄦ埛ID',
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '鐢ㄦ埛鍚?,
  `password` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '瀵嗙爜(BCrypt鍔犲瘑)',
  `email` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '閭',
  `avatar` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '澶村儚URL',
  `role` tinyint NOT NULL DEFAULT '0' COMMENT '瑙掕壊: 0-瀛︾敓 1-绠＄悊鍛?,
  `status` tinyint DEFAULT '1' COMMENT '鐘舵€? 0-绂佺敤 1-鍚敤',
  `points` int DEFAULT '0' COMMENT '绉垎',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '鍒涘缓鏃堕棿',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '鏇存柊鏃堕棿',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `username` (`username`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='鐢ㄦ埛琛?;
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
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '鍏紬鍙峰悕绉?,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci COMMENT '鍏紬鍙风畝浠?,
  `qr_code_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '浜岀淮鐮佸浘鐗嘦RL',
  `account_id` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '鍏紬鍙稩D/寰俊鍙?,
  `category` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '鍒嗙被锛欰I鎶€鏈€丄I搴旂敤銆丄I璧勮绛?,
  `tags` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '鏍囩',
  `recommend_reason` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci COMMENT '鎺ㄨ崘鐞嗙敱',
  `article_count` int DEFAULT '0' COMMENT '鏂囩珷鏁伴噺',
  `follower_count` int DEFAULT '0' COMMENT '绮変笣鏁?,
  `view_count` int DEFAULT '0' COMMENT '娴忚娆℃暟',
  `like_count` int DEFAULT '0' COMMENT '鐐硅禐鏁?,
  `status` tinyint DEFAULT '1' COMMENT '鐘舵€侊細0-寰呭鏍革紝1-宸插彂甯冿紝2-宸蹭笅鏋?,
  `is_official` tinyint DEFAULT '0' COMMENT '鏄惁瀹樻柟鎺ㄨ崘锛?-鐢ㄦ埛鍒嗕韩锛?-瀹樻柟鎺ㄨ崘',
  `user_id` bigint DEFAULT NULL COMMENT '鍒嗕韩鐢ㄦ埛ID',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_status` (`status`) USING BTREE,
  KEY `idx_category` (`category`) USING BTREE,
  KEY `idx_user` (`user_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='寰俊鍏紬鍙锋帹鑽愯〃';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wechat_account`
--

LOCK TABLES `wechat_account` WRITE;
/*!40000 ALTER TABLE `wechat_account` DISABLE KEYS */;
INSERT INTO `wechat_account` VALUES (1,'鏈哄櫒涔嬪績','涓撴敞浜哄伐鏅鸿兘鍓嶆部鎶€鏈姤閬擄紝娣卞害瑙ｈAI琛屼笟鍔ㄦ€?,NULL,'almosthuman2014','AI璧勮',NULL,'鍥藉唴棰嗗厛鐨凙I绉戞妧濯掍綋锛屾彁渚涙渶鏂癆I鎶€鏈祫璁拰娣卞害鍒嗘瀽',0,0,0,1,1,1,NULL,'2026-04-20 21:21:25','2026-04-20 21:56:04'),(2,'鏂版櫤鍏?,'浜哄伐鏅鸿兘棰嗗煙鏉冨▉濯掍綋锛屾姤閬揂I鍓嶆部鎶€鏈笌搴旂敤',NULL,'AI_era','AI璧勮',NULL,'AI棰嗗煙澶撮儴濯掍綋锛屽唴瀹逛笓涓氫笖鏇存柊鍙婃椂',0,0,0,0,1,1,NULL,'2026-04-20 21:21:25','2026-04-20 21:21:25'),(3,'閲忓瓙浣?,'杩借釜浜哄伐鏅鸿兘鍓嶆部绉戞妧锛屾姤閬揂I鍒涙柊搴旂敤',NULL,'QbitAI','AI璧勮',NULL,'浼樿川AI绉戞妧濯掍綋锛屾枃绔犺川閲忛珮锛岃鐩栭潰骞?,0,0,0,0,1,1,NULL,'2026-04-20 21:21:25','2026-04-20 21:21:25'),(4,'AI绉戞妧璇勮','鑱氱劍浜哄伐鏅鸿兘鍓嶆部鐮旂┒锛岃В璇诲鏈鏂?,NULL,'aitechtalk','AI鎶€鏈?,NULL,'涓撴敞浜嶢I瀛︽湳鐮旂┒鎶ラ亾锛岄€傚悎娣卞叆瀛︿範',0,0,0,0,1,1,NULL,'2026-04-20 21:21:25','2026-04-20 21:21:25'),(5,'PaperWeekly','AI瀛︽湳璁烘枃鎺ㄨ崘涓庤В璇荤ぞ鍖?,NULL,'paperweekly','AI鎶€鏈?,NULL,'璁烘枃鐖卞ソ鑰呯殑鑱氶泦鍦帮紝姣忓懆绮鹃€変紭璐ㄨ鏂?,0,0,0,0,1,1,NULL,'2026-04-20 21:21:25','2026-04-20 21:21:25'),(6,'娣卞害瀛︿範鎶€鏈墠娌?,'娣卞害瀛︿範銆佹満鍣ㄥ涔犳妧鏈垎浜?,NULL,'deeplearning_tech','AI鎶€鏈?,NULL,'娣卞害瀛︿範鎶€鏈共璐у垎浜紝閫傚悎鎶€鏈繘闃?,0,0,0,0,1,1,NULL,'2026-04-20 21:21:25','2026-04-20 21:21:25');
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
  `account_id` bigint NOT NULL COMMENT '鍏紬鍙稩D',
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '鏂囩珷鏍囬',
  `summary` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci COMMENT '鏂囩珷鎽樿',
  `cover_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '灏侀潰鍥綰RL',
  `article_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '鏂囩珷閾炬帴',
  `author` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '浣滆€?,
  `publish_date` date DEFAULT NULL COMMENT '鍙戝竷鏃ユ湡',
  `view_count` int DEFAULT '0' COMMENT '娴忚娆℃暟',
  `like_count` int DEFAULT '0' COMMENT '鐐硅禐鏁?,
  `status` tinyint DEFAULT '1' COMMENT '鐘舵€?,
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_account` (`account_id`) USING BTREE,
  KEY `idx_status` (`status`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='鍏紬鍙锋枃绔犺〃';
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
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '閿欓ID',
  `user_id` bigint NOT NULL COMMENT '鐢ㄦ埛ID',
  `question_id` bigint NOT NULL COMMENT '棰樼洰ID',
  `wrong_count` int DEFAULT '1' COMMENT '閿欒娆℃暟',
  `last_wrong_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '鏈€杩戦敊璇椂闂?,
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '鍒涘缓鏃堕棿',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `uk_user_question` (`user_id`,`question_id`) USING BTREE,
  KEY `question_id` (`question_id`) USING BTREE,
  CONSTRAINT `wrong_question_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `wrong_question_ibfk_2` FOREIGN KEY (`question_id`) REFERENCES `quiz_question` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='閿欓璁板綍琛?;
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
