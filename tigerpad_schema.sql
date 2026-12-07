-- MySQL dump 10.13  Distrib 8.0.44, for macos15 (arm64)
--
-- Host: 127.0.0.1    Database: tigerpad
-- ------------------------------------------------------
-- Server version	9.5.0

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
-- Current Database: `tigerpad`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `tigerpad` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `tigerpad`;

--
-- Table structure for table `academic_programs`
--

DROP TABLE IF EXISTS `academic_programs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `academic_programs` (
  `program_id` int unsigned NOT NULL AUTO_INCREMENT,
  `department_id` int unsigned NOT NULL,
  `name` varchar(150) NOT NULL,
  `program_code` varchar(30) NOT NULL,
  `program_type` varchar(30) NOT NULL,
  `degree_level` varchar(30) NOT NULL,
  `degree_abbreviation` varchar(20) DEFAULT NULL,
  `description` text,
  `catalog_url` varchar(500) DEFAULT NULL,
  `is_active` tinyint unsigned NOT NULL DEFAULT '1',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`program_id`),
  UNIQUE KEY `program_code_UNIQUE` (`program_code`),
  UNIQUE KEY `uq_programs_department_name_type` (`department_id`,`name`,`program_type`,`degree_level`),
  KEY `fk_academic_programs_departments_idx` (`department_id`),
  CONSTRAINT `fk_academic_programs_departments` FOREIGN KEY (`department_id`) REFERENCES `departments` (`department_id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=33 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `ai_request_logs`
--

DROP TABLE IF EXISTS `ai_request_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ai_request_logs` (
  `ai_request_log_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int unsigned DEFAULT NULL,
  `request_id` char(36) NOT NULL,
  `feature_type` varchar(50) NOT NULL,
  `provider_name` varchar(50) NOT NULL DEFAULT 'groq',
  `model_name` varchar(100) DEFAULT NULL,
  `prompt_version` varchar(50) DEFAULT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'pending',
  `input_token_count` int unsigned DEFAULT NULL,
  `output_token_count` int unsigned DEFAULT NULL,
  `latency_ms` int unsigned DEFAULT NULL,
  `estimated_cost_usd` decimal(10,6) unsigned DEFAULT NULL,
  `input_sha256_hash` char(64) DEFAULT NULL,
  `output_sha256_hash` char(64) DEFAULT NULL,
  `safety_flags_json` json DEFAULT NULL,
  `failure_code` varchar(50) DEFAULT NULL,
  `blocked_reason` varchar(500) DEFAULT NULL,
  `started_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `completed_at` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`ai_request_log_id`),
  UNIQUE KEY `request_id_UNIQUE` (`request_id`),
  KEY `idx_ai_request_logs_user_created` (`user_id`,`created_at`),
  KEY `idx_ai_request_logs_status_created` (`status`,`created_at`),
  KEY `idx_ai_request_logs_feature_created` (`feature_type`,`created_at`),
  CONSTRAINT `fk_ai_request_logs_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `audit_logs`
--

DROP TABLE IF EXISTS `audit_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `audit_logs` (
  `audit_log_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int unsigned DEFAULT NULL,
  `event_category` varchar(30) NOT NULL,
  `action` varchar(60) NOT NULL,
  `entity_type` varchar(50) DEFAULT NULL,
  `entity_id` int unsigned DEFAULT NULL,
  `description` varchar(1000) DEFAULT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'success',
  `severity_level` varchar(20) NOT NULL DEFAULT 'info',
  `request_id` char(36) DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` varchar(500) DEFAULT NULL,
  `old_values_json` json DEFAULT NULL,
  `new_values_json` json DEFAULT NULL,
  `occurred_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`audit_log_id`),
  KEY `idx_audit_logs_user_occurred` (`user_id`,`occurred_at`),
  KEY `idx_audit_logs_entity` (`entity_type`,`entity_id`),
  KEY `idx_audit_logs_action_occurred` (`action`,`occurred_at`),
  KEY `idx_audit_logs_request_id` (`request_id`),
  CONSTRAINT `fk_audit_logs_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `auth_tokens`
--

DROP TABLE IF EXISTS `auth_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_tokens` (
  `token_id` int unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int unsigned NOT NULL,
  `token_hash` char(64) NOT NULL,
  `token_type` varchar(30) NOT NULL,
  `expires_at` datetime NOT NULL,
  `used_at` datetime DEFAULT NULL,
  `revoked_at` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`token_id`),
  UNIQUE KEY `token_hash_UNIQUE` (`token_hash`),
  KEY `fk_auth_tokens_user_idx` (`user_id`),
  CONSTRAINT `fk_auth_tokens_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `career_goals`
--

DROP TABLE IF EXISTS `career_goals`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `career_goals` (
  `career_goal_id` int unsigned NOT NULL AUTO_INCREMENT,
  `student_profile_id` int unsigned NOT NULL,
  `career_path_id` int unsigned NOT NULL,
  `goal_type` varchar(20) NOT NULL DEFAULT 'primary',
  `status` varchar(20) NOT NULL DEFAULT 'active',
  `target_date` date DEFAULT NULL,
  `notes` text,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`career_goal_id`),
  UNIQUE KEY `uq_career_goals_student_path` (`student_profile_id`,`career_path_id`),
  KEY `fk_career_goals_career_path_idx` (`career_path_id`),
  CONSTRAINT `fk_career_goals_career_path` FOREIGN KEY (`career_path_id`) REFERENCES `career_paths` (`career_path_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_career_goals_student_profile` FOREIGN KEY (`student_profile_id`) REFERENCES `student_profiles` (`student_profile_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `career_path_programs`
--

DROP TABLE IF EXISTS `career_path_programs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `career_path_programs` (
  `career_path_program_id` int unsigned NOT NULL AUTO_INCREMENT,
  `career_path_id` int unsigned NOT NULL,
  `program_id` int unsigned NOT NULL,
  `relevance_level` varchar(20) NOT NULL DEFAULT 'related',
  `notes` varchar(500) DEFAULT NULL,
  `is_active` tinyint unsigned NOT NULL DEFAULT '1',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`career_path_program_id`),
  UNIQUE KEY `uq_career_path_programs_path_program` (`career_path_id`,`program_id`),
  KEY `fk_career_path_programs_program_idx` (`program_id`),
  CONSTRAINT `fk_career_path_programs_path` FOREIGN KEY (`career_path_id`) REFERENCES `career_paths` (`career_path_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_career_path_programs_program` FOREIGN KEY (`program_id`) REFERENCES `academic_programs` (`program_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=33 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `career_path_skills`
--

DROP TABLE IF EXISTS `career_path_skills`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `career_path_skills` (
  `career_path_skill_id` int unsigned NOT NULL AUTO_INCREMENT,
  `career_path_id` int unsigned NOT NULL,
  `skill_id` int unsigned NOT NULL,
  `importance_level` tinyint unsigned NOT NULL DEFAULT '3',
  `target_proficiency_level` tinyint unsigned NOT NULL DEFAULT '3',
  `is_required` tinyint unsigned NOT NULL DEFAULT '0',
  `notes` varchar(500) DEFAULT NULL,
  `is_active` tinyint unsigned NOT NULL DEFAULT '1',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`career_path_skill_id`),
  UNIQUE KEY `uq_career_path_skills_path_skills` (`career_path_id`,`skill_id`),
  KEY `fk_career_path_skills_skill_idx` (`skill_id`),
  CONSTRAINT `fk_career_path_skills_path` FOREIGN KEY (`career_path_id`) REFERENCES `career_paths` (`career_path_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_career_path_skills_skill` FOREIGN KEY (`skill_id`) REFERENCES `skills` (`skill_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=93 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `career_paths`
--

DROP TABLE IF EXISTS `career_paths`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `career_paths` (
  `career_path_id` int unsigned NOT NULL AUTO_INCREMENT,
  `industry_id` int unsigned NOT NULL,
  `name` varchar(150) NOT NULL,
  `career_path_code` varchar(40) NOT NULL,
  `description` text,
  `typical_education_level` varchar(50) DEFAULT NULL,
  `is_active` tinyint unsigned NOT NULL DEFAULT '1',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`career_path_id`),
  UNIQUE KEY `career_path_code_UNIQUE` (`career_path_code`),
  UNIQUE KEY `uq_career_paths_industry_name` (`industry_id`,`name`),
  CONSTRAINT `fk_career_paths_industry` FOREIGN KEY (`industry_id`) REFERENCES `industries` (`industry_id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=45 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `certifications`
--

DROP TABLE IF EXISTS `certifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `certifications` (
  `certification_id` int unsigned NOT NULL AUTO_INCREMENT,
  `student_profile_id` int unsigned NOT NULL,
  `credential_type` varchar(30) NOT NULL DEFAULT 'certification',
  `name` varchar(200) NOT NULL,
  `issuing_organization` varchar(200) NOT NULL,
  `credential_id` varchar(150) DEFAULT NULL,
  `credential_url` varchar(500) DEFAULT NULL,
  `issue_date` date DEFAULT NULL,
  `expiration_date` date DEFAULT NULL,
  `does_not_expire` tinyint unsigned NOT NULL DEFAULT '0',
  `description` text,
  `is_featured` tinyint unsigned NOT NULL DEFAULT '0',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`certification_id`),
  KEY `fk_certifications_student_profile_idx` (`student_profile_id`),
  CONSTRAINT `fk_certifications_student_profile` FOREIGN KEY (`student_profile_id`) REFERENCES `student_profiles` (`student_profile_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `colleges`
--

DROP TABLE IF EXISTS `colleges`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `colleges` (
  `college_id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  `college_code` varchar(20) NOT NULL,
  `description` text,
  `website_url` varchar(500) DEFAULT NULL,
  `is_active` tinyint unsigned NOT NULL DEFAULT '1',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`college_id`),
  UNIQUE KEY `name_UNIQUE` (`name`),
  UNIQUE KEY `college_code_UNIQUE` (`college_code`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `departments`
--

DROP TABLE IF EXISTS `departments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `departments` (
  `department_id` int unsigned NOT NULL AUTO_INCREMENT,
  `college_id` int unsigned NOT NULL,
  `name` varchar(150) NOT NULL,
  `department_code` varchar(20) NOT NULL,
  `description` varchar(45) DEFAULT NULL,
  `website_url` varchar(500) DEFAULT NULL,
  `is_active` tinyint unsigned NOT NULL DEFAULT '1',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`department_id`),
  UNIQUE KEY `department_code_UNIQUE` (`department_code`),
  UNIQUE KEY `uq_departments_college_name` (`college_id`,`name`),
  KEY `fk_departments_colleges_idx` (`college_id`),
  CONSTRAINT `fk_departments_colleges` FOREIGN KEY (`college_id`) REFERENCES `colleges` (`college_id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `experiences`
--

DROP TABLE IF EXISTS `experiences`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `experiences` (
  `experience_id` int unsigned NOT NULL AUTO_INCREMENT,
  `student_profile_id` int unsigned NOT NULL,
  `experience_type` varchar(30) NOT NULL,
  `organization_name` varchar(150) NOT NULL,
  `position_title` varchar(150) NOT NULL,
  `location` varchar(150) DEFAULT NULL,
  `start_date` date NOT NULL,
  `end_date` date DEFAULT NULL,
  `is_current` tinyint unsigned NOT NULL DEFAULT '0',
  `description` text,
  `is_featured` tinyint unsigned NOT NULL DEFAULT '0',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`experience_id`),
  KEY `fk_experiences_student_profile_idx` (`student_profile_id`),
  CONSTRAINT `fk_experiences_student_profile` FOREIGN KEY (`student_profile_id`) REFERENCES `student_profiles` (`student_profile_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `faculty_profiles`
--

DROP TABLE IF EXISTS `faculty_profiles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `faculty_profiles` (
  `faculty_profile_id` int unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int unsigned DEFAULT NULL,
  `department_id` int unsigned DEFAULT NULL,
  `job_title` varchar(100) DEFAULT NULL,
  `office_location` varchar(100) DEFAULT NULL,
  `phone_number` varchar(25) DEFAULT NULL,
  `bio` text,
  `linkedin_url` varchar(500) DEFAULT NULL,
  `can_review_students` tinyint unsigned NOT NULL DEFAULT '0',
  `is_profile_complete` tinyint unsigned NOT NULL DEFAULT '0',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`faculty_profile_id`),
  UNIQUE KEY `user_id_UNIQUE` (`user_id`),
  KEY `fk_faculty_profiles_department_idx` (`department_id`),
  CONSTRAINT `fk_faculty_profiles_department` FOREIGN KEY (`department_id`) REFERENCES `departments` (`department_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_faculty_profiles_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `faculty_program_access`
--

DROP TABLE IF EXISTS `faculty_program_access`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `faculty_program_access` (
  `faculty_program_access_id` int unsigned NOT NULL AUTO_INCREMENT,
  `faculty_profile_id` int unsigned NOT NULL,
  `program_id` int unsigned NOT NULL,
  `access_level` varchar(20) NOT NULL DEFAULT 'viewer',
  `expires_at` datetime DEFAULT NULL,
  `is_active` tinyint unsigned NOT NULL DEFAULT '1',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`faculty_program_access_id`),
  UNIQUE KEY `uq_faculty_program_access_faculty_program` (`faculty_profile_id`,`program_id`),
  KEY `fk_faculty_program_access_program_idx` (`program_id`),
  CONSTRAINT `fk_faculty_program_access_faculty` FOREIGN KEY (`faculty_profile_id`) REFERENCES `faculty_profiles` (`faculty_profile_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_faculty_program_access_program` FOREIGN KEY (`program_id`) REFERENCES `academic_programs` (`program_id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `industries`
--

DROP TABLE IF EXISTS `industries`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `industries` (
  `industry_id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  `industry_code` varchar(30) NOT NULL,
  `description` text,
  `is_active` tinyint unsigned NOT NULL DEFAULT '1',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`industry_id`),
  UNIQUE KEY `name_UNIQUE` (`name`),
  UNIQUE KEY `industry_code_UNIQUE` (`industry_code`)
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `interview_responses`
--

DROP TABLE IF EXISTS `interview_responses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `interview_responses` (
  `interview_response_id` int unsigned NOT NULL AUTO_INCREMENT,
  `interview_session_id` int unsigned NOT NULL,
  `question_number` smallint unsigned NOT NULL,
  `question_type` varchar(40) NOT NULL,
  `question_text` text NOT NULL,
  `evaluation_criteria_json` json DEFAULT NULL,
  `student_response` text,
  `response_score` decimal(5,2) unsigned DEFAULT NULL,
  `feedback` text,
  `strengths_json` json DEFAULT NULL,
  `improvements_json` json DEFAULT NULL,
  `is_follow_up` tinyint unsigned NOT NULL DEFAULT '0',
  `response_duration_seconds` int unsigned DEFAULT '0',
  `asked_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `answered_at` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`interview_response_id`),
  UNIQUE KEY `uq_interview_responses_session_question` (`interview_session_id`,`question_number`),
  CONSTRAINT `fk_interview_responses_session` FOREIGN KEY (`interview_session_id`) REFERENCES `interview_sessions` (`interview_session_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `interview_sessions`
--

DROP TABLE IF EXISTS `interview_sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `interview_sessions` (
  `interview_session_id` int unsigned NOT NULL AUTO_INCREMENT,
  `student_profile_id` int unsigned NOT NULL,
  `career_path_id` int unsigned DEFAULT NULL,
  `resume_id` int unsigned DEFAULT NULL,
  `title` varchar(200) NOT NULL,
  `interview_type` varchar(30) NOT NULL DEFAULT 'behavioral',
  `difficulty_level` varchar(20) NOT NULL DEFAULT 'beginner',
  `status` varchar(20) NOT NULL DEFAULT 'created',
  `question_count` smallint unsigned NOT NULL DEFAULT '5',
  `settings_json` json DEFAULT NULL,
  `overall_score` decimal(5,2) unsigned DEFAULT NULL,
  `feedback_summary` text,
  `model_name` varchar(100) DEFAULT NULL,
  `prompt_version` varchar(50) DEFAULT NULL,
  `duration_seconds` int unsigned DEFAULT NULL,
  `started_at` datetime DEFAULT NULL,
  `completed_at` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`interview_session_id`),
  KEY `fk_interview_sessions_student_profile_idx` (`student_profile_id`),
  KEY `fk_interview_sessions_career_path_idx` (`career_path_id`),
  KEY `fk_interview_sessions_resume_idx` (`resume_id`),
  KEY `idx_interview_sessions_status` (`status`),
  CONSTRAINT `fk_interview_sessions_career_path` FOREIGN KEY (`career_path_id`) REFERENCES `career_paths` (`career_path_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_interview_sessions_resume` FOREIGN KEY (`resume_id`) REFERENCES `resumes` (`resume_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_interview_sessions_student_profile` FOREIGN KEY (`student_profile_id`) REFERENCES `student_profiles` (`student_profile_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `notifications`
--

DROP TABLE IF EXISTS `notifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `notifications` (
  `notification_id` int unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int unsigned NOT NULL,
  `notification_type` varchar(40) NOT NULL,
  `title` varchar(200) NOT NULL,
  `message` text NOT NULL,
  `action_url` varchar(500) DEFAULT NULL,
  `related_entity_type` varchar(40) DEFAULT NULL,
  `related_entity_id` int unsigned DEFAULT NULL,
  `priority_level` tinyint unsigned NOT NULL DEFAULT '3',
  `delivery_channel` varchar(20) NOT NULL DEFAULT 'in_app',
  `delivery_status` varchar(20) NOT NULL DEFAULT 'pending',
  `is_read` tinyint unsigned NOT NULL DEFAULT '0',
  `read_at` datetime DEFAULT NULL,
  `scheduled_for` datetime DEFAULT NULL,
  `sent_at` datetime DEFAULT NULL,
  `expires_at` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`notification_id`),
  KEY `idx_notifications_user_read_created` (`user_id`,`is_read`,`created_at`),
  KEY `idx_notifications_delivery_scheduled` (`delivery_status`,`scheduled_for`),
  CONSTRAINT `fk_notifications_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `progress_events`
--

DROP TABLE IF EXISTS `progress_events`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `progress_events` (
  `progress_event_id` int unsigned NOT NULL AUTO_INCREMENT,
  `student_profile_id` int unsigned NOT NULL,
  `career_path_id` int unsigned DEFAULT NULL,
  `event_type` varchar(50) NOT NULL,
  `title` varchar(200) NOT NULL,
  `description` text,
  `related_entity_type` varchar(40) DEFAULT NULL,
  `related_entity_id` int unsigned DEFAULT NULL,
  `event_data_json` json DEFAULT NULL,
  `source_type` varchar(20) NOT NULL DEFAULT 'system',
  `is_visible_to_student` tinyint unsigned NOT NULL DEFAULT '1',
  `occurred_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`progress_event_id`),
  KEY `idx_progress_events_student_occurred` (`student_profile_id`,`occurred_at`),
  KEY `fk_progress_events_career_path_idx` (`career_path_id`),
  KEY `idx_progress_events_event_type` (`event_type`),
  CONSTRAINT `fk_progress_events_career_path` FOREIGN KEY (`career_path_id`) REFERENCES `career_paths` (`career_path_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_progress_events_student_profile` FOREIGN KEY (`student_profile_id`) REFERENCES `student_profiles` (`student_profile_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `projects`
--

DROP TABLE IF EXISTS `projects`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `projects` (
  `project_id` int unsigned NOT NULL AUTO_INCREMENT,
  `student_profile_id` int unsigned NOT NULL,
  `project_type` varchar(30) NOT NULL,
  `title` varchar(200) NOT NULL,
  `role_title` varchar(150) DEFAULT NULL,
  `organization_name` varchar(150) DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `is_current` tinyint unsigned NOT NULL DEFAULT '0',
  `description` text,
  `outcome` text,
  `project_url` varchar(500) DEFAULT NULL,
  `team_size` smallint unsigned DEFAULT NULL,
  `is_featured` tinyint unsigned NOT NULL DEFAULT '0',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`project_id`),
  KEY `fk_projects_student_profiles_idx` (`student_profile_id`),
  CONSTRAINT `fk_projects_student_profiles` FOREIGN KEY (`student_profile_id`) REFERENCES `student_profiles` (`student_profile_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `readiness_scores`
--

DROP TABLE IF EXISTS `readiness_scores`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `readiness_scores` (
  `readiness_score_id` int unsigned NOT NULL AUTO_INCREMENT,
  `student_profile_id` int unsigned NOT NULL,
  `career_path_id` int unsigned NOT NULL,
  `resume_analysis_id` int unsigned DEFAULT NULL,
  `overall_score` decimal(5,2) unsigned NOT NULL,
  `academic_score` decimal(5,2) unsigned NOT NULL,
  `skill_score` decimal(5,2) unsigned NOT NULL,
  `experience_score` decimal(5,2) unsigned NOT NULL,
  `project_score` decimal(5,2) unsigned NOT NULL,
  `certification_score` decimal(5,2) unsigned NOT NULL,
  `resume_score` decimal(5,2) unsigned NOT NULL,
  `calculation_version` varchar(30) NOT NULL,
  `weights_json` json NOT NULL,
  `score_details_json` json DEFAULT NULL,
  `profile_snapshot_hash` char(64) NOT NULL,
  `is_current` tinyint unsigned NOT NULL DEFAULT '1',
  `calculated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`readiness_score_id`),
  KEY `fk_readiness_scores_student_profile_idx` (`student_profile_id`),
  KEY `fk_readiness_scores_career_path_idx` (`career_path_id`),
  KEY `fk_readiness_scores_resume_analysis_idx` (`resume_analysis_id`),
  CONSTRAINT `fk_readiness_scores_career_path` FOREIGN KEY (`career_path_id`) REFERENCES `career_paths` (`career_path_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_readiness_scores_resume_analysis` FOREIGN KEY (`resume_analysis_id`) REFERENCES `resume_analysis` (`resume_analysis_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_readiness_scores_student_profile` FOREIGN KEY (`student_profile_id`) REFERENCES `student_profiles` (`student_profile_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `recommendations`
--

DROP TABLE IF EXISTS `recommendations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `recommendations` (
  `recommendation_id` int unsigned NOT NULL AUTO_INCREMENT,
  `student_profile_id` int unsigned NOT NULL,
  `career_path_id` int unsigned DEFAULT NULL,
  `readiness_score_id` int unsigned DEFAULT NULL,
  `skill_gap_id` int unsigned DEFAULT NULL,
  `recommendation_type` varchar(40) NOT NULL,
  `title` varchar(200) NOT NULL,
  `description` text NOT NULL,
  `action_text` varchar(500) DEFAULT NULL,
  `action_url` varchar(500) DEFAULT NULL,
  `priority_level` tinyint unsigned NOT NULL DEFAULT '3',
  `source_type` varchar(20) NOT NULL DEFAULT 'rules',
  `status` varchar(20) NOT NULL DEFAULT 'active',
  `due_date` date DEFAULT NULL,
  `completed_at` datetime DEFAULT NULL,
  `dismissed_at` datetime DEFAULT NULL,
  `expired_at` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`recommendation_id`),
  KEY `fk_recommendations_student_profile_idx` (`student_profile_id`),
  KEY `fk_recommendations_career_path_idx` (`career_path_id`),
  KEY `fk_recommendations_readiness_score_idx` (`readiness_score_id`),
  KEY `fk_recommendations_skill_gap_idx` (`skill_gap_id`),
  KEY `idx_recommendations_status_priority` (`status`,`priority_level`),
  CONSTRAINT `fk_recommendations_career_path` FOREIGN KEY (`career_path_id`) REFERENCES `career_paths` (`career_path_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_recommendations_readiness_score` FOREIGN KEY (`readiness_score_id`) REFERENCES `readiness_scores` (`readiness_score_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_recommendations_skill_gap` FOREIGN KEY (`skill_gap_id`) REFERENCES `skill_gaps` (`skill_gap_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_recommendations_student_profile` FOREIGN KEY (`student_profile_id`) REFERENCES `student_profiles` (`student_profile_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `resource_programs`
--

DROP TABLE IF EXISTS `resource_programs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `resource_programs` (
  `resource_program_id` int unsigned NOT NULL AUTO_INCREMENT,
  `resource_id` int unsigned NOT NULL,
  `program_id` int unsigned NOT NULL,
  `relevance_level` varchar(20) NOT NULL DEFAULT 'related',
  `notes` varchar(500) DEFAULT NULL,
  `is_active` tinyint unsigned NOT NULL DEFAULT '1',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`resource_program_id`),
  UNIQUE KEY `uq_resource_programs_resource_program` (`resource_id`,`program_id`),
  KEY `fk_resource_programs_program_idx` (`program_id`),
  CONSTRAINT `fk_resource_programs_program` FOREIGN KEY (`program_id`) REFERENCES `academic_programs` (`program_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_resource_programs_resource` FOREIGN KEY (`resource_id`) REFERENCES `resources` (`resource_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `resources`
--

DROP TABLE IF EXISTS `resources`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `resources` (
  `resource_id` int unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(200) NOT NULL,
  `resource_type` varchar(40) NOT NULL,
  `description` text NOT NULL,
  `provider_name` varchar(200) DEFAULT NULL,
  `resource_url` varchar(500) DEFAULT NULL,
  `location` varchar(200) DEFAULT NULL,
  `contact_email` varchar(255) DEFAULT NULL,
  `delivery_method` varchar(20) NOT NULL DEFAULT 'online',
  `audience_type` varchar(30) NOT NULL DEFAULT 'all_students',
  `eligibility_notes` text,
  `starts_at` datetime DEFAULT NULL,
  `ends_at` datetime DEFAULT NULL,
  `is_jsu_resource` tinyint unsigned NOT NULL DEFAULT '1',
  `is_active` tinyint unsigned NOT NULL DEFAULT '1',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`resource_id`),
  KEY `idx_resources_type_active` (`resource_type`,`is_active`),
  KEY `idx_resources_jsu_active` (`is_jsu_resource`,`is_active`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `resume_analysis`
--

DROP TABLE IF EXISTS `resume_analysis`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `resume_analysis` (
  `resume_analysis_id` int unsigned NOT NULL AUTO_INCREMENT,
  `resume_id` int unsigned NOT NULL,
  `career_path_id` int unsigned DEFAULT NULL,
  `analysis_status` varchar(20) NOT NULL DEFAULT 'pending',
  `analysis_method` varchar(20) NOT NULL DEFAULT 'hybrid',
  `overall_score` decimal(5,2) unsigned DEFAULT NULL,
  `content_score` decimal(5,2) unsigned DEFAULT NULL,
  `format_score` decimal(5,2) unsigned DEFAULT NULL,
  `impact_score` decimal(5,2) unsigned DEFAULT NULL,
  `career_alignment_score` decimal(5,2) unsigned DEFAULT NULL,
  `summary` text,
  `strengths_json` json DEFAULT NULL,
  `improvements_json` json DEFAULT NULL,
  `section_feedback_json` json DEFAULT NULL,
  `model_name` varchar(100) DEFAULT NULL,
  `prompt_version` varchar(50) DEFAULT NULL,
  `input_sha256_hash` char(64) NOT NULL,
  `error_message` varchar(1000) DEFAULT NULL,
  `started_at` datetime DEFAULT NULL,
  `completed_at` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`resume_analysis_id`),
  KEY `fk_resume_analyses_resume_idx` (`resume_id`),
  KEY `fk_resume_analyses_career_path_idx` (`career_path_id`),
  KEY `idx_resume_analyses_status` (`analysis_status`),
  CONSTRAINT `fk_resume_analyses_career_path` FOREIGN KEY (`career_path_id`) REFERENCES `career_paths` (`career_path_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_resume_analyses_resume` FOREIGN KEY (`resume_id`) REFERENCES `resumes` (`resume_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `resumes`
--

DROP TABLE IF EXISTS `resumes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `resumes` (
  `resume_id` int unsigned NOT NULL AUTO_INCREMENT,
  `student_profile_id` int unsigned NOT NULL,
  `career_path_id` int unsigned DEFAULT NULL,
  `title` varchar(150) NOT NULL,
  `resume_type` varchar(30) NOT NULL DEFAULT 'general',
  `source_type` varchar(20) NOT NULL DEFAULT 'generated',
  `template_name` varchar(100) DEFAULT NULL,
  `content_json` json DEFAULT NULL,
  `original_file_name` varchar(255) DEFAULT NULL,
  `storage_key` varchar(500) DEFAULT NULL,
  `file_extension` varchar(10) DEFAULT NULL,
  `mime_type` varchar(100) DEFAULT NULL,
  `file_size_bytes` bigint unsigned DEFAULT NULL,
  `sha256_hash` char(64) DEFAULT NULL,
  `scan_status` varchar(20) NOT NULL DEFAULT 'not_required',
  `version_number` smallint unsigned NOT NULL DEFAULT '1',
  `is_primary` tinyint unsigned NOT NULL DEFAULT '0',
  `is_active` tinyint unsigned NOT NULL DEFAULT '1',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`resume_id`),
  UNIQUE KEY `storage_key_UNIQUE` (`storage_key`),
  KEY `fk_resumes_student_profile_idx` (`student_profile_id`),
  KEY `fk_resumes_career_path_idx` (`career_path_id`),
  CONSTRAINT `fk_resumes_career_path` FOREIGN KEY (`career_path_id`) REFERENCES `career_paths` (`career_path_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_resumes_student_profile` FOREIGN KEY (`student_profile_id`) REFERENCES `student_profiles` (`student_profile_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `roles`
--

DROP TABLE IF EXISTS `roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `roles` (
  `role_id` tinyint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(30) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`role_id`),
  UNIQUE KEY `name_UNIQUE` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `skill_gaps`
--

DROP TABLE IF EXISTS `skill_gaps`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `skill_gaps` (
  `skill_gap_id` int unsigned NOT NULL AUTO_INCREMENT,
  `readiness_score_id` int unsigned NOT NULL,
  `career_path_skill_id` int unsigned NOT NULL,
  `student_skill_id` int unsigned DEFAULT NULL,
  `current_proficiency_level` tinyint unsigned NOT NULL DEFAULT '0',
  `target_proficiency_level` tinyint unsigned NOT NULL,
  `importance_level` tinyint unsigned NOT NULL,
  `gap_size` tinyint unsigned NOT NULL,
  `priority_score` decimal(5,2) unsigned NOT NULL,
  `gap_status` varchar(20) NOT NULL DEFAULT 'open',
  `recommend_action` text,
  `resolved_at` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`skill_gap_id`),
  UNIQUE KEY `uq_skill_gaps_readiness_path_skill` (`readiness_score_id`,`career_path_skill_id`),
  KEY `fk_skill_gaps_career_path_skill_idx` (`career_path_skill_id`),
  KEY `fk_skill_gaps_student_skill_idx` (`student_skill_id`),
  CONSTRAINT `fk_skill_gaps_career_path_skill` FOREIGN KEY (`career_path_skill_id`) REFERENCES `career_path_skills` (`career_path_skill_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_skill_gaps_readiness_score` FOREIGN KEY (`readiness_score_id`) REFERENCES `readiness_scores` (`readiness_score_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_skill_gaps_student_skill` FOREIGN KEY (`student_skill_id`) REFERENCES `student_skills` (`student_skill_id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `skills`
--

DROP TABLE IF EXISTS `skills`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `skills` (
  `skill_id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  `skill_code` varchar(40) NOT NULL,
  `category` varchar(50) NOT NULL,
  `description` text,
  `is_active` tinyint unsigned NOT NULL DEFAULT '1',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`skill_id`),
  UNIQUE KEY `name_UNIQUE` (`name`),
  UNIQUE KEY `skill_code_UNIQUE` (`skill_code`)
) ENGINE=InnoDB AUTO_INCREMENT=75 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `student_profiles`
--

DROP TABLE IF EXISTS `student_profiles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `student_profiles` (
  `student_profile_id` int unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int unsigned NOT NULL,
  `preferred_name` varchar(100) DEFAULT NULL,
  `academic_level` varchar(30) DEFAULT NULL,
  `expected_graduation_date` date DEFAULT NULL,
  `gpa` decimal(3,2) DEFAULT NULL,
  `professional_headline` varchar(255) DEFAULT NULL,
  `bio` text,
  `linkedin_url` varchar(500) DEFAULT NULL,
  `portfolio_url` varchar(500) DEFAULT NULL,
  `profile_visibility` varchar(20) NOT NULL DEFAULT 'private',
  `is_profile_complete` tinyint unsigned NOT NULL DEFAULT '0',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`student_profile_id`),
  UNIQUE KEY `user_id_UNIQUE` (`user_id`),
  CONSTRAINT `fk_student_profiles_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `student_programs`
--

DROP TABLE IF EXISTS `student_programs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `student_programs` (
  `student_program_id` int unsigned NOT NULL AUTO_INCREMENT,
  `student_profile_id` int unsigned NOT NULL,
  `program_id` int unsigned NOT NULL,
  `is_primary` tinyint unsigned NOT NULL DEFAULT '0',
  `status` varchar(20) NOT NULL DEFAULT 'active',
  `start_date` date DEFAULT NULL,
  `completion_date` date DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`student_program_id`),
  UNIQUE KEY `uq_student_programs_student_program` (`student_profile_id`,`program_id`),
  KEY `fk_student_programs_program_idx` (`program_id`),
  CONSTRAINT `fk_student_programs_program` FOREIGN KEY (`program_id`) REFERENCES `academic_programs` (`program_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_student_programs_student_profile` FOREIGN KEY (`student_profile_id`) REFERENCES `student_profiles` (`student_profile_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `student_skills`
--

DROP TABLE IF EXISTS `student_skills`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `student_skills` (
  `student_skill_id` int unsigned NOT NULL AUTO_INCREMENT,
  `student_profile_id` int unsigned NOT NULL,
  `skill_id` int unsigned NOT NULL,
  `proficiency_level` tinyint unsigned NOT NULL DEFAULT '1',
  `years_experience` decimal(4,1) unsigned DEFAULT NULL,
  `verification_status` varchar(20) NOT NULL DEFAULT 'self_reported',
  `evidence_description` varchar(500) DEFAULT NULL,
  `evidence_url` varchar(500) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`student_skill_id`),
  UNIQUE KEY `uq_student_skills_student_skill` (`student_profile_id`,`skill_id`),
  KEY `fk_student_skills_skill_idx` (`skill_id`),
  CONSTRAINT `fk_student_skills_skill` FOREIGN KEY (`skill_id`) REFERENCES `skills` (`skill_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_student_skills_student_profile` FOREIGN KEY (`student_profile_id`) REFERENCES `student_profiles` (`student_profile_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `user_id` int unsigned NOT NULL AUTO_INCREMENT,
  `role_id` tinyint unsigned NOT NULL,
  `jsu_email` varchar(255) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `first_name` varchar(100) NOT NULL,
  `last_name` varchar(100) NOT NULL,
  `is_active` tinyint unsigned NOT NULL DEFAULT '1',
  `failed_login_attempts` smallint unsigned NOT NULL DEFAULT '0',
  `locked_until` datetime DEFAULT NULL,
  `email_verified_at` datetime DEFAULT NULL,
  `last_login_at` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `jsu_email_UNIQUE` (`jsu_email`),
  KEY `fk_users_roles_idx` (`role_id`),
  CONSTRAINT `fk_users_role` FOREIGN KEY (`role_id`) REFERENCES `roles` (`role_id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-10-22 21:05:00
