CREATE DATABASE IF NOT EXISTS tutorbuddy CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE tutorbuddy;

CREATE TABLE IF NOT EXISTS users (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email VARCHAR(190) NOT NULL UNIQUE,
  password_hash VARCHAR(255) NOT NULL,
  role ENUM('student','tutor','both','admin') NOT NULL DEFAULT 'student',
  phone VARCHAR(40) NULL,
  whatsapp VARCHAR(40) NULL,
  country VARCHAR(100) NULL,
  city VARCHAR(100) NULL,
  languages TEXT NULL,
  bio TEXT NULL,
  hourly_rate DECIMAL(10,2) NULL,
  subjects TEXT NULL,
  availability TEXT NULL,
  is_active TINYINT(1) NOT NULL DEFAULT 1,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  INDEX idx_users_role_active (role, is_active),
  INDEX idx_users_city (city)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS bookings (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  student_id BIGINT UNSIGNED NOT NULL,
  tutor_id BIGINT UNSIGNED NOT NULL,
  subject VARCHAR(150) NOT NULL,
  session_date DATETIME NOT NULL,
  duration_minutes SMALLINT UNSIGNED NOT NULL,
  message TEXT NULL,
  status ENUM('pending','accepted','declined','cancelled','completed') NOT NULL DEFAULT 'pending',
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_bookings_student FOREIGN KEY (student_id) REFERENCES users(id),
  CONSTRAINT fk_bookings_tutor FOREIGN KEY (tutor_id) REFERENCES users(id),
  INDEX idx_bookings_student (student_id, status),
  INDEX idx_bookings_tutor (tutor_id, status)
) ENGINE=InnoDB;
