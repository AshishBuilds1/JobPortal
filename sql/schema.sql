-- SQL schema for JobPortal application
-- Run as a user with privileges to create database and tables

CREATE DATABASE IF NOT EXISTS `jobportal` CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `jobportal`;

-- users table
CREATE TABLE IF NOT EXISTS `users` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `name` VARCHAR(150) NOT NULL,
  `email` VARCHAR(150) NOT NULL UNIQUE,
  `password` VARCHAR(255) NOT NULL,
  `qualification` VARCHAR(255),
  `skills` TEXT,
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- company table
CREATE TABLE IF NOT EXISTS `company` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `company_name` VARCHAR(200) NOT NULL,
  `email` VARCHAR(150) NOT NULL UNIQUE,
  `password` VARCHAR(255) NOT NULL,
  `location` VARCHAR(255),
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- jobs table
CREATE TABLE IF NOT EXISTS `jobs` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `title` VARCHAR(255) NOT NULL,
  `description` TEXT,
  `skills` VARCHAR(500),
  `salary` VARCHAR(100),
  `location` VARCHAR(255),
  `company_id` INT NOT NULL,
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (`company_id`) REFERENCES `company`(`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- applications table
CREATE TABLE IF NOT EXISTS `applications` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `job_id` INT NOT NULL,
  `user_email` VARCHAR(150) NOT NULL,
  `status` VARCHAR(50) DEFAULT 'Pending',
  `resume` VARCHAR(500),
  `interview_msg` TEXT,
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (`job_id`) REFERENCES `jobs`(`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Optional indexes
CREATE INDEX IF NOT EXISTS `idx_jobs_company` ON `jobs`(`company_id`);
CREATE INDEX IF NOT EXISTS `idx_applications_job` ON `applications`(`job_id`);
CREATE INDEX IF NOT EXISTS `idx_applications_user_email` ON `applications`(`user_email`);

-- Seed admin (optional) - change password as needed
-- INSERT INTO users (name,email,password,qualification,skills) VALUES ('Admin','admin@example.com','adminpass','', '');
