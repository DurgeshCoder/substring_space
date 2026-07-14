-- MySQL dump 10.13  Distrib 8.0.46, for macos15 (arm64)
--
-- Host: 127.0.0.1    Database: substring_space
-- ------------------------------------------------------
-- Server version	9.6.0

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
SET @MYSQLDUMP_TEMP_LOG_BIN = @@SESSION.SQL_LOG_BIN;
SET @@SESSION.SQL_LOG_BIN= 0;

--
-- GTID state at the beginning of the backup 
--

SET @@GLOBAL.GTID_PURGED=/*!80000 '+'*/ 'db9fdc92-b253-11ef-bf74-212762731e3c:1-378';

--
-- Table structure for table `auth_group`
--

DROP TABLE IF EXISTS `auth_group`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_group` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_group`
--

LOCK TABLES `auth_group` WRITE;
/*!40000 ALTER TABLE `auth_group` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_group` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_group_permissions`
--

DROP TABLE IF EXISTS `auth_group_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_group_permissions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `group_id` int NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`),
  CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_group_permissions`
--

LOCK TABLES `auth_group_permissions` WRITE;
/*!40000 ALTER TABLE `auth_group_permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_group_permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_permission`
--

DROP TABLE IF EXISTS `auth_permission`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_permission` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `content_type_id` int NOT NULL,
  `codename` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`),
  CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=73 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_permission`
--

LOCK TABLES `auth_permission` WRITE;
/*!40000 ALTER TABLE `auth_permission` DISABLE KEYS */;
INSERT INTO `auth_permission` VALUES (1,'Can add log entry',1,'add_logentry'),(2,'Can change log entry',1,'change_logentry'),(3,'Can delete log entry',1,'delete_logentry'),(4,'Can view log entry',1,'view_logentry'),(5,'Can add permission',2,'add_permission'),(6,'Can change permission',2,'change_permission'),(7,'Can delete permission',2,'delete_permission'),(8,'Can view permission',2,'view_permission'),(9,'Can add group',3,'add_group'),(10,'Can change group',3,'change_group'),(11,'Can delete group',3,'delete_group'),(12,'Can view group',3,'view_group'),(13,'Can add user',4,'add_user'),(14,'Can change user',4,'change_user'),(15,'Can delete user',4,'delete_user'),(16,'Can view user',4,'view_user'),(17,'Can add content type',5,'add_contenttype'),(18,'Can change content type',5,'change_contenttype'),(19,'Can delete content type',5,'delete_contenttype'),(20,'Can view content type',5,'view_contenttype'),(21,'Can add session',6,'add_session'),(22,'Can change session',6,'change_session'),(23,'Can delete session',6,'delete_session'),(24,'Can view session',6,'view_session'),(25,'Can add expense category',7,'add_expensecategory'),(26,'Can change expense category',7,'change_expensecategory'),(27,'Can delete expense category',7,'delete_expensecategory'),(28,'Can view expense category',7,'view_expensecategory'),(29,'Can add payment method',8,'add_paymentmethod'),(30,'Can change payment method',8,'change_paymentmethod'),(31,'Can delete payment method',8,'delete_paymentmethod'),(32,'Can view payment method',8,'view_paymentmethod'),(33,'Can add vendor',9,'add_vendor'),(34,'Can change vendor',9,'change_vendor'),(35,'Can delete vendor',9,'delete_vendor'),(36,'Can view vendor',9,'view_vendor'),(37,'Can add expense',10,'add_expense'),(38,'Can change expense',10,'change_expense'),(39,'Can delete expense',10,'delete_expense'),(40,'Can view expense',10,'view_expense'),(41,'Can add course',11,'add_course'),(42,'Can change course',11,'change_course'),(43,'Can delete course',11,'delete_course'),(44,'Can view course',11,'view_course'),(45,'Can add student',12,'add_student'),(46,'Can change student',12,'change_student'),(47,'Can delete student',12,'delete_student'),(48,'Can view student',12,'view_student'),(49,'Can add batch',13,'add_batch'),(50,'Can change batch',13,'change_batch'),(51,'Can delete batch',13,'delete_batch'),(52,'Can view batch',13,'view_batch'),(53,'Can add enrollment',14,'add_enrollment'),(54,'Can change enrollment',14,'change_enrollment'),(55,'Can delete enrollment',14,'delete_enrollment'),(56,'Can view enrollment',14,'view_enrollment'),(57,'Can add fee payment',15,'add_feepayment'),(58,'Can change fee payment',15,'change_feepayment'),(59,'Can delete fee payment',15,'delete_feepayment'),(60,'Can view fee payment',15,'view_feepayment'),(61,'Can add department',16,'add_department'),(62,'Can change department',16,'change_department'),(63,'Can delete department',16,'delete_department'),(64,'Can view department',16,'view_department'),(65,'Can add employee',17,'add_employee'),(66,'Can change employee',17,'change_employee'),(67,'Can delete employee',17,'delete_employee'),(68,'Can view employee',17,'view_employee'),(69,'Can add payslip',18,'add_payslip'),(70,'Can change payslip',18,'change_payslip'),(71,'Can delete payslip',18,'delete_payslip'),(72,'Can view payslip',18,'view_payslip');
/*!40000 ALTER TABLE `auth_permission` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_user`
--

DROP TABLE IF EXISTS `auth_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_user` (
  `id` int NOT NULL AUTO_INCREMENT,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `first_name` varchar(150) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_user`
--

LOCK TABLES `auth_user` WRITE;
/*!40000 ALTER TABLE `auth_user` DISABLE KEYS */;
INSERT INTO `auth_user` VALUES (1,'pbkdf2_sha256$870000$KTKQyAYV7amhlhSe7MfsiW$iZ1Nff5POzg50gl8mQgWur4ry2FR1+ixFctbXkPWcfI=','2026-06-22 09:47:29.358459',1,'durgeshkumar8896','','','durgeshkumar8896@gmail.com',1,1,'2025-07-15 12:29:12.492707'),(2,'pbkdf2_sha256$870000$q1b2QgX1cT7Iwj3iO56uWP$9xfDYY0I4MNs3LCY7YC7+ZDWYO2HdjmWKrPpZeAPQlc=','2026-04-01 09:46:39.000000',0,'shruti','','','',1,1,'2025-07-16 14:38:43.000000'),(3,'pbkdf2_sha256$870000$OIWnPo5OMUpSFfIWdeOE9Y$acluJ/u6pFZ01k2ehiV7YaNe1G19cO/qeb4isQ/sTEk=','2025-07-20 11:07:44.161975',0,'mptiwari','M P','Tiwari','tiwarimp94@gmail.com',1,1,'2025-07-16 14:55:15.000000'),(4,'pbkdf2_sha256$870000$WIM7wCeyu3Gv9qwE5JxleA$44RzmKYmx/H0f/3pzo0gj3qZAmNdxgThj8KO1KRU/1w=','2026-03-18 11:07:41.000000',0,'ca','','','',1,1,'2026-02-12 07:43:04.000000');
/*!40000 ALTER TABLE `auth_user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_user_groups`
--

DROP TABLE IF EXISTS `auth_user_groups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_user_groups` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `group_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  KEY `auth_user_groups_group_id_97559544_fk_auth_group_id` (`group_id`),
  CONSTRAINT `auth_user_groups_group_id_97559544_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  CONSTRAINT `auth_user_groups_user_id_6a12ed8b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_user_groups`
--

LOCK TABLES `auth_user_groups` WRITE;
/*!40000 ALTER TABLE `auth_user_groups` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_user_groups` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_user_user_permissions`
--

DROP TABLE IF EXISTS `auth_user_user_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_user_user_permissions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  KEY `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` (`permission_id`),
  CONSTRAINT `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=70 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_user_user_permissions`
--

LOCK TABLES `auth_user_user_permissions` WRITE;
/*!40000 ALTER TABLE `auth_user_user_permissions` DISABLE KEYS */;
INSERT INTO `auth_user_user_permissions` VALUES (19,2,17),(20,2,18),(21,2,19),(22,2,20),(23,2,25),(24,2,26),(25,2,27),(26,2,28),(27,2,29),(28,2,30),(29,2,31),(30,2,32),(31,2,33),(32,2,34),(33,2,35),(34,2,36),(35,2,37),(36,2,38),(37,2,39),(38,2,40),(39,2,41),(2,2,42),(3,2,43),(4,2,44),(5,2,45),(6,2,46),(7,2,47),(8,2,48),(40,2,49),(41,2,50),(9,2,51),(10,2,52),(11,2,53),(12,2,54),(13,2,55),(14,2,56),(15,2,57),(16,2,58),(17,2,59),(18,2,60),(67,2,61),(68,2,62),(69,2,63),(58,2,64),(59,2,65),(60,2,66),(61,2,67),(62,2,68),(63,2,69),(64,2,70),(65,2,71),(66,2,72),(51,3,20),(48,3,28),(42,3,32),(43,3,36),(44,3,37),(45,3,38),(46,3,40),(47,3,44),(49,3,48),(50,3,52),(52,3,56),(53,3,60),(56,4,28),(55,4,32),(57,4,36),(54,4,40);
/*!40000 ALTER TABLE `auth_user_user_permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `batches_batch`
--

DROP TABLE IF EXISTS `batches_batch`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `batches_batch` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `trainer_name` varchar(100) NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `timing` varchar(100) NOT NULL,
  `course_id` bigint NOT NULL,
  `admission_open` tinyint(1) NOT NULL,
  `status` varchar(20) NOT NULL,
  `code` varchar(10) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `code` (`code`),
  KEY `batches_batch_course_id_d592e3fa_fk_batches_course_id` (`course_id`),
  CONSTRAINT `batches_batch_course_id_d592e3fa_fk_batches_course_id` FOREIGN KEY (`course_id`) REFERENCES `batches_course` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `batches_batch`
--

LOCK TABLES `batches_batch` WRITE;
/*!40000 ALTER TABLE `batches_batch` DISABLE KEYS */;
INSERT INTO `batches_batch` VALUES (1,'MEARN 45 Day Project based Training','Durgesh Kumar Tiwari','2025-07-16','2025-09-15','11AM to 1 PM',1,1,'ongoing','MEARN2407');
/*!40000 ALTER TABLE `batches_batch` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `batches_course`
--

DROP TABLE IF EXISTS `batches_course`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `batches_course` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `title` varchar(100) NOT NULL,
  `description` longtext NOT NULL,
  `duration` int unsigned NOT NULL,
  `total_fee` decimal(10,2) NOT NULL,
  PRIMARY KEY (`id`),
  CONSTRAINT `batches_course_duration_76965277_check` CHECK ((`duration` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `batches_course`
--

LOCK TABLES `batches_course` WRITE;
/*!40000 ALTER TABLE `batches_course` DISABLE KEYS */;
INSERT INTO `batches_course` VALUES (1,'MERN FullStack','<h1>MERN Stack</h1>\r\n\r\n<h3><strong>Goal:</strong></h3>\r\n\r\n<p>Participants will learn to build full-stack applications using <strong>MongoDB, Express.js, React.js, Node.js</strong>, and integrate <strong>OpenAI&#39;s ChatGPT API</strong> to enhance their project with AI-powered features.</p>\r\n\r\n<h2>?<strong>Training Highlights:</strong></h2>\r\n\r\n<p>✔ Covers Full MERN Stack Fundamentals</p>\r\n\r\n<p>✔ Project-Driven Approach: Real-world &quot;AI-Powered Knowledge Portal&quot;</p>\r\n\r\n<p>✔ Integration of ChatGPT API for chatbot &amp; content generation</p>\r\n\r\n<p>✔ Industry-focused deployment (Netlify for frontend, Render/DO for backend)</p>\r\n\r\n<p>✔ Git &amp; Version Control</p>\r\n\r\n<p>✔ Emphasis on Clean Code, RESTful API practices</p>\r\n\r\n<h2>?<strong>Project: AI-Powered Knowledge Portal</strong></h2>\r\n\r\n<p>A modern knowledge-sharing portal where users can:</p>\r\n\r\n<p>? Sign up / Login</p>\r\n\r\n<p>? Post Articles</p>\r\n\r\n<p>? Ask AI Questions (ChatGPT-powered chatbot)</p>\r\n\r\n<p>? AI-Suggested Article Titles using ChatGPT</p>\r\n\r\n<p>? Admin Panel to manage content</p>\r\n\r\n<h1>Module 0: HTML,CSS &amp; JS Revision</h1>\r\n\r\n<h1>Module 1: MERN Stack Fundamentals</h1>\r\n\r\n<h3>Introduction &amp; Setup</h3>\r\n\r\n<ul>\r\n	<li>\r\n	<p>Overview of MERN Stack</p>\r\n	</li>\r\n	<li>\r\n	<p>Node.js &amp; npm basics</p>\r\n	</li>\r\n	<li>\r\n	<p>VSCode setup, Git introduction</p>\r\n	</li>\r\n	<li>\r\n	<p>Project folder structure</p>\r\n\r\n	<p><strong>Hands-on:</strong> Initialize Node.js project</p>\r\n	</li>\r\n</ul>\r\n\r\n<h3>Backend - Express.js Basics</h3>\r\n\r\n<ul>\r\n	<li>Express setup</li>\r\n	<li>Routing fundamentals</li>\r\n	<li>Middleware intro</li>\r\n	<li>Basic API creation (/api/hello)</li>\r\n</ul>\r\n\r\n<h3>MongoDB &amp; Mongoose</h3>\r\n\r\n<ul>\r\n	<li>MongoDB intro (local/cloud with MongoDB Atlas)</li>\r\n	<li>Mongoose basics &amp; schema design</li>\r\n	<li>Connecting Node.js to MongoDB</li>\r\n</ul>\r\n\r\n<h3>RESTful API Development</h3>\r\n\r\n<ul>\r\n	<li>\r\n	<p>CRUD operations for Article resource</p>\r\n	</li>\r\n	<li>\r\n	<p>Postman testing</p>\r\n\r\n	<p><strong>Hands-on:</strong> Build /api/articles routes</p>\r\n	</li>\r\n</ul>\r\n\r\n<h3>React.js Introduction</h3>\r\n\r\n<ul>\r\n	<li>React basics (components, props, state)</li>\r\n	<li>React project setup with Vite or Create React App</li>\r\n	<li>Folder structure for scalability</li>\r\n</ul>\r\n\r\n<h1>Module 2: Full-Stack Integration</h1>\r\n\r\n<h3>React Continued</h3>\r\n\r\n<ul>\r\n	<li>React hooks (useState, useEffect)</li>\r\n	<li>Fetching data from backend</li>\r\n	<li>Displaying articles list</li>\r\n</ul>\r\n\r\n<h3>React Router &amp; UI Polishing</h3>\r\n\r\n<ul>\r\n	<li>React Router setup</li>\r\n	<li>Routes for Home, Articles, Login, etc.</li>\r\n	<li>Basic responsive UI with TailwindCSS or Bootstrap</li>\r\n</ul>\r\n\r\n<h3>Authentication Basics</h3>\r\n\r\n<ul>\r\n	<li>JWT-based Auth Introduction</li>\r\n	<li>User signup/login APIs (bcrypt, JWT)</li>\r\n	<li>Store tokens, protect routes (backend)</li>\r\n</ul>\r\n\r\n<h3>Frontend Auth Integration</h3>\r\n\r\n<ul>\r\n	<li>React forms for signup/login</li>\r\n	<li>Storing JWT in localStorage</li>\r\n	<li>Protecting routes on frontend</li>\r\n</ul>\r\n\r\n<h3>Full CRUD &amp; Admin Setup</h3>\r\n\r\n<ul>\r\n	<li>Article create, edit, delete (Admin only)</li>\r\n	<li>Role-based access (User, Admin)</li>\r\n	<li>Basic admin dashboard</li>\r\n</ul>\r\n\r\n<h2><strong>Module 3: ChatGPT Integration + AI Features</strong></h2>\r\n\r\n<h3>ChatGPT API Introduction</h3>\r\n\r\n<ul>\r\n	<li>OpenAI account setup</li>\r\n	<li>Understanding ChatGPT API (text generation)</li>\r\n	<li>Testing API via Postman</li>\r\n</ul>\r\n\r\n<h3>Backend ChatGPT Integration</h3>\r\n\r\n<ul>\r\n	<li>Create API: /api/chat to communicate with ChatGPT</li>\r\n	<li>Error handling, rate limiting basics</li>\r\n</ul>\r\n\r\n<h3>Frontend AI Chatbot Integration</h3>\r\n\r\n<ul>\r\n	<li>Build chatbot UI</li>\r\n	<li>Connect to backend /api/chat</li>\r\n	<li>Display AI responses in real-time</li>\r\n</ul>\r\n\r\n<h3>AI Article Title Suggestion Feature</h3>\r\n\r\n<ul>\r\n	<li>On article creation, suggest titles using ChatGPT</li>\r\n	<li>Allow user to pick suggested title or enter custom</li>\r\n	<li>Demonstration of AI assistance in real app</li>\r\n</ul>\r\n\r\n<h3>Polishing AI Features</h3>\r\n\r\n<ul>\r\n	<li>Improve chatbot UI</li>\r\n	<li>Add typing indicator</li>\r\n	<li>Add usage limits per user</li>\r\n</ul>\r\n\r\n<h2><strong>Module 4: Finalization &amp; Deployment</strong></h2>\r\n\r\n<h3>Error Handling &amp; Security</h3>\r\n\r\n<ul>\r\n	<li>Input validation (Joi, express-validator)</li>\r\n	<li>Basic rate limiting</li>\r\n	<li>Environment variables for API keys</li>\r\n</ul>\r\n\r\n<h3>Testing &amp; Debugging</h3>\r\n\r\n<ul>\r\n	<li>Manual testing checklist</li>\r\n	<li>Debugging common MERN issues</li>\r\n	<li>Prepare project for deployment</li>\r\n</ul>\r\n\r\n<h3>Frontend Deployment</h3>\r\n\r\n<ul>\r\n	<li>Build React app</li>\r\n	<li>Deploy to <strong>Netlify or Vercel</strong></li>\r\n	<li>Environment variable management</li>\r\n</ul>\r\n\r\n<h3>Backend Deployment</h3>\r\n\r\n<ul>\r\n	<li>Deploy Node.js backend to <strong>Render, Railway, or DigitalOcean</strong></li>\r\n	<li>Secure API keys</li>\r\n	<li>Test full-stack connectivity</li>\r\n</ul>\r\n\r\n<h3>Project Wrap-Up &amp; Presentation</h3>\r\n\r\n<ul>\r\n	<li>Final project review</li>\r\n	<li>GitHub code walkthrough</li>\r\n	<li>Live project demo</li>\r\n	<li>Q&amp;A session</li>\r\n	<li>Guidance on portfolio building</li>\r\n</ul>\r\n\r\n<h1>✅ <strong>Additional Suggestions:</strong></h1>\r\n\r\n<ul>\r\n	<li>Use <strong>OpenAI&#39;s GPT-3.5 Turbo</strong> model for ChatGPT APIs (cost-effective for beginners)</li>\r\n	<li>If budget allows, explore GPT-4 integration</li>\r\n	<li>UI enhancement with TailwindCSS or Material UI</li>\r\n	<li>Optionally, include Markdown support for articles</li>\r\n	<li>Use JWT refresh tokens for better auth flow</li>\r\n</ul>\r\n\r\n<h1>✅ <strong>Final Outcome:</strong></h1>\r\n\r\n<p>Participants will have:</p>\r\n\r\n<p>✔ A fully functional AI-Powered MERN application</p>\r\n\r\n<p>✔ Real-world understanding of integrating AI in web apps</p>\r\n\r\n<p>✔ Portfolio-ready project with code on GitHub</p>\r\n\r\n<p>✔ Confidence to build full-stack apps from scratch</p>\r\n\r\n<p>✔ Deployment experience with industry tools</p>\r\n\r\n<p><!-- notionvc: fdb46199-53e0-4778-92a1-e8687abaeb2e --></p>',60,4000.00);
/*!40000 ALTER TABLE `batches_course` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `batches_enrollment`
--

DROP TABLE IF EXISTS `batches_enrollment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `batches_enrollment` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `enrollment_date` date NOT NULL,
  `status` varchar(20) NOT NULL,
  `fee_agreed` decimal(10,2) NOT NULL,
  `batch_id` bigint NOT NULL,
  `student_id` bigint NOT NULL,
  `additional_information` longtext NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `batches_enrollment_student_id_batch_id_1147ffb9_uniq` (`student_id`,`batch_id`),
  KEY `batches_enrollment_batch_id_34a699ab_fk_batches_batch_id` (`batch_id`),
  CONSTRAINT `batches_enrollment_batch_id_34a699ab_fk_batches_batch_id` FOREIGN KEY (`batch_id`) REFERENCES `batches_batch` (`id`),
  CONSTRAINT `batches_enrollment_student_id_b27ead28_fk_batches_student_id` FOREIGN KEY (`student_id`) REFERENCES `batches_student` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `batches_enrollment`
--

LOCK TABLES `batches_enrollment` WRITE;
/*!40000 ALTER TABLE `batches_enrollment` DISABLE KEYS */;
INSERT INTO `batches_enrollment` VALUES (1,'2025-07-20','enrolled',4000.00,1,1,'');
/*!40000 ALTER TABLE `batches_enrollment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `batches_feepayment`
--

DROP TABLE IF EXISTS `batches_feepayment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `batches_feepayment` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `amount` decimal(10,2) NOT NULL,
  `payment_date` date NOT NULL,
  `mode` varchar(20) NOT NULL,
  `remarks` longtext NOT NULL,
  `enrollment_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `batches_feepayment_enrollment_id_aaa63293_fk_batches_e` (`enrollment_id`),
  CONSTRAINT `batches_feepayment_enrollment_id_aaa63293_fk_batches_e` FOREIGN KEY (`enrollment_id`) REFERENCES `batches_enrollment` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `batches_feepayment`
--

LOCK TABLES `batches_feepayment` WRITE;
/*!40000 ALTER TABLE `batches_feepayment` DISABLE KEYS */;
INSERT INTO `batches_feepayment` VALUES (1,500.00,'2025-07-20','cash','Registration Fees',1);
/*!40000 ALTER TABLE `batches_feepayment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `batches_student`
--

DROP TABLE IF EXISTS `batches_student`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `batches_student` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `email` varchar(254) NOT NULL,
  `phone` varchar(15) NOT NULL,
  `address` longtext NOT NULL,
  `registration_date` date NOT NULL,
  `aadhar` varchar(12) NOT NULL,
  `college` longtext NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `batches_student_aadhar_73f5f470_uniq` (`aadhar`),
  UNIQUE KEY `batches_student_email_43bf01c9_uniq` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `batches_student`
--

LOCK TABLES `batches_student` WRITE;
/*!40000 ALTER TABLE `batches_student` DISABLE KEYS */;
INSERT INTO `batches_student` VALUES (1,'Abhishek Yadav','yabhishek2307@gmail.com','9621102777','NA','2025-07-19','517079822188','Goel Institute of technology & Management Lucknow Uttar Pradesh'),(2,'Harshit Raj','harshitraj7304845705@gmail.com','7304845705','','2025-10-01','310259941841','Goel Institute of technology & Management Lucknow Uttar Pradesh');
/*!40000 ALTER TABLE `batches_student` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_admin_log`
--

DROP TABLE IF EXISTS `django_admin_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_admin_log` (
  `id` int NOT NULL AUTO_INCREMENT,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint unsigned NOT NULL,
  `change_message` longtext NOT NULL,
  `content_type_id` int DEFAULT NULL,
  `user_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  KEY `django_admin_log_user_id_c564eba6_fk_auth_user_id` (`user_id`),
  CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  CONSTRAINT `django_admin_log_user_id_c564eba6_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`),
  CONSTRAINT `django_admin_log_chk_1` CHECK ((`action_flag` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=127 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_admin_log`
--

LOCK TABLES `django_admin_log` WRITE;
/*!40000 ALTER TABLE `django_admin_log` DISABLE KEYS */;
INSERT INTO `django_admin_log` VALUES (1,'2025-07-15 12:31:00.139249','1','MERN Full Stack',1,'[{\"added\": {}}]',11,1),(2,'2025-07-15 12:32:05.777852','1','MEARN 45 Day Project based Training (MERN Full Stack)',1,'[{\"added\": {}}]',13,1),(3,'2025-07-15 12:33:01.338567','1','MERN FullStack',2,'[{\"changed\": {\"fields\": [\"Title\"]}}]',11,1),(4,'2025-07-15 12:33:54.235126','1','Office Setup',1,'[{\"added\": {}}]',7,1),(5,'2025-07-15 12:34:09.297282','2','Car/Transport',1,'[{\"added\": {}}]',7,1),(6,'2025-07-15 12:34:35.383983','3','General Stuff',1,'[{\"added\": {}}]',7,1),(7,'2025-07-15 12:34:55.786615','1','Cash',1,'[{\"added\": {}}]',8,1),(8,'2025-07-15 12:35:00.657616','2','UPI',1,'[{\"added\": {}}]',8,1),(9,'2025-07-15 12:35:03.144797','3','CARD',1,'[{\"added\": {}}]',8,1),(10,'2025-07-15 12:35:29.898072','1','Offline',1,'[{\"added\": {}}]',9,1),(11,'2025-07-15 12:36:54.352545','1','Substring Banner - 940 INR',1,'[{\"added\": {}}]',10,1),(12,'2025-07-15 12:37:56.434000','2','Chroma',1,'[{\"added\": {}}]',9,1),(13,'2025-07-15 12:38:31.310128','2','Chroma TV 65 Inch - 59629 INR',1,'[{\"added\": {}}]',10,1),(14,'2025-07-15 12:39:13.177847','3','Chroma TV Tranportation - 199 INR',1,'[{\"added\": {}}]',10,1),(15,'2025-07-15 12:39:56.815784','4','Office SOFA - 2500 INR',1,'[{\"added\": {}}]',10,1),(16,'2025-07-15 12:40:35.835061','5','Chairs - 18500 INR',1,'[{\"added\": {}}]',10,1),(17,'2025-07-15 12:41:19.106302','6','TV wall mount - 2500 INR',1,'[{\"added\": {}}]',10,1),(18,'2025-07-16 11:49:48.359025','6','TV wall mount - 2500.00 INR',2,'[{\"changed\": {\"fields\": [\"Invoice\"]}}]',10,1),(19,'2025-07-16 11:49:57.082151','6','TV wall mount - 2500.00 INR',2,'[{\"changed\": {\"fields\": [\"Invoice\"]}}]',10,1),(20,'2025-07-16 14:38:43.434204','2','shruti',1,'[{\"added\": {}}]',4,1),(21,'2025-07-16 14:39:56.811534','2','shruti',2,'[{\"changed\": {\"fields\": [\"Staff status\", \"User permissions\"]}}]',4,1),(22,'2025-07-16 14:41:27.680505','2','shruti',2,'[{\"changed\": {\"fields\": [\"User permissions\"]}}]',4,1),(23,'2025-07-16 14:42:42.524534','2','shruti',2,'[{\"changed\": {\"fields\": [\"User permissions\"]}}]',4,1),(24,'2025-07-16 14:48:02.552592','4','Office SOFA - 25000.00 INR',2,'[{\"changed\": {\"fields\": [\"Amount\"]}}]',10,1),(25,'2025-07-16 14:55:16.032372','3','mptiwari',1,'[{\"added\": {}}]',4,1),(26,'2025-07-16 14:55:47.272946','3','mptiwari',2,'[{\"changed\": {\"fields\": [\"First name\", \"Last name\", \"Email address\", \"Staff status\"]}}]',4,1),(27,'2025-07-16 15:03:05.181173','3','mptiwari',2,'[{\"changed\": {\"fields\": [\"User permissions\"]}}]',4,1),(28,'2025-07-19 11:11:27.924845','1','Abhishek Yadav',1,'[{\"added\": {}}]',12,2),(29,'2025-07-20 11:03:12.053608','7','Class room chairs - 25000 INR',1,'[{\"added\": {}}]',10,1),(30,'2025-07-20 11:04:30.249885','1','Abhishek Yadav in MEARN 45 Day Project based Training',1,'[{\"added\": {}}]',14,1),(31,'2025-07-20 11:05:12.762731','1','Abhishek Yadav - ₹500 on 2025-07-20',1,'[{\"added\": {}}]',15,1),(32,'2025-07-20 11:07:32.114589','3','mptiwari',2,'[{\"changed\": {\"fields\": [\"password\"]}}]',4,1),(33,'2025-07-21 11:29:14.582278','3','Online From Website',1,'[{\"added\": {}}]',9,1),(34,'2025-07-21 11:29:38.932008','8','Chat GPT Plus - 1725.90 INR',1,'[{\"added\": {}}]',10,1),(35,'2025-07-26 09:42:18.807308','1','Mangement',1,'[{\"added\": {}}]',16,1),(36,'2025-07-26 09:42:21.605304','2','DEV',1,'[{\"added\": {}}]',16,1),(37,'2025-07-26 09:42:28.446417','3','HR',1,'[{\"added\": {}}]',16,1),(38,'2025-07-26 09:45:07.961181','1','Durgesh Tiwari (SUBEMP01)',1,'[{\"added\": {}}]',17,1),(39,'2025-07-26 09:46:19.710569','2','Mahabir Tiwari (SUBEMP02)',1,'[{\"added\": {}}]',17,1),(40,'2025-07-26 09:52:12.564755','2','Mahabir Tiwari (SUBEMP02)',2,'[{\"changed\": {\"fields\": [\"Photo\"]}}]',17,1),(41,'2025-07-26 10:02:50.657654','1','Durgesh Tiwari (SUBEMP01)',2,'[{\"changed\": {\"fields\": [\"Position\"]}}]',17,1),(42,'2025-07-26 10:03:00.151104','2','Mahabir Tiwari (SUBEMP02)',2,'[{\"changed\": {\"fields\": [\"Position\"]}}]',17,1),(43,'2025-07-26 10:06:00.733159','3','Kavish Mathur (SUBEMP03)',1,'[{\"added\": {}}]',17,1),(44,'2025-07-26 10:06:06.175224','3','Kavish Mathur (SUBEMP03)',2,'[{\"changed\": {\"fields\": [\"Is active\"]}}]',17,1),(45,'2025-07-26 10:09:15.452235','9','Zoom Payment - 1623 INR',1,'[{\"added\": {}}]',10,1),(46,'2025-07-26 10:09:35.254802','9','Zoom Payment - 1623.00 INR',2,'[{\"changed\": {\"fields\": [\"Paid by\"]}}]',10,1),(47,'2025-07-26 10:09:41.835316','8','Chat GPT Plus - 1725.90 INR',2,'[{\"changed\": {\"fields\": [\"Paid by\"]}}]',10,1),(48,'2025-08-08 09:04:43.185307','4','Amazon',1,'[{\"added\": {}}]',9,1),(49,'2025-08-08 09:09:02.905610','10','Bath Mats - 275 INR',1,'[{\"added\": {}}]',10,1),(50,'2025-08-08 09:09:18.436284','10','Bath Mats - 927 INR',2,'[{\"changed\": {\"fields\": [\"Amount\"]}}]',10,1),(51,'2025-08-08 09:11:15.499146','4','My Jio',1,'[{\"added\": {}}]',7,1),(52,'2025-08-08 09:11:32.883690','5','My Jio',1,'[{\"added\": {}}]',9,1),(53,'2025-08-08 09:12:13.883000','11','AirFibre 6 month plan - 6364.92 INR',1,'[{\"added\": {}}]',10,1),(54,'2025-08-08 09:12:40.725099','4','My Jio',3,'',7,1),(55,'2025-08-10 14:40:02.966800','12','Zoom Subscription - 1709 INR',1,'[{\"added\": {}}]',10,1),(56,'2025-08-25 11:05:46.973010','13','Chatgpt Pro - 399 INR',1,'[{\"added\": {}}]',10,1),(57,'2025-09-01 11:11:45.788151','14','Mobile Recharge - 199 INR',1,'[{\"added\": {}}]',10,1),(58,'2025-09-11 15:42:45.024623','15','zoom payment - 1709 INR',1,'[{\"added\": {}}]',10,1),(59,'2025-09-11 15:43:11.846108','15','Zoom payment - 1709.00 INR',2,'[{\"changed\": {\"fields\": [\"Title\"]}}]',10,1),(60,'2025-09-16 08:21:22.577817','16','Microsoft USERS - 205 INR',1,'[{\"added\": {}}]',10,1),(61,'2025-09-27 12:32:51.620093','17','Asus Laptop Batter - 4494 INR',1,'[{\"added\": {}}]',10,1),(62,'2025-09-27 12:33:09.797394','17','Asus Laptop Battery - 4494.00 INR',2,'[{\"changed\": {\"fields\": [\"Title\"]}}]',10,1),(63,'2025-10-01 08:25:01.677602','2','Harshit Raj',1,'[{\"added\": {}}]',12,1),(64,'2025-10-02 12:36:20.148037','18','Banner for reception-1 - 1800 INR',1,'[{\"added\": {}}]',10,1),(65,'2025-10-02 12:37:08.559274','19','Banner Stick - 200 INR',1,'[{\"added\": {}}]',10,1),(66,'2025-10-05 08:02:41.231927','20','Substring Banner+Stick - 1400 INR',1,'[{\"added\": {}}]',10,1),(67,'2025-10-10 15:36:38.903292','21','Zoom Subscription - 1710 INR',1,'[{\"added\": {}}]',10,1),(68,'2025-10-10 15:37:27.859159','2','shruti',2,'[{\"changed\": {\"fields\": [\"password\"]}}]',4,1),(69,'2025-10-10 16:00:09.289731','22','Certificate Distribution - 600 INR',1,'[{\"added\": {}}]',10,2),(70,'2025-10-10 16:01:34.276999','5','Promotions',1,'[{\"added\": {}}]',7,2),(71,'2025-10-10 16:02:05.651987','23','Facebook Ads Manager - 540 INR',1,'[{\"added\": {}}]',10,2),(72,'2025-10-15 06:05:02.985572','6','Certificate',1,'[{\"added\": {}}]',7,2),(73,'2025-10-15 06:05:29.784574','24','Certificate re-print for MERN Batch - 540 INR',1,'[{\"added\": {}}]',10,2),(74,'2025-10-28 12:34:01.162108','25','Office Infra - 50000 INR',1,'[{\"added\": {}}]',10,2),(75,'2025-11-10 15:25:16.016679','26','Zoom subscription - 1710 INR',1,'[{\"added\": {}}]',10,1),(76,'2025-12-08 09:10:31.822808','27','Posters - 270 INR',1,'[{\"added\": {}}]',10,1),(77,'2025-12-08 09:12:48.151545','28','FIFINE T669 USB Condenser Mic - 3465 INR',1,'[{\"added\": {}}]',10,1),(78,'2025-12-08 09:14:33.232502','29','Visting Card - 480 INR',1,'[{\"added\": {}}]',10,1),(79,'2026-01-06 04:56:06.194439','30','FIFINE T669 USB Condenser Mic - 3465.00 INR',1,'[{\"added\": {}}]',10,1),(80,'2026-01-06 04:59:27.415089','31','Office new year party - 3731 INR',1,'[{\"added\": {}}]',10,1),(81,'2026-01-06 05:00:35.978105','32','FIFINE Microphone Arm Stand - 3590 INR',1,'[{\"added\": {}}]',10,1),(82,'2026-01-06 05:02:18.588900','33','Green Soul Monster Ultimate Series T - 17797 INR',1,'[{\"added\": {}}]',10,1),(83,'2026-01-06 05:03:48.631243','34','Vega Cruiser Helmet for Women - 886 INR',1,'[{\"added\": {}}]',10,1),(84,'2026-01-06 06:27:53.783860','1','Durgesh Tiwari (SUBEMP01)',2,'[{\"changed\": {\"fields\": [\"Photo\"]}}]',17,1),(85,'2026-01-22 07:21:48.867074','35','Domain Renewable - 2632 INR',1,'[{\"added\": {}}]',10,1),(86,'2026-02-03 13:23:44.787526','36','Photoframes and Poster - 5000 INR',1,'[{\"added\": {}}]',10,1),(87,'2026-02-03 13:23:52.491220','36','Photoframes and Poster - 5000.00 INR',2,'[{\"changed\": {\"fields\": [\"Invoice\"]}}]',10,1),(88,'2026-02-03 13:30:56.228354','37','Zoom subscription Renew - 1709.82 INR',1,'[{\"added\": {}}]',10,1),(89,'2026-02-03 13:32:15.562785','4','Editing & Designing',1,'[{\"added\": {}}]',16,1),(90,'2026-02-03 13:32:33.846077','5','Content Mangement',1,'[{\"added\": {}}]',16,1),(91,'2026-02-03 13:33:07.768209','1','Durgesh Tiwari - January 2026',1,'[{\"added\": {}}]',18,1),(92,'2026-02-03 13:38:25.612581','4','Shruti Dixit (SUBEMP06)',1,'[{\"added\": {}}]',17,1),(93,'2026-02-03 13:39:07.041019','2','Shruti Dixit - January 2026',1,'[{\"added\": {}}]',18,1),(94,'2026-02-12 07:34:42.738456','38','Photoframes and Poster - 2000 INR',1,'[{\"added\": {}}]',10,1),(95,'2026-02-12 07:35:06.963455','38','Photoframes and Poster - 2000.00 INR',2,'[{\"changed\": {\"fields\": [\"Invoice\"]}}]',10,1),(96,'2026-02-12 07:38:13.307936','39','HP keyboard, mouse and gamla for tables - 3163 INR',1,'[{\"added\": {}}]',10,1),(97,'2026-02-12 07:38:20.447226','39','HP keyboard, mouse and gamla for tables - 3163.00 INR',2,'[{\"changed\": {\"fields\": [\"Paid by\"]}}]',10,1),(98,'2026-02-12 07:38:27.554609','38','Photoframes and Poster - 2000.00 INR',2,'[{\"changed\": {\"fields\": [\"Paid by\"]}}]',10,1),(99,'2026-02-12 07:38:37.755597','37','Zoom subscription Renew - 1709.82 INR',2,'[{\"changed\": {\"fields\": [\"Paid by\"]}}]',10,1),(100,'2026-02-12 07:38:44.379076','36','Photoframes and Poster - 5000.00 INR',2,'[{\"changed\": {\"fields\": [\"Paid by\"]}}]',10,1),(101,'2026-02-12 07:38:51.491857','35','Domain Renewable - 2632.00 INR',2,'[{\"changed\": {\"fields\": [\"Paid by\"]}}]',10,1),(102,'2026-02-12 07:40:48.319954','7','Marketing',1,'[{\"added\": {}}]',7,1),(103,'2026-02-12 07:41:13.745762','6','Direct Payment',1,'[{\"added\": {}}]',9,1),(104,'2026-02-12 07:41:45.132657','4','Internet Banking',1,'[{\"added\": {}}]',8,1),(105,'2026-02-12 07:43:04.946412','4','substringtechnologies',1,'[{\"added\": {}}]',4,1),(106,'2026-02-12 07:43:07.049434','40','Ramswaroop Memorial Sponser - 2200 INR',1,'[{\"added\": {}}]',10,1),(107,'2026-03-06 11:29:35.219066','41','Editing PC Build - 110000 INR',1,'[{\"added\": {}}]',10,1),(108,'2026-03-06 11:29:58.652932','42','Dev PC Build - 40000 INR',1,'[{\"added\": {}}]',10,1),(109,'2026-03-06 11:30:05.033467','42','Dev PC Build - 40000.00 INR',2,'[{\"changed\": {\"fields\": [\"Paid by\"]}}]',10,1),(110,'2026-03-06 11:30:11.664539','41','Editing PC Build - 110000.00 INR',2,'[{\"changed\": {\"fields\": [\"Paid by\"]}}]',10,1),(111,'2026-03-06 11:31:59.646094','43','Diary Substring Technologies - 17000 INR',1,'[{\"added\": {}}]',10,1),(112,'2026-03-06 11:34:25.484940','44','Air Fibre - 6364.92 INR',1,'[{\"added\": {}}]',10,1),(113,'2026-03-18 11:04:52.738123','41','Editing PC Build - 110000.00 INR',2,'[{\"changed\": {\"fields\": [\"Invoice\"]}}]',10,1),(114,'2026-03-18 11:06:06.202852','4','substringtechnologies',2,'[{\"changed\": {\"fields\": [\"password\"]}}]',4,1),(115,'2026-03-18 11:06:18.498706','4','ca',2,'[{\"changed\": {\"fields\": [\"Username\"]}}]',4,1),(116,'2026-03-18 11:06:57.401377','4','ca',2,'[{\"changed\": {\"fields\": [\"Staff status\", \"User permissions\"]}}]',4,1),(117,'2026-03-18 11:07:22.395486','4','ca',2,'[{\"changed\": {\"fields\": [\"Superuser status\"]}}]',4,1),(118,'2026-03-18 11:07:51.952544','4','ca',2,'[{\"changed\": {\"fields\": [\"Superuser status\"]}}]',4,1),(119,'2026-03-18 11:12:18.645022','45','Zoom subscription - 1709.82 INR',1,'[{\"added\": {}}]',10,1),(120,'2026-03-18 11:12:25.362874','45','Zoom subscription - 1709.82 INR',2,'[{\"changed\": {\"fields\": [\"Paid by\"]}}]',10,1),(121,'2026-03-25 13:28:08.201272','8','Skill enhancement',1,'[{\"added\": {}}]',7,1),(122,'2026-03-25 13:30:15.613485','46','Digital marketting course - 509 INR',1,'[{\"added\": {}}]',10,1),(123,'2026-04-01 09:46:36.464584','2','shruti',2,'[{\"changed\": {\"fields\": [\"password\"]}}]',4,1),(124,'2026-04-01 09:47:07.329240','2','shruti',2,'[{\"changed\": {\"fields\": [\"User permissions\"]}}]',4,1),(125,'2026-04-09 12:48:35.358704','7','Meta Ads',1,'[{\"added\": {}}]',9,2),(126,'2026-04-09 12:48:48.402093','47','Ad for Microservices batch - 3000 INR',1,'[{\"added\": {}}]',10,2);
/*!40000 ALTER TABLE `django_admin_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_content_type`
--

DROP TABLE IF EXISTS `django_content_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_content_type` (
  `id` int NOT NULL AUTO_INCREMENT,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_content_type`
--

LOCK TABLES `django_content_type` WRITE;
/*!40000 ALTER TABLE `django_content_type` DISABLE KEYS */;
INSERT INTO `django_content_type` VALUES (1,'admin','logentry'),(3,'auth','group'),(2,'auth','permission'),(4,'auth','user'),(13,'batches','batch'),(11,'batches','course'),(14,'batches','enrollment'),(15,'batches','feepayment'),(12,'batches','student'),(5,'contenttypes','contenttype'),(10,'expenditure','expense'),(7,'expenditure','expensecategory'),(8,'expenditure','paymentmethod'),(9,'expenditure','vendor'),(16,'manage_emp','department'),(17,'manage_emp','employee'),(18,'manage_emp','payslip'),(6,'sessions','session');
/*!40000 ALTER TABLE `django_content_type` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_migrations`
--

DROP TABLE IF EXISTS `django_migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_migrations` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=35 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_migrations`
--

LOCK TABLES `django_migrations` WRITE;
/*!40000 ALTER TABLE `django_migrations` DISABLE KEYS */;
INSERT INTO `django_migrations` VALUES (1,'contenttypes','0001_initial','2025-07-15 12:28:01.383389'),(2,'auth','0001_initial','2025-07-15 12:28:01.496526'),(3,'admin','0001_initial','2025-07-15 12:28:01.528347'),(4,'admin','0002_logentry_remove_auto_add','2025-07-15 12:28:01.532333'),(5,'admin','0003_logentry_add_action_flag_choices','2025-07-15 12:28:01.536383'),(6,'contenttypes','0002_remove_content_type_name','2025-07-15 12:28:01.560532'),(7,'auth','0002_alter_permission_name_max_length','2025-07-15 12:28:01.580286'),(8,'auth','0003_alter_user_email_max_length','2025-07-15 12:28:01.591594'),(9,'auth','0004_alter_user_username_opts','2025-07-15 12:28:01.594600'),(10,'auth','0005_alter_user_last_login_null','2025-07-15 12:28:01.605915'),(11,'auth','0006_require_contenttypes_0002','2025-07-15 12:28:01.606301'),(12,'auth','0007_alter_validators_add_error_messages','2025-07-15 12:28:01.609219'),(13,'auth','0008_alter_user_username_max_length','2025-07-15 12:28:01.623105'),(14,'auth','0009_alter_user_last_name_max_length','2025-07-15 12:28:01.636579'),(15,'auth','0010_alter_group_name_max_length','2025-07-15 12:28:01.643691'),(16,'auth','0011_update_proxy_permissions','2025-07-15 12:28:01.646938'),(17,'auth','0012_alter_user_first_name_max_length','2025-07-15 12:28:01.662589'),(18,'batches','0001_initial','2025-07-15 12:28:01.719963'),(19,'batches','0002_alter_batch_options_alter_course_description','2025-07-15 12:28:01.727233'),(20,'batches','0003_rename_duration_weeks_course_duration','2025-07-15 12:28:01.752183'),(21,'batches','0004_batch_admission_open_batch_status_and_more','2025-07-15 12:28:01.780540'),(22,'batches','0005_batch_code','2025-07-15 12:28:01.795047'),(23,'batches','0006_student_aadhar','2025-07-15 12:28:01.805287'),(24,'batches','0007_alter_student_aadhar_alter_student_email','2025-07-15 12:28:01.817593'),(25,'batches','0008_student_college','2025-07-15 12:28:01.826577'),(26,'batches','0009_alter_enrollment_status','2025-07-15 12:28:01.829276'),(27,'expenditure','0001_initial','2025-07-15 12:28:01.888975'),(28,'expenditure','0002_expense_paid_by_alter_expense_created_by','2025-07-15 12:28:01.909949'),(29,'expenditure','0003_alter_expensecategory_options','2025-07-15 12:28:01.911400'),(30,'sessions','0001_initial','2025-07-15 12:28:01.917620'),(31,'batches','0010_enrollment_additional_information','2025-07-26 09:28:39.183984'),(32,'manage_emp','0001_initial','2025-07-26 09:28:39.239745'),(33,'manage_emp','0002_employee_aadhaar_number_employee_photo','2025-07-26 09:28:39.264626'),(34,'manage_emp','0003_employee_position_other_information_and_more','2025-07-26 10:01:32.662134');
/*!40000 ALTER TABLE `django_migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_session`
--

DROP TABLE IF EXISTS `django_session`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL,
  PRIMARY KEY (`session_key`),
  KEY `django_session_expire_date_a5c62663` (`expire_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_session`
--

LOCK TABLES `django_session` WRITE;
/*!40000 ALTER TABLE `django_session` DISABLE KEYS */;
INSERT INTO `django_session` VALUES ('0kkec3ycn5jxfnj153my43klz3xqlt0y','.eJxVjMsOwiAQRf-FtSEwDFBcuvcbyPCSqoGktCvjv2uTLnR7zzn3xTxta_XbyIufEzszyU6_W6D4yG0H6U7t1nnsbV3mwHeFH3Twa0_5eTncv4NKo35r4cBqmiyim8BYp8GQjgUJZYJMqLNKORRSYIwVoEgoSRBJB1QlgmDvD7jHNyw:1vyTLU:fXVh5mJ-nRsucq19e5ZvT-86SJR1a2MD8AcgDlXb2rk','2026-03-20 11:27:52.514382'),('3axxvpx84j3jjrjcjum92l8fhc6mzmoj','.eJxVjMsOwiAQRf-FtSEwDFBcuvcbyPCSqoGktCvjv2uTLnR7zzn3xTxta_XbyIufEzszyU6_W6D4yG0H6U7t1nnsbV3mwHeFH3Twa0_5eTncv4NKo35r4cBqmiyim8BYp8GQjgUJZYJMqLNKORRSYIwVoEgoSRBJB1QlgmDvD7jHNyw:1uc0dG:uknF6lY7AJ4FSbJ04BiIOHXRq_J0Nn3HuuBYXDYpCDo','2025-07-30 11:49:06.445592'),('4zy7ne2nhv96flr9ecn5w9sxovqw76kk','.eJxVjMsOwiAQRf-FtSEwDFBcuvcbyPCSqoGktCvjv2uTLnR7zzn3xTxta_XbyIufEzszyU6_W6D4yG0H6U7t1nnsbV3mwHeFH3Twa0_5eTncv4NKo35r4cBqmiyim8BYp8GQjgUJZYJMqLNKORRSYIwVoEgoSRBJB1QlgmDvD7jHNyw:1v7FBP:NIbG_r90TW_KBDB1K3Ac6kYkUHSJq3Cor2qUnT3oRoI','2025-10-24 15:37:27.864980'),('5hqgfj2h16naj3zrfa3rqi1iavqv06q6','.eJxVjMsOwiAQRf-FtSEwDFBcuvcbyPCSqoGktCvjv2uTLnR7zzn3xTxta_XbyIufEzszyU6_W6D4yG0H6U7t1nnsbV3mwHeFH3Twa0_5eTncv4NKo35r4cBqmiyim8BYp8GQjgUJZYJMqLNKORRSYIwVoEgoSRBJB1QlgmDvD7jHNyw:1w7s9k:-_8xjns-iiMKtT2z5RHdFy_r3qQsmJCLl0qYcYAB43s','2026-04-15 09:46:36.468680'),('6v0e2tf95yuax9q7kv169t679gbqqnul','.eJxVjMsOwiAQRf-FtSEwDFBcuvcbyPCSqoGktCvjv2uTLnR7zzn3xTxta_XbyIufEzszyU6_W6D4yG0H6U7t1nnsbV3mwHeFH3Twa0_5eTncv4NKo35r4cBqmiyim8BYp8GQjgUJZYJMqLNKORRSYIwVoEgoSRBJB1QlgmDvD7jHNyw:1uc1VF:3OyYzt8bDuBSvBKbIOos1v1Xr0jOeXHAUY9Sd00ffKM','2025-07-30 12:44:53.335358'),('73nq2y4nfbu8ryk4qxd926s2q11uwm4s','.eJxVjMsOwiAQRf-FtSEwDFBcuvcbyPCSqoGktCvjv2uTLnR7zzn3xTxta_XbyIufEzszyU6_W6D4yG0H6U7t1nnsbV3mwHeFH3Twa0_5eTncv4NKo35r4cBqmiyim8BYp8GQjgUJZYJMqLNKORRSYIwVoEgoSRBJB1QlgmDvD7jHNyw:1uy5fi:0WiCGjBOuWpYdvcLOPfBFfOwug2YW2Kbj57AdaY8Dl8','2025-09-29 09:38:54.693378'),('bcls3ig6n58yfgbfbsbd06j6cxsqevqx','.eJxVjMsOwiAQRf-FtSEwDFBcuvcbyPCSqoGktCvjv2uTLnR7zzn3xTxta_XbyIufEzszyU6_W6D4yG0H6U7t1nnsbV3mwHeFH3Twa0_5eTncv4NKo35r4cBqmiyim8BYp8GQjgUJZYJMqLNKORRSYIwVoEgoSRBJB1QlgmDvD7jHNyw:1wbbFZ:TzOzVhtr3mTQWPp6wi4fP6si_46T53hIMAj07xMVrSQ','2026-07-06 09:47:29.361516'),('bdfsg7fnrwd0416tstfbnbbup443bf7r','.eJxVjDsOwjAQBe_iGln4F9uU9DmDtfbu4gBypDipEHeHSCmgfTPzXiLBtta0dVrShOIirDj9bhnKg9oO8A7tNssyt3WZstwVedAuxxnpeT3cv4MKvX5rjsr4GC15MtFFGII2nC2qnMnjgEiombV2Z2Z0Jhdg6zAEBV6rWEi8P_OYOLA:1w2okX:nubK9e8WH35DwibuFfE4DEtCMcMcmj20EIdg09PEd5A','2026-04-01 11:07:41.378974'),('famh6mwkqk7hnklpzhj8rfyrzm0cxwk3','.eJxVjMsOwiAQRf-FtSEwDFBcuvcbyPCSqoGktCvjv2uTLnR7zzn3xTxta_XbyIufEzszyU6_W6D4yG0H6U7t1nnsbV3mwHeFH3Twa0_5eTncv4NKo35r4cBqmiyim8BYp8GQjgUJZYJMqLNKORRSYIwVoEgoSRBJB1QlgmDvD7jHNyw:1vDisM:7xFy-MGBz3Q29oTubLhHPiVW6MfvZY7GaQOkHEj-hhU','2025-11-11 12:32:34.026212'),('ilzuq4o2k72ypuq07jbn0gel5h7qw1vh','.eJxVjEEOwiAQRe_C2pAUOjC4dO8ZyAwDUjU0Ke3KeHdt0oVu_3vvv1Skba1x63mJk6izsur0uzGlR247kDu126zT3NZlYr0r-qBdX2fJz8vh_h1U6vVbo8NsULwgYhpYhAOJRbAFQnDokg1kRjsO2QODM96UwCClOCwCidT7A9_MOAs:1uc3fN:9pHFU5Qj-y5nJUwyEF9bpF4aGKVrLZCChsnSGDXmPbo','2025-07-30 15:03:29.003431'),('jcp6mfzymnpjzdzj7du54xcba0n0guvh','.eJxVjMsOwiAQRf-FtSEwDFBcuvcbyPCSqoGktCvjv2uTLnR7zzn3xTxta_XbyIufEzszyU6_W6D4yG0H6U7t1nnsbV3mwHeFH3Twa0_5eTncv4NKo35r4cBqmiyim8BYp8GQjgUJZYJMqLNKORRSYIwVoEgoSRBJB1QlgmDvD7jHNyw:1vMi0D:tbAacYqqOukxVSbbN-pjnSczSiNIqi_Svu6VVcqRYbo','2025-12-06 07:25:49.640865'),('jf8yhk53b45u1vem4q90stk8zukedih4','.eJxVjMsOwiAQRf-FtSEwDFBcuvcbyPCSqoGktCvjv2uTLnR7zzn3xTxta_XbyIufEzszyU6_W6D4yG0H6U7t1nnsbV3mwHeFH3Twa0_5eTncv4NKo35r4cBqmiyim8BYp8GQjgUJZYJMqLNKORRSYIwVoEgoSRBJB1QlgmDvD7jHNyw:1ufc4V:Oe8mhVSat3YXLg43nxtsWrALnetUlVk26ZMF5dArQwc','2025-08-09 10:24:07.495239'),('jnrmggqg6lfn3g192imbub0u27wgp848','.eJxVjMsOwiAQRf-FtSEwDFBcuvcbyPCSqoGktCvjv2uTLnR7zzn3xTxta_XbyIufEzszyU6_W6D4yG0H6U7t1nnsbV3mwHeFH3Twa0_5eTncv4NKo35r4cBqmiyim8BYp8GQjgUJZYJMqLNKORRSYIwVoEgoSRBJB1QlgmDvD7jHNyw:1wI464:7EI0-Dq9VXmUHpIcfAiw8dEDGKWX8EZhlo4dbjjpq7g','2026-05-13 12:32:56.524777'),('l137y5yw2fyakbqe7bfeqt3jmqq35p56','.eJxVjMsOwiAQRf-FtSEwDFBcuvcbyPCSqoGktCvjv2uTLnR7zzn3xTxta_XbyIufEzszyU6_W6D4yG0H6U7t1nnsbV3mwHeFH3Twa0_5eTncv4NKo35r4cBqmiyim8BYp8GQjgUJZYJMqLNKORRSYIwVoEgoSRBJB1QlgmDvD7jHNyw:1wQR92:CZc8BWcEDJs5l-bgVfQmCuiY5BoJNrGOGDiDcyGBNV4','2026-06-05 14:46:36.141660'),('p047ts7xn79ubc1k6axp4rsx7ca3nfok','.eJxVjMsOwiAQRf-FtSEwDFBcuvcbyPCSqoGktCvjv2uTLnR7zzn3xTxta_XbyIufEzszyU6_W6D4yG0H6U7t1nnsbV3mwHeFH3Twa0_5eTncv4NKo35r4cBqmiyim8BYp8GQjgUJZYJMqLNKORRSYIwVoEgoSRBJB1QlgmDvD7jHNyw:1uwjTs:0xf9C6eu9X_ro0j14m5R5GjugTpAWMC3A6LKWwtWzsM','2025-09-25 15:45:04.466966'),('pdn2vgvul8t6yyiffrnscpe2s8wt9pm0','.eJxVjMsOwiAQRf-FtSEwDFBcuvcbyPCSqoGktCvjv2uTLnR7zzn3xTxta_XbyIufEzszyU6_W6D4yG0H6U7t1nnsbV3mwHeFH3Twa0_5eTncv4NKo35r4cBqmiyim8BYp8GQjgUJZYJMqLNKORRSYIwVoEgoSRBJB1QlgmDvD7jHNyw:1uc5yK:4hFQC3oTclP5wsr2iYjG8utY5pjtyJttGheuccbzunM','2025-07-30 17:31:12.045945'),('rr2ml7zp2enf7qd954w9p6z56nwzfuy3','.eJxVjMsOwiAQRf-FtSEwDFBcuvcbyPCSqoGktCvjv2uTLnR7zzn3xTxta_XbyIufEzszyU6_W6D4yG0H6U7t1nnsbV3mwHeFH3Twa0_5eTncv4NKo35r4cBqmiyim8BYp8GQjgUJZYJMqLNKORRSYIwVoEgoSRBJB1QlgmDvD7jHNyw:1uc3E4:sH7RA60UVNQpmC6xjtfiZ7AGbS5bntSllC1cZrokkFo','2025-07-30 14:35:16.777552'),('ru33wki9zc1e26a3qy0j7pt5h6j8nopg','.eJxVjMsOwiAQRf-FtSEwDFBcuvcbyPCSqoGktCvjv2uTLnR7zzn3xTxta_XbyIufEzszyU6_W6D4yG0H6U7t1nnsbV3mwHeFH3Twa0_5eTncv4NKo35r4cBqmiyim8BYp8GQjgUJZYJMqLNKORRSYIwVoEgoSRBJB1QlgmDvD7jHNyw:1uobL1:X764Kmoa0q8CKCP_27Mq6ZBwo9Ljurq5qXZpyI2f6mc','2025-09-03 05:26:19.567291'),('rxbdjsmvaf7ykxy6qb3xhpxz0leye0x0','.eJxVjMsOwiAQRf-FtSEwDFBcuvcbyPCSqoGktCvjv2uTLnR7zzn3xTxta_XbyIufEzszyU6_W6D4yG0H6U7t1nnsbV3mwHeFH3Twa0_5eTncv4NKo35r4cBqmiyim8BYp8GQjgUJZYJMqLNKORRSYIwVoEgoSRBJB1QlgmDvD7jHNyw:1vSXFN:qCWceJbSXKJwK8vZDdL7J2V1DnI6wPATrxHrP25s9Is','2025-12-22 09:09:33.734823'),('w6u143wzk1wcse424o6eoggt00rbckj2','.eJxVjMsOwiAQRf-FtSEwDFBcuvcbyPCSqoGktCvjv2uTLnR7zzn3xTxta_XbyIufEzszyU6_W6D4yG0H6U7t1nnsbV3mwHeFH3Twa0_5eTncv4NKo35r4cBqmiyim8BYp8GQjgUJZYJMqLNKORRSYIwVoEgoSRBJB1QlgmDvD7jHNyw:1vd0XV:9NiObtZbiwfqKJ1znBdRT-fYGaSyhCDmtrw-EtUz2FA','2026-01-20 06:27:33.261283'),('wngypqygl374t7tqvmzo1bo34g40bvxl','.eJxVjMsOwiAQRf-FtSEwDFBcuvcbyPCSqoGktCvjv2uTLnR7zzn3xTxta_XbyIufEzszyU6_W6D4yG0H6U7t1nnsbV3mwHeFH3Twa0_5eTncv4NKo35r4cBqmiyim8BYp8GQjgUJZYJMqLNKORRSYIwVoEgoSRBJB1QlgmDvD7jHNyw:1wI3cA:G8S_Ffkn4AIfa9mbNuKVhhHqTwfNluHspLu-9EbJeXo','2026-05-13 12:02:02.500957'),('ws78l2stqubc521e1o4hokrsj2buv48l','.eJxVjMsOwiAQRf-FtSEwDFBcuvcbyPCSqoGktCvjv2uTLnR7zzn3xTxta_XbyIufEzszyU6_W6D4yG0H6U7t1nnsbV3mwHeFH3Twa0_5eTncv4NKo35r4cBqmiyim8BYp8GQjgUJZYJMqLNKORRSYIwVoEgoSRBJB1QlgmDvD7jHNyw:1v2U5Y:4Z_LbqhysRbQQ86VtmBKYyAPnjV7_JMAXNYtBXHyTn0','2025-10-11 12:31:44.892373'),('wtlvpwcht6yyqk6o305tdmluk4qp5j1h','.eJxVjMsOwiAQRf-FtSEwDFBcuvcbyPCSqoGktCvjv2uTLnR7zzn3xTxta_XbyIufEzszyU6_W6D4yG0H6U7t1nnsbV3mwHeFH3Twa0_5eTncv4NKo35r4cBqmiyim8BYp8GQjgUJZYJMqLNKORRSYIwVoEgoSRBJB1QlgmDvD7jHNyw:1vnHBk:gDcgP2QgtJHs9pFu3CWXxdCXCidPGO2ZcnK67SMh9LU','2026-02-17 14:15:32.423034'),('x7e9voksu4g6fyy0oxpg3xusd2xgqtvw','.eJxVjEEOwiAQRe_C2hBgCgWX7j0DGYZBqoYmpV0Z765NutDtf-_9l4i4rTVunZc4ZXEWRpx-t4T04LaDfMd2myXNbV2mJHdFHrTL65z5eTncv4OKvX5rStaZNDBwBl04Ka8J0HmlbNAwFgekIIMvGshwKXok5OApqTBYx168P-owN_8:1v7FBU:vaex8iUt8Xq4OJPGDlS-D9oUuguhw_3U1-AZgpGEO5k','2025-10-24 15:37:32.539851'),('xd9mcb2hm366j98nyfuawf3ieoq8bqsx','.eJxVjMsOwiAQRf-FtSEwDFBcuvcbyPCSqoGktCvjv2uTLnR7zzn3xTxta_XbyIufEzszyU6_W6D4yG0H6U7t1nnsbV3mwHeFH3Twa0_5eTncv4NKo35r4cBqmiyim8BYp8GQjgUJZYJMqLNKORRSYIwVoEgoSRBJB1QlgmDvD7jHNyw:1vITkU:_Tr2283PW8HgzgDzye5cijJgxzVpyp1wsJT7yZO24y4','2025-11-24 15:24:06.735341');
/*!40000 ALTER TABLE `django_session` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `expenditure_expense`
--

DROP TABLE IF EXISTS `expenditure_expense`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `expenditure_expense` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `title` varchar(200) NOT NULL,
  `amount` decimal(12,2) NOT NULL,
  `description` longtext,
  `date` date NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `invoice` varchar(100) DEFAULT NULL,
  `created_by_id` int DEFAULT NULL,
  `category_id` bigint NOT NULL,
  `payment_method_id` bigint DEFAULT NULL,
  `vendor_id` bigint DEFAULT NULL,
  `paid_by_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `expenditure_expense_created_by_id_206104d5_fk_auth_user_id` (`created_by_id`),
  KEY `expenditure_expense_category_id_b883a4a5_fk_expenditu` (`category_id`),
  KEY `expenditure_expense_payment_method_id_b129c593_fk_expenditu` (`payment_method_id`),
  KEY `expenditure_expense_vendor_id_0f5ca8d9_fk_expenditure_vendor_id` (`vendor_id`),
  KEY `expenditure_expense_paid_by_id_5d998a8d_fk_auth_user_id` (`paid_by_id`),
  CONSTRAINT `expenditure_expense_category_id_b883a4a5_fk_expenditu` FOREIGN KEY (`category_id`) REFERENCES `expenditure_expensecategory` (`id`),
  CONSTRAINT `expenditure_expense_created_by_id_206104d5_fk_auth_user_id` FOREIGN KEY (`created_by_id`) REFERENCES `auth_user` (`id`),
  CONSTRAINT `expenditure_expense_paid_by_id_5d998a8d_fk_auth_user_id` FOREIGN KEY (`paid_by_id`) REFERENCES `auth_user` (`id`),
  CONSTRAINT `expenditure_expense_payment_method_id_b129c593_fk_expenditu` FOREIGN KEY (`payment_method_id`) REFERENCES `expenditure_paymentmethod` (`id`),
  CONSTRAINT `expenditure_expense_vendor_id_0f5ca8d9_fk_expenditure_vendor_id` FOREIGN KEY (`vendor_id`) REFERENCES `expenditure_vendor` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=48 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `expenditure_expense`
--

LOCK TABLES `expenditure_expense` WRITE;
/*!40000 ALTER TABLE `expenditure_expense` DISABLE KEYS */;
INSERT INTO `expenditure_expense` VALUES (1,'Substring Banner',940.00,'Substring main banner for office front.','2025-06-30','2025-07-15 12:36:54.349470','expenditure_invoices/substring_banner_2.jpg',1,1,1,1,NULL),(2,'Chroma TV 65 Inch',59629.00,'Chrome TV 65 inch for class room.','2025-07-13','2025-07-15 12:38:31.308065','expenditure_invoices/Invoice_chrome_tv_Cr9tcgN.pdf',1,1,2,2,NULL),(3,'Chroma TV Tranportation',199.00,'tv transportation','2025-07-13','2025-07-15 12:39:13.174974','expenditure_invoices/invoice_tranportation_3Hz7ysN.pdf',1,2,2,2,NULL),(4,'Office SOFA',25000.00,'Sofa for office setup reception.','2025-07-13','2025-07-15 12:39:56.814401','',1,1,2,1,NULL),(5,'Chairs',18500.00,'5 class room chairs\r\n3 workstation chairs\r\n3 stools','2025-07-13','2025-07-15 12:40:35.833889','',1,1,2,1,NULL),(6,'TV wall mount',2500.00,'Wall mount for chroma tv 65 inch for room.','2025-07-14','2025-07-15 12:41:19.105074','',1,1,2,1,NULL),(7,'Class room chairs',25000.00,'Class room chairs, 15 more chair for training room','2025-07-20','2025-07-20 11:03:12.050499','',1,1,2,1,NULL),(8,'Chat GPT Plus',1725.90,'GPT plus for general office work.','2025-07-21','2025-07-21 11:29:38.927077','expenditure_invoices/july_Invoice-JCAJ9KB7-0001.pdf',1,3,3,3,1),(9,'Zoom Payment',1623.00,'Zoom subscription for online live class.','2025-07-02','2025-07-26 10:09:15.447385','expenditure_invoices/INV311971823.pdf',1,3,3,3,1),(10,'Bath Mats',927.00,'Saral Home Microfiber Striped Rectangle Shaped Anti-Skid Bath Mats | Soft & Super Absorbent Mats for Shower | Washable, Non-Slip & Quick-Drying Mats, 35x50 CM | Pack of 2 (Black)\r\nSold by: Saral Home\r\n\r\n\r\nVERVENIX Pack of 2 Quick Dry Soft Water Absorbing Rectangular Bathroom Mat | Anti-Skid & Non-Slip Rubber Doormat for Home, Kitchen, Washroom | (Blue)\r\nSold by: Heybey Traders','2025-08-01','2025-08-08 09:09:02.901640','expenditure_invoices/976b5f64-82eb-4e5c-aa40-531792cec822.pdf',1,1,2,4,NULL),(11,'AirFibre 6 month plan',6364.92,'Airfibre Recharge for 6 month plan changed','2025-08-07','2025-08-08 09:12:13.879309','expenditure_invoices/Screenshot_2025-08-08_at_2.40.19PM.png',1,3,2,5,NULL),(12,'Zoom Subscription',1709.00,'Zoom monthly subscription','2025-08-10','2025-08-10 14:40:02.960800','expenditure_invoices/INV315999462.pdf',1,3,2,3,NULL),(13,'Chatgpt Pro',399.00,'Chat gpt pro','2025-08-21','2025-08-25 11:05:46.962517','',1,3,2,3,NULL),(14,'Mobile Recharge',199.00,'9839466732 mobile recharge','2025-09-01','2025-09-01 11:11:45.783646','',1,3,2,NULL,NULL),(15,'Zoom payment',1709.00,'','2025-09-11','2025-09-11 15:42:45.015768','',1,3,2,3,NULL),(16,'Microsoft USERS',205.00,'','2025-09-16','2025-09-16 08:21:22.568942','',1,3,3,3,NULL),(17,'Asus Laptop Battery',4494.00,'Asus Battery offiline  laptop change','2025-09-27','2025-09-27 12:32:51.617351','',1,1,2,1,NULL),(18,'Banner for reception-1',1800.00,'From Instant Print Matiyari','2025-10-02','2025-10-02 12:36:20.135158','expenditure_invoices/WhatsApp_Image_2025-10-01_at_17.00.29.jpeg',1,1,2,1,NULL),(19,'Banner Stick',200.00,'Payment for banner stick.','2025-10-02','2025-10-02 12:37:08.557632','',1,1,2,1,NULL),(20,'Substring Banner+Stick',1400.00,'Substring Banner+Stick for second glass gate __Reception','2025-10-03','2025-10-05 08:02:41.226387','',1,1,2,1,NULL),(21,'Zoom Subscription',1710.00,'Zoom Subscription for month oct','2025-10-10','2025-10-10 15:36:38.895736','expenditure_invoices/INV324178687.pdf',1,3,2,3,NULL),(22,'Certificate Distribution',600.00,'','2025-10-04','2025-10-10 16:00:09.288738','',2,3,2,1,NULL),(23,'Facebook Ads Manager',540.00,'','2025-09-30','2025-10-10 16:02:05.650708','',2,5,2,3,NULL),(24,'Certificate re-print for MERN Batch',540.00,'Certificate re-print for MERN Batch','2025-10-14','2025-10-15 06:05:29.781193','',2,6,2,1,NULL),(25,'Office Infra',50000.00,'','2025-10-28','2025-10-28 12:34:01.159859','',2,1,1,1,NULL),(26,'Zoom subscription',1710.00,'Zoom subscription','2025-11-10','2025-11-10 15:25:16.010920','expenditure_invoices/INV328273508.pdf',1,3,2,3,NULL),(27,'Posters',270.00,'','2025-12-04','2025-12-08 09:10:31.819295','',1,3,2,1,NULL),(28,'FIFINE T669 USB Condenser Mic',3465.00,'FIFINE T669 USB Condenser Mic Kit|Adjustable Scissor Arm Stand, Shock Mount, Dual Pop Filter|20kHz|Volume Knob|for PC Mac & Mobile (Adapter Needed)|Podcasting, Gaming, Singing & Live Streaming','2025-12-08','2025-12-08 09:12:48.143745','expenditure_invoices/invoice_08_12_2025.pdf',1,3,2,4,NULL),(29,'Visting Card',480.00,'Non-Tearable Visiting Cards\r\nQuantity: 100','2025-12-06','2025-12-08 09:14:33.225280','expenditure_invoices/VP_4JT7L1L2_invoices.pdf',1,3,2,3,NULL),(30,'FIFINE T669 USB Condenser Mic',3465.00,'FIFINE T669 USB Condenser Mic Kit|Adjustable Scissor Arm Stand, Shock Mount, Dual Pop Filter|20kHz|Volume Knob|for PC Mac & Mobile (Adapter Needed)|Podcasting, Gaming, Singing & Live Streaming','2025-12-08','2026-01-06 04:56:06.184149','expenditure_invoices/b6bf74ee-35ba-44f0-8dae-6a9d4d31d893.pdf',1,1,2,4,NULL),(31,'Office new year party',3731.00,'Office new year party','2026-01-01','2026-01-06 04:59:27.413869','',1,3,2,1,NULL),(32,'FIFINE Microphone Arm Stand',3590.00,'FIFINE Microphone Arm Stand, Boom Arm Stand with Desk Mount Clamp, Screw Adapter, Cable Management, Suspension Scissor Mic Stand for Boom Stick Microphone, for Podcast Streaming Gaming Studio-BM88','2026-01-02','2026-01-06 05:00:35.973572','expenditure_invoices/06f85555-cf7d-4457-9036-43d2e11df083.pdf',1,1,2,4,NULL),(33,'Green Soul Monster Ultimate Series T',17797.00,'Green Soul Monster Ultimate Series T | Multi-Functional Ergonomic Gaming & Office Chair| Premium Spandex & PU Leather Fabric | Adjustable Neck, Lumbar Pillow | 4D Adjustable Armrests (Full Black)','2026-01-05','2026-01-06 05:02:18.585838','expenditure_invoices/89340457-9262-4998-9722-65ffc0ffbde1.pdf',1,1,2,4,NULL),(34,'Vega Cruiser Helmet for Women',886.00,'Vega Cruiser ISI Certified Matt Finish Lightweight & Compact with Peak Open Face Helmet for Men and Women with Clear Visor(Dull Burgundy, Size:M)','2026-01-05','2026-01-06 05:03:48.627741','expenditure_invoices/b77708ee-cd79-4288-99a3-75cdafc93400.pdf',1,3,2,4,NULL),(35,'Domain Renewable',2632.00,'Substring Technologies domain renewable','2026-01-22','2026-01-22 07:21:48.863918','expenditure_invoices/H_36478372_20260122_072148.pdf',1,3,2,3,1),(36,'Photoframes and Poster',5000.00,'Photoframes and Poster  :\r\n10 photo frames + 5 vinyl on sun board from instant printing matiyari','2026-02-02','2026-02-03 13:23:44.785316','expenditure_invoices/WhatsApp_Image_2026-02-03_at_18.53.13_20260203_132352.jpeg',1,1,2,1,1),(37,'Zoom subscription Renew',1709.82,'Zoom subscription Renew','2026-02-03','2026-02-03 13:30:56.225867','expenditure_invoices/INV340269163_20260203_133056.pdf',1,1,2,3,1),(38,'Photoframes and Poster',2000.00,'Reception 10 photo frames from instant printing','2026-02-04','2026-02-12 07:34:42.734270','expenditure_invoices/0600B4EF-5D48-4C6E-8FF0-53F50447D872_20260212_073506.png',1,1,2,1,1),(39,'HP keyboard, mouse and gamla for tables',3163.00,'HP Office , mouse and keyboard and other office setup assets like gamla for table from amazon','2026-02-09','2026-02-12 07:38:13.303928','expenditure_invoices/C8CFD6B8-8638-48DC-A7F0-473885624BFF_20260212_073813.png',1,3,2,4,1),(40,'Ramswaroop Memorial Sponser',2200.00,'Ramswaroop Memorial Sponser--for college event 2026','2026-02-06','2026-02-12 07:43:07.045414','expenditure_invoices/2026-02-12_13.12.24_20260212_074307.jpg',1,7,4,6,4),(41,'Editing PC Build',110000.00,'Editing PC Build','2026-02-22','2026-03-06 11:29:35.216908','expenditure_invoices/computer_build_bill_1_20260318_110452.pdf',1,1,NULL,6,1),(42,'Dev PC Build',40000.00,'Dev PC Build','2026-02-22','2026-03-06 11:29:58.651009','',1,1,NULL,6,1),(43,'Diary Substring Technologies',17000.00,'','2026-02-18','2026-03-06 11:31:59.645018','',1,7,NULL,1,1),(44,'Air Fibre',6364.92,'','2026-03-06','2026-03-06 11:34:25.484272','',1,3,2,NULL,1),(45,'Zoom subscription',1709.82,'Monthly Zoom subscription','2026-03-02','2026-03-18 11:12:18.639521','expenditure_invoices/INV344221654_20260318_111218.pdf',1,3,2,3,1),(46,'Digital marketting course',509.00,'','2026-03-25','2026-03-25 13:30:15.607632','expenditure_invoices/WhatsApp_Image_2026-03-25_at_6.50.27_PM_20260325_133015.jpeg',1,8,2,3,NULL),(47,'Ad for Microservices batch',3000.00,'','2026-04-09','2026-04-09 12:48:48.399585','',2,7,2,7,NULL);
/*!40000 ALTER TABLE `expenditure_expense` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `expenditure_expensecategory`
--

DROP TABLE IF EXISTS `expenditure_expensecategory`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `expenditure_expensecategory` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `description` longtext,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `expenditure_expensecategory`
--

LOCK TABLES `expenditure_expensecategory` WRITE;
/*!40000 ALTER TABLE `expenditure_expensecategory` DISABLE KEYS */;
INSERT INTO `expenditure_expensecategory` VALUES (1,'Office Setup','Category for office setup'),(2,'Car/Transport',''),(3,'General Stuff',''),(5,'Promotions',''),(6,'Certificate',''),(7,'Marketing',''),(8,'Skill enhancement','');
/*!40000 ALTER TABLE `expenditure_expensecategory` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `expenditure_paymentmethod`
--

DROP TABLE IF EXISTS `expenditure_paymentmethod`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `expenditure_paymentmethod` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `expenditure_paymentmethod`
--

LOCK TABLES `expenditure_paymentmethod` WRITE;
/*!40000 ALTER TABLE `expenditure_paymentmethod` DISABLE KEYS */;
INSERT INTO `expenditure_paymentmethod` VALUES (1,'Cash'),(2,'UPI'),(3,'CARD'),(4,'Internet Banking');
/*!40000 ALTER TABLE `expenditure_paymentmethod` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `expenditure_vendor`
--

DROP TABLE IF EXISTS `expenditure_vendor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `expenditure_vendor` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  `contact_person` varchar(100) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `email` varchar(254) DEFAULT NULL,
  `address` longtext,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `expenditure_vendor`
--

LOCK TABLES `expenditure_vendor` WRITE;
/*!40000 ALTER TABLE `expenditure_vendor` DISABLE KEYS */;
INSERT INTO `expenditure_vendor` VALUES (1,'Offline',NULL,NULL,NULL,''),(2,'Chroma','Muskaan',NULL,NULL,'Chroma Gomti Nagar'),(3,'Online From Website',NULL,NULL,NULL,''),(4,'Amazon',NULL,NULL,NULL,''),(5,'My Jio',NULL,NULL,NULL,''),(6,'Direct Payment',NULL,NULL,NULL,''),(7,'Meta Ads',NULL,NULL,NULL,'');
/*!40000 ALTER TABLE `expenditure_vendor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `manage_emp_department`
--

DROP TABLE IF EXISTS `manage_emp_department`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `manage_emp_department` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `manage_emp_department`
--

LOCK TABLES `manage_emp_department` WRITE;
/*!40000 ALTER TABLE `manage_emp_department` DISABLE KEYS */;
INSERT INTO `manage_emp_department` VALUES (5,'Content Mangement'),(2,'DEV'),(4,'Editing & Designing'),(3,'HR'),(1,'Mangement');
/*!40000 ALTER TABLE `manage_emp_department` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `manage_emp_employee`
--

DROP TABLE IF EXISTS `manage_emp_employee`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `manage_emp_employee` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `employee_id` varchar(20) NOT NULL,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `email` varchar(254) NOT NULL,
  `phone` varchar(15) NOT NULL,
  `monthly_salary` decimal(10,2) NOT NULL,
  `bank_account_number` varchar(50) DEFAULT NULL,
  `ifsc_code` varchar(20) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `department_id` bigint DEFAULT NULL,
  `aadhaar_number` varchar(12) DEFAULT NULL,
  `photo` varchar(100) DEFAULT NULL,
  `Position_other_information` varchar(200) DEFAULT NULL,
  `position` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `employee_id` (`employee_id`),
  UNIQUE KEY `email` (`email`),
  UNIQUE KEY `aadhaar_number` (`aadhaar_number`),
  KEY `manage_emp_employee_department_id_60146128_fk_manage_em` (`department_id`),
  CONSTRAINT `manage_emp_employee_department_id_60146128_fk_manage_em` FOREIGN KEY (`department_id`) REFERENCES `manage_emp_department` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `manage_emp_employee`
--

LOCK TABLES `manage_emp_employee` WRITE;
/*!40000 ALTER TABLE `manage_emp_employee` DISABLE KEYS */;
INSERT INTO `manage_emp_employee` VALUES (1,'SUBEMP01','Durgesh','Tiwari','durgeshkumar8896@gmail.com','8896163869',50000.00,NULL,NULL,1,'2025-07-26 09:45:07.960179','2026-01-06 06:27:53.778779',1,'101010101010','employees/photos/durgesh_tiwari_20260106_062753.jpeg',NULL,'DIRECTOR'),(2,'SUBEMP02','Mahabir','Tiwari','tiwarimp94@gmail.com','9450621162',20000.00,NULL,NULL,1,'2025-07-26 09:46:19.708634','2025-07-26 10:03:00.150114',1,'104050201010','employees/photos/IMG_2548_2.jpg',NULL,'DIRECTOR'),(3,'SUBEMP03','Kavish','Mathur','kavish@gmail.com','9119976676',5000.00,NULL,NULL,0,'2025-07-26 10:06:00.732046','2025-07-26 10:06:06.173596',2,'101010101011','employees/photos/Substring_Logo1.png',NULL,'INTERN'),(4,'SUBEMP06','Shruti','Dixit','shruti.substring@gmail.com','9005978134',25000.00,NULL,NULL,1,'2026-02-03 13:38:25.610200','2026-02-03 13:38:25.610252',1,'746406948772','employees/photos/450305433_994807702126906_5827410606941617538_n_20260203_133825.jpg',NULL,'MANAGER');
/*!40000 ALTER TABLE `manage_emp_employee` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `manage_emp_payslip`
--

DROP TABLE IF EXISTS `manage_emp_payslip`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `manage_emp_payslip` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `month` date NOT NULL,
  `basic_salary` decimal(10,2) NOT NULL,
  `deductions` decimal(10,2) NOT NULL,
  `net_salary` decimal(10,2) NOT NULL,
  `is_paid` tinyint(1) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `employee_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `manage_emp_payslip_employee_id_month_18f5257c_uniq` (`employee_id`,`month`),
  CONSTRAINT `manage_emp_payslip_employee_id_ef8f62b8_fk_manage_em` FOREIGN KEY (`employee_id`) REFERENCES `manage_emp_employee` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `manage_emp_payslip`
--

LOCK TABLES `manage_emp_payslip` WRITE;
/*!40000 ALTER TABLE `manage_emp_payslip` DISABLE KEYS */;
INSERT INTO `manage_emp_payslip` VALUES (1,'2026-01-01',50000.00,0.00,50000.00,1,'2026-02-03 13:33:07.766812','2026-02-03 13:33:07.766843',1),(2,'2026-01-01',25000.00,0.00,25000.00,1,'2026-02-03 13:39:07.039363','2026-02-03 13:39:07.039394',4);
/*!40000 ALTER TABLE `manage_emp_payslip` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `workshop_certificate`
--

DROP TABLE IF EXISTS `workshop_certificate`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `workshop_certificate` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `technology_id` int DEFAULT NULL,
  `created_date` datetime DEFAULT CURRENT_TIMESTAMP,
  `certificate_id` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `workshop_certificate_workshop_students_FK` (`user_id`),
  KEY `workshop_certificate_workshop_technology_FK` (`technology_id`),
  CONSTRAINT `workshop_certificate_workshop_students_FK` FOREIGN KEY (`user_id`) REFERENCES `workshop_students` (`id`),
  CONSTRAINT `workshop_certificate_workshop_technology_FK` FOREIGN KEY (`technology_id`) REFERENCES `workshop_technology` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `workshop_certificate`
--

LOCK TABLES `workshop_certificate` WRITE;
/*!40000 ALTER TABLE `workshop_certificate` DISABLE KEYS */;
INSERT INTO `workshop_certificate` VALUES (1,5,1,'2026-02-07 17:00:33','SUB010001'),(2,1,1,'2026-02-07 17:08:12','SUB010002'),(3,7,1,'2026-02-07 17:32:23','SUB010003'),(4,16,1,'2026-02-10 15:02:20','SUB010004'),(5,4,1,'2026-02-10 15:09:31','SUB010005'),(6,39,1,'2026-02-12 15:05:43','SUB010006'),(7,41,1,'2026-02-12 15:40:04','SUB010007'),(8,42,1,'2026-02-12 15:41:30','SUB010008'),(9,43,1,'2026-02-12 15:42:29','SUB010009'),(10,46,1,'2026-02-12 15:43:43','SUB0100010'),(11,57,1,'2026-02-12 15:44:55','SUB0100011'),(12,63,1,'2026-02-12 15:46:18','SUB0100012'),(13,66,1,'2026-02-12 15:47:22','SUB0100013'),(14,67,1,'2026-02-12 15:48:37','SUB0100014'),(15,25,1,'2026-02-12 15:53:53','SUB0100015'),(16,10,1,'2026-02-12 15:58:46','SUB0100016'),(17,11,1,'2026-02-12 15:59:30','SUB0100017'),(18,12,1,'2026-02-12 16:00:21','SUB0100018'),(19,22,1,'2026-02-12 16:50:31','SUB0100019'),(20,70,1,'2026-02-12 17:08:22','SUB0100020'),(21,71,1,'2026-02-12 17:09:03','SUB0100021'),(22,72,1,'2026-02-12 17:09:46','SUB0100022');
/*!40000 ALTER TABLE `workshop_certificate` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `workshop_students`
--

DROP TABLE IF EXISTS `workshop_students`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `workshop_students` (
  `id` int NOT NULL AUTO_INCREMENT,
  `email_address` varchar(100) NOT NULL,
  `full_name` varchar(500) NOT NULL,
  `mobile_number` varchar(13) NOT NULL,
  `college` varchar(500) DEFAULT NULL,
  `current_status` varchar(500) DEFAULT NULL,
  `current_skill_level` varchar(500) DEFAULT NULL,
  `already_know` varchar(1000) DEFAULT NULL,
  `challenge` varchar(500) DEFAULT NULL,
  `when_planning_to_start` varchar(100) DEFAULT NULL,
  `how_you_file` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email_address_UNIQUE` (`email_address`)
) ENGINE=InnoDB AUTO_INCREMENT=74 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `workshop_students`
--

LOCK TABLES `workshop_students` WRITE;
/*!40000 ALTER TABLE `workshop_students` DISABLE KEYS */;
INSERT INTO `workshop_students` VALUES (1,'avinashnishad9988@gmail.com','Abhishek Nishad ','7754859868','Goel institute of technology and management ','College Student (1st–2nd Year)','Beginner (Basics of HTML/CSS/JS)','HTML / CSS','Lack of backend knowledge','Immediately','Friend / College Group'),(2,'vp630901@gmail.com','Vikash Pandey ','9648347689','Goel institute of technology and management ','College Student (1st–2nd Year)','Beginner (Basics of HTML/CSS/JS)','HTML / CSS','Confused about roadmap','Immediately','YouTube'),(3,'riyamauryavns1113@gmail.com','Riya Maurya ','6391535036','Goel Institute of Technology and Management ','College Student (1st–2nd Year)','Beginner (Basics of HTML/CSS/JS)','HTML / CSS','No guidance / mentorship','Immediately','Friend / College Group'),(4,'amreshkumaryadav057@gmail.com','Amresh Kumar Yadav ','9580206801','GITM','College Student (3rd–4th Year)','Intermediate (JS / React basics)','HTML / CSS, JavaScript','Fear of AI replacing jobs','Just exploring','Friend / College Group'),(5,'shweta999zxy@gmail.com','Shweta','9555786072','GITM','College Student (3rd–4th Year)','Beginner (Basics of HTML/CSS/JS)','HTML / CSS','Fear of AI replacing jobs','Within 1–2 months','Friend / College Group'),(6,'arjunprajapati24v@gmail.com','Arjun Prajapati ','9695574982','Goel Institute of Technology and Management ','College Student (1st–2nd Year)','Completely new','None (Beginner)','No guidance / mentorship','Within 1–2 months','Friend / College Group'),(7,'shaliniprajapati2012@gmail.com','Shalini Prajapati ','6386889405','Goel Institute of Technology and Management ','College Student (3rd–4th Year)','Learning MERN','HTML / CSS, JavaScript','No guidance / mentorship','Immediately','Friend / College Group'),(8,'tanishka315@gmail.com','Tanishka Yadav','09454089639','Goel institute of technology and management ','College Student (3rd–4th Year)','Completely new','MongoDB','No guidance / mentorship','Immediately','Friend / College Group'),(9,'aman21sriva@gmail.com','AMAN SRIVASTAV','7307577102','Goel Institute Of Technology And Management ','College Student (3rd–4th Year)','Learning MERN','HTML / CSS, JavaScript, React','Learning but not job-ready','Just exploring','Friend / College Group'),(10,'adk6535@gmail.com','Aditya Kumar ','7081094911','Goel Institute of technology and Management ','College Student (3rd–4th Year)','Learning MERN','HTML / CSS, JavaScript','Confused about roadmap','Immediately','Friend / College Group'),(11,'akshatpanda27@gmail.com','Akshat Pandey ','6306443348','Goel Institute of technology and management ','College Student (3rd–4th Year)','Intermediate (JS / React basics)','HTML / CSS, JavaScript, React, Node.js, MongoDB','No guidance / mentorship','Within 1–2 months','Friend / College Group'),(12,'radhikaverma8773@gmail.com','Radhika Verma ','6391957162','GITM','College Student (3rd–4th Year)','Beginner (Basics of HTML/CSS/JS)','HTML / CSS, Node.js, MongoDB','Lack of backend knowledge','Immediately','Friend / College Group'),(13,'shubhambhardwaj10oct@gmail.com','Shubham ','7392861095','Goel Institute of Technology and Management ','College Student (3rd–4th Year)','Already working on projects','HTML / CSS, JavaScript, React, Node.js, MongoDB','No guidance / mentorship','Immediately','Friend / College Group'),(14,'anand717520@gmail.com','Anand verma ','9236556270','Goel institute of technology and management ','College Student (3rd–4th Year)','Beginner (Basics of HTML/CSS/JS)','HTML / CSS, JavaScript, Node.js, MongoDB','No guidance / mentorship','After college exams','Friend / College Group'),(15,'sonia9151@gmail.com','Saloni shukla','9076858149','Gitm','College Student (3rd–4th Year)','Intermediate (JS / React basics)','HTML / CSS','Lack of backend knowledge','After college exams','Friend / College Group'),(16,'upadhyayrajnish999@gmail.com','Rajnish ','09839747525','Goel institute of technology and management ','College Student (3rd–4th Year)','Beginner (Basics of HTML/CSS/JS)','HTML / CSS, JavaScript, React, Node.js, MongoDB, None (Beginner)','Confused about roadmap','Immediately','Friend / College Group'),(17,'zukurllahs@gmail.com','ZUKURLLAH SHEIKH ','9794767196','Goel Institute of technology and management Lucknow ','College Student (3rd–4th Year)','Beginner (Basics of HTML/CSS/JS)','HTML / CSS','Confused about roadmap','Within 1–2 months','Friend / College Group'),(18,'kishangupta8172@gmail.com','Kishan Gupta ','8172919794','Goel institute of technology and management Lucknow ','College Student (1st–2nd Year)','Beginner (Basics of HTML/CSS/JS)','HTML / CSS, JavaScript','Confused about roadmap','Immediately','Friend / College Group'),(19,'abhinavmishra0925@gmail.com','Abhinav Mishra ','9140345245','Goel institute of technology and management ','College Student (1st–2nd Year)','Beginner (Basics of HTML/CSS/JS)','HTML / CSS','Confused about roadmap','Immediately','Friend / College Group'),(20,'jshukla7521@gmail.com','Jay Shukla ','8115715346','Goel Institute of technology and management Lucknow ','Fresher / Graduate','Beginner (Basics of HTML/CSS/JS)','HTML / CSS','Learning but not job-ready','Just exploring','Friend / College Group'),(21,'junaididrishi1222@gmail.com','Junaid ','9236854982','G.I.T.M','College Student(1st-2nd Year)','Beginner (Basics of HTML/CSS/JS)','HTML / CSS','Confused about roadmap','Within 1–2 months','Friend / College Group'),(22,'ky7246204@gmail.com','Kajal yadav','7652012764','Goel institute of technology and management ','College Student (3rd–4th Year)','Beginner (Basics of HTML/CSS/JS)','HTML / CSS, JavaScript, None (Beginner)','No guidance / mentorship','Immediately','Friend / College Group'),(23,'sonkarharshit7370@gmail.com','Harshit Sonkar','6387855808','Goel Institute Of Technology & Management','College Student (3rd–4th Year)','Working on Machine learning projects','HTML / CSS','Lack of backend knowledge','Within 1–2 months','Friend / College Group'),(24,'akashsri5443@gmail.com','Akash Srivastava ','9076679900','Goel Institute of technology and management ','College Student (3rd–4th Year)','Beginner (Basics of HTML/CSS/JS)','HTML / CSS','Lack of backend knowledge','Within 1–2 months','Friend / College Group'),(25,'heartlessadityatiwari338@gmail.com','Aditya Tiwari ','9935483363','Goel institute of technology and management ','College Student (3rd–4th Year)','Beginner (Basics of HTML/CSS/JS)','HTML / CSS','Lack of backend knowledge','Within 1–2 months','Friend / College Group'),(26,'singh.rajveer.kld@gmail.com','Rajveer Singh ','9793986729','Goel Institute of technology and Management ','College Student (3rd–4th Year)','Beginner (Basics of HTML/CSS/JS)','HTML / CSS, JavaScript','Confused about roadmap','Just exploring','Friend / College Group'),(27,'nafeeshm0786@gmail.com','Mohd Nafeesh ','6386407591','Goel institute of technology and management lucknow ','College Student (3rd–4th Year)','Beginner (Basics of HTML/CSS/JS)','HTML / CSS, None (Beginner)','No guidance / mentorship','Immediately','Friend / College Group'),(28,'abhishekcricketer084@gmail.com','Abhishek kumar kashyap ','7521890770','Goel','College Student (3rd–4th Year)','Beginner (Basics of HTML/CSS/JS)','HTML / CSS, JavaScript','Confused about roadmap','Within 1–2 months','Friend / College Group'),(29,'amitsharma220918@gmail.com','Amit Sharma ','8707051678','GITM','College Student (1st–2nd Year)','Beginner (Basics of HTML/CSS/JS)','HTML / CSS','Confused about roadmap','Immediately','Friend / College Group'),(30,'vanshika0045@gmail.com','Anshika verma ','6387759031','Goel institute of technology and management lucknow ','College Student (3rd–4th Year)','Learning MERN','HTML / CSS, JavaScript, MongoDB','Learning but not job-ready','Immediately','Telegram'),(31,'shivanikashyap67070@gmail.com','Shivani Kashyap','9936225169','Goel Institute of Technology and Management','College Student (3rd–4th Year)','Beginner (Basics of HTML/CSS/JS)','HTML / CSS, JavaScript','Confused about roadmap','Immediately','Friend / College Group'),(32,'khushiyadav63067@gmail.com','Khushi yadav ','6306783242','Goel institute of technology and management ','College Student (3rd–4th Year)','Beginner (Basics of HTML/CSS/JS)','HTML / CSS','Lack of backend knowledge','Just exploring','Telegram'),(33,'gulfam132004@gmail.com','Gulfam Ahmad ','6394024250','GITM LUCKNOW ','College Student (3rd–4th Year)','Beginner (Basics of HTML/CSS/JS)','HTML / CSS, JavaScript','Lack of backend knowledge','Immediately','Friend / College Group'),(34,'ky6853169@gmail.com','Kapil yadav ','9648866117','Goel institute of technology management lucknow ','College Student (3rd–4th Year)','Beginner (Basics of HTML/CSS/JS)','HTML / CSS','Confused about roadmap','Immediately','Friend / College Group'),(35,'riya142236@gmail.com','Riya Gupta ','7355011328','Goel institute of technology and management ','College Student (3rd–4th Year)','Beginner (Basics of HTML/CSS/JS)','HTML / CSS','Fear of AI replacing jobs','Within 1–2 months','Friend / College Group'),(36,'anushkasinghchoti1@gmail.com','Anushka Singh','7678838769','Goel Institute of technology and management, Lucknow ','College Student (3rd–4th Year)','Intermediate (JS / React basics)','HTML / CSS, JavaScript, React, Node.js, MongoDB','No guidance / mentorship','Immediately','Friend / College Group'),(37,'nishadakash0101@gmail.com','Akash Kumar Nishad','9264952840','Goel institute of technology and management ','College Student (1st–2nd Year)','Beginner (Basics of HTML/CSS/JS)','JavaScript','Fear of AI replacing jobs','Immediately','Friend / College Group'),(38,'ratneshmishradra@gmail.com','Ratnesh Mishra','9305018286','goel (GITM),lucknow','College Student (1st–2nd Year)','Completely new','HTML / CSS','Confused about roadmap','After college exams','Friend / College Group'),(39,'tanaygaur20242025@gmail.com','Tanay Gaur ','8791561521','Goel institute of technology and management Lucknow ','College Student (1st–2nd Year)','Intermediate (JS / React basics)','HTML / CSS, JavaScript, React, Node.js','Confused about roadmap','Immediately','Friend / College Group'),(40,'ayush21.som@gmail.com','Ayush Sharma ','7570920781','GITM','College Student (3rd–4th Year)','Beginner (Basics of HTML/CSS/JS)','HTML / CSS, JavaScript, React, Node.js, MongoDB','Confused about roadmap','Immediately','Friend / College Group'),(41,'s71428051@gmail.com','Shruti ','8318749037','GOEL institute of technology and management ','College Student (1st–2nd Year)','Beginner (Basics of HTML/CSS/JS)','HTML / CSS','Confused about roadmap','Immediately','Friend / College Group'),(42,'rajattripathi3008@gmail.com','RAJAT RAM TRIPATHI ','6388340988','GOEL INSTITUTE OF TECHNOLOGY AND MANAGEMENT LUCKNOW ','College Student (1st–2nd Year)','Beginner (Basics of HTML/CSS/JS)','HTML / CSS','No guidance / mentorship','Immediately','Friend / College Group'),(43,'shivamdwivedicse20919@gmail.com','Shivam Dwivedi ','9120217140','Goel institute of technology and management ','College Student (1st–2nd Year)','Choosen data field ','HTML / CSS','Fear of AI replacing jobs','Just exploring','Friend / College Group'),(44,'karanprasad80847181@gmail.com','Karan Kumar ','7321005558','GITM','College Student (1st–2nd Year)','Intermediate (JS / React basics)','HTML / CSS, JavaScript, React, Node.js, MongoDB','Learning but not job-ready','Within 1–2 months','Friend / College Group'),(45,'abhishekpratapsharma81@gmail.com','Abhishek Sharma ','8052314956','Goel institute of technology and management Lucknow Uttar Pradesh ','College Student (3rd–4th Year)','Already working on projects','HTML / CSS, JavaScript, React, Node.js, MongoDB, Gen AI, Automation, Cloud computing, Data Science, Data Analytics, Business Analysis, Multi models, python development.','Learning but not job-ready','Within 1–2 months','Friend / College Group'),(46,'s21379554@gmail.com','Shivnandan ','7398978428','Goel Institute Technology &Management ','College Student (1st–2nd Year)','Beginner (Basics of HTML/CSS/JS)','HTML / CSS','Lack of backend knowledge','Immediately','Friend / College Group'),(47,'tarkeshwarsharma1299@gmail.com','AMAN JYOT SHARMA','9681794504','Goel institute of management and technology ','College Student (1st–2nd Year)','Beginner (Basics of HTML/CSS/JS)','HTML / CSS','No guidance / mentorship','Immediately','Friend / College Group'),(48,'ashishsinghrajput268@gmail.com','Ashish Singh ','06387824467','Goel institute of technology and management ','College Student (1st–2nd Year)','Learning MERN','HTML / CSS, JavaScript, React, Node.js, MongoDB','Confused about roadmap','Within 1–2 months','Friend / College Group'),(49,'pandaysaurabh874@gmail.com','Saurabh Pandey ','8577037135','Goel institute of technology and management ','College Student (1st–2nd Year)','Beginner (Basics of HTML/CSS/JS)','HTML / CSS','No guidance / mentorship','Within 1–2 months','Friend / College Group'),(50,'oyeitssachin045@gmail.com','Sachin patel','9507728747','Goel institute of technology and management ','College Student (1st–2nd Year)','Completely new','HTML / CSS','No guidance / mentorship','Within 1–2 months','Friend / College Group'),(51,'salupandey143@gmail.com','Ankita pandey','7521042419','Goel Institute of technology and management','College Student (3rd–4th Year)','Beginner (Basics of HTML/CSS/JS)','HTML / CSS','Confused about roadmap','Immediately','Friend / College Group'),(52,'surajsinghsft@gmail.com','Suraj kushwaha ','7235025629','Goel institute of technology and management lucknow ','College Student (3rd–4th Year)','Intermediate (JS / React basics)','HTML / CSS, JavaScript, React, Node.js, MongoDB, None (Beginner)','No guidance / mentorship','Immediately','Instagram'),(53,'puneetprajapati9936@gmail.com','Puneet Prajapati ','9936344869','Goel institute of technology and management ','College Student (3rd–4th Year)','Already working on projects','HTML / CSS, JavaScript, React, Node.js, MongoDB, Next js','No guidance / mentorship','Immediately','Friend / College Group'),(54,'alokdwivedi0707@gmail.com','ALOK KUMAR DWIVEDI','8922092438','GITM','College Student (3rd–4th Year)','Learning MERN','HTML / CSS, React, MongoDB','Lack of backend knowledge','Immediately','Friend / College Group'),(55,'harshitt610@gmail.com','Harshit Tiwari ','7080145353','GITM','Fresher / Graduate','Learning MERN','HTML / CSS, JavaScript, React, Node.js, MongoDB','Fear of AI replacing jobs','Just exploring','Friend / College Group'),(56,'anuragp1107@gmail.com','Anurag Gupta ','8573859718','Goel institute of technology and management lucknow ','College Student (1st–2nd Year)','Beginner (Basics of HTML/CSS/JS)','HTML / CSS','No guidance / mentorship','Within 1–2 months','Friend / College Group'),(57,'yashthanhe@gmail.com','Yash Srivastav ','8931843295','GITM lucknow ','College Student (1st–2nd Year)','Beginner (Basics of HTML/CSS/JS)','HTML / CSS','No guidance / mentorship','Immediately','Friend / College Group'),(58,'akhilverma9580@gmail.com','Akhil Verma ','9580406885','Goel institute of technology and management ','College Student (3rd–4th Year)','Beginner (Basics of HTML/CSS/JS)','HTML / CSS, JavaScript','Confused about roadmap','Just exploring','Friend / College Group'),(59,'srashtiyashirastogi@gmail.com','Srashti Rastogi','6389670256','Goel Institute of Technology and Management','College Student (3rd–4th Year)','Intermediate (JS / React basics)','HTML / CSS, JavaScript, React, Node.js','Learning but not job-ready','Within 1–2 months','Friend / College Group'),(60,'thakuramansingh2964@gmail.com','Aman Singh ','6390805657','GITM Lucknow ','College Student (1st–2nd Year)','Beginner (Basics of HTML/CSS/JS)','HTML / CSS','Confused about roadmap','Within 1–2 months','YouTube'),(61,'svsuraj9598@gmail.com','Suraj Verma','9598553202','Goel Institute of technology and management','College Student (3rd–4th Year)','Learning MERN','HTML / CSS, JavaScript, React, Node.js, MongoDB','Learning but not job-ready','Within 1–2 months','Friend / College Group'),(62,'kprafullit@gmail.com','Prafullit Yadav ','6306953279','Goel Institute of Technology and Management ','College Student (1st–2nd Year)','Intermediate (JS / React basics)','None (Beginner)','No guidance / mentorship','Within 1–2 months','Friend / College Group'),(63,'digvijayt833@gmail.com','Digvijay Tiwari ','6307116156','Gitm','College Student (1st–2nd Year)','Beginner (Basics of HTML/CSS/JS)','HTML / CSS, ','Confused about roadmap','Just exploring','Friend / College Group'),(64,'senghreya2004@gmail.com','Riya singh','7307370757','GITM','College Student (1st–2nd Year)','Completely new','None (Beginner)','Confused about roadmap','Immediately','Friend / College Group'),(65,'mantrapandey0@gmail.com','Mantra Pandey ','06387386052','Goel institute of technology and management ','College Student (1st–2nd Year)','Intermediate (JS / React basics)','HTML / CSS, JavaScript','No guidance / mentorship','After college exams','Friend / College Group'),(66,'devendrasahud89@gmail.com','Devendra Kumar sahu ','7985738304','Goel institute of technology and management ','College Student (1st–2nd Year)','Beginner (Basics of HTML/CSS/JS)','HTML / CSS','No guidance / mentorship','Immediately','Friend / College Group'),(67,'tripathianubhav873@gmail.com','Anubhav Tripathi ','7068825588','GITM lucknow ','College Student (1st–2nd Year)','Beginner (Basics of HTML/CSS/JS)','HTML / CSS','Confused about roadmap','Immediately','Friend / College Group'),(68,'av764417@gmail.com','Adarsh Verma ','9580844187','Goel institute of technology management ','College Student (1st–2nd Year)','Beginner (Basics of HTML/CSS/JS)','HTML / CSS','Confused about roadmap','Immediately','Instagram'),(69,'aniketgupta3625@gmail.com','Aniket Gupta','9219313175','Goel Institute of Technology and Management','College Student (3rd–4th Year)','Learning MERN','HTML / CSS, JavaScript, React, Node.js, MongoDB','Learning but not job-ready','Just exploring','Friend / College Group'),(70,'swatipandeycse85@gmail.com','Swati Pandey','7307478954','GITM','College Student(1st-2nd Year)','Beginner (Basics of HTML/CSS/JS)','none','fear of AI replacing jobs','just exploring',NULL),(71,'roshn5322@gmail.com','Roshan Kumar','8934971780','GITM','College Student(1st-2nd Year)',NULL,NULL,NULL,NULL,NULL),(72,'trivediayush2040@gmail.com','Ayush Trivedi','9125679592','GITM','College Student(1st-2nd Year)',NULL,NULL,NULL,NULL,NULL);
/*!40000 ALTER TABLE `workshop_students` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `workshop_technology`
--

DROP TABLE IF EXISTS `workshop_technology`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `workshop_technology` (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(1000) DEFAULT NULL,
  `workshop_date` timestamp NOT NULL,
  `by` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `workshop_technology`
--

LOCK TABLES `workshop_technology` WRITE;
/*!40000 ALTER TABLE `workshop_technology` DISABLE KEYS */;
INSERT INTO `workshop_technology` VALUES (1,'AI+MERN Workshop','2026-02-10 02:00:00','Durgesh Tiwari');
/*!40000 ALTER TABLE `workshop_technology` ENABLE KEYS */;
UNLOCK TABLES;
SET @@SESSION.SQL_LOG_BIN = @MYSQLDUMP_TEMP_LOG_BIN;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-07-14 14:35:29
