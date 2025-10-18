-- Database schema for CRUD application
-- Import this file into your MySQL database using TablePlus or any MySQL client

-- Create database (optional - you can use the existing 'default' database)
-- CREATE DATABASE IF NOT EXISTS `default`;
-- USE `default`;

-- Create the user_tbl table
CREATE TABLE IF NOT EXISTS `user_tbl` (
  `u_id` int(11) NOT NULL AUTO_INCREMENT,
  `u_firstname` varchar(100) NOT NULL,
  `u_lastname` varchar(100) NOT NULL,
  `u_contact` varchar(20) DEFAULT NULL,
  `u_sex` enum('Male','Female') NOT NULL,
  `u_age` int(3) DEFAULT NULL,
  `u_address` text DEFAULT NULL,
  `u_birthdate` date DEFAULT NULL,
  `u_account` enum('Manager','FrontDesk') NOT NULL,
  `u_status` enum('active','inactive') DEFAULT 'active',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`u_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Insert some sample data (optional)
INSERT INTO `user_tbl` (`u_firstname`, `u_lastname`, `u_contact`, `u_sex`, `u_age`, `u_address`, `u_birthdate`, `u_account`, `u_status`) VALUES
('John', 'Doe', '1234567890', 'Male', 30, '123 Main St, City', '1993-01-15', 'Manager', 'active'),
('Jane', 'Smith', '0987654321', 'Female', 25, '456 Oak Ave, Town', '1998-05-20', 'FrontDesk', 'active'),
('Mike', 'Johnson', '5555555555', 'Male', 35, '789 Pine Rd, Village', '1988-12-10', 'Manager', 'active');
