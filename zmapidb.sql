-- phpMyAdmin SQL Dump
-- version 5.2.1deb3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 01, 2025 at 04:53 AM
-- Server version: 8.0.42-0ubuntu0.24.10.1
-- PHP Version: 8.3.11

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `zmapidb`
--

-- --------------------------------------------------------

--
-- Table structure for table `animal_partnerships`
--

CREATE TABLE `animal_partnerships` (
  `id` bigint UNSIGNED NOT NULL,
  `orgname` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `orgtype` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `focus` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `website` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `street` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `city` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `state` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `zipcode` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `mission` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `countrycode` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `prefcontact` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `discount` tinyint(1) NOT NULL DEFAULT '0',
  `support` tinyint(1) NOT NULL DEFAULT '0',
  `campaign` tinyint(1) NOT NULL DEFAULT '0',
  `donation` tinyint(1) NOT NULL DEFAULT '0',
  `volunteer` tinyint(1) NOT NULL DEFAULT '0',
  `other` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `supportmission` text COLLATE utf8mb4_unicode_ci,
  `statusproof` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `concent` tinyint(1) NOT NULL DEFAULT '0',
  `terms` tinyint(1) NOT NULL DEFAULT '0',
  `updates` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `animal_worker_registrations`
--

CREATE TABLE `animal_worker_registrations` (
  `id` bigint UNSIGNED NOT NULL,
  `fname` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `countrycode` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `dob` date NOT NULL,
  `statusproof` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `orgname` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `jobtitle` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `street` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `apprt` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `city` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `state` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `zipcode` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `concent` tinyint(1) NOT NULL DEFAULT '0',
  `terms` tinyint(1) NOT NULL DEFAULT '0',
  `updates` tinyint(1) NOT NULL DEFAULT '0',
  `family_members` json DEFAULT NULL,
  `rawjson` json DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `become_affiliate_forms`
--

CREATE TABLE `become_affiliate_forms` (
  `id` bigint UNSIGNED NOT NULL,
  `company_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `business_type` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `job` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `countrycode` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `street` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `city` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `state` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `zip` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `years_in_business` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `monthly_sales` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `estimated_monthly_purchase` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `business_types` json DEFAULT NULL,
  `sale_other_carriers` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `plan_to_sell` json DEFAULT NULL,
  `bank_transfer` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `billing_contact` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `billing_email` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `preferred_shipping_method` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `agree_eligibility` tinyint(1) NOT NULL DEFAULT '0',
  `agree_terms` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `become_retailer_forms`
--

CREATE TABLE `become_retailer_forms` (
  `id` bigint UNSIGNED NOT NULL,
  `companyName` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `website` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `job` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `countrycode` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `street` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `city` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `state` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `zip` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `businessTypes` json DEFAULT NULL,
  `marketingChannels` json DEFAULT NULL,
  `planToPromotes` json DEFAULT NULL,
  `monthlyTraffic` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `promotoBrands` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `monthlyActivations` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `agreeEligibility` tinyint(1) NOT NULL DEFAULT '0',
  `agreeTerms` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `black_friday_form_submissions`
--

CREATE TABLE `black_friday_form_submissions` (
  `id` bigint UNSIGNED NOT NULL,
  `first_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `company` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `message` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `black_friday_form_submissions`
--

INSERT INTO `black_friday_form_submissions` (`id`, `first_name`, `last_name`, `email`, `company`, `phone`, `message`, `created_at`, `updated_at`) VALUES
(1, 'Anowar', 'Sadat', 'anowar.euronox@gmail.com', 'Zoiko Group', '878798767888', 'hi', '2025-11-19 12:24:49', '2025-11-19 12:24:49');

-- --------------------------------------------------------

--
-- Table structure for table `bqorders`
--

CREATE TABLE `bqorders` (
  `id` bigint UNSIGNED NOT NULL,
  `billing_address` json DEFAULT NULL,
  `shipping_address` json DEFAULT NULL,
  `shipping_option` json DEFAULT NULL,
  `card_address` json DEFAULT NULL,
  `card_details` json DEFAULT NULL,
  `cart` json DEFAULT NULL,
  `totals` json DEFAULT NULL,
  `raw_data` longtext COLLATE utf8mb4_unicode_ci,
  `coupon` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `agreed_to_terms` tinyint(1) NOT NULL DEFAULT '0',
  `payment_type_id` bigint UNSIGNED DEFAULT NULL,
  `payment_method_id` bigint UNSIGNED DEFAULT NULL,
  `subscriber_id` bigint UNSIGNED DEFAULT NULL,
  `address_id` bigint UNSIGNED DEFAULT NULL,
  `address_attributes` json DEFAULT NULL,
  `service_address_id` bigint UNSIGNED DEFAULT NULL,
  `shipping_address_id` bigint UNSIGNED DEFAULT NULL,
  `line_id` bigint UNSIGNED DEFAULT NULL,
  `bequick_order_id` bigint UNSIGNED DEFAULT NULL,
  `bequick_order_amount` decimal(10,2) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `bqorders`
--

INSERT INTO `bqorders` (`id`, `billing_address`, `shipping_address`, `shipping_option`, `card_address`, `card_details`, `cart`, `totals`, `raw_data`, `coupon`, `agreed_to_terms`, `payment_type_id`, `payment_method_id`, `subscriber_id`, `address_id`, `address_attributes`, `service_address_id`, `shipping_address_id`, `line_id`, `bequick_order_id`, `bequick_order_amount`, `created_at`, `updated_at`) VALUES
(5, '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"email\": \"anowar.euronoxx@gmail.com\", \"phone\": \"7438848851\", \"state\": \"FL\", \"region\": \"United States (US)\", \"street\": \"4566 TAHOE CIR\", \"lastName\": \"McDuffie\", \"firstName\": \"Kessna\", \"companyName\": null, \"houseNumber\": \"Tahoe Circle\"}', '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"email\": \"skm4@abc.com\", \"phone\": \"7438848851\", \"state\": \"FL\", \"region\": \"United States (US)\", \"street\": \"4566 TAHOE CIR\", \"lastName\": \"McDuffie\", \"firstName\": \"Kessna\", \"companyName\": null, \"houseNumber\": \"Tahoe Circle\"}', NULL, '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"phone\": \"7438848851\", \"state\": \"FL\", \"region\": \"United States (US)\", \"street\": \"4566 TAHOE CIR\", \"lastName\": \"McDuffie\", \"firstName\": \"Kessna\"}', '{\"cvc\": \"876\", \"expiry\": \"01/30\", \"cardNumber\": \"5348600116405256\"}', '[{\"planId\": 3, \"line_id\": 684, \"simType\": \"eSIM\", \"formData\": {\"mdn\": \"6262056198\", \"zip\": \"34714\", \"city\": \"CLERMONT\", \"imei\": \"353223612524448\", \"state\": \"FL\", \"address1\": \"4566 TAHOE CIR\", \"address2\": \"Tahoe Circle\", \"last_name\": \"McDuffie\", \"first_name\": \"Kessna\", \"carrier_account\": \"noxxfusion\", \"carrier_password\": \"3742\"}, \"lineType\": \"portNumber\", \"planBqid\": \"11\", \"planSlug\": \"zoiko-essentials\", \"planType\": \"prepaid-plans\", \"planPrice\": \"20.00\", \"planTitle\": \"Zoiko Essentials\", \"planDuration\": \"month\"}]', '{\"total\": 25, \"discount\": 0, \"shipping\": 5, \"subtotal\": 20}', '{\"billingAddress\":{\"firstName\":\"Kessna\",\"lastName\":\"McDuffie\",\"companyName\":null,\"region\":\"United States (US)\",\"state\":\"FL\",\"city\":\"CLERMONT\",\"street\":\"4566 TAHOE CIR\",\"houseNumber\":\"Tahoe Circle\",\"zip\":\"34714\",\"phone\":\"7438848851\",\"email\":\"skm4@abc.com\"},\"shippingAddress\":{\"firstName\":\"Kessna\",\"lastName\":\"McDuffie\",\"companyName\":null,\"region\":\"United States (US)\",\"state\":\"FL\",\"city\":\"CLERMONT\",\"street\":\"4566 TAHOE CIR\",\"houseNumber\":\"Tahoe Circle\",\"zip\":\"34714\",\"phone\":\"7438848851\",\"email\":\"skm4@abc.com\"},\"cardAddress\":{\"firstName\":\"Kessna\",\"lastName\":\"McDuffie\",\"street\":\"4566 TAHOE CIR\",\"city\":\"CLERMONT\",\"state\":\"FL\",\"zip\":\"34714\",\"region\":\"United States (US)\",\"phone\":\"7438848851\"},\"cardDetails\":{\"cardNumber\":\"5348600116405256\",\"expiry\":\"01\\/30\",\"cvc\":\"876\"},\"coupon\":null,\"cart\":[{\"planTitle\":\"Zoiko Essentials\",\"planSlug\":\"zoiko-essentials\",\"planId\":3,\"planPrice\":\"20.00\",\"planDuration\":\"month\",\"planBqid\":\"11\",\"planType\":\"prepaid-plans\",\"lineType\":\"portNumber\",\"simType\":\"eSIM\",\"formData\":{\"mdn\":\"6262056198\",\"first_name\":\"Kessna\",\"last_name\":\"McDuffie\",\"carrier_account\":\"noxxfusion\",\"carrier_password\":\"3742\",\"state\":\"FL\",\"city\":\"CLERMONT\",\"address1\":\"4566 TAHOE CIR\",\"address2\":\"Tahoe Circle\",\"zip\":\"34714\",\"imei\":\"353223612524448\"},\"line_id\":684}],\"totals\":{\"subtotal\":20,\"shipping\":5,\"discount\":0,\"total\":25},\"agreedToTerms\":true,\"createdAt\":\"2025-10-23T09:16:04.258Z\",\"payment_type_id\":3,\"subscriber_id\":217,\"payment_method_id\":79,\"address_id\":454,\"address_attributes\":{\"address1\":\"4566 TAHOE CIR\",\"address2\":null,\"city\":\"CLERMONT\",\"state\":\"FL\",\"zip\":\"34714\",\"zip4\":\"6612\"},\"service_address_id\":454,\"line_id\":684,\"shipping_address_id\":454,\"bequick_order_id\":812,\"bequick_order_amount\":\"21.63\"}', 'ZOIKO50', 1, 3, 79, 217, 454, '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"zip4\": \"6612\", \"state\": \"FL\", \"address1\": \"4566 TAHOE CIR\", \"address2\": null}', 454, 454, 684, 812, 21.63, '2025-10-23 11:33:46', '2025-10-23 11:33:46'),
(6, '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"email\": \"kessna26@gmail.com\", \"phone\": \"7438848851\", \"state\": \"FL\", \"region\": \"United States (US)\", \"street\": \"4566 TAHOE CIR\", \"lastName\": \"McDuffie\", \"firstName\": \"Kessna\", \"companyName\": null, \"houseNumber\": \"Tahoe Circle\"}', '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"email\": \"kessna26@gmail.com\", \"phone\": \"7438848851\", \"state\": \"FL\", \"region\": \"United States (US)\", \"street\": \"4566 TAHOE CIR\", \"lastName\": \"McDuffie\", \"firstName\": \"Kessna\", \"companyName\": null, \"houseNumber\": \"Tahoe Circle\"}', NULL, '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"phone\": \"7438848851\", \"state\": \"FL\", \"region\": \"United States (US)\", \"street\": \"4566 TAHOE CIR\", \"lastName\": \"McDuffie\", \"firstName\": \"Kessna\"}', '{\"cvc\": \"876\", \"expiry\": \"01/30\", \"cardNumber\": \"5348600116405256\"}', '[{\"planId\": 2, \"line_id\": 687, \"simType\": \"eSIM\", \"formData\": {\"mdn\": \"6262056198\", \"zip\": \"34714\", \"city\": \"CLERMONT\", \"imei\": \"353223612524448\", \"state\": \"FL\", \"address1\": \"4566 TAHOE CIR\", \"address2\": null, \"last_name\": \"McDuffie\", \"first_name\": \"Kessna\", \"carrier_account\": \"100014\", \"carrier_password\": \"3742\"}, \"lineType\": \"portNumber\", \"planBqid\": \"3\", \"planSlug\": \"zoiko-flex\", \"planType\": \"prepaid-plans\", \"planPrice\": \"13.00\", \"planTitle\": \"Zoiko Flex\", \"planDuration\": \"month\"}]', '{\"total\": 18, \"discount\": 0, \"shipping\": 5, \"subtotal\": 13}', '{\"billingAddress\":{\"firstName\":\"Kessna\",\"lastName\":\"McDuffie\",\"companyName\":null,\"region\":\"United States (US)\",\"state\":\"FL\",\"city\":\"CLERMONT\",\"street\":\"4566 TAHOE CIR\",\"houseNumber\":\"Tahoe Circle\",\"zip\":\"34714\",\"phone\":\"7438848851\",\"email\":\"kessna26@gmail.com\"},\"shippingAddress\":{\"firstName\":\"Kessna\",\"lastName\":\"McDuffie\",\"companyName\":null,\"region\":\"United States (US)\",\"state\":\"FL\",\"city\":\"CLERMONT\",\"street\":\"4566 TAHOE CIR\",\"houseNumber\":\"Tahoe Circle\",\"zip\":\"34714\",\"phone\":\"7438848851\",\"email\":\"kessna26@gmail.com\"},\"cardAddress\":{\"firstName\":\"Kessna\",\"lastName\":\"McDuffie\",\"street\":\"4566 TAHOE CIR\",\"city\":\"CLERMONT\",\"state\":\"FL\",\"zip\":\"34714\",\"region\":\"United States (US)\",\"phone\":\"7438848851\"},\"cardDetails\":{\"cardNumber\":\"5348600116405256\",\"expiry\":\"01\\/30\",\"cvc\":\"876\"},\"coupon\":null,\"cart\":[{\"planTitle\":\"Zoiko Flex\",\"planSlug\":\"zoiko-flex\",\"planId\":2,\"planPrice\":\"13.00\",\"planDuration\":\"month\",\"planBqid\":\"3\",\"planType\":\"prepaid-plans\",\"lineType\":\"portNumber\",\"simType\":\"eSIM\",\"formData\":{\"mdn\":\"6262056198\",\"first_name\":\"Kessna\",\"last_name\":\"McDuffie\",\"carrier_account\":\"100014\",\"carrier_password\":\"3742\",\"state\":\"FL\",\"city\":\"CLERMONT\",\"address1\":\"4566 TAHOE CIR\",\"address2\":null,\"zip\":\"34714\",\"imei\":\"353223612524448\"},\"line_id\":687}],\"totals\":{\"subtotal\":13,\"shipping\":5,\"discount\":0,\"total\":18},\"agreedToTerms\":true,\"createdAt\":\"2025-10-23T14:04:40.903Z\",\"payment_type_id\":3,\"subscriber_id\":55,\"payment_method_id\":82,\"address_id\":457,\"address_attributes\":{\"address1\":\"4566 TAHOE CIR\",\"address2\":null,\"city\":\"CLERMONT\",\"state\":\"FL\",\"zip\":\"34714\",\"zip4\":\"6612\"},\"service_address_id\":457,\"line_id\":687,\"shipping_address_id\":457,\"bequick_order_id\":815,\"bequick_order_amount\":\"14.18\"}', NULL, 1, 3, 82, 55, 457, '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"zip4\": \"6612\", \"state\": \"FL\", \"address1\": \"4566 TAHOE CIR\", \"address2\": null}', 457, 457, 687, 815, 14.18, '2025-10-23 14:04:52', '2025-10-23 14:04:52'),
(7, '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"email\": \"skm6@abc.com\", \"phone\": \"07438848851\", \"state\": \"FL\", \"region\": \"United States (US)\", \"street\": \"4566 TAHOE CIR\", \"lastName\": \"McDuffie\", \"firstName\": \"Kessna\", \"companyName\": null, \"houseNumber\": \"Tahoe Circle\"}', '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"email\": \"skm6@abc.com\", \"phone\": \"07438848851\", \"state\": \"FL\", \"region\": \"United States (US)\", \"street\": \"4566 TAHOE CIR\", \"lastName\": \"McDuffie\", \"firstName\": \"Kessna\", \"companyName\": null, \"houseNumber\": \"Tahoe Circle\"}', NULL, '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"phone\": \"07438848851\", \"state\": \"FL\", \"region\": \"United States (US)\", \"street\": \"4566 TAHOE CIR\", \"lastName\": \"McDuffie\", \"firstName\": \"Kessna\"}', '{\"cvc\": \"876\", \"expiry\": \"01/30\", \"cardNumber\": \"5348600116405256\"}', '[{\"planId\": 2, \"line_id\": 690, \"simType\": \"eSIM\", \"formData\": {\"mdn\": \"6262056198\", \"zip\": \"34714\", \"city\": \"CLERMONT\", \"imei\": \"353223612524448\", \"state\": \"FL\", \"address1\": \"4566 TAHOE CIR\", \"address2\": \"Tahoe Circle\", \"last_name\": \"Testing\", \"first_name\": \"Testing\", \"carrier_account\": \"100014\", \"carrier_password\": \"3742\"}, \"lineType\": \"portNumber\", \"planBqid\": \"3\", \"planSlug\": \"zoiko-flex\", \"planType\": \"prepaid-plans\", \"planPrice\": \"13.00\", \"planTitle\": \"Zoiko Flex\", \"planDuration\": \"month\"}]', '{\"total\": 18, \"discount\": 0, \"shipping\": 5, \"subtotal\": 13}', '{\"billingAddress\":{\"firstName\":\"Kessna\",\"lastName\":\"McDuffie\",\"companyName\":null,\"region\":\"United States (US)\",\"state\":\"FL\",\"city\":\"CLERMONT\",\"street\":\"4566 TAHOE CIR\",\"houseNumber\":\"Tahoe Circle\",\"zip\":\"34714\",\"phone\":\"07438848851\",\"email\":\"skm6@abc.com\"},\"shippingAddress\":{\"firstName\":\"Kessna\",\"lastName\":\"McDuffie\",\"companyName\":null,\"region\":\"United States (US)\",\"state\":\"FL\",\"city\":\"CLERMONT\",\"street\":\"4566 TAHOE CIR\",\"houseNumber\":\"Tahoe Circle\",\"zip\":\"34714\",\"phone\":\"07438848851\",\"email\":\"skm6@abc.com\"},\"cardAddress\":{\"firstName\":\"Kessna\",\"lastName\":\"McDuffie\",\"street\":\"4566 TAHOE CIR\",\"city\":\"CLERMONT\",\"state\":\"FL\",\"zip\":\"34714\",\"region\":\"United States (US)\",\"phone\":\"07438848851\"},\"cardDetails\":{\"cardNumber\":\"5348600116405256\",\"expiry\":\"01\\/30\",\"cvc\":\"876\"},\"coupon\":null,\"cart\":[{\"planTitle\":\"Zoiko Flex\",\"planSlug\":\"zoiko-flex\",\"planId\":2,\"planPrice\":\"13.00\",\"planDuration\":\"month\",\"planBqid\":\"3\",\"planType\":\"prepaid-plans\",\"lineType\":\"portNumber\",\"simType\":\"eSIM\",\"formData\":{\"mdn\":\"6262056198\",\"first_name\":\"Testing\",\"last_name\":\"Testing\",\"carrier_account\":\"100014\",\"carrier_password\":\"3742\",\"state\":\"FL\",\"city\":\"CLERMONT\",\"address1\":\"4566 TAHOE CIR\",\"address2\":\"Tahoe Circle\",\"zip\":\"34714\",\"imei\":\"353223612524448\"},\"line_id\":690}],\"totals\":{\"subtotal\":13,\"shipping\":5,\"discount\":0,\"total\":18},\"agreedToTerms\":true,\"createdAt\":\"2025-10-23T17:44:34.170Z\",\"payment_type_id\":3,\"subscriber_id\":220,\"payment_method_id\":85,\"address_id\":463,\"address_attributes\":{\"address1\":\"4566 TAHOE CIR\",\"address2\":null,\"city\":\"CLERMONT\",\"state\":\"FL\",\"zip\":\"34714\",\"zip4\":\"6612\"},\"service_address_id\":463,\"line_id\":690,\"shipping_address_id\":463,\"bequick_order_id\":818,\"bequick_order_amount\":\"14.18\"}', NULL, 1, 3, 85, 220, 463, '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"zip4\": \"6612\", \"state\": \"FL\", \"address1\": \"4566 TAHOE CIR\", \"address2\": null}', 463, 463, 690, 818, 14.18, '2025-10-23 17:44:54', '2025-10-23 17:44:54'),
(8, '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"email\": \"skm444@abc.com\", \"phone\": \"7438848851\", \"state\": \"FL\", \"region\": \"United States (US)\", \"street\": \"4566 TAHOE CIR\", \"lastName\": \"Test\", \"firstName\": \"Test\", \"companyName\": null, \"houseNumber\": \"Tahoe Circle\"}', '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"email\": \"skm444@abc.com\", \"phone\": \"7438848851\", \"state\": \"FL\", \"region\": \"United States (US)\", \"street\": \"4566 TAHOE CIR\", \"lastName\": \"Test\", \"firstName\": \"Test\", \"companyName\": null, \"houseNumber\": \"Tahoe Circle\"}', NULL, '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"phone\": \"7438848851\", \"state\": \"FL\", \"region\": \"United States (US)\", \"street\": \"4566 TAHOE CIR\", \"lastName\": \"McDuffie\", \"firstName\": \"Kessna\"}', '{\"cvc\": \"876\", \"expiry\": \"01/30\", \"cardNumber\": \"5348600116405256\"}', '[{\"planId\": 2, \"line_id\": 693, \"simType\": \"eSIM\", \"formData\": {\"mdn\": \"6262056198\", \"zip\": \"34714\", \"city\": \"CLERMONT\", \"imei\": \"353223612524448\", \"state\": \"FL\", \"address1\": \"4566 TAHOE CIR\", \"address2\": \"Tahoe Circle\", \"last_name\": \"Testing\", \"first_name\": \"Testing\", \"carrier_account\": \"100014\", \"carrier_password\": \"3742\"}, \"lineType\": \"portNumber\", \"planBqid\": \"3\", \"planSlug\": \"zoiko-flex\", \"planType\": \"prepaid-plans\", \"planPrice\": \"13.00\", \"planTitle\": \"Zoiko Flex\", \"planDuration\": \"month\"}]', '{\"total\": 18, \"discount\": 0, \"shipping\": 5, \"subtotal\": 13}', '{\"billingAddress\":{\"firstName\":\"Test\",\"lastName\":\"Test\",\"companyName\":null,\"region\":\"United States (US)\",\"state\":\"FL\",\"city\":\"CLERMONT\",\"street\":\"4566 TAHOE CIR\",\"houseNumber\":\"Tahoe Circle\",\"zip\":\"34714\",\"phone\":\"7438848851\",\"email\":\"skm444@abc.com\"},\"shippingAddress\":{\"firstName\":\"Test\",\"lastName\":\"Test\",\"companyName\":null,\"region\":\"United States (US)\",\"state\":\"FL\",\"city\":\"CLERMONT\",\"street\":\"4566 TAHOE CIR\",\"houseNumber\":\"Tahoe Circle\",\"zip\":\"34714\",\"phone\":\"7438848851\",\"email\":\"skm444@abc.com\"},\"cardAddress\":{\"firstName\":\"Kessna\",\"lastName\":\"McDuffie\",\"street\":\"4566 TAHOE CIR\",\"city\":\"CLERMONT\",\"state\":\"FL\",\"zip\":\"34714\",\"region\":\"United States (US)\",\"phone\":\"7438848851\"},\"cardDetails\":{\"cardNumber\":\"5348600116405256\",\"expiry\":\"01\\/30\",\"cvc\":\"876\"},\"coupon\":null,\"cart\":[{\"planTitle\":\"Zoiko Flex\",\"planSlug\":\"zoiko-flex\",\"planId\":2,\"planPrice\":\"13.00\",\"planDuration\":\"month\",\"planBqid\":\"3\",\"planType\":\"prepaid-plans\",\"lineType\":\"portNumber\",\"simType\":\"eSIM\",\"formData\":{\"mdn\":\"6262056198\",\"first_name\":\"Testing\",\"last_name\":\"Testing\",\"carrier_account\":\"100014\",\"carrier_password\":\"3742\",\"state\":\"FL\",\"city\":\"CLERMONT\",\"address1\":\"4566 TAHOE CIR\",\"address2\":\"Tahoe Circle\",\"zip\":\"34714\",\"imei\":\"353223612524448\"},\"line_id\":693}],\"totals\":{\"subtotal\":13,\"shipping\":5,\"discount\":0,\"total\":18},\"agreedToTerms\":true,\"createdAt\":\"2025-10-23T19:07:27.756Z\",\"payment_type_id\":3,\"subscriber_id\":222,\"payment_method_id\":88,\"address_id\":468,\"address_attributes\":{\"address1\":\"4566 TAHOE CIR\",\"address2\":null,\"city\":\"CLERMONT\",\"state\":\"FL\",\"zip\":\"34714\",\"zip4\":\"6612\"},\"service_address_id\":468,\"line_id\":693,\"shipping_address_id\":468,\"bequick_order_id\":821,\"bequick_order_amount\":\"14.18\"}', NULL, 1, 3, 88, 222, 468, '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"zip4\": \"6612\", \"state\": \"FL\", \"address1\": \"4566 TAHOE CIR\", \"address2\": null}', 468, 468, 693, 821, 14.18, '2025-10-23 19:07:39', '2025-10-23 19:07:39'),
(9, '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"email\": \"skm44@abc.com\", \"phone\": \"7438848851\", \"state\": \"FL\", \"region\": \"United States (US)\", \"street\": \"4566 TAHOE CIR\", \"lastName\": \"McDuffie\", \"firstName\": \"Kessna\", \"companyName\": null, \"houseNumber\": \"Tahoe Circle\"}', '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"email\": \"skm44@abc.com\", \"phone\": \"7438848851\", \"state\": \"FL\", \"region\": \"United States (US)\", \"street\": \"4566 TAHOE CIR\", \"lastName\": \"McDuffie\", \"firstName\": \"Kessna\", \"companyName\": null, \"houseNumber\": \"Tahoe Circle\"}', NULL, '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"phone\": \"7438848851\", \"state\": \"FL\", \"region\": \"United States (US)\", \"street\": \"4566 TAHOE CIR\", \"lastName\": \"McDuffie\", \"firstName\": \"Kessna\"}', '{\"cvc\": \"876\", \"expiry\": \"01/30\", \"cardNumber\": \"5348600116405256\"}', '[{\"planId\": 2, \"line_id\": 694, \"simType\": \"eSIM\", \"formData\": {\"mdn\": \"6262056198\", \"zip\": \"34714\", \"city\": \"CLERMONT\", \"imei\": \"353223612524448\", \"state\": \"FL\", \"address1\": \"4566 TAHOE CIR\", \"address2\": \"Tahoe Circle\", \"last_name\": \"Testing\", \"first_name\": \"Testing\", \"carrier_account\": \"100014\", \"carrier_password\": \"3742\"}, \"lineType\": \"portNumber\", \"planBqid\": \"3\", \"planSlug\": \"zoiko-flex\", \"planType\": \"prepaid-plans\", \"planPrice\": \"13.00\", \"planTitle\": \"Zoiko Flex\", \"planDuration\": \"month\"}]', '{\"total\": 18, \"discount\": 0, \"shipping\": 5, \"subtotal\": 13}', '{\"billingAddress\":{\"firstName\":\"Kessna\",\"lastName\":\"McDuffie\",\"companyName\":null,\"region\":\"United States (US)\",\"state\":\"FL\",\"city\":\"CLERMONT\",\"street\":\"4566 TAHOE CIR\",\"houseNumber\":\"Tahoe Circle\",\"zip\":\"34714\",\"phone\":\"7438848851\",\"email\":\"skm44@abc.com\"},\"shippingAddress\":{\"firstName\":\"Kessna\",\"lastName\":\"McDuffie\",\"companyName\":null,\"region\":\"United States (US)\",\"state\":\"FL\",\"city\":\"CLERMONT\",\"street\":\"4566 TAHOE CIR\",\"houseNumber\":\"Tahoe Circle\",\"zip\":\"34714\",\"phone\":\"7438848851\",\"email\":\"skm44@abc.com\"},\"cardAddress\":{\"firstName\":\"Kessna\",\"lastName\":\"McDuffie\",\"street\":\"4566 TAHOE CIR\",\"city\":\"CLERMONT\",\"state\":\"FL\",\"zip\":\"34714\",\"region\":\"United States (US)\",\"phone\":\"7438848851\"},\"cardDetails\":{\"cardNumber\":\"5348600116405256\",\"expiry\":\"01\\/30\",\"cvc\":\"876\"},\"coupon\":null,\"cart\":[{\"planTitle\":\"Zoiko Flex\",\"planSlug\":\"zoiko-flex\",\"planId\":2,\"planPrice\":\"13.00\",\"planDuration\":\"month\",\"planBqid\":\"3\",\"planType\":\"prepaid-plans\",\"lineType\":\"portNumber\",\"simType\":\"eSIM\",\"formData\":{\"mdn\":\"6262056198\",\"first_name\":\"Testing\",\"last_name\":\"Testing\",\"carrier_account\":\"100014\",\"carrier_password\":\"3742\",\"state\":\"FL\",\"city\":\"CLERMONT\",\"address1\":\"4566 TAHOE CIR\",\"address2\":\"Tahoe Circle\",\"zip\":\"34714\",\"imei\":\"353223612524448\"},\"line_id\":694}],\"totals\":{\"subtotal\":13,\"shipping\":5,\"discount\":0,\"total\":18},\"agreedToTerms\":true,\"createdAt\":\"2025-10-24T04:35:47.910Z\",\"payment_type_id\":3,\"subscriber_id\":221,\"payment_method_id\":89,\"address_id\":469,\"address_attributes\":{\"address1\":\"4566 TAHOE CIR\",\"address2\":null,\"city\":\"CLERMONT\",\"state\":\"FL\",\"zip\":\"34714\",\"zip4\":\"6612\"},\"service_address_id\":469,\"line_id\":694,\"shipping_address_id\":469,\"bequick_order_id\":822,\"bequick_order_amount\":\"14.18\"}', NULL, 1, 3, 89, 221, 469, '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"zip4\": \"6612\", \"state\": \"FL\", \"address1\": \"4566 TAHOE CIR\", \"address2\": null}', 469, 469, 694, 822, 14.18, '2025-10-24 04:36:06', '2025-10-24 04:36:06'),
(10, '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"email\": \"skm44@abc.com\", \"phone\": \"7438848851\", \"state\": \"FL\", \"region\": \"United States (US)\", \"street\": \"4566 TAHOE CIR\", \"lastName\": \"McDuffie\", \"firstName\": \"Kessna\", \"companyName\": null, \"houseNumber\": \"Tahoe Circle\"}', '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"email\": \"skm44@abc.com\", \"phone\": \"7438848851\", \"state\": \"FL\", \"region\": \"United States (US)\", \"street\": \"4566 TAHOE CIR\", \"lastName\": \"McDuffie\", \"firstName\": \"Kessna\", \"companyName\": null, \"houseNumber\": \"Tahoe Circle\"}', NULL, '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"phone\": \"7438848851\", \"state\": \"FL\", \"region\": \"United States (US)\", \"street\": \"4566 TAHOE CIR\", \"lastName\": \"McDuffie\", \"firstName\": \"Kessna\"}', '{\"cvc\": \"876\", \"expiry\": \"01/30\", \"cardNumber\": \"5348600116405256\"}', '[{\"planId\": 2, \"line_id\": 695, \"simType\": \"eSIM\", \"formData\": {\"mdn\": \"6262056198\", \"zip\": \"34714\", \"city\": \"CLERMONT\", \"imei\": \"353223612524448\", \"state\": \"FL\", \"address1\": \"4566 TAHOE CIR\", \"address2\": \"Tahoe Circle\", \"last_name\": \"Testing\", \"first_name\": \"Testing\", \"carrier_account\": \"100014\", \"carrier_password\": \"3742\"}, \"lineType\": \"portNumber\", \"planBqid\": \"3\", \"planSlug\": \"zoiko-flex\", \"planType\": \"prepaid-plans\", \"planPrice\": \"13.00\", \"planTitle\": \"Zoiko Flex\", \"planDuration\": \"month\"}]', '{\"total\": 18, \"discount\": 0, \"shipping\": 5, \"subtotal\": 13}', '{\"billingAddress\":{\"firstName\":\"Kessna\",\"lastName\":\"McDuffie\",\"companyName\":null,\"region\":\"United States (US)\",\"state\":\"FL\",\"city\":\"CLERMONT\",\"street\":\"4566 TAHOE CIR\",\"houseNumber\":\"Tahoe Circle\",\"zip\":\"34714\",\"phone\":\"7438848851\",\"email\":\"skm44@abc.com\"},\"shippingAddress\":{\"firstName\":\"Kessna\",\"lastName\":\"McDuffie\",\"companyName\":null,\"region\":\"United States (US)\",\"state\":\"FL\",\"city\":\"CLERMONT\",\"street\":\"4566 TAHOE CIR\",\"houseNumber\":\"Tahoe Circle\",\"zip\":\"34714\",\"phone\":\"7438848851\",\"email\":\"skm44@abc.com\"},\"cardAddress\":{\"firstName\":\"Kessna\",\"lastName\":\"McDuffie\",\"street\":\"4566 TAHOE CIR\",\"city\":\"CLERMONT\",\"state\":\"FL\",\"zip\":\"34714\",\"region\":\"United States (US)\",\"phone\":\"7438848851\"},\"cardDetails\":{\"cardNumber\":\"5348600116405256\",\"expiry\":\"01\\/30\",\"cvc\":\"876\"},\"coupon\":null,\"cart\":[{\"planTitle\":\"Zoiko Flex\",\"planSlug\":\"zoiko-flex\",\"planId\":2,\"planPrice\":\"13.00\",\"planDuration\":\"month\",\"planBqid\":\"3\",\"planType\":\"prepaid-plans\",\"lineType\":\"portNumber\",\"simType\":\"eSIM\",\"formData\":{\"mdn\":\"6262056198\",\"first_name\":\"Testing\",\"last_name\":\"Testing\",\"carrier_account\":\"100014\",\"carrier_password\":\"3742\",\"state\":\"FL\",\"city\":\"CLERMONT\",\"address1\":\"4566 TAHOE CIR\",\"address2\":\"Tahoe Circle\",\"zip\":\"34714\",\"imei\":\"353223612524448\"},\"line_id\":695}],\"totals\":{\"subtotal\":13,\"shipping\":5,\"discount\":0,\"total\":18},\"agreedToTerms\":true,\"createdAt\":\"2025-10-24T05:34:37.099Z\",\"payment_type_id\":3,\"subscriber_id\":221,\"payment_method_id\":90,\"address_id\":470,\"address_attributes\":{\"address1\":\"4566 TAHOE CIR\",\"address2\":null,\"city\":\"CLERMONT\",\"state\":\"FL\",\"zip\":\"34714\",\"zip4\":\"6612\"},\"service_address_id\":470,\"line_id\":695,\"shipping_address_id\":470,\"bequick_order_id\":823,\"bequick_order_amount\":\"14.18\"}', NULL, 1, 3, 90, 221, 470, '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"zip4\": \"6612\", \"state\": \"FL\", \"address1\": \"4566 TAHOE CIR\", \"address2\": null}', 470, 470, 695, 823, 14.18, '2025-10-24 05:34:51', '2025-10-24 05:34:51'),
(11, '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"email\": \"skm444@abc.com\", \"phone\": \"7438848851\", \"state\": \"FL\", \"region\": \"United States (US)\", \"street\": \"4566 TAHOE CIR\", \"lastName\": \"McDuffie\", \"firstName\": \"Kessna\", \"companyName\": null, \"houseNumber\": \"Tahoe Circle\"}', '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"email\": \"skm444@abc.com\", \"phone\": \"7438848851\", \"state\": \"FL\", \"region\": \"United States (US)\", \"street\": \"4566 TAHOE CIR\", \"lastName\": \"McDuffie\", \"firstName\": \"Kessna\", \"companyName\": null, \"houseNumber\": \"Tahoe Circle\"}', NULL, '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"phone\": \"7438848851\", \"state\": \"FL\", \"region\": \"United States (US)\", \"street\": \"4566 TAHOE CIR\", \"lastName\": \"McDuffie\", \"firstName\": \"Kessna\"}', '{\"cvc\": \"876\", \"expiry\": \"01/30\", \"cardNumber\": \"5348600116405256\"}', '[{\"planId\": 2, \"line_id\": 696, \"simType\": \"eSIM\", \"formData\": {\"mdn\": \"6262056198\", \"zip\": \"34714\", \"city\": \"CLERMONT\", \"imei\": \"353223612524448\", \"state\": \"FL\", \"address1\": \"4566 TAHOE CIR\", \"address2\": \"Tahoe Circle\", \"last_name\": \"Testing\", \"first_name\": \"Testing\", \"carrier_account\": \"100014\", \"carrier_password\": \"3742\"}, \"lineType\": \"portNumber\", \"planBqid\": \"3\", \"planSlug\": \"zoiko-flex\", \"planType\": \"prepaid-plans\", \"planPrice\": \"13.00\", \"planTitle\": \"Zoiko Flex\", \"planDuration\": \"month\"}]', '{\"total\": 18, \"discount\": 0, \"shipping\": 5, \"subtotal\": 13}', '{\"billingAddress\":{\"firstName\":\"Kessna\",\"lastName\":\"McDuffie\",\"companyName\":null,\"region\":\"United States (US)\",\"state\":\"FL\",\"city\":\"CLERMONT\",\"street\":\"4566 TAHOE CIR\",\"houseNumber\":\"Tahoe Circle\",\"zip\":\"34714\",\"phone\":\"7438848851\",\"email\":\"skm444@abc.com\"},\"shippingAddress\":{\"firstName\":\"Kessna\",\"lastName\":\"McDuffie\",\"companyName\":null,\"region\":\"United States (US)\",\"state\":\"FL\",\"city\":\"CLERMONT\",\"street\":\"4566 TAHOE CIR\",\"houseNumber\":\"Tahoe Circle\",\"zip\":\"34714\",\"phone\":\"7438848851\",\"email\":\"skm444@abc.com\"},\"cardAddress\":{\"firstName\":\"Kessna\",\"lastName\":\"McDuffie\",\"street\":\"4566 TAHOE CIR\",\"city\":\"CLERMONT\",\"state\":\"FL\",\"zip\":\"34714\",\"region\":\"United States (US)\",\"phone\":\"7438848851\"},\"cardDetails\":{\"cardNumber\":\"5348600116405256\",\"expiry\":\"01\\/30\",\"cvc\":\"876\"},\"coupon\":null,\"cart\":[{\"planTitle\":\"Zoiko Flex\",\"planSlug\":\"zoiko-flex\",\"planId\":2,\"planPrice\":\"13.00\",\"planDuration\":\"month\",\"planBqid\":\"3\",\"planType\":\"prepaid-plans\",\"lineType\":\"portNumber\",\"simType\":\"eSIM\",\"formData\":{\"mdn\":\"6262056198\",\"first_name\":\"Testing\",\"last_name\":\"Testing\",\"carrier_account\":\"100014\",\"carrier_password\":\"3742\",\"state\":\"FL\",\"city\":\"CLERMONT\",\"address1\":\"4566 TAHOE CIR\",\"address2\":\"Tahoe Circle\",\"zip\":\"34714\",\"imei\":\"353223612524448\"},\"line_id\":696}],\"totals\":{\"subtotal\":13,\"shipping\":5,\"discount\":0,\"total\":18},\"agreedToTerms\":true,\"createdAt\":\"2025-10-24T05:37:29.838Z\",\"payment_type_id\":3,\"subscriber_id\":222,\"payment_method_id\":91,\"address_id\":471,\"address_attributes\":{\"address1\":\"4566 TAHOE CIR\",\"address2\":null,\"city\":\"CLERMONT\",\"state\":\"FL\",\"zip\":\"34714\",\"zip4\":\"6612\"},\"service_address_id\":471,\"line_id\":696,\"shipping_address_id\":471,\"bequick_order_id\":824,\"bequick_order_amount\":\"14.18\"}', NULL, 1, 3, 91, 222, 471, '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"zip4\": \"6612\", \"state\": \"FL\", \"address1\": \"4566 TAHOE CIR\", \"address2\": null}', 471, 471, 696, 824, 14.18, '2025-10-24 05:37:41', '2025-10-24 05:37:41'),
(12, '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"email\": \"skm555@abc.com\", \"phone\": \"7438848851\", \"state\": \"FL\", \"region\": \"United States (US)\", \"street\": \"4566 TAHOE CIR\", \"lastName\": \"McDuffie\", \"firstName\": \"Kessna\", \"companyName\": null, \"houseNumber\": \"Tahoe Circle\"}', '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"email\": \"skm555@abc.com\", \"phone\": \"7438848851\", \"state\": \"FL\", \"region\": \"United States (US)\", \"street\": \"4566 TAHOE CIR\", \"lastName\": \"McDuffie\", \"firstName\": \"Kessna\", \"companyName\": null, \"houseNumber\": \"Tahoe Circle\"}', NULL, '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"phone\": \"7438848851\", \"state\": \"FL\", \"region\": \"United States (US)\", \"street\": \"4566 TAHOE CIR\", \"lastName\": \"McDuffie\", \"firstName\": \"Kessna\"}', '{\"cvc\": \"876\", \"expiry\": \"01/30\", \"cardNumber\": \"5348600116405256\"}', '[{\"planId\": 2, \"line_id\": 698, \"simType\": \"eSIM\", \"formData\": {\"mdn\": \"6262056198\", \"zip\": \"34714\", \"city\": \"CLERMONT\", \"imei\": \"353223612524448\", \"state\": \"FL\", \"address1\": \"4566 TAHOE CIR\", \"address2\": \"Tahoe Circle\", \"last_name\": \"Test\", \"first_name\": \"Test\", \"carrier_account\": \"100014\", \"carrier_password\": \"3742\"}, \"lineType\": \"portNumber\", \"planBqid\": \"3\", \"planSlug\": \"zoiko-flex\", \"planType\": \"prepaid-plans\", \"planPrice\": \"13.00\", \"planTitle\": \"Zoiko Flex\", \"planDuration\": \"month\"}]', '{\"total\": 18, \"discount\": 0, \"shipping\": 5, \"subtotal\": 13}', '{\"billingAddress\":{\"firstName\":\"Kessna\",\"lastName\":\"McDuffie\",\"companyName\":null,\"region\":\"United States (US)\",\"state\":\"FL\",\"city\":\"CLERMONT\",\"street\":\"4566 TAHOE CIR\",\"houseNumber\":\"Tahoe Circle\",\"zip\":\"34714\",\"phone\":\"7438848851\",\"email\":\"skm555@abc.com\"},\"shippingAddress\":{\"firstName\":\"Kessna\",\"lastName\":\"McDuffie\",\"companyName\":null,\"region\":\"United States (US)\",\"state\":\"FL\",\"city\":\"CLERMONT\",\"street\":\"4566 TAHOE CIR\",\"houseNumber\":\"Tahoe Circle\",\"zip\":\"34714\",\"phone\":\"7438848851\",\"email\":\"skm555@abc.com\"},\"cardAddress\":{\"firstName\":\"Kessna\",\"lastName\":\"McDuffie\",\"street\":\"4566 TAHOE CIR\",\"city\":\"CLERMONT\",\"state\":\"FL\",\"zip\":\"34714\",\"region\":\"United States (US)\",\"phone\":\"7438848851\"},\"cardDetails\":{\"cardNumber\":\"5348600116405256\",\"expiry\":\"01\\/30\",\"cvc\":\"876\"},\"coupon\":null,\"cart\":[{\"planTitle\":\"Zoiko Flex\",\"planSlug\":\"zoiko-flex\",\"planId\":2,\"planPrice\":\"13.00\",\"planDuration\":\"month\",\"planBqid\":\"3\",\"planType\":\"prepaid-plans\",\"lineType\":\"portNumber\",\"simType\":\"eSIM\",\"formData\":{\"mdn\":\"6262056198\",\"first_name\":\"Test\",\"last_name\":\"Test\",\"carrier_account\":\"100014\",\"carrier_password\":\"3742\",\"state\":\"FL\",\"city\":\"CLERMONT\",\"address1\":\"4566 TAHOE CIR\",\"address2\":\"Tahoe Circle\",\"zip\":\"34714\",\"imei\":\"353223612524448\"},\"line_id\":698}],\"totals\":{\"subtotal\":13,\"shipping\":5,\"discount\":0,\"total\":18},\"agreedToTerms\":true,\"createdAt\":\"2025-10-24T08:13:52.590Z\",\"payment_type_id\":3,\"subscriber_id\":224,\"payment_method_id\":93,\"address_id\":475,\"address_attributes\":{\"address1\":\"4566 TAHOE CIR\",\"address2\":null,\"city\":\"CLERMONT\",\"state\":\"FL\",\"zip\":\"34714\",\"zip4\":\"6612\"},\"service_address_id\":475,\"line_id\":698,\"shipping_address_id\":475,\"bequick_order_id\":826,\"bequick_order_amount\":\"14.18\"}', NULL, 1, 3, 93, 224, 475, '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"zip4\": \"6612\", \"state\": \"FL\", \"address1\": \"4566 TAHOE CIR\", \"address2\": null}', 475, 475, 698, 826, 14.18, '2025-10-24 08:14:06', '2025-10-24 08:14:06'),
(13, '{\"zip\": \"91016\", \"city\": \"Monrovia\", \"email\": \"skm88@abc.com\", \"phone\": \"07438848851\", \"state\": \"CA\", \"region\": \"United States (US)\", \"street\": \"Chestnut Avenue\", \"lastName\": \"Test\", \"firstName\": \"Test\", \"companyName\": null, \"houseNumber\": \"790 W\"}', '{\"zip\": \"91016\", \"city\": \"Monrovia\", \"email\": \"skm88@abc.com\", \"phone\": \"07438848851\", \"state\": \"CA\", \"region\": \"United States (US)\", \"street\": \"Chestnut Avenue\", \"lastName\": \"Test\", \"firstName\": \"Test\", \"companyName\": null, \"houseNumber\": \"790 W\"}', NULL, '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"phone\": \"07438848851\", \"state\": \"FL\", \"region\": \"United States (US)\", \"street\": \"4566 TAHOE CIR\", \"lastName\": \"McDuffie\", \"firstName\": \"Kessna\"}', '{\"cvc\": \"876\", \"expiry\": \"01/30\", \"cardNumber\": \"5348600116405256\"}', '[{\"planId\": 2, \"line_id\": 711, \"simType\": \"eSIM\", \"formData\": {\"mdn\": \"6262056198\", \"zip\": \"91016\", \"city\": \"Monrovia\", \"imei\": \"353223612524448\", \"state\": \"CA\", \"address1\": \"790 W. Chestnut Avenue\", \"address2\": null, \"last_name\": \"Test\", \"first_name\": \"Test\", \"carrier_account\": \"100014\", \"carrier_password\": \"3742\"}, \"lineType\": \"portNumber\", \"planBqid\": \"3\", \"planSlug\": \"zoiko-flex\", \"planType\": \"prepaid-plans\", \"planPrice\": \"13.00\", \"planTitle\": \"Zoiko Flex\", \"planDuration\": \"month\"}]', '{\"total\": 18, \"discount\": 0, \"shipping\": 5, \"subtotal\": 13}', '{\"billingAddress\":{\"firstName\":\"Test\",\"lastName\":\"Test\",\"companyName\":null,\"region\":\"United States (US)\",\"state\":\"CA\",\"city\":\"Monrovia\",\"street\":\"Chestnut Avenue\",\"houseNumber\":\"790 W\",\"zip\":\"91016\",\"phone\":\"07438848851\",\"email\":\"skm88@abc.com\"},\"shippingAddress\":{\"firstName\":\"Test\",\"lastName\":\"Test\",\"companyName\":null,\"region\":\"United States (US)\",\"state\":\"CA\",\"city\":\"Monrovia\",\"street\":\"Chestnut Avenue\",\"houseNumber\":\"790 W\",\"zip\":\"91016\",\"phone\":\"07438848851\",\"email\":\"skm88@abc.com\"},\"cardAddress\":{\"firstName\":\"Kessna\",\"lastName\":\"McDuffie\",\"street\":\"4566 TAHOE CIR\",\"city\":\"CLERMONT\",\"state\":\"FL\",\"zip\":\"34714\",\"region\":\"United States (US)\",\"phone\":\"07438848851\"},\"cardDetails\":{\"cardNumber\":\"5348600116405256\",\"expiry\":\"01\\/30\",\"cvc\":\"876\"},\"coupon\":null,\"cart\":[{\"planTitle\":\"Zoiko Flex\",\"planSlug\":\"zoiko-flex\",\"planId\":2,\"planPrice\":\"13.00\",\"planDuration\":\"month\",\"planBqid\":\"3\",\"planType\":\"prepaid-plans\",\"lineType\":\"portNumber\",\"simType\":\"eSIM\",\"formData\":{\"mdn\":\"6262056198\",\"first_name\":\"Test\",\"last_name\":\"Test\",\"carrier_account\":\"100014\",\"carrier_password\":\"3742\",\"state\":\"CA\",\"city\":\"Monrovia\",\"address1\":\"790 W. Chestnut Avenue\",\"address2\":null,\"zip\":\"91016\",\"imei\":\"353223612524448\"},\"line_id\":711}],\"totals\":{\"subtotal\":13,\"shipping\":5,\"discount\":0,\"total\":18},\"agreedToTerms\":true,\"createdAt\":\"2025-10-24T14:26:28.043Z\",\"payment_type_id\":3,\"subscriber_id\":228,\"payment_method_id\":106,\"address_id\":493,\"address_attributes\":{\"address1\":\"4566 TAHOE CIR\",\"address2\":null,\"city\":\"CLERMONT\",\"state\":\"FL\",\"zip\":\"34714\",\"zip4\":\"6612\"},\"service_address_id\":493,\"line_id\":711,\"shipping_address_id\":493,\"bequick_order_id\":839,\"bequick_order_amount\":\"14.18\"}', NULL, 1, 3, 106, 228, 493, '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"zip4\": \"6612\", \"state\": \"FL\", \"address1\": \"4566 TAHOE CIR\", \"address2\": null}', 493, 493, 711, 839, 14.18, '2025-10-24 14:27:00', '2025-10-24 14:27:00'),
(14, '{\"zip\": \"91016\", \"city\": \"Monrovia\", \"email\": \"skm888@abc.com\", \"phone\": \"07438848851\", \"state\": \"CA\", \"region\": \"United States (US)\", \"street\": \"Chestnut Avenue\", \"lastName\": \"Test\", \"firstName\": \"Test\", \"companyName\": null, \"houseNumber\": \"790 W\"}', '{\"zip\": \"91016\", \"city\": \"Monrovia\", \"email\": \"skm888@abc.com\", \"phone\": \"07438848851\", \"state\": \"CA\", \"region\": \"United States (US)\", \"street\": \"Chestnut Avenue\", \"lastName\": \"Test\", \"firstName\": \"Test\", \"companyName\": null, \"houseNumber\": \"790 W\"}', NULL, '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"phone\": \"07438848851\", \"state\": \"FL\", \"region\": \"United States (US)\", \"street\": \"4566 TAHOE CIR\", \"lastName\": \"McDuffie\", \"firstName\": \"Kessna\"}', '{\"cvc\": \"876\", \"expiry\": \"01/30\", \"cardNumber\": \"5348600116405256\"}', '[{\"planId\": 2, \"line_id\": 712, \"simType\": \"eSIM\", \"formData\": {\"mdn\": \"6262056198\", \"zip\": \"91016\", \"city\": \"Monrovia\", \"imei\": \"353223612524448\", \"state\": \"CA\", \"address1\": \"790 W. Chestnut Avenue\", \"address2\": null, \"last_name\": \"Test\", \"first_name\": \"Test\", \"carrier_account\": \"100014\", \"carrier_password\": \"3742\"}, \"lineType\": \"portNumber\", \"planBqid\": \"3\", \"planSlug\": \"zoiko-flex\", \"planType\": \"prepaid-plans\", \"planPrice\": \"13.00\", \"planTitle\": \"Zoiko Flex\", \"planDuration\": \"month\"}]', '{\"total\": 18, \"discount\": 0, \"shipping\": 5, \"subtotal\": 13}', '{\"billingAddress\":{\"firstName\":\"Test\",\"lastName\":\"Test\",\"companyName\":null,\"region\":\"United States (US)\",\"state\":\"CA\",\"city\":\"Monrovia\",\"street\":\"Chestnut Avenue\",\"houseNumber\":\"790 W\",\"zip\":\"91016\",\"phone\":\"07438848851\",\"email\":\"skm888@abc.com\"},\"shippingAddress\":{\"firstName\":\"Test\",\"lastName\":\"Test\",\"companyName\":null,\"region\":\"United States (US)\",\"state\":\"CA\",\"city\":\"Monrovia\",\"street\":\"Chestnut Avenue\",\"houseNumber\":\"790 W\",\"zip\":\"91016\",\"phone\":\"07438848851\",\"email\":\"skm888@abc.com\"},\"cardAddress\":{\"firstName\":\"Kessna\",\"lastName\":\"McDuffie\",\"street\":\"4566 TAHOE CIR\",\"city\":\"CLERMONT\",\"state\":\"FL\",\"zip\":\"34714\",\"region\":\"United States (US)\",\"phone\":\"07438848851\"},\"cardDetails\":{\"cardNumber\":\"5348600116405256\",\"expiry\":\"01\\/30\",\"cvc\":\"876\"},\"coupon\":null,\"cart\":[{\"planTitle\":\"Zoiko Flex\",\"planSlug\":\"zoiko-flex\",\"planId\":2,\"planPrice\":\"13.00\",\"planDuration\":\"month\",\"planBqid\":\"3\",\"planType\":\"prepaid-plans\",\"lineType\":\"portNumber\",\"simType\":\"eSIM\",\"formData\":{\"mdn\":\"6262056198\",\"first_name\":\"Test\",\"last_name\":\"Test\",\"carrier_account\":\"100014\",\"carrier_password\":\"3742\",\"state\":\"CA\",\"city\":\"Monrovia\",\"address1\":\"790 W. Chestnut Avenue\",\"address2\":null,\"zip\":\"91016\",\"imei\":\"353223612524448\"},\"line_id\":712}],\"totals\":{\"subtotal\":13,\"shipping\":5,\"discount\":0,\"total\":18},\"agreedToTerms\":true,\"createdAt\":\"2025-10-24T14:30:48.590Z\",\"payment_type_id\":3,\"subscriber_id\":229,\"payment_method_id\":107,\"address_id\":495,\"address_attributes\":{\"address1\":\"4566 TAHOE CIR\",\"address2\":null,\"city\":\"CLERMONT\",\"state\":\"FL\",\"zip\":\"34714\",\"zip4\":\"6612\"},\"service_address_id\":495,\"line_id\":712,\"shipping_address_id\":495,\"bequick_order_id\":840,\"bequick_order_amount\":\"14.18\"}', NULL, 1, 3, 107, 229, 495, '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"zip4\": \"6612\", \"state\": \"FL\", \"address1\": \"4566 TAHOE CIR\", \"address2\": null}', 495, 495, 712, 840, 14.18, '2025-10-24 14:31:35', '2025-10-24 14:31:35'),
(15, '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"email\": \"skm9@abc.com\", \"phone\": \"7438848851\", \"state\": \"FL\", \"region\": \"United States (US)\", \"street\": \"4566 TAHOE CIR\", \"lastName\": \"McDuffie\", \"firstName\": \"Kessna\", \"companyName\": null, \"houseNumber\": \"Tahoe Circle\"}', '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"email\": \"skm9@abc.com\", \"phone\": \"7438848851\", \"state\": \"FL\", \"region\": \"United States (US)\", \"street\": \"4566 TAHOE CIR\", \"lastName\": \"McDuffie\", \"firstName\": \"Kessna\", \"companyName\": null, \"houseNumber\": \"Tahoe Circle\"}', NULL, '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"phone\": \"7438848851\", \"state\": \"FL\", \"region\": \"United States (US)\", \"street\": \"4566 TAHOE CIR\", \"lastName\": \"McDuffie\", \"firstName\": \"Kessna\"}', '{\"cvc\": \"876\", \"expiry\": \"01/30\", \"cardNumber\": \"5348600116405256\"}', '[{\"planId\": 2, \"line_id\": 713, \"simType\": \"eSIM\", \"formData\": {\"mdn\": \"6262056198\", \"zip\": \"91016\", \"city\": \"Monrovia\", \"imei\": \"353223612524448\", \"state\": \"CA\", \"address1\": \"790 W. Chestnut Avenue\", \"address2\": null, \"last_name\": \"Test\", \"first_name\": \"Test\", \"carrier_account\": \"100014\", \"carrier_password\": \"3742\"}, \"lineType\": \"portNumber\", \"planBqid\": \"3\", \"planSlug\": \"zoiko-flex\", \"planType\": \"prepaid-plans\", \"planPrice\": \"13.00\", \"planTitle\": \"Zoiko Flex\", \"planDuration\": \"month\"}]', '{\"total\": 18, \"discount\": 0, \"shipping\": 5, \"subtotal\": 13}', '{\"billingAddress\":{\"firstName\":\"Kessna\",\"lastName\":\"McDuffie\",\"companyName\":null,\"region\":\"United States (US)\",\"state\":\"FL\",\"city\":\"CLERMONT\",\"street\":\"4566 TAHOE CIR\",\"houseNumber\":\"Tahoe Circle\",\"zip\":\"34714\",\"phone\":\"7438848851\",\"email\":\"skm9@abc.com\"},\"shippingAddress\":{\"firstName\":\"Kessna\",\"lastName\":\"McDuffie\",\"companyName\":null,\"region\":\"United States (US)\",\"state\":\"FL\",\"city\":\"CLERMONT\",\"street\":\"4566 TAHOE CIR\",\"houseNumber\":\"Tahoe Circle\",\"zip\":\"34714\",\"phone\":\"7438848851\",\"email\":\"skm9@abc.com\"},\"cardAddress\":{\"firstName\":\"Kessna\",\"lastName\":\"McDuffie\",\"street\":\"4566 TAHOE CIR\",\"city\":\"CLERMONT\",\"state\":\"FL\",\"zip\":\"34714\",\"region\":\"United States (US)\",\"phone\":\"7438848851\"},\"cardDetails\":{\"cardNumber\":\"5348600116405256\",\"expiry\":\"01\\/30\",\"cvc\":\"876\"},\"coupon\":null,\"cart\":[{\"planTitle\":\"Zoiko Flex\",\"planSlug\":\"zoiko-flex\",\"planId\":2,\"planPrice\":\"13.00\",\"planDuration\":\"month\",\"planBqid\":\"3\",\"planType\":\"prepaid-plans\",\"lineType\":\"portNumber\",\"simType\":\"eSIM\",\"formData\":{\"mdn\":\"6262056198\",\"first_name\":\"Test\",\"last_name\":\"Test\",\"carrier_account\":\"100014\",\"carrier_password\":\"3742\",\"state\":\"CA\",\"city\":\"Monrovia\",\"address1\":\"790 W. Chestnut Avenue\",\"address2\":null,\"zip\":\"91016\",\"imei\":\"353223612524448\"},\"line_id\":713}],\"totals\":{\"subtotal\":13,\"shipping\":5,\"discount\":0,\"total\":18},\"agreedToTerms\":true,\"createdAt\":\"2025-10-25T02:39:16.928Z\",\"payment_type_id\":3,\"subscriber_id\":230,\"payment_method_id\":108,\"address_id\":497,\"address_attributes\":{\"address1\":\"4566 TAHOE CIR\",\"address2\":null,\"city\":\"CLERMONT\",\"state\":\"FL\",\"zip\":\"34714\",\"zip4\":\"6612\"},\"service_address_id\":497,\"line_id\":713,\"shipping_address_id\":497,\"bequick_order_id\":841,\"bequick_order_amount\":\"14.18\"}', NULL, 1, 3, 108, 230, 497, '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"zip4\": \"6612\", \"state\": \"FL\", \"address1\": \"4566 TAHOE CIR\", \"address2\": null}', 497, 497, 713, 841, 14.18, '2025-10-25 02:39:35', '2025-10-25 02:39:35'),
(16, '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"email\": \"skm9@abc.com\", \"phone\": \"7438848851\", \"state\": \"FL\", \"region\": \"United States (US)\", \"street\": \"4566 TAHOE CIR\", \"lastName\": \"McDuffie\", \"firstName\": \"Kessna\", \"companyName\": null, \"houseNumber\": \"Tahoe Circle\"}', '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"email\": \"skm9@abc.com\", \"phone\": \"7438848851\", \"state\": \"FL\", \"region\": \"United States (US)\", \"street\": \"4566 TAHOE CIR\", \"lastName\": \"McDuffie\", \"firstName\": \"Kessna\", \"companyName\": null, \"houseNumber\": \"Tahoe Circle\"}', NULL, '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"phone\": \"7438848851\", \"state\": \"FL\", \"region\": \"United States (US)\", \"street\": \"4566 TAHOE CIR\", \"lastName\": \"McDuffie\", \"firstName\": \"Kessna\"}', '{\"cvc\": \"876\", \"expiry\": \"01/30\", \"cardNumber\": \"5348600116405256\"}', '[{\"planId\": 2, \"line_id\": 724, \"simType\": \"pSIM\", \"formData\": [], \"lineType\": \"newLine\", \"planBqid\": \"3\", \"planSlug\": \"zoiko-flex\", \"planType\": \"prepaid-plans\", \"planPrice\": \"13.00\", \"planTitle\": \"Zoiko Flex\", \"planDuration\": \"mo\"}]', '{\"total\": 18, \"discount\": 0, \"shipping\": 5, \"subtotal\": 13}', '{\"billingAddress\":{\"firstName\":\"Kessna\",\"lastName\":\"McDuffie\",\"companyName\":null,\"region\":\"United States (US)\",\"state\":\"FL\",\"city\":\"CLERMONT\",\"street\":\"4566 TAHOE CIR\",\"houseNumber\":\"Tahoe Circle\",\"zip\":\"34714\",\"phone\":\"7438848851\",\"email\":\"skm9@abc.com\"},\"shippingAddress\":{\"firstName\":\"Kessna\",\"lastName\":\"McDuffie\",\"companyName\":null,\"region\":\"United States (US)\",\"state\":\"FL\",\"city\":\"CLERMONT\",\"street\":\"4566 TAHOE CIR\",\"houseNumber\":\"Tahoe Circle\",\"zip\":\"34714\",\"phone\":\"7438848851\",\"email\":\"skm9@abc.com\"},\"cardAddress\":{\"firstName\":\"Kessna\",\"lastName\":\"McDuffie\",\"street\":\"4566 TAHOE CIR\",\"city\":\"CLERMONT\",\"state\":\"FL\",\"zip\":\"34714\",\"region\":\"United States (US)\",\"phone\":\"7438848851\"},\"cardDetails\":{\"cardNumber\":\"5348600116405256\",\"expiry\":\"01\\/30\",\"cvc\":\"876\"},\"coupon\":null,\"cart\":[{\"planTitle\":\"Zoiko Flex\",\"planSlug\":\"zoiko-flex\",\"planId\":2,\"planPrice\":\"13.00\",\"planDuration\":\"mo\",\"planBqid\":\"3\",\"planType\":\"prepaid-plans\",\"lineType\":\"newLine\",\"simType\":\"pSIM\",\"formData\":[],\"line_id\":724}],\"totals\":{\"subtotal\":13,\"shipping\":5,\"discount\":0,\"total\":18},\"agreedToTerms\":true,\"createdAt\":\"2025-10-25T05:57:15.383Z\",\"payment_type_id\":3,\"subscriber_id\":230,\"payment_method_id\":119,\"address_id\":508,\"address_attributes\":{\"address1\":\"4566 TAHOE CIR\",\"address2\":null,\"city\":\"CLERMONT\",\"state\":\"FL\",\"zip\":\"34714\",\"zip4\":\"6612\"},\"service_address_id\":508,\"line_id\":724,\"shipping_address_id\":508,\"bequick_order_id\":852,\"bequick_order_amount\":\"19.18\"}', NULL, 1, 3, 119, 230, 508, '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"zip4\": \"6612\", \"state\": \"FL\", \"address1\": \"4566 TAHOE CIR\", \"address2\": null}', 508, 508, 724, 852, 19.18, '2025-10-25 05:57:25', '2025-10-25 05:57:25'),
(17, '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"email\": \"skm9@abc.com\", \"phone\": \"7438848851\", \"state\": \"FL\", \"region\": \"United States (US)\", \"street\": \"4566 TAHOE CIR\", \"lastName\": \"McDuffie\", \"firstName\": \"Kessna\", \"companyName\": \"DriverX\", \"houseNumber\": \"Tahoe Circle\"}', '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"email\": \"skm9@abc.com\", \"phone\": \"7438848851\", \"state\": \"FL\", \"region\": \"United States (US)\", \"street\": \"4566 TAHOE CIR\", \"lastName\": \"McDuffie\", \"firstName\": \"Kessna\", \"companyName\": \"DriverX\", \"houseNumber\": \"Tahoe Circle\"}', NULL, '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"phone\": \"7438848851\", \"state\": \"FL\", \"region\": \"United States (US)\", \"street\": \"4566 TAHOE CIR\", \"lastName\": \"McDuffie\", \"firstName\": \"Kessna\"}', '{\"cvc\": \"876\", \"expiry\": \"01/30\", \"cardNumber\": \"5348600116405256\"}', '[{\"planId\": 2, \"line_id\": 730, \"simType\": \"pSIM\", \"formData\": [], \"lineType\": \"newLine\", \"planBqid\": \"3\", \"planSlug\": \"zoiko-flex\", \"planType\": \"prepaid-plans\", \"planPrice\": \"13.00\", \"planTitle\": \"Zoiko Flex\", \"planDuration\": \"mo\"}]', '{\"total\": 18, \"discount\": 0, \"shipping\": 5, \"subtotal\": 13}', '{\"billingAddress\":{\"firstName\":\"Kessna\",\"lastName\":\"McDuffie\",\"companyName\":\"DriverX\",\"region\":\"United States (US)\",\"state\":\"FL\",\"city\":\"CLERMONT\",\"street\":\"4566 TAHOE CIR\",\"houseNumber\":\"Tahoe Circle\",\"zip\":\"34714\",\"phone\":\"7438848851\",\"email\":\"skm9@abc.com\"},\"shippingAddress\":{\"firstName\":\"Kessna\",\"lastName\":\"McDuffie\",\"companyName\":\"DriverX\",\"region\":\"United States (US)\",\"state\":\"FL\",\"city\":\"CLERMONT\",\"street\":\"4566 TAHOE CIR\",\"houseNumber\":\"Tahoe Circle\",\"zip\":\"34714\",\"phone\":\"7438848851\",\"email\":\"skm9@abc.com\"},\"cardAddress\":{\"firstName\":\"Kessna\",\"lastName\":\"McDuffie\",\"street\":\"4566 TAHOE CIR\",\"city\":\"CLERMONT\",\"state\":\"FL\",\"zip\":\"34714\",\"region\":\"United States (US)\",\"phone\":\"7438848851\"},\"cardDetails\":{\"cardNumber\":\"5348600116405256\",\"expiry\":\"01\\/30\",\"cvc\":\"876\"},\"coupon\":null,\"cart\":[{\"planTitle\":\"Zoiko Flex\",\"planSlug\":\"zoiko-flex\",\"planId\":2,\"planPrice\":\"13.00\",\"planDuration\":\"mo\",\"planBqid\":\"3\",\"planType\":\"prepaid-plans\",\"lineType\":\"newLine\",\"simType\":\"pSIM\",\"formData\":[],\"line_id\":730}],\"totals\":{\"subtotal\":13,\"shipping\":5,\"discount\":0,\"total\":18},\"agreedToTerms\":true,\"createdAt\":\"2025-10-25T06:44:13.983Z\",\"payment_type_id\":3,\"subscriber_id\":230,\"payment_method_id\":125,\"address_id\":514,\"address_attributes\":{\"address1\":\"4566 TAHOE CIR\",\"address2\":null,\"city\":\"CLERMONT\",\"state\":\"FL\",\"zip\":\"34714\",\"zip4\":\"6612\"},\"service_address_id\":514,\"line_id\":730,\"shipping_address_id\":514,\"bequick_order_id\":858,\"bequick_order_amount\":\"19.18\"}', NULL, 1, 3, 125, 230, 514, '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"zip4\": \"6612\", \"state\": \"FL\", \"address1\": \"4566 TAHOE CIR\", \"address2\": null}', 514, 514, 730, 858, 19.18, '2025-10-25 06:44:22', '2025-10-25 06:44:22');
INSERT INTO `bqorders` (`id`, `billing_address`, `shipping_address`, `shipping_option`, `card_address`, `card_details`, `cart`, `totals`, `raw_data`, `coupon`, `agreed_to_terms`, `payment_type_id`, `payment_method_id`, `subscriber_id`, `address_id`, `address_attributes`, `service_address_id`, `shipping_address_id`, `line_id`, `bequick_order_id`, `bequick_order_amount`, `created_at`, `updated_at`) VALUES
(18, '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"email\": \"skm9@abc.com\", \"phone\": \"7438848851\", \"state\": \"FL\", \"region\": \"United States (US)\", \"street\": \"4566 TAHOE CIR\", \"lastName\": \"McDuffie\", \"firstName\": \"Kessna\", \"companyName\": \"DriverX\", \"houseNumber\": \"Tahoe Circle\"}', '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"email\": \"skm9@abc.com\", \"phone\": \"7438848851\", \"state\": \"FL\", \"region\": \"United States (US)\", \"street\": \"4566 TAHOE CIR\", \"lastName\": \"McDuffie\", \"firstName\": \"Kessna\", \"companyName\": \"DriverX\", \"houseNumber\": \"Tahoe Circle\"}', NULL, '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"phone\": \"7438848851\", \"state\": \"FL\", \"region\": \"United States (US)\", \"street\": \"4566 TAHOE CIR\", \"lastName\": \"McDuffie\", \"firstName\": \"Kessna\"}', '{\"cvc\": \"876\", \"expiry\": \"01/30\", \"cardNumber\": \"5348600116405256\"}', '[{\"planId\": 8, \"line_id\": 731, \"simType\": \"pSIM\", \"formData\": [], \"lineType\": \"newLine\", \"planBqid\": \"5\", \"planSlug\": \"zoiko-core\", \"planType\": \"postpaid-plans\", \"planPrice\": \"25.00\", \"planTitle\": \"Zoiko Core\", \"planDuration\": \"mo\"}]', '{\"total\": 30, \"discount\": 0, \"shipping\": 5, \"subtotal\": 25}', '{\"billingAddress\":{\"firstName\":\"Kessna\",\"lastName\":\"McDuffie\",\"companyName\":\"DriverX\",\"region\":\"United States (US)\",\"state\":\"FL\",\"city\":\"CLERMONT\",\"street\":\"4566 TAHOE CIR\",\"houseNumber\":\"Tahoe Circle\",\"zip\":\"34714\",\"phone\":\"7438848851\",\"email\":\"skm9@abc.com\"},\"shippingAddress\":{\"firstName\":\"Kessna\",\"lastName\":\"McDuffie\",\"companyName\":\"DriverX\",\"region\":\"United States (US)\",\"state\":\"FL\",\"city\":\"CLERMONT\",\"street\":\"4566 TAHOE CIR\",\"houseNumber\":\"Tahoe Circle\",\"zip\":\"34714\",\"phone\":\"7438848851\",\"email\":\"skm9@abc.com\"},\"cardAddress\":{\"firstName\":\"Kessna\",\"lastName\":\"McDuffie\",\"street\":\"4566 TAHOE CIR\",\"city\":\"CLERMONT\",\"state\":\"FL\",\"zip\":\"34714\",\"region\":\"United States (US)\",\"phone\":\"7438848851\"},\"cardDetails\":{\"cardNumber\":\"5348600116405256\",\"expiry\":\"01\\/30\",\"cvc\":\"876\"},\"coupon\":null,\"cart\":[{\"planTitle\":\"Zoiko Core\",\"planSlug\":\"zoiko-core\",\"planId\":8,\"planPrice\":\"25.00\",\"planDuration\":\"mo\",\"planBqid\":\"5\",\"planType\":\"postpaid-plans\",\"lineType\":\"newLine\",\"simType\":\"pSIM\",\"formData\":[],\"line_id\":731}],\"totals\":{\"subtotal\":25,\"shipping\":5,\"discount\":0,\"total\":30},\"agreedToTerms\":true,\"createdAt\":\"2025-10-25T07:59:17.214Z\",\"payment_type_id\":3,\"subscriber_id\":230,\"payment_method_id\":126,\"address_id\":515,\"address_attributes\":{\"address1\":\"4566 TAHOE CIR\",\"address2\":null,\"city\":\"CLERMONT\",\"state\":\"FL\",\"zip\":\"34714\",\"zip4\":\"6612\"},\"service_address_id\":515,\"line_id\":731,\"shipping_address_id\":515,\"bequick_order_id\":859,\"bequick_order_amount\":\"31.92\"}', NULL, 1, 3, 126, 230, 515, '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"zip4\": \"6612\", \"state\": \"FL\", \"address1\": \"4566 TAHOE CIR\", \"address2\": null}', 515, 515, 731, 859, 31.92, '2025-10-25 07:59:26', '2025-10-25 07:59:26'),
(19, '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"email\": \"skm9@abc.com\", \"phone\": \"7438848851\", \"state\": \"FL\", \"region\": \"United States (US)\", \"street\": \"4566 TAHOE CIR\", \"lastName\": \"McDuffie\", \"firstName\": \"Kessna\", \"companyName\": \"DriverX\", \"houseNumber\": \"Tahoe Circle\"}', '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"email\": \"skm9@abc.com\", \"phone\": \"7438848851\", \"state\": \"FL\", \"region\": \"United States (US)\", \"street\": \"4566 TAHOE CIR\", \"lastName\": \"McDuffie\", \"firstName\": \"Kessna\", \"companyName\": \"DriverX\", \"houseNumber\": \"Tahoe Circle\"}', NULL, '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"phone\": \"7438848851\", \"state\": \"FL\", \"region\": \"United States (US)\", \"street\": \"4566 TAHOE CIR\", \"lastName\": \"McDuffie\", \"firstName\": \"Kessna\"}', '{\"cvc\": \"876\", \"expiry\": \"01/30\", \"cardNumber\": \"5348600116405256\"}', '[{\"planId\": 7, \"line_id\": 734, \"simType\": \"pSIM\", \"formData\": [], \"lineType\": \"newLine\", \"planBqid\": \"1\", \"planSlug\": \"zoiko-lite\", \"planType\": \"postpaid-plans\", \"planPrice\": \"15.00\", \"planTitle\": \"Zoiko Lite\", \"planDuration\": \"mo\"}]', '{\"total\": 20, \"discount\": 0, \"shipping\": 5, \"subtotal\": 15}', '{\"billingAddress\":{\"firstName\":\"Kessna\",\"lastName\":\"McDuffie\",\"companyName\":\"DriverX\",\"region\":\"United States (US)\",\"state\":\"FL\",\"city\":\"CLERMONT\",\"street\":\"4566 TAHOE CIR\",\"houseNumber\":\"Tahoe Circle\",\"zip\":\"34714\",\"phone\":\"7438848851\",\"email\":\"skm9@abc.com\"},\"shippingAddress\":{\"firstName\":\"Kessna\",\"lastName\":\"McDuffie\",\"companyName\":\"DriverX\",\"region\":\"United States (US)\",\"state\":\"FL\",\"city\":\"CLERMONT\",\"street\":\"4566 TAHOE CIR\",\"houseNumber\":\"Tahoe Circle\",\"zip\":\"34714\",\"phone\":\"7438848851\",\"email\":\"skm9@abc.com\"},\"cardAddress\":{\"firstName\":\"Kessna\",\"lastName\":\"McDuffie\",\"street\":\"4566 TAHOE CIR\",\"city\":\"CLERMONT\",\"state\":\"FL\",\"zip\":\"34714\",\"region\":\"United States (US)\",\"phone\":\"7438848851\"},\"cardDetails\":{\"cardNumber\":\"5348600116405256\",\"expiry\":\"01\\/30\",\"cvc\":\"876\"},\"coupon\":null,\"cart\":[{\"planTitle\":\"Zoiko Lite\",\"planSlug\":\"zoiko-lite\",\"planId\":7,\"planPrice\":\"15.00\",\"planDuration\":\"mo\",\"planBqid\":\"1\",\"planType\":\"postpaid-plans\",\"lineType\":\"newLine\",\"simType\":\"pSIM\",\"formData\":[],\"line_id\":734}],\"totals\":{\"subtotal\":15,\"shipping\":5,\"discount\":0,\"total\":20},\"agreedToTerms\":true,\"createdAt\":\"2025-10-25T08:01:41.149Z\",\"payment_type_id\":3,\"subscriber_id\":230,\"payment_method_id\":129,\"address_id\":518,\"address_attributes\":{\"address1\":\"4566 TAHOE CIR\",\"address2\":null,\"city\":\"CLERMONT\",\"state\":\"FL\",\"zip\":\"34714\",\"zip4\":\"6612\"},\"service_address_id\":518,\"line_id\":734,\"shipping_address_id\":518,\"bequick_order_id\":862,\"bequick_order_amount\":\"21.34\"}', NULL, 1, 3, 129, 230, 518, '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"zip4\": \"6612\", \"state\": \"FL\", \"address1\": \"4566 TAHOE CIR\", \"address2\": null}', 518, 518, 734, 862, 21.34, '2025-10-25 08:01:48', '2025-10-25 08:01:48'),
(20, '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"email\": \"skm9@abc.com\", \"phone\": \"7438848851\", \"state\": \"FL\", \"region\": \"United States (US)\", \"street\": \"4566 TAHOE CIR\", \"lastName\": \"McDuffie\", \"firstName\": \"Kessna\", \"companyName\": \"duration_type\", \"houseNumber\": \"Tahoe Circle\"}', '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"email\": \"skm9@abc.com\", \"phone\": \"7438848851\", \"state\": \"FL\", \"region\": \"United States (US)\", \"street\": \"4566 TAHOE CIR\", \"lastName\": \"McDuffie\", \"firstName\": \"Kessna\", \"companyName\": \"duration_type\", \"houseNumber\": \"Tahoe Circle\"}', NULL, '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"phone\": \"7438848851\", \"state\": \"FL\", \"region\": \"United States (US)\", \"street\": \"4566 TAHOE CIR\", \"lastName\": \"McDuffie\", \"firstName\": \"Kessna\"}', '{\"cvc\": \"876\", \"expiry\": \"01/30\", \"cardNumber\": \"5348600116405256\"}', '[{\"planId\": 9, \"line_id\": 736, \"simType\": \"pSIM\", \"formData\": {\"priceQty\": 4}, \"lineType\": \"newLine\", \"planBqid\": \"6\", \"planSlug\": \"zoiko-max\", \"planType\": \"postpaid-plans\", \"planPrice\": \"50.00\", \"planTitle\": \"Zoiko Max\", \"planDuration\": \"mo\"}]', '{\"total\": 205, \"discount\": 0, \"shipping\": 5, \"subtotal\": 200}', '{\"billingAddress\":{\"firstName\":\"Kessna\",\"lastName\":\"McDuffie\",\"companyName\":\"duration_type\",\"region\":\"United States (US)\",\"state\":\"FL\",\"city\":\"CLERMONT\",\"street\":\"4566 TAHOE CIR\",\"houseNumber\":\"Tahoe Circle\",\"zip\":\"34714\",\"phone\":\"7438848851\",\"email\":\"skm9@abc.com\"},\"shippingAddress\":{\"firstName\":\"Kessna\",\"lastName\":\"McDuffie\",\"companyName\":\"duration_type\",\"region\":\"United States (US)\",\"state\":\"FL\",\"city\":\"CLERMONT\",\"street\":\"4566 TAHOE CIR\",\"houseNumber\":\"Tahoe Circle\",\"zip\":\"34714\",\"phone\":\"7438848851\",\"email\":\"skm9@abc.com\"},\"cardAddress\":{\"firstName\":\"Kessna\",\"lastName\":\"McDuffie\",\"street\":\"4566 TAHOE CIR\",\"city\":\"CLERMONT\",\"state\":\"FL\",\"zip\":\"34714\",\"region\":\"United States (US)\",\"phone\":\"7438848851\"},\"cardDetails\":{\"cardNumber\":\"5348600116405256\",\"expiry\":\"01\\/30\",\"cvc\":\"876\"},\"coupon\":null,\"cart\":[{\"planTitle\":\"Zoiko Max\",\"planSlug\":\"zoiko-max\",\"planId\":9,\"planPrice\":\"50.00\",\"planDuration\":\"mo\",\"planBqid\":\"6\",\"planType\":\"postpaid-plans\",\"lineType\":\"newLine\",\"simType\":\"pSIM\",\"formData\":{\"priceQty\":4},\"line_id\":736}],\"totals\":{\"subtotal\":200,\"shipping\":5,\"discount\":0,\"total\":205},\"agreedToTerms\":true,\"createdAt\":\"2025-10-25T09:46:06.317Z\",\"payment_type_id\":3,\"subscriber_id\":230,\"payment_method_id\":131,\"address_id\":520,\"address_attributes\":{\"address1\":\"4566 TAHOE CIR\",\"address2\":null,\"city\":\"CLERMONT\",\"state\":\"FL\",\"zip\":\"34714\",\"zip4\":\"6612\"},\"service_address_id\":520,\"line_id\":736,\"shipping_address_id\":520,\"bequick_order_id\":864,\"bequick_order_amount\":\"58.28\"}', NULL, 1, 3, 131, 230, 520, '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"zip4\": \"6612\", \"state\": \"FL\", \"address1\": \"4566 TAHOE CIR\", \"address2\": null}', 520, 520, 736, 864, 58.28, '2025-10-25 09:46:15', '2025-10-25 09:46:15'),
(21, '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"email\": \"skm9@abc.com\", \"phone\": \"7438848851\", \"state\": \"FL\", \"region\": \"United States (US)\", \"street\": \"4566 TAHOE CIR\", \"lastName\": \"McDuffie\", \"firstName\": \"Kessna\", \"companyName\": \"duration_type\", \"houseNumber\": \"Tahoe Circle\"}', '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"email\": \"skm9@abc.com\", \"phone\": \"7438848851\", \"state\": \"FL\", \"region\": \"United States (US)\", \"street\": \"4566 TAHOE CIR\", \"lastName\": \"McDuffie\", \"firstName\": \"Kessna\", \"companyName\": \"duration_type\", \"houseNumber\": \"Tahoe Circle\"}', NULL, '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"phone\": \"7438848851\", \"state\": \"FL\", \"region\": \"United States (US)\", \"street\": \"4566 TAHOE CIR\", \"lastName\": \"McDuffie\", \"firstName\": \"Kessna\"}', '{\"cvc\": \"876\", \"expiry\": \"01/30\", \"cardNumber\": \"5348600116405256\"}', '[{\"planId\": 9, \"line_id\": 737, \"simType\": \"pSIM\", \"formData\": [], \"lineType\": \"newLine\", \"planBqid\": \"6\", \"planSlug\": \"zoiko-max\", \"planType\": \"postpaid-plans\", \"planPrice\": \"50.00\", \"planTitle\": \"Zoiko Max\", \"planDuration\": \"mo\"}]', '{\"total\": 55, \"discount\": 0, \"shipping\": 5, \"subtotal\": 50}', '{\"billingAddress\":{\"firstName\":\"Kessna\",\"lastName\":\"McDuffie\",\"companyName\":\"duration_type\",\"region\":\"United States (US)\",\"state\":\"FL\",\"city\":\"CLERMONT\",\"street\":\"4566 TAHOE CIR\",\"houseNumber\":\"Tahoe Circle\",\"zip\":\"34714\",\"phone\":\"7438848851\",\"email\":\"skm9@abc.com\"},\"shippingAddress\":{\"firstName\":\"Kessna\",\"lastName\":\"McDuffie\",\"companyName\":\"duration_type\",\"region\":\"United States (US)\",\"state\":\"FL\",\"city\":\"CLERMONT\",\"street\":\"4566 TAHOE CIR\",\"houseNumber\":\"Tahoe Circle\",\"zip\":\"34714\",\"phone\":\"7438848851\",\"email\":\"skm9@abc.com\"},\"cardAddress\":{\"firstName\":\"Kessna\",\"lastName\":\"McDuffie\",\"street\":\"4566 TAHOE CIR\",\"city\":\"CLERMONT\",\"state\":\"FL\",\"zip\":\"34714\",\"region\":\"United States (US)\",\"phone\":\"7438848851\"},\"cardDetails\":{\"cardNumber\":\"5348600116405256\",\"expiry\":\"01\\/30\",\"cvc\":\"876\"},\"coupon\":null,\"cart\":[{\"planTitle\":\"Zoiko Max\",\"planSlug\":\"zoiko-max\",\"planId\":9,\"planPrice\":\"50.00\",\"planDuration\":\"mo\",\"planBqid\":\"6\",\"planType\":\"postpaid-plans\",\"lineType\":\"newLine\",\"simType\":\"pSIM\",\"formData\":[],\"line_id\":737}],\"totals\":{\"subtotal\":50,\"shipping\":5,\"discount\":0,\"total\":55},\"agreedToTerms\":true,\"createdAt\":\"2025-10-25T09:49:29.789Z\",\"payment_type_id\":3,\"subscriber_id\":230,\"payment_method_id\":132,\"address_id\":521,\"address_attributes\":{\"address1\":\"4566 TAHOE CIR\",\"address2\":null,\"city\":\"CLERMONT\",\"state\":\"FL\",\"zip\":\"34714\",\"zip4\":\"6612\"},\"service_address_id\":521,\"line_id\":737,\"shipping_address_id\":521,\"bequick_order_id\":865,\"bequick_order_amount\":\"58.28\"}', NULL, 1, 3, 132, 230, 521, '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"zip4\": \"6612\", \"state\": \"FL\", \"address1\": \"4566 TAHOE CIR\", \"address2\": null}', 521, 521, 737, 865, 58.28, '2025-10-25 09:49:39', '2025-10-25 09:49:39'),
(22, '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"email\": \"skm9@abc.com\", \"phone\": \"7438848851\", \"state\": \"FL\", \"region\": \"United States (US)\", \"street\": \"4566 TAHOE CIR\", \"lastName\": \"McDuffie\", \"firstName\": \"Kessna\", \"companyName\": \"duration_type\", \"houseNumber\": \"Tahoe Circle\"}', '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"email\": \"skm9@abc.com\", \"phone\": \"7438848851\", \"state\": \"FL\", \"region\": \"United States (US)\", \"street\": \"4566 TAHOE CIR\", \"lastName\": \"McDuffie\", \"firstName\": \"Kessna\", \"companyName\": \"duration_type\", \"houseNumber\": \"Tahoe Circle\"}', NULL, '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"phone\": \"7438848851\", \"state\": \"FL\", \"region\": \"United States (US)\", \"street\": \"4566 TAHOE CIR\", \"lastName\": \"McDuffie\", \"firstName\": \"Kessna\"}', '{\"cvc\": \"876\", \"expiry\": \"01/30\", \"cardNumber\": \"5348600116405256\"}', '[{\"planId\": 8, \"line_id\": 738, \"simType\": \"pSIM\", \"formData\": [], \"lineType\": \"newLine\", \"planBqid\": \"5\", \"planSlug\": \"zoiko-core\", \"planType\": \"postpaid-plans\", \"planPrice\": \"25.00\", \"planTitle\": \"Zoiko Core\", \"planDuration\": \"mo\"}]', '{\"total\": 30, \"discount\": 0, \"shipping\": 5, \"subtotal\": 25}', '{\"billingAddress\":{\"firstName\":\"Kessna\",\"lastName\":\"McDuffie\",\"companyName\":\"duration_type\",\"region\":\"United States (US)\",\"state\":\"FL\",\"city\":\"CLERMONT\",\"street\":\"4566 TAHOE CIR\",\"houseNumber\":\"Tahoe Circle\",\"zip\":\"34714\",\"phone\":\"7438848851\",\"email\":\"skm9@abc.com\"},\"shippingAddress\":{\"firstName\":\"Kessna\",\"lastName\":\"McDuffie\",\"companyName\":\"duration_type\",\"region\":\"United States (US)\",\"state\":\"FL\",\"city\":\"CLERMONT\",\"street\":\"4566 TAHOE CIR\",\"houseNumber\":\"Tahoe Circle\",\"zip\":\"34714\",\"phone\":\"7438848851\",\"email\":\"skm9@abc.com\"},\"cardAddress\":{\"firstName\":\"Kessna\",\"lastName\":\"McDuffie\",\"street\":\"4566 TAHOE CIR\",\"city\":\"CLERMONT\",\"state\":\"FL\",\"zip\":\"34714\",\"region\":\"United States (US)\",\"phone\":\"7438848851\"},\"cardDetails\":{\"cardNumber\":\"5348600116405256\",\"expiry\":\"01\\/30\",\"cvc\":\"876\"},\"coupon\":null,\"cart\":[{\"planTitle\":\"Zoiko Core\",\"planSlug\":\"zoiko-core\",\"planId\":8,\"planPrice\":\"25.00\",\"planDuration\":\"mo\",\"planBqid\":\"5\",\"planType\":\"postpaid-plans\",\"lineType\":\"newLine\",\"simType\":\"pSIM\",\"formData\":[],\"line_id\":738}],\"totals\":{\"subtotal\":25,\"shipping\":5,\"discount\":0,\"total\":30},\"agreedToTerms\":true,\"createdAt\":\"2025-10-25T09:53:18.696Z\",\"payment_type_id\":3,\"subscriber_id\":230,\"payment_method_id\":133,\"address_id\":522,\"address_attributes\":{\"address1\":\"4566 TAHOE CIR\",\"address2\":null,\"city\":\"CLERMONT\",\"state\":\"FL\",\"zip\":\"34714\",\"zip4\":\"6612\"},\"service_address_id\":522,\"line_id\":738,\"shipping_address_id\":522,\"bequick_order_id\":866,\"bequick_order_amount\":\"31.92\"}', NULL, 1, 3, 133, 230, 522, '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"zip4\": \"6612\", \"state\": \"FL\", \"address1\": \"4566 TAHOE CIR\", \"address2\": null}', 522, 522, 738, 866, 31.92, '2025-10-25 09:53:27', '2025-10-25 09:53:27'),
(23, '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"email\": \"skm9@abc.com\", \"phone\": \"7438848851\", \"state\": \"FL\", \"region\": \"United States (US)\", \"street\": \"4566 TAHOE CIR\", \"lastName\": \"McDuffie\", \"firstName\": \"Kessna\", \"companyName\": \"duration_type\", \"houseNumber\": \"Tahoe Circle\"}', '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"email\": \"skm9@abc.com\", \"phone\": \"7438848851\", \"state\": \"FL\", \"region\": \"United States (US)\", \"street\": \"4566 TAHOE CIR\", \"lastName\": \"McDuffie\", \"firstName\": \"Kessna\", \"companyName\": \"duration_type\", \"houseNumber\": \"Tahoe Circle\"}', NULL, '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"phone\": \"7438848851\", \"state\": \"FL\", \"region\": \"United States (US)\", \"street\": \"4566 TAHOE CIR\", \"lastName\": \"McDuffie\", \"firstName\": \"Kessna\"}', '{\"cvc\": \"876\", \"expiry\": \"01/30\", \"cardNumber\": \"5348600116405256\"}', '[{\"planId\": 13, \"line_id\": 744, \"simType\": \"pSIM\", \"formData\": [], \"lineType\": \"newLine\", \"planBqid\": \"9\", \"planSlug\": \"zoiko-business-advanced\", \"planType\": \"business-plans\", \"planPrice\": \"67.00\", \"planTitle\": \"Zoiko Business Advanced\", \"planDuration\": \"mo\"}]', '{\"total\": 72, \"discount\": 0, \"shipping\": 5, \"subtotal\": 67}', '{\"billingAddress\":{\"firstName\":\"Kessna\",\"lastName\":\"McDuffie\",\"companyName\":\"duration_type\",\"region\":\"United States (US)\",\"state\":\"FL\",\"city\":\"CLERMONT\",\"street\":\"4566 TAHOE CIR\",\"houseNumber\":\"Tahoe Circle\",\"zip\":\"34714\",\"phone\":\"7438848851\",\"email\":\"skm9@abc.com\"},\"shippingAddress\":{\"firstName\":\"Kessna\",\"lastName\":\"McDuffie\",\"companyName\":\"duration_type\",\"region\":\"United States (US)\",\"state\":\"FL\",\"city\":\"CLERMONT\",\"street\":\"4566 TAHOE CIR\",\"houseNumber\":\"Tahoe Circle\",\"zip\":\"34714\",\"phone\":\"7438848851\",\"email\":\"skm9@abc.com\"},\"cardAddress\":{\"firstName\":\"Kessna\",\"lastName\":\"McDuffie\",\"street\":\"4566 TAHOE CIR\",\"city\":\"CLERMONT\",\"state\":\"FL\",\"zip\":\"34714\",\"region\":\"United States (US)\",\"phone\":\"7438848851\"},\"cardDetails\":{\"cardNumber\":\"5348600116405256\",\"expiry\":\"01\\/30\",\"cvc\":\"876\"},\"coupon\":null,\"cart\":[{\"planTitle\":\"Zoiko Business Advanced\",\"planSlug\":\"zoiko-business-advanced\",\"planId\":13,\"planPrice\":\"67.00\",\"planDuration\":\"mo\",\"planBqid\":\"9\",\"planType\":\"business-plans\",\"lineType\":\"newLine\",\"simType\":\"pSIM\",\"formData\":[],\"line_id\":744}],\"totals\":{\"subtotal\":67,\"shipping\":5,\"discount\":0,\"total\":72},\"agreedToTerms\":true,\"createdAt\":\"2025-10-28T12:59:39.794Z\",\"payment_type_id\":3,\"subscriber_id\":230,\"payment_method_id\":139,\"address_id\":532,\"address_attributes\":{\"address1\":\"4566 TAHOE CIR\",\"address2\":null,\"city\":\"CLERMONT\",\"state\":\"FL\",\"zip\":\"34714\",\"zip4\":\"6612\"},\"service_address_id\":532,\"line_id\":744,\"shipping_address_id\":532,\"bequick_order_id\":867,\"bequick_order_amount\":\"75.44\"}', NULL, 1, 3, 139, 230, 532, '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"zip4\": \"6612\", \"state\": \"FL\", \"address1\": \"4566 TAHOE CIR\", \"address2\": null}', 532, 532, 744, 867, 75.44, '2025-10-28 13:00:11', '2025-10-28 13:00:11'),
(24, '{\"zip\": \"34714\", \"city\": \"USA\", \"email\": \"meshramkanchan1978.km@gmail.com\", \"phone\": \"08263848640\", \"state\": \"FL\", \"region\": \"United States (US)\", \"street\": \"4566 tahoe circle clermont\", \"lastName\": \"kanchan\", \"firstName\": \"kanchan\", \"companyName\": \"kanchan\", \"houseNumber\": \"clermont\"}', '{\"zip\": \"34714\", \"city\": \"USA\", \"email\": \"meshramkanchan1978.km@gmail.com\", \"phone\": \"08263848640\", \"state\": \"FL\", \"region\": \"United States (US)\", \"street\": \"4566 tahoe circle clermont\", \"lastName\": \"kanchan\", \"firstName\": \"kanchan\", \"companyName\": \"kanchan\", \"houseNumber\": \"clermont\"}', NULL, '{\"zip\": \"34714\", \"city\": \"USA\", \"phone\": \"08263848640\", \"state\": \"FL\", \"region\": \"United States (US)\", \"street\": \"4566 tahoe circle clermont\", \"lastName\": \"kanchan\", \"firstName\": \"kanchan\"}', '{\"cvc\": \"876\", \"expiry\": \"01/30\", \"cardNumber\": \"5348600116405256\"}', '[{\"planId\": 2, \"line_id\": 753, \"simType\": \"eSIM\", \"formData\": {\"imei\": \"352775627216071\"}, \"lineType\": \"newLine\", \"planBqid\": \"3\", \"planSlug\": \"zoiko-flex\", \"planType\": \"prepaid-plans\", \"planPrice\": \"13.00\", \"planTitle\": \"Zoiko Flex\", \"planDuration\": \"mo\"}]', '{\"total\": 18, \"discount\": 0, \"shipping\": 5, \"subtotal\": 13}', '{\"billingAddress\":{\"firstName\":\"kanchan\",\"lastName\":\"kanchan\",\"companyName\":\"kanchan\",\"region\":\"United States (US)\",\"state\":\"FL\",\"city\":\"USA\",\"street\":\"4566 tahoe circle clermont\",\"houseNumber\":\"clermont\",\"zip\":\"34714\",\"phone\":\"08263848640\",\"email\":\"meshramkanchan1978.km@gmail.com\"},\"shippingAddress\":{\"firstName\":\"kanchan\",\"lastName\":\"kanchan\",\"companyName\":\"kanchan\",\"region\":\"United States (US)\",\"state\":\"FL\",\"city\":\"USA\",\"street\":\"4566 tahoe circle clermont\",\"houseNumber\":\"clermont\",\"zip\":\"34714\",\"phone\":\"08263848640\",\"email\":\"meshramkanchan1978.km@gmail.com\"},\"cardAddress\":{\"firstName\":\"kanchan\",\"lastName\":\"kanchan\",\"street\":\"4566 tahoe circle clermont\",\"city\":\"USA\",\"state\":\"FL\",\"zip\":\"34714\",\"region\":\"United States (US)\",\"phone\":\"08263848640\"},\"cardDetails\":{\"cardNumber\":\"5348600116405256\",\"expiry\":\"01\\/30\",\"cvc\":\"876\"},\"coupon\":null,\"cart\":[{\"planTitle\":\"Zoiko Flex\",\"planSlug\":\"zoiko-flex\",\"planId\":2,\"planPrice\":\"13.00\",\"planDuration\":\"mo\",\"planBqid\":\"3\",\"planType\":\"prepaid-plans\",\"lineType\":\"newLine\",\"simType\":\"eSIM\",\"formData\":{\"imei\":\"352775627216071\"},\"line_id\":753}],\"totals\":{\"subtotal\":13,\"shipping\":5,\"discount\":0,\"total\":18},\"agreedToTerms\":true,\"createdAt\":\"2025-10-30T15:01:16.798Z\",\"payment_type_id\":3,\"subscriber_id\":96,\"payment_method_id\":140,\"address_id\":534,\"address_attributes\":{\"address1\":\"4566 TAHOE CIR\",\"address2\":null,\"city\":\"CLERMONT\",\"state\":\"FL\",\"zip\":\"34714\",\"zip4\":\"6612\"},\"service_address_id\":534,\"line_id\":753,\"shipping_address_id\":534,\"bequick_order_id\":868,\"bequick_order_amount\":\"14.18\"}', NULL, 1, 3, 140, 96, 534, '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"zip4\": \"6612\", \"state\": \"FL\", \"address1\": \"4566 TAHOE CIR\", \"address2\": null}', 534, 534, 753, 868, 14.18, '2025-10-30 15:01:31', '2025-10-30 15:01:31'),
(25, '{\"zip\": \"11238\", \"city\": \"Brooklyn\", \"email\": \"jebeakhweisuk@gmail.com\", \"phone\": \"4807650208\", \"state\": \"NY\", \"region\": \"United States (US)\", \"street\": \"367 Saint Marks Ave\", \"lastName\": \"Pan\", \"firstName\": \"Kelin\", \"companyName\": null, \"houseNumber\": \"Unit 529\"}', '{\"zip\": \"11238\", \"city\": \"Brooklyn\", \"email\": \"jebeakhweisuk@gmail.com\", \"phone\": \"4807650208\", \"state\": \"NY\", \"region\": \"United States (US)\", \"street\": \"367 Saint Marks Ave\", \"lastName\": \"Pan\", \"firstName\": \"Kelin\", \"companyName\": null, \"houseNumber\": \"Unit 529\"}', NULL, '{\"zip\": \"11238\", \"city\": \"Brooklyn\", \"phone\": \"4807650208\", \"state\": \"NY\", \"region\": \"United States (US)\", \"street\": \"367 Saint Marks Ave\", \"lastName\": \"Pan\", \"firstName\": \"Kelin\"}', '{\"cvc\": \"270\", \"expiry\": \"0530\", \"cardNumber\": \"5156769735641368\"}', '[{\"planId\": 7, \"line_id\": 786, \"simType\": \"eSIM\", \"formData\": {\"imei\": \"354860475868153\"}, \"lineType\": \"newLine\", \"planBqid\": \"1\", \"planSlug\": \"zoiko-lite\", \"planType\": \"postpaid-plans\", \"planPrice\": \"15.00\", \"planTitle\": \"Zoiko Lite\", \"planDuration\": \"mo\"}]', '{\"total\": 20, \"discount\": 0, \"shipping\": 5, \"subtotal\": 15}', '{\"billingAddress\":{\"firstName\":\"Kelin\",\"lastName\":\"Pan\",\"companyName\":null,\"region\":\"United States (US)\",\"state\":\"NY\",\"city\":\"Brooklyn\",\"street\":\"367 Saint Marks Ave\",\"houseNumber\":\"Unit 529\",\"zip\":\"11238\",\"phone\":\"4807650208\",\"email\":\"jebeakhweisuk@gmail.com\"},\"shippingAddress\":{\"firstName\":\"Kelin\",\"lastName\":\"Pan\",\"companyName\":null,\"region\":\"United States (US)\",\"state\":\"NY\",\"city\":\"Brooklyn\",\"street\":\"367 Saint Marks Ave\",\"houseNumber\":\"Unit 529\",\"zip\":\"11238\",\"phone\":\"4807650208\",\"email\":\"jebeakhweisuk@gmail.com\"},\"cardAddress\":{\"firstName\":\"Kelin\",\"lastName\":\"Pan\",\"street\":\"367 Saint Marks Ave\",\"city\":\"Brooklyn\",\"state\":\"NY\",\"zip\":\"11238\",\"region\":\"United States (US)\",\"phone\":\"4807650208\"},\"cardDetails\":{\"cardNumber\":\"5156769735641368\",\"expiry\":\"0530\",\"cvc\":\"270\"},\"coupon\":null,\"cart\":[{\"planTitle\":\"Zoiko Lite\",\"planSlug\":\"zoiko-lite\",\"planId\":7,\"planPrice\":\"15.00\",\"planDuration\":\"mo\",\"planBqid\":\"1\",\"planType\":\"postpaid-plans\",\"lineType\":\"newLine\",\"simType\":\"eSIM\",\"formData\":{\"imei\":\"354860475868153\"},\"line_id\":786}],\"totals\":{\"subtotal\":15,\"shipping\":5,\"discount\":0,\"total\":20},\"agreedToTerms\":true,\"createdAt\":\"2025-11-09T23:18:58.831Z\",\"payment_type_id\":3,\"subscriber_id\":233,\"payment_method_id\":142,\"address_id\":544,\"address_attributes\":{\"address1\":\"367 SAINT MARKS AVE\",\"address2\":null,\"city\":\"BROOKLYN\",\"state\":\"NY\",\"zip\":\"11238\",\"zip4\":\"2268\"},\"service_address_id\":544,\"line_id\":786,\"shipping_address_id\":544,\"bequick_order_id\":870,\"bequick_order_amount\":\"16.71\"}', NULL, 1, 3, 142, 233, 544, '{\"zip\": \"11238\", \"city\": \"BROOKLYN\", \"zip4\": \"2268\", \"state\": \"NY\", \"address1\": \"367 SAINT MARKS AVE\", \"address2\": null}', 544, 544, 786, 870, 16.71, '2025-11-09 23:19:13', '2025-11-09 23:19:13'),
(26, '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"email\": \"skm4@abc.com\", \"phone\": \"7438848851\", \"state\": \"FL\", \"region\": \"United States (US)\", \"street\": \"4566 TAHOE CIR\", \"lastName\": \"McDuffie\", \"firstName\": \"Kessna\", \"companyName\": null, \"houseNumber\": \"Tahoe Circle\"}', '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"email\": \"skm4@abc.com\", \"phone\": \"7438848851\", \"state\": \"FL\", \"region\": \"United States (US)\", \"street\": \"4566 TAHOE CIR\", \"lastName\": \"McDuffie\", \"firstName\": \"Kessna\", \"companyName\": null, \"houseNumber\": \"Tahoe Circle\"}', NULL, '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"phone\": \"7438848851\", \"state\": \"FL\", \"region\": \"United States (US)\", \"street\": \"4566 TAHOE CIR\", \"lastName\": \"McDuffie\", \"firstName\": \"Kessna\"}', '{\"cvc\": \"876\", \"expiry\": \"01/30\", \"cardNumber\": \"5348600116405256\"}', '[{\"planId\": 3, \"line_id\": 684, \"simType\": \"eSIM\", \"formData\": {\"mdn\": \"6262056198\", \"zip\": \"34714\", \"city\": \"CLERMONT\", \"imei\": \"353223612524448\", \"state\": \"FL\", \"address1\": \"4566 TAHOE CIR\", \"address2\": \"Tahoe Circle\", \"last_name\": \"McDuffie\", \"first_name\": \"Kessna\", \"carrier_account\": \"noxxfusion\", \"carrier_password\": \"3742\"}, \"lineType\": \"portNumber\", \"planBqid\": \"11\", \"planSlug\": \"zoiko-essentials\", \"planType\": \"prepaid-plans\", \"planPrice\": \"20.00\", \"planTitle\": \"Zoiko Essentials\", \"planDuration\": \"month\"}]', '{\"total\": 25, \"discount\": 0, \"shipping\": 5, \"subtotal\": 20}', '{\"billingAddress\":{\"firstName\":\"Kessna\",\"lastName\":\"McDuffie\",\"companyName\":null,\"region\":\"United States (US)\",\"state\":\"FL\",\"city\":\"CLERMONT\",\"street\":\"4566 TAHOE CIR\",\"houseNumber\":\"Tahoe Circle\",\"zip\":\"34714\",\"phone\":\"7438848851\",\"email\":\"skm4@abc.com\"},\"shippingAddress\":{\"firstName\":\"Kessna\",\"lastName\":\"McDuffie\",\"companyName\":null,\"region\":\"United States (US)\",\"state\":\"FL\",\"city\":\"CLERMONT\",\"street\":\"4566 TAHOE CIR\",\"houseNumber\":\"Tahoe Circle\",\"zip\":\"34714\",\"phone\":\"7438848851\",\"email\":\"skm4@abc.com\"},\"cardAddress\":{\"firstName\":\"Kessna\",\"lastName\":\"McDuffie\",\"street\":\"4566 TAHOE CIR\",\"city\":\"CLERMONT\",\"state\":\"FL\",\"zip\":\"34714\",\"region\":\"United States (US)\",\"phone\":\"7438848851\"},\"cardDetails\":{\"cardNumber\":\"5348600116405256\",\"expiry\":\"01\\/30\",\"cvc\":\"876\"},\"coupon\":null,\"cart\":[{\"planTitle\":\"Zoiko Essentials\",\"planSlug\":\"zoiko-essentials\",\"planId\":3,\"planPrice\":\"20.00\",\"planDuration\":\"month\",\"planBqid\":\"11\",\"planType\":\"prepaid-plans\",\"lineType\":\"portNumber\",\"simType\":\"eSIM\",\"formData\":{\"mdn\":\"6262056198\",\"first_name\":\"Kessna\",\"last_name\":\"McDuffie\",\"carrier_account\":\"noxxfusion\",\"carrier_password\":\"3742\",\"state\":\"FL\",\"city\":\"CLERMONT\",\"address1\":\"4566 TAHOE CIR\",\"address2\":\"Tahoe Circle\",\"zip\":\"34714\",\"imei\":\"353223612524448\"},\"line_id\":684}],\"totals\":{\"subtotal\":20,\"shipping\":5,\"discount\":0,\"total\":25},\"agreedToTerms\":true,\"createdAt\":\"2025-10-23T09:16:04.258Z\",\"payment_type_id\":3,\"subscriber_id\":217,\"payment_method_id\":79,\"address_id\":454,\"address_attributes\":{\"address1\":\"4566 TAHOE CIR\",\"address2\":null,\"city\":\"CLERMONT\",\"state\":\"FL\",\"zip\":\"34714\",\"zip4\":\"6612\"},\"service_address_id\":454,\"line_id\":684,\"shipping_address_id\":454,\"bequick_order_id\":812,\"bequick_order_amount\":\"21.63\"}', NULL, 1, 3, 79, 217, 454, '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"zip4\": \"6612\", \"state\": \"FL\", \"address1\": \"4566 TAHOE CIR\", \"address2\": null}', 454, 454, 684, 812, 21.63, '2025-11-28 11:28:17', '2025-11-28 11:28:17'),
(27, '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"email\": \"skm4@abc.com\", \"phone\": \"7438848851\", \"state\": \"FL\", \"region\": \"United States (US)\", \"street\": \"4566 TAHOE CIR\", \"lastName\": \"McDuffie\", \"firstName\": \"Kessna\", \"companyName\": null, \"houseNumber\": \"Tahoe Circle\"}', '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"email\": \"skm4@abc.com\", \"phone\": \"7438848851\", \"state\": \"FL\", \"region\": \"United States (US)\", \"street\": \"4566 TAHOE CIR\", \"lastName\": \"McDuffie\", \"firstName\": \"Kessna\", \"companyName\": null, \"houseNumber\": \"Tahoe Circle\"}', NULL, '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"phone\": \"7438848851\", \"state\": \"FL\", \"region\": \"United States (US)\", \"street\": \"4566 TAHOE CIR\", \"lastName\": \"McDuffie\", \"firstName\": \"Kessna\"}', '{\"cvc\": \"876\", \"expiry\": \"01/30\", \"cardNumber\": \"5348600116405256\"}', '[{\"planId\": 3, \"line_id\": 684, \"simType\": \"eSIM\", \"formData\": {\"mdn\": \"6262056198\", \"zip\": \"34714\", \"city\": \"CLERMONT\", \"imei\": \"353223612524448\", \"state\": \"FL\", \"address1\": \"4566 TAHOE CIR\", \"address2\": \"Tahoe Circle\", \"last_name\": \"McDuffie\", \"first_name\": \"Kessna\", \"carrier_account\": \"noxxfusion\", \"carrier_password\": \"3742\"}, \"lineType\": \"portNumber\", \"planBqid\": \"11\", \"planSlug\": \"zoiko-essentials\", \"planType\": \"prepaid-plans\", \"planPrice\": \"20.00\", \"planTitle\": \"Zoiko Essentials\", \"planDuration\": \"month\"}]', '{\"total\": 25, \"discount\": 0, \"shipping\": 5, \"subtotal\": 20}', '{\"billingAddress\":{\"firstName\":\"Kessna\",\"lastName\":\"McDuffie\",\"companyName\":null,\"region\":\"United States (US)\",\"state\":\"FL\",\"city\":\"CLERMONT\",\"street\":\"4566 TAHOE CIR\",\"houseNumber\":\"Tahoe Circle\",\"zip\":\"34714\",\"phone\":\"7438848851\",\"email\":\"skm4@abc.com\"},\"shippingAddress\":{\"firstName\":\"Kessna\",\"lastName\":\"McDuffie\",\"companyName\":null,\"region\":\"United States (US)\",\"state\":\"FL\",\"city\":\"CLERMONT\",\"street\":\"4566 TAHOE CIR\",\"houseNumber\":\"Tahoe Circle\",\"zip\":\"34714\",\"phone\":\"7438848851\",\"email\":\"skm4@abc.com\"},\"cardAddress\":{\"firstName\":\"Kessna\",\"lastName\":\"McDuffie\",\"street\":\"4566 TAHOE CIR\",\"city\":\"CLERMONT\",\"state\":\"FL\",\"zip\":\"34714\",\"region\":\"United States (US)\",\"phone\":\"7438848851\"},\"cardDetails\":{\"cardNumber\":\"5348600116405256\",\"expiry\":\"01\\/30\",\"cvc\":\"876\"},\"coupon\":null,\"cart\":[{\"planTitle\":\"Zoiko Essentials\",\"planSlug\":\"zoiko-essentials\",\"planId\":3,\"planPrice\":\"20.00\",\"planDuration\":\"month\",\"planBqid\":\"11\",\"planType\":\"prepaid-plans\",\"lineType\":\"portNumber\",\"simType\":\"eSIM\",\"formData\":{\"mdn\":\"6262056198\",\"first_name\":\"Kessna\",\"last_name\":\"McDuffie\",\"carrier_account\":\"noxxfusion\",\"carrier_password\":\"3742\",\"state\":\"FL\",\"city\":\"CLERMONT\",\"address1\":\"4566 TAHOE CIR\",\"address2\":\"Tahoe Circle\",\"zip\":\"34714\",\"imei\":\"353223612524448\"},\"line_id\":684}],\"totals\":{\"subtotal\":20,\"shipping\":5,\"discount\":0,\"total\":25},\"agreedToTerms\":true,\"createdAt\":\"2025-10-23T09:16:04.258Z\",\"payment_type_id\":3,\"subscriber_id\":217,\"payment_method_id\":79,\"address_id\":454,\"address_attributes\":{\"address1\":\"4566 TAHOE CIR\",\"address2\":null,\"city\":\"CLERMONT\",\"state\":\"FL\",\"zip\":\"34714\",\"zip4\":\"6612\"},\"service_address_id\":454,\"line_id\":684,\"shipping_address_id\":454,\"bequick_order_id\":812,\"bequick_order_amount\":\"21.63\"}', NULL, 1, 3, 79, 217, 454, '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"zip4\": \"6612\", \"state\": \"FL\", \"address1\": \"4566 TAHOE CIR\", \"address2\": null}', 454, 454, 684, 812, 21.63, '2025-11-28 11:30:06', '2025-11-28 11:30:06'),
(28, '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"email\": \"kessna26@gmail.com\", \"phone\": \"07438848851\", \"state\": \"FL\", \"region\": \"United States (US)\", \"street\": \"4566 TAHOE CIR\", \"lastName\": \"McDuffie\", \"firstName\": \"Kessna\", \"companyName\": \"dfgsdgfdgf\", \"houseNumber\": \"Tahoe Circle\"}', '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"email\": \"kessna26@gmail.com\", \"phone\": \"07438848851\", \"state\": \"FL\", \"region\": \"United States (US)\", \"street\": \"4566 TAHOE CIR\", \"lastName\": \"McDuffie\", \"firstName\": \"Kessna\", \"companyName\": \"dfgsdgfdgf\", \"houseNumber\": \"Tahoe Circle\"}', NULL, '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"phone\": \"07438848851\", \"state\": \"FL\", \"region\": \"United States (US)\", \"street\": \"4566 TAHOE CIR\", \"lastName\": \"McDuffie\", \"firstName\": \"Kessna\"}', '{\"cvc\": \"214\", \"expiry\": \"01/30\", \"cardNumber\": \"5348600116405256\"}', '[{\"type\": \"plan\", \"planId\": 3, \"simType\": \"pSIM\", \"formData\": [], \"lineType\": \"newLine\", \"planBqid\": \"11\", \"planSlug\": \"zoiko-essentials\", \"planType\": \"prepaid-plans\", \"planPrice\": \"20.00\", \"planTitle\": \"Zoiko Essentials\", \"planDuration\": \"mo\"}, {\"id\": 25, \"qty\": 1, \"name\": \"iPhone 12 Mini\", \"slug\": \"iphone-12-mini\", \"type\": \"device\", \"color\": \"Red\", \"image\": \"https://zmapi.zoikomobile.co.uk/storage/products/iphone-12-mini.webp\", \"planId\": 25, \"simType\": \"N/A\", \"storage\": \"128GB\", \"formData\": {\"price\": 277.25, \"priceQty\": 1}, \"lineType\": \"device\", \"planSlug\": \"iphone-12-mini\", \"condition\": \"A2-Excellent\", \"planPrice\": 277.25, \"planTitle\": \"iPhone 12 Mini\"}]', '{\"total\": 307.24, \"discount\": 0, \"shipping\": 9.99, \"subtotal\": 297.25}', '{\"billingAddress\":{\"firstName\":\"Kessna\",\"lastName\":\"McDuffie\",\"companyName\":\"dfgsdgfdgf\",\"region\":\"United States (US)\",\"state\":\"FL\",\"city\":\"CLERMONT\",\"street\":\"4566 TAHOE CIR\",\"houseNumber\":\"Tahoe Circle\",\"zip\":\"34714\",\"phone\":\"07438848851\",\"email\":\"kessna26@gmail.com\"},\"shippingAddress\":{\"firstName\":\"Kessna\",\"lastName\":\"McDuffie\",\"companyName\":\"dfgsdgfdgf\",\"region\":\"United States (US)\",\"state\":\"FL\",\"city\":\"CLERMONT\",\"street\":\"4566 TAHOE CIR\",\"houseNumber\":\"Tahoe Circle\",\"zip\":\"34714\",\"phone\":\"07438848851\",\"email\":\"kessna26@gmail.com\"},\"shippingOption\":{\"label\":\"Standard (3-5 Days)\",\"value\":9.99},\"cardAddress\":{\"firstName\":\"Kessna\",\"lastName\":\"McDuffie\",\"street\":\"4566 TAHOE CIR\",\"city\":\"CLERMONT\",\"state\":\"FL\",\"zip\":\"34714\",\"region\":\"United States (US)\",\"phone\":\"07438848851\"},\"cardDetails\":{\"cardNumber\":\"5348600116405256\",\"expiry\":\"01\\/30\",\"cvc\":\"214\"},\"coupon\":null,\"cart\":[{\"type\":\"plan\",\"planTitle\":\"Zoiko Essentials\",\"planSlug\":\"zoiko-essentials\",\"planId\":3,\"planPrice\":\"20.00\",\"planDuration\":\"mo\",\"planBqid\":\"11\",\"planType\":\"prepaid-plans\",\"lineType\":\"newLine\",\"simType\":\"pSIM\",\"formData\":[]},{\"type\":\"device\",\"id\":25,\"slug\":\"iphone-12-mini\",\"name\":\"iPhone 12 Mini\",\"image\":\"https:\\/\\/zmapi.zoikomobile.co.uk\\/storage\\/products\\/iphone-12-mini.webp\",\"color\":\"Red\",\"storage\":\"128GB\",\"condition\":\"A2-Excellent\",\"qty\":1,\"planId\":25,\"planSlug\":\"iphone-12-mini\",\"planTitle\":\"iPhone 12 Mini\",\"planPrice\":277.25,\"lineType\":\"device\",\"simType\":\"N\\/A\",\"formData\":{\"priceQty\":1,\"price\":277.25}}],\"totals\":{\"subtotal\":297.25,\"shipping\":9.99,\"discount\":0,\"total\":307.24},\"agreedToTerms\":true,\"createdAt\":\"2025-11-27T10:48:31.089Z\",\"payment_type_id\":3,\"subscriber_id\":55}', NULL, 1, 3, NULL, 55, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-11-28 11:30:46', '2025-11-28 11:30:46'),
(29, '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"email\": \"kessna26@gmail.com\", \"phone\": \"07438848851\", \"state\": \"FL\", \"region\": \"United States (US)\", \"street\": \"4566 TAHOE CIR\", \"lastName\": \"McDuffie\", \"firstName\": \"Kessna\", \"companyName\": \"dfgsdgfdgf\", \"houseNumber\": \"Tahoe Circle\"}', '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"email\": \"kessna26@gmail.com\", \"phone\": \"07438848851\", \"state\": \"FL\", \"region\": \"United States (US)\", \"street\": \"4566 TAHOE CIR\", \"lastName\": \"McDuffie\", \"firstName\": \"Kessna\", \"companyName\": \"dfgsdgfdgf\", \"houseNumber\": \"Tahoe Circle\"}', NULL, '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"phone\": \"07438848851\", \"state\": \"FL\", \"region\": \"United States (US)\", \"street\": \"4566 TAHOE CIR\", \"lastName\": \"McDuffie\", \"firstName\": \"Kessna\"}', '{\"cvc\": \"214\", \"expiry\": \"01/30\", \"cardNumber\": \"5348600116405256\"}', '[{\"type\": \"plan\", \"planId\": 3, \"simType\": \"pSIM\", \"formData\": [], \"lineType\": \"newLine\", \"planBqid\": \"11\", \"planSlug\": \"zoiko-essentials\", \"planType\": \"prepaid-plans\", \"planPrice\": \"20.00\", \"planTitle\": \"Zoiko Essentials\", \"planDuration\": \"mo\"}, {\"id\": 25, \"qty\": 1, \"name\": \"iPhone 12 Mini\", \"slug\": \"iphone-12-mini\", \"type\": \"device\", \"color\": \"Red\", \"image\": \"https://zmapi.zoikomobile.co.uk/storage/products/iphone-12-mini.webp\", \"planId\": 25, \"simType\": \"N/A\", \"storage\": \"128GB\", \"formData\": {\"price\": 277.25, \"priceQty\": 1}, \"lineType\": \"device\", \"planSlug\": \"iphone-12-mini\", \"condition\": \"A2-Excellent\", \"planPrice\": 277.25, \"planTitle\": \"iPhone 12 Mini\"}]', '{\"total\": 307.24, \"discount\": 0, \"shipping\": 9.99, \"subtotal\": 297.25}', '{\"billingAddress\":{\"firstName\":\"Kessna\",\"lastName\":\"McDuffie\",\"companyName\":\"dfgsdgfdgf\",\"region\":\"United States (US)\",\"state\":\"FL\",\"city\":\"CLERMONT\",\"street\":\"4566 TAHOE CIR\",\"houseNumber\":\"Tahoe Circle\",\"zip\":\"34714\",\"phone\":\"07438848851\",\"email\":\"kessna26@gmail.com\"},\"shippingAddress\":{\"firstName\":\"Kessna\",\"lastName\":\"McDuffie\",\"companyName\":\"dfgsdgfdgf\",\"region\":\"United States (US)\",\"state\":\"FL\",\"city\":\"CLERMONT\",\"street\":\"4566 TAHOE CIR\",\"houseNumber\":\"Tahoe Circle\",\"zip\":\"34714\",\"phone\":\"07438848851\",\"email\":\"kessna26@gmail.com\"},\"shippingOption\":{\"label\":\"Standard (3-5 Days)\",\"value\":9.99},\"cardAddress\":{\"firstName\":\"Kessna\",\"lastName\":\"McDuffie\",\"street\":\"4566 TAHOE CIR\",\"city\":\"CLERMONT\",\"state\":\"FL\",\"zip\":\"34714\",\"region\":\"United States (US)\",\"phone\":\"07438848851\"},\"cardDetails\":{\"cardNumber\":\"5348600116405256\",\"expiry\":\"01\\/30\",\"cvc\":\"214\"},\"coupon\":null,\"cart\":[{\"type\":\"plan\",\"planTitle\":\"Zoiko Essentials\",\"planSlug\":\"zoiko-essentials\",\"planId\":3,\"planPrice\":\"20.00\",\"planDuration\":\"mo\",\"planBqid\":\"11\",\"planType\":\"prepaid-plans\",\"lineType\":\"newLine\",\"simType\":\"pSIM\",\"formData\":[]},{\"type\":\"device\",\"id\":25,\"slug\":\"iphone-12-mini\",\"name\":\"iPhone 12 Mini\",\"image\":\"https:\\/\\/zmapi.zoikomobile.co.uk\\/storage\\/products\\/iphone-12-mini.webp\",\"color\":\"Red\",\"storage\":\"128GB\",\"condition\":\"A2-Excellent\",\"qty\":1,\"planId\":25,\"planSlug\":\"iphone-12-mini\",\"planTitle\":\"iPhone 12 Mini\",\"planPrice\":277.25,\"lineType\":\"device\",\"simType\":\"N\\/A\",\"formData\":{\"priceQty\":1,\"price\":277.25}}],\"totals\":{\"subtotal\":297.25,\"shipping\":9.99,\"discount\":0,\"total\":307.24},\"agreedToTerms\":true,\"createdAt\":\"2025-11-27T10:48:31.089Z\",\"payment_type_id\":3,\"subscriber_id\":55}', NULL, 1, 3, NULL, 55, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-11-28 11:30:50', '2025-11-28 11:30:50'),
(30, '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"email\": \"kessna26@gmail.com\", \"phone\": \"07438848851\", \"state\": \"FL\", \"region\": \"United States (US)\", \"street\": \"4566 TAHOE CIR\", \"lastName\": \"McDuffie\", \"firstName\": \"Kessna\", \"companyName\": \"dfgsdgfdgf\", \"houseNumber\": \"Tahoe Circle\"}', '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"email\": \"kessna26@gmail.com\", \"phone\": \"07438848851\", \"state\": \"FL\", \"region\": \"United States (US)\", \"street\": \"4566 TAHOE CIR\", \"lastName\": \"McDuffie\", \"firstName\": \"Kessna\", \"companyName\": \"dfgsdgfdgf\", \"houseNumber\": \"Tahoe Circle\"}', NULL, '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"phone\": \"07438848851\", \"state\": \"FL\", \"region\": \"United States (US)\", \"street\": \"4566 TAHOE CIR\", \"lastName\": \"McDuffie\", \"firstName\": \"Kessna\"}', '{\"cvc\": \"214\", \"expiry\": \"01/30\", \"cardNumber\": \"5348600116405256\"}', '[{\"type\": \"plan\", \"planId\": 3, \"simType\": \"pSIM\", \"formData\": [], \"lineType\": \"newLine\", \"planBqid\": \"11\", \"planSlug\": \"zoiko-essentials\", \"planType\": \"prepaid-plans\", \"planPrice\": \"20.00\", \"planTitle\": \"Zoiko Essentials\", \"planDuration\": \"mo\"}, {\"id\": 25, \"qty\": 1, \"name\": \"iPhone 12 Mini\", \"slug\": \"iphone-12-mini\", \"type\": \"device\", \"color\": \"Red\", \"image\": \"https://zmapi.zoikomobile.co.uk/storage/products/iphone-12-mini.webp\", \"planId\": 25, \"simType\": \"N/A\", \"storage\": \"128GB\", \"formData\": {\"price\": 277.25, \"priceQty\": 1}, \"lineType\": \"device\", \"planSlug\": \"iphone-12-mini\", \"condition\": \"A2-Excellent\", \"planPrice\": 277.25, \"planTitle\": \"iPhone 12 Mini\"}]', '{\"total\": 307.24, \"discount\": 0, \"shipping\": 9.99, \"subtotal\": 297.25}', '{\"billingAddress\":{\"firstName\":\"Kessna\",\"lastName\":\"McDuffie\",\"companyName\":\"dfgsdgfdgf\",\"region\":\"United States (US)\",\"state\":\"FL\",\"city\":\"CLERMONT\",\"street\":\"4566 TAHOE CIR\",\"houseNumber\":\"Tahoe Circle\",\"zip\":\"34714\",\"phone\":\"07438848851\",\"email\":\"kessna26@gmail.com\"},\"shippingAddress\":{\"firstName\":\"Kessna\",\"lastName\":\"McDuffie\",\"companyName\":\"dfgsdgfdgf\",\"region\":\"United States (US)\",\"state\":\"FL\",\"city\":\"CLERMONT\",\"street\":\"4566 TAHOE CIR\",\"houseNumber\":\"Tahoe Circle\",\"zip\":\"34714\",\"phone\":\"07438848851\",\"email\":\"kessna26@gmail.com\"},\"shippingOption\":{\"label\":\"Standard (3-5 Days)\",\"value\":9.99},\"cardAddress\":{\"firstName\":\"Kessna\",\"lastName\":\"McDuffie\",\"street\":\"4566 TAHOE CIR\",\"city\":\"CLERMONT\",\"state\":\"FL\",\"zip\":\"34714\",\"region\":\"United States (US)\",\"phone\":\"07438848851\"},\"cardDetails\":{\"cardNumber\":\"5348600116405256\",\"expiry\":\"01\\/30\",\"cvc\":\"214\"},\"coupon\":null,\"cart\":[{\"type\":\"plan\",\"planTitle\":\"Zoiko Essentials\",\"planSlug\":\"zoiko-essentials\",\"planId\":3,\"planPrice\":\"20.00\",\"planDuration\":\"mo\",\"planBqid\":\"11\",\"planType\":\"prepaid-plans\",\"lineType\":\"newLine\",\"simType\":\"pSIM\",\"formData\":[]},{\"type\":\"device\",\"id\":25,\"slug\":\"iphone-12-mini\",\"name\":\"iPhone 12 Mini\",\"image\":\"https:\\/\\/zmapi.zoikomobile.co.uk\\/storage\\/products\\/iphone-12-mini.webp\",\"color\":\"Red\",\"storage\":\"128GB\",\"condition\":\"A2-Excellent\",\"qty\":1,\"planId\":25,\"planSlug\":\"iphone-12-mini\",\"planTitle\":\"iPhone 12 Mini\",\"planPrice\":277.25,\"lineType\":\"device\",\"simType\":\"N\\/A\",\"formData\":{\"priceQty\":1,\"price\":277.25}}],\"totals\":{\"subtotal\":297.25,\"shipping\":9.99,\"discount\":0,\"total\":307.24},\"agreedToTerms\":true,\"createdAt\":\"2025-11-27T10:48:31.089Z\",\"payment_type_id\":3,\"subscriber_id\":55}', NULL, 1, 3, NULL, 55, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-11-28 11:45:55', '2025-11-28 11:45:55'),
(31, '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"email\": \"kessna26@gmail.com\", \"phone\": \"07438848851\", \"state\": \"FL\", \"region\": \"United States (US)\", \"street\": \"4566 TAHOE CIR\", \"lastName\": \"McDuffie\", \"firstName\": \"Kessna\", \"companyName\": \"dfgsdgfdgf\", \"houseNumber\": \"Tahoe Circle\"}', '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"email\": \"kessna26@gmail.com\", \"phone\": \"07438848851\", \"state\": \"FL\", \"region\": \"United States (US)\", \"street\": \"4566 TAHOE CIR\", \"lastName\": \"McDuffie\", \"firstName\": \"Kessna\", \"companyName\": \"dfgsdgfdgf\", \"houseNumber\": \"Tahoe Circle\"}', '{\"label\": \"Standard (3-5 Days)\", \"value\": 9.99}', '{\"zip\": \"34714\", \"city\": \"CLERMONT\", \"phone\": \"07438848851\", \"state\": \"FL\", \"region\": \"United States (US)\", \"street\": \"4566 TAHOE CIR\", \"lastName\": \"McDuffie\", \"firstName\": \"Kessna\"}', '{\"cvc\": \"214\", \"expiry\": \"01/30\", \"cardNumber\": \"5348600116405256\"}', '[{\"type\": \"plan\", \"planId\": 3, \"simType\": \"pSIM\", \"formData\": [], \"lineType\": \"newLine\", \"planBqid\": \"11\", \"planSlug\": \"zoiko-essentials\", \"planType\": \"prepaid-plans\", \"planPrice\": \"20.00\", \"planTitle\": \"Zoiko Essentials\", \"planDuration\": \"mo\"}, {\"id\": 25, \"qty\": 1, \"name\": \"iPhone 12 Mini\", \"slug\": \"iphone-12-mini\", \"type\": \"device\", \"color\": \"Red\", \"image\": \"https://zmapi.zoikomobile.co.uk/storage/products/iphone-12-mini.webp\", \"planId\": 25, \"simType\": \"N/A\", \"storage\": \"128GB\", \"formData\": {\"price\": 277.25, \"priceQty\": 1}, \"lineType\": \"device\", \"planSlug\": \"iphone-12-mini\", \"condition\": \"A2-Excellent\", \"planPrice\": 277.25, \"planTitle\": \"iPhone 12 Mini\"}]', '{\"total\": 307.24, \"discount\": 0, \"shipping\": 9.99, \"subtotal\": 297.25}', '{\"billingAddress\":{\"firstName\":\"Kessna\",\"lastName\":\"McDuffie\",\"companyName\":\"dfgsdgfdgf\",\"region\":\"United States (US)\",\"state\":\"FL\",\"city\":\"CLERMONT\",\"street\":\"4566 TAHOE CIR\",\"houseNumber\":\"Tahoe Circle\",\"zip\":\"34714\",\"phone\":\"07438848851\",\"email\":\"kessna26@gmail.com\"},\"shippingAddress\":{\"firstName\":\"Kessna\",\"lastName\":\"McDuffie\",\"companyName\":\"dfgsdgfdgf\",\"region\":\"United States (US)\",\"state\":\"FL\",\"city\":\"CLERMONT\",\"street\":\"4566 TAHOE CIR\",\"houseNumber\":\"Tahoe Circle\",\"zip\":\"34714\",\"phone\":\"07438848851\",\"email\":\"kessna26@gmail.com\"},\"shippingOption\":{\"label\":\"Standard (3-5 Days)\",\"value\":9.99},\"cardAddress\":{\"firstName\":\"Kessna\",\"lastName\":\"McDuffie\",\"street\":\"4566 TAHOE CIR\",\"city\":\"CLERMONT\",\"state\":\"FL\",\"zip\":\"34714\",\"region\":\"United States (US)\",\"phone\":\"07438848851\"},\"cardDetails\":{\"cardNumber\":\"5348600116405256\",\"expiry\":\"01\\/30\",\"cvc\":\"214\"},\"coupon\":null,\"cart\":[{\"type\":\"plan\",\"planTitle\":\"Zoiko Essentials\",\"planSlug\":\"zoiko-essentials\",\"planId\":3,\"planPrice\":\"20.00\",\"planDuration\":\"mo\",\"planBqid\":\"11\",\"planType\":\"prepaid-plans\",\"lineType\":\"newLine\",\"simType\":\"pSIM\",\"formData\":[]},{\"type\":\"device\",\"id\":25,\"slug\":\"iphone-12-mini\",\"name\":\"iPhone 12 Mini\",\"image\":\"https:\\/\\/zmapi.zoikomobile.co.uk\\/storage\\/products\\/iphone-12-mini.webp\",\"color\":\"Red\",\"storage\":\"128GB\",\"condition\":\"A2-Excellent\",\"qty\":1,\"planId\":25,\"planSlug\":\"iphone-12-mini\",\"planTitle\":\"iPhone 12 Mini\",\"planPrice\":277.25,\"lineType\":\"device\",\"simType\":\"N\\/A\",\"formData\":{\"priceQty\":1,\"price\":277.25}}],\"totals\":{\"subtotal\":297.25,\"shipping\":9.99,\"discount\":0,\"total\":307.24},\"agreedToTerms\":true,\"createdAt\":\"2025-11-27T10:48:31.089Z\",\"payment_type_id\":3,\"subscriber_id\":55}', NULL, 1, 3, NULL, 55, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-11-28 11:52:05', '2025-11-28 11:52:05');

-- --------------------------------------------------------

--
-- Table structure for table `carts`
--

CREATE TABLE `carts` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `carts`
--

INSERT INTO `carts` (`id`, `user_id`, `created_at`, `updated_at`) VALUES
(8, 3, '2025-05-28 22:58:02', '2025-05-28 22:58:02'),
(9, 4, '2025-06-11 04:09:15', '2025-06-11 04:09:15'),
(10, 5, '2025-06-11 04:21:08', '2025-06-11 04:21:08'),
(18, 1, '2025-06-13 07:32:13', '2025-06-13 07:32:13');

-- --------------------------------------------------------

--
-- Table structure for table `cart_items`
--

CREATE TABLE `cart_items` (
  `id` bigint UNSIGNED NOT NULL,
  `cart_id` bigint UNSIGNED NOT NULL,
  `product_id` bigint UNSIGNED DEFAULT NULL,
  `quantity` bigint DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cart_items`
--

INSERT INTO `cart_items` (`id`, `cart_id`, `product_id`, `quantity`, `created_at`, `updated_at`) VALUES
(7, 8, 4, 1, '2025-06-11 04:06:14', '2025-06-11 04:06:14'),
(8, 9, 4, 1, '2025-06-11 04:09:36', '2025-06-11 04:09:36'),
(9, 9, 3, 2, '2025-06-11 04:10:21', '2025-06-11 04:20:32'),
(10, 9, 1, 9, '2025-06-11 04:10:40', '2025-06-11 04:22:55'),
(11, 10, 3, 9, '2025-06-11 04:21:43', '2025-06-11 04:23:19'),
(12, 10, 4, 1, '2025-06-11 04:24:10', '2025-06-11 04:24:10'),
(28, 18, 1, 4, '2025-06-13 07:50:46', '2025-06-14 01:51:50'),
(29, 18, 3, 2, '2025-06-16 00:59:17', '2025-06-16 01:09:14');

-- --------------------------------------------------------

--
-- Table structure for table `cities`
--

CREATE TABLE `cities` (
  `id` int UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `state_id` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cities`
--

INSERT INTO `cities` (`id`, `name`, `state_id`, `created_at`, `updated_at`) VALUES
(1, 'Calcutta', 1, '2025-05-28 05:23:07', '2025-05-28 05:27:15'),
(2, 'Howrah', 1, '2025-05-28 05:24:07', '2025-05-28 05:24:07'),
(4, 'Shimla', 2, '2025-06-09 00:37:58', '2025-06-09 00:37:58'),
(5, 'Chandigarh', 5, '2025-06-09 00:39:20', '2025-06-09 00:39:20'),
(6, 'Asanshol', 1, '2025-06-16 07:13:27', '2025-06-16 07:14:04'),
(7, 'Murshidabad', 1, '2025-06-16 07:14:32', '2025-06-16 07:14:32'),
(8, 'Panipath', 5, '2025-06-16 07:15:55', '2025-06-16 07:15:55');

-- --------------------------------------------------------

--
-- Table structure for table `contacts`
--

CREATE TABLE `contacts` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `message` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `contacts`
--

INSERT INTO `contacts` (`id`, `name`, `email`, `phone`, `message`, `created_at`, `updated_at`) VALUES
(33, 'Ryan Robb', 'cowboybrian03@aol.com', '+16474878855', 'I\'m interested in your postpaid Zoiko Lite plan and was wondering about:\nIt says Unlimited high speed 5G data and then says 5GB premium data. Can you tell me what speed is high vs premium. Secondly, how many free minuted do I get to call India? The webpage is not very clear after the first few countries that start with the letter A. Lastly, what monthly free allowances (calls, text and data) do I have when roaming in Canada or Mexico? Am I able to call and text Canada to Canada, USA, Mexico while I am in Canada? Kindly email your response. Thank you', '2025-11-12 18:50:46', '2025-11-12 18:50:46'),
(35, 'RyyNFGnvojjAmjLuHZURI', 'munelege06@gmail.com', '4931653142', 'qEAdpyDXsdZoIFDik', '2025-11-14 01:32:55', '2025-11-14 01:32:55'),
(36, 'Kelin Pan', 'jebeakhweisuk@gmail.com', '4807650208', 'l contacted Zoiko support by phone a few days ago. The agent told me because l am not in the United States now. The esim can\'t be activated and he told me l can request cancellation of this phone number and get a refund. Could you please kindly help me to cancel this phone number and issue a refund for me. l\'d be much appreciated. When l come back to the United States l will browse another plan in Zoiko Mobile. Thank you very much.', '2025-11-14 23:10:22', '2025-11-14 23:10:22'),
(37, 'wvuOpWumwwuLxNatCcjnHXuN', 'girifezehu505@gmail.com', '9637565931', 'UMnSUCYtpuemvEqyMzhcsjq', '2025-11-23 11:34:33', '2025-11-23 11:34:33'),
(38, 'zjHoAnYSkSbBghHCc', 'tokogijow62@gmail.com', '3804786440', 'GjcfBEIgpJZIUeaP', '2025-11-28 19:41:07', '2025-11-28 19:41:07');

-- --------------------------------------------------------

--
-- Table structure for table `countries`
--

CREATE TABLE `countries` (
  `id` int UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `shortname` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phonecode` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `countries`
--

INSERT INTO `countries` (`id`, `name`, `shortname`, `phonecode`, `created_at`, `updated_at`) VALUES
(1, 'India', 'IN', '+91', '2025-05-28 05:09:29', '2025-05-28 05:09:29'),
(5, 'United States', 'US', '+1', '2025-06-02 04:38:21', '2025-07-10 23:46:29'),
(6, 'Canada', 'CA', '+1', '2025-06-08 22:29:10', '2025-07-10 23:47:40'),
(7, 'Australia', 'AU', '+61', '2025-06-14 02:03:46', '2025-07-10 23:47:24'),
(8, 'England', 'EN', '+44', '2025-07-10 23:48:56', '2025-07-10 23:48:56'),
(9, 'Bangladesh', 'BEN', '+880', '2025-07-11 03:54:33', '2025-07-11 03:54:33'),
(10, 'Thiland', 'THI', '+66', '2025-07-13 23:55:58', '2025-07-13 23:55:58');

-- --------------------------------------------------------

--
-- Table structure for table `coupons`
--

CREATE TABLE `coupons` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `limit` int DEFAULT NULL COMMENT 'Total usage limit',
  `used_count` int UNSIGNED NOT NULL DEFAULT '0',
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `discount` decimal(10,2) NOT NULL DEFAULT '0.00',
  `type` enum('flat','percentage') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'flat',
  `is_use_once_per_customer` tinyint(1) NOT NULL DEFAULT '1',
  `related_product` json DEFAULT NULL COMMENT 'Array of product IDs',
  `related_plan` json DEFAULT NULL COMMENT 'Array of plan IDs',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `coupons`
--

INSERT INTO `coupons` (`id`, `name`, `slug`, `limit`, `used_count`, `user_id`, `discount`, `type`, `is_use_once_per_customer`, `related_product`, `related_plan`, `created_at`, `updated_at`) VALUES
(1, 'Coupon1', 'coupon1', 10, 0, NULL, 10.00, 'percentage', 1, '[\"3\", \"24\"]', '[\"14\", \"12\"]', '2025-10-10 08:52:20', '2025-10-10 08:52:47'),
(2, 'Coupon', 'coupon', 10, 0, 1, 10.00, 'percentage', 1, '[]', '[]', '2025-10-13 09:13:34', '2025-10-13 09:13:34'),
(3, 'Copon2', 'copon2', 10, 0, NULL, 55.00, 'flat', 1, '[]', '[]', '2025-10-13 13:07:33', '2025-10-13 13:11:11'),
(4, 'Coupon3', 'coupon3', 100, 0, NULL, 15.00, 'percentage', 1, '[]', '[]', '2025-10-27 12:12:48', '2025-10-27 12:14:09'),
(5, 'ZOIKO50', 'zoiko50', NULL, 0, NULL, 50.00, 'percentage', 1, '[]', '[]', '2025-11-27 16:54:29', '2025-11-29 08:43:52');

-- --------------------------------------------------------

--
-- Table structure for table `currencies`
--

CREATE TABLE `currencies` (
  `id` bigint UNSIGNED NOT NULL,
  `country_id` int UNSIGNED DEFAULT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `symbol` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `currencies`
--

INSERT INTO `currencies` (`id`, `country_id`, `name`, `symbol`, `created_at`, `updated_at`) VALUES
(1, 5, 'Us Doller', '$', '2025-05-28 04:45:58', '2025-06-08 22:30:41'),
(2, 1, 'Indian Rupee', 'INR', '2025-05-28 04:46:49', '2025-06-08 22:24:16'),
(6, 6, 'CAD', 'CA$', '2025-06-08 22:30:20', '2025-06-08 22:30:20'),
(7, 7, 'AUD', 'AU$', '2025-06-14 02:25:46', '2025-06-14 02:25:46'),
(8, 10, 'Thai Baht', '฿', '2025-07-13 23:57:46', '2025-07-13 23:59:00');

-- --------------------------------------------------------

--
-- Table structure for table `customer_cards`
--

CREATE TABLE `customer_cards` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `card_number` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `card_holder_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `exp_month` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `exp_year` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cvv` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `card_number_hash` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `customer_cards`
--

INSERT INTO `customer_cards` (`id`, `user_id`, `card_number`, `card_holder_name`, `exp_month`, `exp_year`, `cvv`, `card_number_hash`, `created_at`, `updated_at`) VALUES
(14, 1, 'eyJpdiI6IlhraUtzZzE3MUsySWVPQWJJQTRqTGc9PSIsInZhbHVlIjoieW9vcEg3T1AzcUxvejUwa1hlQlpLd0JxWHR4WmlNRVFXTFFZTHVabVJBaz0iLCJtYWMiOiI0NjZhZDkzMTVkMTI1MTRiZDMxZWVmYWZhMjgyMjQ3MWExYzk3NmJmYjEzYTFhOTU2YTlmZGQyOTgxNjhjMGQ1IiwidGFnIjoiIn0=', 'Anowar Sadat', '09', '2027', 'eyJpdiI6ImVMZzV0c3U5dCtVV3lkSk01OTVVNWc9PSIsInZhbHVlIjoiTFdmUGRieDNVRDdzYlUyRmhZUTJHQT09IiwibWFjIjoiYzYzZDBkMzJhZTQ5ZDM5M2FjMjJlNDMwOGJmYjVjYWZlOTQ1ZDI3MTU2NmZmMzUxMDAwMzdhZDAwYWMxM2MzNCIsInRhZyI6IiJ9', 'c573eb882a79ef68aa8c0ecca6ec2b4c7f4d7325e6c95899d80422b210b7b2bd', '2025-11-08 10:44:04', '2025-11-08 10:44:04'),
(17, 1, 'eyJpdiI6Ii90Ynl6Y21sYjEwS1FCRU9XMHdPZ3c9PSIsInZhbHVlIjoiRzVwalZwOUtsUWk3ZWNjdGlQVzQyTGxXWWdGTG95UE9DTDUzUU4rL3JGTT0iLCJtYWMiOiIzOTcxOTNiMmY3ZDQzZmU5MGY2ZGQzMTFiMmZhOWU5OTM0NWI4YzE5MjlmMGNmNmI5NmUwNTY1OTdhYTIxNGFiIiwidGFnIjoiIn0=', 'Kessna McDuffie', '01', '2030', 'eyJpdiI6ImxmKzVaWXJBd1JYZzRZaW9aUk5na2c9PSIsInZhbHVlIjoiZ0ppak9aQW56M2RkQUVsSHkwWm5GZz09IiwibWFjIjoiMmQzNGE2NzlkZDNmZDZmZjlkYzE3MjlhMTkwNmVkNmE2NWJlY2ZkMGQ2M2IyYmE2MDBhZGM1MDQ1OGMyMzJlNSIsInRhZyI6IiJ9', '00c39a31a446e032dee594544b0dee3a837cb20dd7f9a8f649b592fcc6e06cd6', '2025-11-11 07:07:16', '2025-11-11 07:07:16');

-- --------------------------------------------------------

--
-- Table structure for table `discount_types`
--

CREATE TABLE `discount_types` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `email_templates`
--

CREATE TABLE `email_templates` (
  `id` bigint UNSIGNED NOT NULL,
  `template_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `from_email` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `to_email` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `reply_to_email` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `subject` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `message` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `email_templates`
--

INSERT INTO `email_templates` (`id`, `template_name`, `from_email`, `to_email`, `reply_to_email`, `subject`, `message`, `created_at`, `updated_at`) VALUES
(1, 'template_name1', NULL, NULL, NULL, NULL, 'Updated content', '2025-05-29 00:07:41', '2025-05-29 00:12:00'),
(2, 'template_name2', NULL, NULL, NULL, NULL, NULL, '2025-05-29 00:08:22', '2025-05-29 00:08:22'),
(3, 'template_name3', NULL, NULL, NULL, NULL, NULL, '2025-05-29 00:08:35', '2025-05-29 00:08:35'),
(5, 'template_name5', NULL, NULL, NULL, NULL, NULL, '2025-05-29 00:08:52', '2025-05-29 00:08:52'),
(6, 'template_name6', NULL, NULL, NULL, NULL, NULL, '2025-05-29 00:08:59', '2025-05-29 00:08:59'),
(7, 'template_name7', NULL, NULL, NULL, NULL, NULL, '2025-05-29 00:10:08', '2025-05-29 00:10:08'),
(8, 'template_name8', NULL, NULL, NULL, 'Welcome', 'Hello!', '2025-05-29 00:11:33', '2025-05-29 00:11:33'),
(9, 'template_name9', NULL, NULL, NULL, 'Welcome', 'Hello!', '2025-05-29 00:11:46', '2025-05-29 00:11:46'),
(10, 'template_name10', NULL, NULL, NULL, 'Welcome', 'Hello!', '2025-05-29 00:14:42', '2025-05-29 00:14:42'),
(11, 'Test email template', 'karteeka.arya28@gmail.com', 'karteeka.arya28@gmail.com', 'karteeka.arya28@gmail.com', 'aaaa', '<pre>ggggg kjhlj kj lkjjlljn</pre>', '2025-06-26 04:36:58', '2025-06-26 04:44:23'),
(12, 'Test email template2', 'sales@supremonutrition.com', 'sales@supremonutrition.com', 'sales@supremonutrition.com', 'Test emailtemplate', '<p>Hi, How are you.</p>', '2025-06-26 04:53:33', '2025-06-26 04:53:33');

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `faqs`
--

CREATE TABLE `faqs` (
  `id` bigint UNSIGNED NOT NULL,
  `question` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `answer` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `order` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `faq_type` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `faq_category` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `product_id` bigint UNSIGNED DEFAULT NULL,
  `page_id` bigint UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `menus`
--

CREATE TABLE `menus` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `position` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` int DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `menus`
--

INSERT INTO `menus` (`id`, `name`, `position`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Front', '1', 1, '2025-05-28 03:58:49', '2025-06-23 04:13:21'),
(2, 'Home', '2', 1, '2025-05-28 03:59:26', '2025-06-23 04:13:39'),
(4, 'Products', '3', 1, '2025-06-23 04:14:41', '2025-06-23 04:14:41'),
(5, 'Sidebar menu', '4', 1, '2025-06-23 04:48:32', '2025-06-23 04:48:32');

-- --------------------------------------------------------

--
-- Table structure for table `menu_items`
--

CREATE TABLE `menu_items` (
  `id` bigint UNSIGNED NOT NULL,
  `menu_id` bigint UNSIGNED DEFAULT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `url` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `target` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `css_class` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `css_id` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `item_order` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int UNSIGNED NOT NULL,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2014_10_12_000000_create_users_table', 1),
(2, '2014_10_12_100000_create_password_reset_tokens_table', 1),
(3, '2016_06_01_000001_create_oauth_auth_codes_table', 1),
(4, '2016_06_01_000002_create_oauth_access_tokens_table', 1),
(5, '2016_06_01_000003_create_oauth_refresh_tokens_table', 1),
(6, '2016_06_01_000004_create_oauth_clients_table', 1),
(7, '2016_06_01_000005_create_oauth_personal_access_clients_table', 1),
(8, '2019_08_19_000000_create_failed_jobs_table', 1),
(9, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(10, '2024_03_06_084208_create_pages_table', 1),
(11, '2024_03_13_051311_create_permission_tables', 1),
(12, '2024_03_14_050754_create_reset_code_passwords_table', 1),
(13, '2024_03_15_065113_create_contacts_table', 1),
(14, '2024_03_16_043205_create_products_table', 1),
(15, '2024_03_18_052723_create_product_categories_table', 1),
(16, '2024_03_18_054116_add_category_id_to_products', 1),
(17, '2024_03_19_122611_create_discount_types', 1),
(18, '2024_03_20_063325_create_product_attributes', 1),
(19, '2024_03_20_112457_create_country_state_city_tables', 1),
(20, '2024_03_22_070048_create_currencies_table', 1),
(21, '2024_03_22_072024_add_country_id_to_currencies', 1),
(22, '2024_03_22_103842_create_faqs_table', 1),
(23, '2024_03_22_132607_create_menus_table', 1),
(24, '2024_03_22_132716_create_menu_items_table', 1),
(25, '2024_03_23_062248_add_menu_id_to_menu_items', 1),
(26, '2024_03_27_043503_create_user_addresses_table', 1),
(27, '2024_03_27_060551_add_user_id_to_user_addresses', 1),
(28, '2024_03_27_085937_create_carts_table', 1),
(29, '2024_03_27_115640_create_cart_items_table', 1),
(30, '2024_03_27_120845_add_cart_id_to_cart_items', 1),
(31, '2024_03_27_121005_add_product_id_to_cart_items', 1),
(32, '2024_04_02_093735_create_orders_table', 1),
(33, '2024_04_02_103555_add_user_id_to_orders', 1),
(34, '2024_04_02_104331_add_currency_id_to_orders', 1),
(35, '2024_04_02_104531_add_billing_address_id_to_orders', 1),
(36, '2024_04_02_104644_add_shipping_address_id_to_orders', 1),
(37, '2024_05_20_065044_create_order_items_table', 1),
(38, '2024_05_20_080440_add_order_id_to_order_items', 1),
(39, '2024_05_20_113500_create_email_templates_table', 1),
(40, '2025_05_27_083620_remove_role_id_from_users_table', 1),
(41, '2014_10_12_100000_create_password_resets_table', 2),
(42, '2025_08_28_090652_create_user_profiles_table', 3),
(43, '2025_09_01_071534_add_extra_fields_to_faqs_table', 3),
(44, '2025_09_03_070600_create_plans_table', 4),
(45, '2025_09_03_071409_add_column_to_products_table', 4),
(46, '2025_09_03_071915_add_fields_to_plans_table', 4),
(47, '2025_09_03_082215_add_title_subtitle__to_plans_table', 4),
(48, '2025_09_03_120203_add_plan_type_to_plans_table', 4),
(49, '2025_09_03_121806_add_user_type_to_users_table', 4),
(50, '2025_09_25_141604_create_plan_type_table', 5),
(51, '2025_09_25_143145_add_plan_type_id_to_plans_table', 6),
(52, '2025_09_26_131858_add_plan_image_seo_fiels', 6),
(53, '2025_09_25_124621_update_plan_type_collumn', 7),
(54, '2025_09_25_142741_create_plan_types_table_new', 7),
(55, '2025_09_26_120000_add_slug_to_plans_products_and_product_categories', 7),
(56, '2025_09_26_120000_make_bq_id_nullable_in_plans_table', 7),
(57, '2025_09_29_134813_add_subscriber_id_to_users_table', 7),
(58, '2025_10_07_085024_change_duration_value_type_in_plans_table', 8),
(59, '2025_10_07_085805_change_plan_type_to_varchar_in_plans_table', 8),
(60, '2025_10_07_000000_add_featured_image_to_plans_table', 9),
(61, '2025_10_09_142048_create_coupons_table', 10),
(62, '2025_10_13_075816_update_coupons_and_orders_tables', 11),
(63, '2025_10_22_165645_create_bqorders_table', 12),
(64, '2025_10_23_103512_add_new_fields_to_bqorders_table', 13),
(65, '2025_10_30_043432_create_animal_partnerships_table', 14),
(66, '2025_10_30_082008_create_switch_saves_table', 15),
(67, '2025_10_31_144541_create_postal_service_workers_table', 16),
(68, '2025_11_06_000000_create_animal_worker_registrations_table', 17),
(69, '2025_11_08_052838_create_subscribers_table', 18),
(70, '2025_11_08_072426_create_customer_cards_table', 19),
(71, '2025_11_08_080046_add_card_number_hash_to_customer_cards_table', 20),
(72, '2025_11_11_110155_create_partner_with_us_forms_table', 21),
(73, '2025_11_12_060559_create_become_affiliate_forms_table', 22),
(74, '2025_11_12_104912_add_estimated_monthly_purchase_to_become_affiliate_forms_table', 23),
(75, '2025_11_12_115327_create_become_retailer_forms_table', 24),
(76, '2025_11_13_052132_create_student_discount_forms_table', 25),
(77, '2025_11_13_070046_create_military_discount_forms_table', 26),
(78, '2025_11_13_115013_add_variants_to_products_table', 27),
(79, '2025_11_19_084806_create_black_friday_form_submissions_table', 28),
(80, '2025_11_24_084349_add_details_json_to_products_table', 29),
(81, '2025_11_28_114101_add_shipping_option_to_bqorders_table', 30),
(82, '2025_11_29_083227_add_is_use_once_per_customer_to_coupons_table', 31);

-- --------------------------------------------------------

--
-- Table structure for table `military_discount_forms`
--

CREATE TABLE `military_discount_forms` (
  `id` bigint UNSIGNED NOT NULL,
  `fname` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `countrycode` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `statusproof` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `plan` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cat` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `concent` tinyint(1) NOT NULL DEFAULT '0',
  `terms` tinyint(1) NOT NULL DEFAULT '0',
  `family` json DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `model_has_permissions`
--

CREATE TABLE `model_has_permissions` (
  `permission_id` bigint UNSIGNED NOT NULL,
  `model_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `model_has_permissions`
--

INSERT INTO `model_has_permissions` (`permission_id`, `model_type`, `model_id`) VALUES
(1, 'App\\Models\\User', 1),
(2, 'App\\Models\\User', 1),
(3, 'App\\Models\\User', 1),
(4, 'App\\Models\\User', 1),
(6, 'App\\Models\\User', 1);

-- --------------------------------------------------------

--
-- Table structure for table `model_has_roles`
--

CREATE TABLE `model_has_roles` (
  `role_id` bigint UNSIGNED NOT NULL,
  `model_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `model_has_roles`
--

INSERT INTO `model_has_roles` (`role_id`, `model_type`, `model_id`) VALUES
(1, 'App\\Models\\User', 1),
(2, 'App\\Models\\User', 3),
(2, 'App\\Models\\User', 4),
(1, 'App\\Models\\User', 5),
(1, 'App\\Models\\User', 6),
(4, 'App\\Models\\User', 7),
(2, 'App\\Models\\User', 8),
(2, 'App\\Models\\User', 9),
(4, 'App\\Models\\User', 11),
(2, 'App\\Models\\User', 12),
(2, 'App\\Models\\User', 13),
(3, 'App\\Models\\User', 14),
(2, 'App\\Models\\User', 15),
(2, 'App\\Models\\User', 16),
(2, 'App\\Models\\User', 17),
(2, 'App\\Models\\User', 21),
(2, 'App\\Models\\User', 22),
(1, 'App\\Models\\User', 23),
(2, 'App\\Models\\User', 29),
(2, 'App\\Models\\User', 30),
(3, 'App\\Models\\User', 31),
(4, 'App\\Models\\User', 32),
(2, 'App\\Models\\User', 33),
(2, 'App\\Models\\User', 34),
(2, 'App\\Models\\User', 35),
(2, 'App\\Models\\User', 36),
(2, 'App\\Models\\User', 37),
(2, 'App\\Models\\User', 38),
(2, 'App\\Models\\User', 39),
(2, 'App\\Models\\User', 40),
(2, 'App\\Models\\User', 41),
(2, 'App\\Models\\User', 42),
(2, 'App\\Models\\User', 43),
(2, 'App\\Models\\User', 44),
(2, 'App\\Models\\User', 45),
(2, 'App\\Models\\User', 46),
(2, 'App\\Models\\User', 47),
(2, 'App\\Models\\User', 48),
(2, 'App\\Models\\User', 49),
(2, 'App\\Models\\User', 50),
(2, 'App\\Models\\User', 51),
(2, 'App\\Models\\User', 52),
(2, 'App\\Models\\User', 53),
(2, 'App\\Models\\User', 54),
(2, 'App\\Models\\User', 55),
(2, 'App\\Models\\User', 56),
(2, 'App\\Models\\User', 57),
(2, 'App\\Models\\User', 58),
(2, 'App\\Models\\User', 59),
(2, 'App\\Models\\User', 60),
(2, 'App\\Models\\User', 61),
(2, 'App\\Models\\User', 62),
(2, 'App\\Models\\User', 63),
(2, 'App\\Models\\User', 64),
(2, 'App\\Models\\User', 65),
(2, 'App\\Models\\User', 66),
(2, 'App\\Models\\User', 67),
(2, 'App\\Models\\User', 68),
(2, 'App\\Models\\User', 69),
(2, 'App\\Models\\User', 70),
(2, 'App\\Models\\User', 71),
(2, 'App\\Models\\User', 72),
(2, 'App\\Models\\User', 73),
(2, 'App\\Models\\User', 74),
(2, 'App\\Models\\User', 75),
(2, 'App\\Models\\User', 76),
(2, 'App\\Models\\User', 77),
(2, 'App\\Models\\User', 78),
(2, 'App\\Models\\User', 79);

-- --------------------------------------------------------

--
-- Table structure for table `oauth_access_tokens`
--

CREATE TABLE `oauth_access_tokens` (
  `id` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `client_id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `scopes` text COLLATE utf8mb4_unicode_ci,
  `revoked` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `expires_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `oauth_access_tokens`
--

INSERT INTO `oauth_access_tokens` (`id`, `user_id`, `client_id`, `name`, `scopes`, `revoked`, `created_at`, `updated_at`, `expires_at`) VALUES
('000ea1268b9550714934fd928af326e8873a48cb0de6258a74d8b02bacc4055b31ba5862db2abdaa', 2, 1, 'appToken', '[]', 0, '2025-05-27 04:09:56', '2025-05-27 04:09:56', '2026-05-27 09:39:56'),
('01cf1526a0a5b9eefe0865b76387e8df81170954275612a7068ddcb90e0d76f9ff5d5259d8f459ac', 15, 1, 'appToken', '[]', 0, '2025-05-28 03:26:42', '2025-05-28 03:26:42', '2026-05-28 08:56:42'),
('02c3b62ced425959be0224f5f54ffe8fd0aaf9ef1bc7e115a32a882f19b98e77d8707e87ec799274', 1, 1, 'appToken', '[]', 0, '2025-05-27 04:09:47', '2025-05-27 04:09:47', '2026-05-27 09:39:47'),
('04d645210fe2a774202784a0671213594ea9ed023addfb945c9ab5626484a6952507e31f4758d888', 1, 1, 'appToken', '[]', 0, '2025-10-14 05:50:48', '2025-10-14 05:50:48', '2026-10-14 05:50:48'),
('05db75bb23ff0bc6946249e073c31a2b136f2dfa3205e597113ec17a4f7d1b07b7e44b86aca731fa', 47, 1, 'appToken', '[]', 0, '2025-10-21 10:58:43', '2025-10-21 10:58:43', '2026-10-21 10:58:43'),
('06e376996144cecd1d707c0b098b9483d1a28dfb2ad78346148b156bc143a0abf55ca26e5b27143b', 52, 1, 'appToken', '[]', 0, '2025-10-29 07:00:28', '2025-10-29 07:00:28', '2026-10-29 07:00:28'),
('09500ca2a659aa71c3325764d81e653f30202f916601fbcfd8ce0a432f309c82929cec6ee194b7a4', 1, 1, 'appToken', '[]', 0, '2025-10-24 10:45:52', '2025-10-24 10:45:52', '2026-10-24 10:45:52'),
('09c0b38104af5797de9244546ca280c1308c7ad1f67fb6388ae31137bde6510ad166f1d33ba51a3a', 1, 1, 'appToken', '[]', 0, '2025-10-17 12:41:38', '2025-10-17 12:41:38', '2026-10-17 12:41:38'),
('0a96791b874f5d5994f8be96ce3f42f93c80d88a6dbb55220fedf57be7f4b3bf273114929f0c21f7', 48, 1, 'appToken', '[]', 0, '2025-10-14 12:40:31', '2025-10-14 12:40:31', '2026-10-14 12:40:31'),
('0ae19e2f3699ad70341d8ef750df5bc442e97cc763f07bf5797ba5f2ef7570174dd01eceeebade0b', 1, 1, 'appToken', '[]', 0, '2025-11-08 10:41:51', '2025-11-08 10:41:51', '2026-11-08 10:41:51'),
('0c611d9b06bf6869814cbc77a20ccc8b61b967b59bc60a05828d139299052feaf9275b0be44bcba9', 38, 1, 'appToken', '[]', 0, '2025-09-30 12:01:59', '2025-09-30 12:01:59', '2026-09-30 12:01:59'),
('0c8172e3d2e72da079811a183f56c142118fe28e764fbadf05420a51c58e9b0a67d055e97b56d9a3', 1, 1, 'appToken', '[]', 0, '2025-11-17 05:00:32', '2025-11-17 05:00:32', '2026-11-17 05:00:32'),
('0d027c099d92509e050e398e19dd4d4d82f89881837046663f6440814d231ac9c51ae75ea18016cb', 49, 1, 'appToken', '[]', 0, '2025-10-15 04:57:22', '2025-10-15 04:57:22', '2026-10-15 04:57:22'),
('0d9cace6290626c6e40f3304b21147913c6d7b90a111853accddd8690614d12163e79edf81de37fd', 1, 1, 'appToken', '[]', 0, '2025-10-24 10:02:59', '2025-10-24 10:02:59', '2026-10-24 10:02:59'),
('0fb0ff5cf62762911590499fd38680dfba56435b09010385b3ba6f7b32c1611c0b3fdf37605ac4a7', 44, 1, 'appToken', '[]', 0, '2025-10-13 12:58:15', '2025-10-13 12:58:15', '2026-10-13 12:58:15'),
('10052231b482810b4e6e75bf784f7b93f1809119e2385f9c314a29bc306a82d5229b659d56da8248', 6, 1, 'appToken', '[]', 0, '2025-05-27 23:42:08', '2025-05-27 23:42:08', '2026-05-28 05:12:08'),
('1005971e468d604c250f6bf4fa9af24c07a326bc76b6e48f4a9c0f4af56637dc559ddf10e2da08b1', 1, 1, 'appToken', '[]', 1, '2025-09-25 06:42:29', '2025-09-25 06:56:17', '2026-09-25 06:42:29'),
('109e2ceffeb05c694a21cb4991c9d259ed527d5667f845c56aab68356d8eea122f0a1a508cbf234d', 1, 1, 'appToken', '[]', 0, '2025-07-02 02:11:11', '2025-07-02 02:11:11', '2026-07-02 07:41:11'),
('114389c8265f78da721adc1f50aa9f555c538bce01cd9a42a9fd37bfa304ce7243d0c776c1e8b783', 1, 1, 'appToken', '[]', 0, '2025-10-15 17:42:16', '2025-10-15 17:42:16', '2026-10-15 17:42:16'),
('133345cdd8c7a29a05c5fe91e66b430cb53d8d5b50a759c4df60797d06130be6df376edbc4de0bbb', 1, 1, 'appToken', '[]', 0, '2025-10-14 10:20:36', '2025-10-14 10:20:36', '2026-10-14 10:20:36'),
('144d69979a26bb4cd6eb7ea7f1d131dd8c33001b3b1ee9fda62fe24994f3a369b4c0901732ea684a', 51, 1, 'appToken', '[]', 0, '2025-10-29 11:45:21', '2025-10-29 11:45:21', '2026-10-29 11:45:21'),
('157e8eb2dd516463a1d8b41298827f12a9c68b5a907efaf5098e42a8b558a484994140a98c77b98c', 1, 1, 'appToken', '[]', 0, '2025-10-24 10:24:35', '2025-10-24 10:24:35', '2026-10-24 10:24:35'),
('15d11d75fbb3711c639a9820bc06e349f44a7c95ed3d653696292dd2567a0cc85a4af45f4998ed55', 1, 1, 'appToken', '[]', 0, '2025-10-13 14:10:42', '2025-10-13 14:10:42', '2026-10-13 14:10:42'),
('186bb7b859a716ed228da2a3a7feac8886c81cbb7223db9083b834825b580ea25385e3500fca054b', 1, 1, 'appToken', '[]', 0, '2025-11-11 07:06:27', '2025-11-11 07:06:27', '2026-11-11 07:06:27'),
('189df048c91990ed490f50cb4ff5a16aecbdc2d871b399000b04de821585272cc0015aa4b26ebadb', 6, 1, 'appToken', '[]', 0, '2025-05-27 06:21:49', '2025-05-27 06:21:49', '2026-05-27 11:51:49'),
('18aa5e9c3a0ccb062497cbd962eec9f8f7a9a2164fd4367624c41a5124016036ea2547d957fa3324', 47, 1, 'appToken', '[]', 0, '2025-10-24 09:37:35', '2025-10-24 09:37:35', '2026-10-24 09:37:35'),
('18bd910b852bb50911d22c570babf3ee4cc80bac7713ef495ce3b970b0a61dec2d34bef18358a03f', 76, 1, 'appToken', '[]', 0, '2025-11-03 13:54:17', '2025-11-03 13:54:17', '2026-11-03 13:54:17'),
('19cfea9b1bd1f5b49f4f4f5020cbf46d077cc0a53c551983c0f98e2dcdf9591693ffb5c5787061b7', 79, 1, 'appToken', '[]', 0, '2025-11-08 11:49:40', '2025-11-08 11:49:40', '2026-11-08 11:49:40'),
('19d72a544810741d51463ac3125a428232c7c21235daee59038afecb55835fa0748aec7aac00d808', 6, 1, 'appToken', '[]', 0, '2025-05-27 07:12:36', '2025-05-27 07:12:36', '2026-05-27 12:42:36'),
('1c824bdeacec43ddf4bec83b7c21ce5afc1487e7184ddcc11d8fb737806247c682367f0c12d05b3a', 1, 1, 'appToken', '[]', 0, '2025-07-02 00:42:32', '2025-07-02 00:42:33', '2026-07-02 06:12:32'),
('1d27061dd3cd525a816f3cb3885e26cca7a83c92e79b2f417e95cc5e9f87226c2402c72256bcbb08', 76, 1, 'appToken', '[]', 0, '2025-10-31 12:03:27', '2025-10-31 12:03:27', '2026-10-31 12:03:27'),
('1e29958e03c6f3c1f9b5038d37b6809b5d9af8cb5b576e391ef0f8076d13a244d1e8717a1e43b85c', 47, 1, 'appToken', '[]', 0, '2025-10-18 11:51:13', '2025-10-18 11:51:13', '2026-10-18 11:51:13'),
('1ec3748c8b69eba4ac5d4935c687fdd6686785b526624b79e5e566f55d4a79a5d6330a57049b0c07', 47, 1, 'appToken', '[]', 0, '2025-10-16 03:40:02', '2025-10-16 03:40:02', '2026-10-16 03:40:02'),
('1ee4cae2794559ea18ee2aa4f1f0555f03e479db6f2ffd18c3a44ab7076110acf998d587ad77c338', 7, 1, 'appToken', '[]', 0, '2025-09-30 11:03:48', '2025-09-30 11:03:48', '2026-09-30 11:03:48'),
('1f1bdc6accc07c839714bcef0ea7d44152ef2b840f63e5c358ba8eca86e763d7ca5e2c7602ede03d', 1, 1, 'appToken', '[]', 0, '2025-05-28 01:48:55', '2025-05-28 01:48:55', '2026-05-28 07:18:55'),
('2051421e4682f52132fc2e68e3afa88835b093a7e8fe03e24fbdfd39c1f274c594863723dff2536a', 44, 1, 'appToken', '[]', 0, '2025-10-10 13:51:53', '2025-10-10 13:51:53', '2026-10-10 13:51:53'),
('209c9d8e10c29c19088561936a06e31ebb6947e935547b1a93c743c8027a54a64ff66e85b5672743', 1, 1, 'appToken', '[]', 0, '2025-08-21 12:45:53', '2025-08-21 12:45:53', '2026-08-21 12:45:53'),
('20fbefcec4f6580af211ae77e82dbbf000588970ae4a4423113e5377dd3779f04b8ed91d8e45b4df', 1, 1, 'appToken', '[]', 0, '2025-10-14 09:35:33', '2025-10-14 09:35:33', '2026-10-14 09:35:33'),
('21a111d408be7aeeef7e0d7846d820d3a5e389c90f8c85ed0e1eaf342ee2c40f33ff013c71bcb2a9', 7, 1, 'appToken', '[]', 0, '2025-09-30 14:37:02', '2025-09-30 14:37:02', '2026-09-30 14:37:02'),
('23c0f23cd8ce46a4a20d1119e6b7f0e7239e906a45ee1e9bd0a8d082d88bca36f80c691c016e97cb', 1, 1, 'appToken', '[]', 0, '2025-10-03 12:15:03', '2025-10-03 12:15:03', '2026-10-03 12:15:03'),
('250c363bfcdf336d54b089c998fb7ebe83d3018787634eeacf1d68da8ae92f697419a67ef0c7ba76', 47, 1, 'appToken', '[]', 0, '2025-10-24 09:19:30', '2025-10-24 09:19:30', '2026-10-24 09:19:30'),
('25335bf3440bc504730b3a4c6dd712e519a8c9c75743bbf50b759465a72755af04758dab74a7f9df', 1, 1, 'appToken', '[]', 0, '2025-11-13 14:51:28', '2025-11-13 14:51:29', '2026-11-13 14:51:28'),
('256f8f5b07059c23aa93b4a4428d3c43a1e892371b26cd5c1b5d0f3e0f68883cc6a439166d7081e3', 7, 1, 'appToken', '[]', 0, '2025-09-30 11:46:09', '2025-09-30 11:46:09', '2026-09-30 11:46:09'),
('2588a461358772ae126526fa26025a108af10d31c60d4169cc77dd9bbbdaf9a0b9e3ce0cb94b2e18', 51, 1, 'appToken', '[]', 0, '2025-10-28 12:58:09', '2025-10-28 12:58:09', '2026-10-28 12:58:09'),
('26674ac1d61bf620d2e542e3d4627f73e70602d398cc2e3c84a9739068eb5da7464e9090be6922e0', 44, 1, 'appToken', '[]', 0, '2025-10-04 05:45:04', '2025-10-04 05:45:04', '2026-10-04 05:45:04'),
('2676f16b9a9e1deb8fe650133be2574a632bc57da2ac4b0bd69fb8a7ee9e6332067ab4eecea59416', 1, 1, 'appToken', '[]', 0, '2025-09-24 12:45:59', '2025-09-24 12:45:59', '2026-09-24 12:45:59'),
('26d03b319fb1615a742aadb041a8c3e91d1d4e8bcade9d078ab23325a54d19c9cc610fcb9dae8697', 1, 1, 'appToken', '[]', 0, '2025-08-19 07:55:25', '2025-08-19 07:55:25', '2026-08-19 07:55:25'),
('274d588a4d598c5258eaf56b7adf0ef6385e697e949d0dd394078cdff2d1ab24f3ed8a592ca3fd7c', 1, 1, 'appToken', '[]', 0, '2025-10-10 13:49:27', '2025-10-10 13:49:27', '2026-10-10 13:49:27'),
('27622ab38314226cff6219fdb432c80cff5bc7f54ad950892bed84c65e22cc6185577643a3a3033b', 47, 1, 'appToken', '[]', 0, '2025-10-18 12:49:41', '2025-10-18 12:49:41', '2026-10-18 12:49:41'),
('28493a6534c88ca57ddb4f37dab1f92f25ca7f030385d4e415a5ca6b2af2eb681fe36951ab1848df', 44, 1, 'appToken', '[]', 0, '2025-10-07 10:05:00', '2025-10-07 10:05:00', '2026-10-07 10:05:00'),
('29c0b6f9e0bb279b7c39a4e45d59b1fc22759adb53d1e99ba22f456ab97f53d7a51c97e468ce45a8', 47, 1, 'appToken', '[]', 0, '2025-10-24 09:22:39', '2025-10-24 09:22:39', '2026-10-24 09:22:39'),
('2ae9ccd4908f2818368cee951da89e8ba5be9efcd71076ae7de5041259334486219c156bc602a970', 76, 1, 'appToken', '[]', 0, '2025-11-04 12:39:34', '2025-11-04 12:39:34', '2026-11-04 12:39:34'),
('2b2232a2af223c5e570c76364ee771bb9ac9433c8bfd008135e45193b032e25860a8f6de363475ba', 1, 1, 'appToken', '[]', 0, '2025-10-13 14:10:09', '2025-10-13 14:10:09', '2026-10-13 14:10:09'),
('2bbef47fdedce7346525eedb03b3fd6086bb3527b434c7b6250d18aecb69c90627ab6996b34261a8', 1, 1, 'appToken', '[]', 0, '2025-10-28 05:13:51', '2025-10-28 05:13:51', '2026-10-28 05:13:51'),
('2ccf95e14f630f4b56b016daccd21ff995eca6d10e9139c094343a5df3229db0a938efd100e6b96a', 1, 1, 'appToken', '[]', 0, '2025-09-30 10:17:42', '2025-09-30 10:17:42', '2026-09-30 10:17:42'),
('2d5ce38b1cbca57dd81cb840998855b5b4fcd26f03e1952b7c5072e9db90d22bbf74206f317731e3', 42, 1, 'appToken', '[]', 0, '2025-09-30 12:16:44', '2025-09-30 12:16:44', '2026-09-30 12:16:44'),
('2f94f669471711f8366511fda853d3552a4cc2e6030ee13a5a0084e9f758bf329e80a9ba5bfb73fe', 1, 1, 'appToken', '[]', 0, '2025-11-13 14:39:26', '2025-11-13 14:39:27', '2026-11-13 14:39:26'),
('32cc3e0a10c143700b23e49b7d1d7266f541eb349612c57542fbaf481e1ce4c2debfd01c6f253efc', 52, 1, 'appToken', '[]', 0, '2025-10-29 11:14:13', '2025-10-29 11:14:13', '2026-10-29 11:14:13'),
('3580727e1fbb85d888980d88319f0be2c6795e31ecf1933b2db1b0c835fae1618b3d8be86bc6ca1b', 51, 1, 'appToken', '[]', 0, '2025-10-31 05:51:52', '2025-10-31 05:51:52', '2026-10-31 05:51:52'),
('36749ae4f26ff23e19dfcbaa5bda38a3343ef9d451acef1ebc85fd67cc1828ccc06df93835f13a32', 47, 1, 'appToken', '[]', 0, '2025-10-24 09:35:02', '2025-10-24 09:35:02', '2026-10-24 09:35:02'),
('367a6b4be75453787fb4c1e753f025326a5d4059e2a72073065295b48629766734daf90173d5ad52', 77, 1, 'appToken', '[]', 0, '2025-11-04 10:52:41', '2025-11-04 10:52:41', '2026-11-04 10:52:41'),
('36cde588ff1ebb480aac4fb82d8632f5d780718c87844e2cd71e3f46dd125af2b4e6b2ca277fe60d', 1, 1, 'appToken', '[]', 0, '2025-11-13 15:46:58', '2025-11-13 15:46:58', '2026-11-13 15:46:58'),
('370644234b86b3d9b3378b7d58ecbe16eeb98aeb3eb452fb0338d3e21691c8b79e561032547f51f7', 1, 1, 'appToken', '[]', 0, '2025-11-10 15:00:39', '2025-11-10 15:00:39', '2026-11-10 15:00:39'),
('3792b007dda698fbae4a86d4f2163aa7ec5e6e755ae20680342217b06f2f14b423b8cfa06f5581e4', 1, 1, 'appToken', '[]', 0, '2025-10-24 10:03:30', '2025-10-24 10:03:30', '2026-10-24 10:03:30'),
('37e0629c1a26839042c5cab55322b4e332c3be888e9e97e92d8bc712da7002dc30237353178432fb', 1, 1, 'appToken', '[]', 0, '2025-10-08 11:10:58', '2025-10-08 11:10:58', '2026-10-08 11:10:58'),
('3a6c71262188c8363af966b01585b23758fbc010aa8078d8131fb2693279833c42d8dc0ac5651948', 7, 1, 'appToken', '[]', 0, '2025-09-30 14:00:04', '2025-09-30 14:00:04', '2026-09-30 14:00:04'),
('3a6f795e3134ca895d7e46e43ff71732881b99b0d69b26b34ab27745ba44bc48a95dc110a36204ed', 51, 1, 'appToken', '[]', 0, '2025-11-07 03:54:22', '2025-11-07 03:54:22', '2026-11-07 03:54:22'),
('3bfd1f4405ce186bf37055fb60e5b0525fa3eaad3ecd7bc674e2b540488d10d984768937d9f96813', 45, 1, 'appToken', '[]', 0, '2025-10-06 14:06:44', '2025-10-06 14:06:44', '2026-10-06 14:06:44'),
('3ce00d006c627147599383c6774b43931b31ac2ffbafe2bd1e086fed0242dc9c57780a676f9dc32f', 51, 1, 'appToken', '[]', 0, '2025-10-28 14:28:58', '2025-10-28 14:28:58', '2026-10-28 14:28:58'),
('3e4b1a9624b2829ddbc82ca3b3e0ea6e7c386f9ddd32d38d39281d239b5f3c654d946f59b82165d7', 6, 1, 'appToken', '[]', 0, '2025-05-27 07:06:42', '2025-07-02 03:34:11', '2026-05-27 12:36:42'),
('3f47fbd07c7c0921ef7ecb4ecdc79477d3e18f0a44c977bf097ca7199ebe77fb6c7ac653a5507f54', 51, 1, 'appToken', '[]', 0, '2025-11-11 07:52:31', '2025-11-11 07:52:31', '2026-11-11 07:52:31'),
('3ff2ea6092e78c7ce33430d37080fec3020e018a927f27f1e05286f3a915f3232625592bde07779b', 52, 1, 'appToken', '[]', 0, '2025-10-29 07:01:29', '2025-10-29 07:01:29', '2026-10-29 07:01:29'),
('41b2fd37a5ccef030118bbda80a291f9861eed3596426fac8cc1ba35a8a3efbea50bf90bbe2a71aa', 47, 1, 'appToken', '[]', 0, '2025-10-28 13:35:24', '2025-10-28 13:35:24', '2026-10-28 13:35:24'),
('42ea03b87068d0df30e436de10992f659333697f8a7dbdb487b4132d144f7fa6313dd84c5320f9c3', 7, 1, 'appToken', '[]', 0, '2025-09-30 11:42:20', '2025-09-30 11:42:20', '2026-09-30 11:42:20'),
('447e34e3b3d246d59fec609f0faba392ff75851cf87ec1b51bc69a7aad7ea58579f9dfe9e51ed552', 47, 1, 'appToken', '[]', 0, '2025-10-18 13:19:25', '2025-10-18 13:19:25', '2026-10-18 13:19:25'),
('45898eee8159a30dcbb176d27120fd6f4afd79118cbfc4054ef12cf69cf9d4a727fbc37736c55009', 1, 1, 'appToken', '[]', 0, '2025-09-25 06:56:29', '2025-09-25 06:56:29', '2026-09-25 06:56:29'),
('45f4784fe8d45a87bb2f2ace827e97ef67692353194efeaafb031c3ef38b6b9e1fd101d2c95d16c0', 1, 1, 'appToken', '[]', 0, '2025-08-21 12:45:31', '2025-08-21 12:45:31', '2026-08-21 12:45:31'),
('46b90b107ee8ca682ba5184d9d529fec30981e8ae8a731a4c90d57205b67abe1aab35441eb2f99c9', 42, 1, 'appToken', '[]', 0, '2025-09-30 12:02:14', '2025-09-30 12:02:14', '2026-09-30 12:02:14'),
('4745c4b9495dea1c66cf9536421abee0edb8ea9aa1876c817f1a773933db7b075c6aae248ddefaf2', 1, 1, 'appToken', '[]', 0, '2025-10-14 05:49:33', '2025-10-14 05:49:33', '2026-10-14 05:49:33'),
('4a373f74a0b71473cd8c932ad142a4597924aa5c514d5b1fba23c9e01284e252ca8c8e83ad43d1e4', 1, 1, 'appToken', '[]', 0, '2025-10-15 17:58:28', '2025-10-15 17:58:28', '2026-10-15 17:58:28'),
('4b1183bb36bb2d04ec2bf3437d7afbb77be4db74661ee0803b3dda3cc6c3f1cc486ec00078b43924', 46, 1, 'appToken', '[]', 0, '2025-10-08 11:12:15', '2025-10-08 11:12:15', '2026-10-08 11:12:15'),
('4bfba4e12ddef0057bafa4c85c6725ade4ff24def026d70a40af8f0b045d7648c97fb3692624b9f0', 51, 1, 'appToken', '[]', 0, '2025-10-29 07:22:02', '2025-10-29 07:22:02', '2026-10-29 07:22:02'),
('4ce96e3c4212cf4d05b11c8852977b2d580741b8935ac3f3d62cf2675f8a09bca7d761a37df49777', 1, 1, 'appToken', '[]', 0, '2025-11-14 05:48:13', '2025-11-14 05:48:13', '2026-11-14 05:48:13'),
('4e16c955a2d07fca461c97c4d85497bd5dc3f4fd2404e31bbec30b4576b0d42f42c61b3013252552', 57, 1, 'appToken', '[]', 0, '2025-10-30 14:52:21', '2025-10-30 14:52:21', '2026-10-30 14:52:21'),
('4e858535a9e39d4784d469afed7a8ccd25178ba76d762cbcff98747758b0b0a0314c5f9882e63024', 1, 1, 'appToken', '[]', 0, '2025-08-21 12:35:31', '2025-08-21 12:35:31', '2026-08-21 12:35:31'),
('4fcd9ea630cbb6e0d6fcec11a32b94327feee0538fb8ef5773c8dfbdcc8583859534acb2d338216c', 1, 1, 'appToken', '[]', 0, '2025-10-24 14:36:08', '2025-10-24 14:36:08', '2026-10-24 14:36:08'),
('503d91a69e77166f49082e1492d8cb62bb2c7a84de13821c7bbef4e3ea8c027ec8c543c935b1c422', 1, 1, 'appToken', '[]', 0, '2025-10-14 05:50:20', '2025-10-14 05:50:20', '2026-10-14 05:50:20'),
('50cc2b19403330cdc351af36c3852c96388e6a7f912cdcac94f751e87d45527e67c9f11366cb69af', 51, 1, 'appToken', '[]', 0, '2025-10-29 11:43:39', '2025-10-29 11:43:39', '2026-10-29 11:43:39'),
('51dcdd5e8a5daea8d8ccd3def1d32859f70287a91c4c72d2b5d435d2fc22948ccfece5a0ac07084a', 1, 1, 'appToken', '[]', 0, '2025-05-27 04:33:50', '2025-05-27 04:33:50', '2026-05-27 10:03:50'),
('52effab90417305d6b34d14a4e56063d0a178fe8d6b96d2b6ce0bff6f9aa7bfb525dc32dd7e85a08', 47, 1, 'appToken', '[]', 0, '2025-10-08 11:36:34', '2025-10-08 11:36:34', '2026-10-08 11:36:34'),
('5586e3dd6f0f483d44fd2bb80450226211574ba272c53546e29a5a4d972a0f30901da357e38a5df8', 1, 1, 'appToken', '[]', 0, '2025-10-24 10:02:48', '2025-10-24 10:02:48', '2026-10-24 10:02:48'),
('584b67e7567c74e0f524d438f12aab6903b22b7299bf07feff8acc39d507ddd4f704bda98d08f11a', 1, 1, 'appToken', '[]', 0, '2025-10-14 04:43:37', '2025-10-14 04:43:37', '2026-10-14 04:43:37'),
('58c37969f4a8d68a9ecb0e88aab31224279f28e3b4bd01a5457f747737fa5a2679fbddf646b07bca', 1, 1, 'appToken', '[]', 0, '2025-10-13 06:44:53', '2025-10-13 06:44:53', '2026-10-13 06:44:53'),
('5a7cb2d57a51bb8c30e9b55f77927b89c35b9a03a1852f53e3a6e28ffe6dbd6c8995a04ee3e52337', 52, 1, 'appToken', '[]', 0, '2025-10-29 07:24:46', '2025-10-29 07:24:46', '2026-10-29 07:24:46'),
('5abd10c92ffebddb6c8387dfcb5ef40d03899a10dc2d9bb46385b9b1ab5e8e84ab3df74d849bc2b5', 7, 1, 'appToken', '[]', 0, '2025-09-30 11:42:15', '2025-09-30 11:42:15', '2026-09-30 11:42:15'),
('5acb041ed6e2a3a7961ad456e81893a8ab5dbe41024be294d87cb01744fb098b7bd105d1441c0ffd', 1, 1, 'appToken', '[]', 0, '2025-10-24 14:07:15', '2025-10-24 14:07:15', '2026-10-24 14:07:15'),
('5b7a8c94ef953f5420757641ea24019007216de0017111175fe8f92b4ae62dd2c1c0489b1ff2a081', 44, 1, 'appToken', '[]', 0, '2025-10-13 12:46:33', '2025-10-13 12:46:33', '2026-10-13 12:46:33'),
('5c87fe06bef7313477c955fd332413d3c2b809a6805eec47505c1b434296fd4a747d71566770b306', 1, 1, 'appToken', '[]', 0, '2025-06-10 23:26:55', '2025-06-10 23:26:56', '2026-06-11 04:56:55'),
('631582ce7ffb02cb8528d17bccc0358d9ce19454155951bac541a7d066daf1e43ec8db3fffa4ed23', 51, 1, 'appToken', '[]', 0, '2025-10-31 07:42:58', '2025-10-31 07:42:58', '2026-10-31 07:42:58'),
('63b6f7894e7dff859de084ada32618417e5db90f4824e3c0d98ab9689c6bffeea3c0d6d589c3d525', 1, 1, 'appToken', '[]', 0, '2025-10-07 10:53:59', '2025-10-07 10:53:59', '2026-10-07 10:53:59'),
('6526d878c4ff901bc3e85a83ee818f919f7663e879250792fa38279b8023e22aa2d9b290a0377aab', 1, 1, 'appToken', '[]', 0, '2025-10-17 13:39:42', '2025-10-17 13:39:42', '2026-10-17 13:39:42'),
('65e484e5d5e1426169bb30d23b98b946bfae5a0841d8a3a694bf7d213c820bcf2b957283e4144e19', 42, 1, 'appToken', '[]', 0, '2025-09-30 11:51:00', '2025-09-30 11:51:00', '2026-09-30 11:51:00'),
('663a6b7bc2b8ddaccb2d46be0696efa775beae8aec6758417744f6eb84496fc9eeafd062ba998dbc', 1, 1, 'appToken', '[]', 0, '2025-11-14 08:26:06', '2025-11-14 08:26:06', '2026-11-14 08:26:06'),
('66624f666e8a3073809bbe893c0e9168b9f00e0a9a775ac05b8c310068284fe9a16b387d583d38d2', 1, 1, 'appToken', '[]', 0, '2025-11-21 14:18:42', '2025-11-21 14:18:42', '2026-11-21 14:18:42'),
('66ac11e6d52e276016ffcfcc1d008bfccfe88c40fd1eeaf774c053ead9579a62706d3c12f3f507ed', 6, 1, 'appToken', '[]', 0, '2025-05-27 23:28:24', '2025-05-27 23:28:25', '2026-05-28 04:58:24'),
('6715bf964df0a0243534b0b7d20f4d1fcb7b30e2f9b82dd30afabfad2c22ef8f22105aadeccd2534', 51, 1, 'appToken', '[]', 0, '2025-10-28 12:50:33', '2025-10-28 12:50:33', '2026-10-28 12:50:33'),
('6ba54223a3b68f7ae25e6b65aad3ad0bd5557c214e4efb927a1970bf7af3373d836dd23b83bd3ab7', 1, 1, 'appToken', '[]', 0, '2025-10-14 05:51:16', '2025-10-14 05:51:16', '2026-10-14 05:51:16'),
('6e010c1bad543abc98869da47bac686aa7ae7fd916aa5a8aee559e7c6e1dbc47e284d77b4b2b004a', 44, 1, 'appToken', '[]', 0, '2025-10-04 05:37:22', '2025-10-04 05:37:22', '2026-10-04 05:37:22'),
('72946c7d6e99246ae2cc537a9e99e026e36e496f6036e985d6d2ccd2569915a5535f121dd499c614', 1, 1, 'appToken', '[]', 0, '2025-10-13 14:04:35', '2025-10-13 14:04:35', '2026-10-13 14:04:35'),
('734205577546f167056413b3ac93435c0625e4d83c57725ead6b8065bf975237b600800926ccef79', 1, 1, 'appToken', '[]', 0, '2025-10-30 12:40:12', '2025-10-30 12:40:12', '2026-10-30 12:40:12'),
('741926a62830410847a52e88130d44ce901d441d105a7d4a681bdf601fb8eedf7a24a01370e5626b', 1, 1, 'appToken', '[]', 0, '2025-05-28 01:35:21', '2025-05-28 01:35:21', '2026-05-28 07:05:21'),
('746b8d2059fc013a6cd3bd99022421ae806642f0f704b402425a13ef5dda2a30936e69de7ac7bfa7', 76, 1, 'appToken', '[]', 0, '2025-10-31 12:08:42', '2025-10-31 12:08:42', '2026-10-31 12:08:42'),
('7539ae0c6eed6eb7e9ea8189a921b669bdec9a9cacaf708339c3bf7756124d018b478ccb3786b725', 1, 1, 'appToken', '[]', 0, '2025-10-15 14:19:50', '2025-10-15 14:19:50', '2026-10-15 14:19:50'),
('75f995dc6738a46fbff540caff15c7b6f1faed606294de2c533b8c0589ad7e8efa544822c98d94e8', 51, 1, 'appToken', '[]', 0, '2025-10-27 10:59:38', '2025-10-27 10:59:38', '2026-10-27 10:59:38'),
('76a41d2cf2a2627f2bc2e6f4b5e61a08354396b720b246bd8fdca064a6ad0ac40314fd53053b0e94', 1, 1, 'appToken', '[]', 0, '2025-11-14 08:40:54', '2025-11-14 08:40:54', '2026-11-14 08:40:54'),
('77845cf831c15b570f2ca3fa52da49aebfa54cba13ad382bc10a9d4183c9fdf6fae2739203f5a2c6', 1, 1, 'appToken', '[]', 1, '2025-10-10 12:03:47', '2025-10-10 13:49:03', '2026-10-10 12:03:47'),
('7a3dcab9f9a2d41099e39bde4a558c5114311e4f028f85c9b82362fe5d39b15387faddd2c455ed6d', 51, 1, 'appToken', '[]', 0, '2025-10-25 06:26:33', '2025-10-25 06:26:33', '2026-10-25 06:26:33'),
('7b4f021ec3303843f369fd0b5df3266823e9f83b8292942dea87de6460de5282190f12df3ac81907', 1, 1, 'appToken', '[]', 0, '2025-10-31 11:45:29', '2025-10-31 11:45:29', '2026-10-31 11:45:29'),
('7c29564b6ad77308fec18baa47fa7ff5b174ad2b0842b430ae0c75f22de1ed3fd1107331c75f1b3c', 44, 1, 'appToken', '[]', 0, '2025-10-04 08:03:38', '2025-10-04 08:03:38', '2026-10-04 08:03:38'),
('7cdfdb21e8e461611ee4f4a00a71c804524cdc9ec898ed977f589a7a475e2ea221a8fdad40432c71', 1, 1, 'appToken', '[]', 0, '2025-10-29 13:03:41', '2025-10-29 13:03:41', '2026-10-29 13:03:41'),
('7e11401d44da6fa1cc654cb86a63315600c18bc9481c16b96f5b63c61159f4b6e1f921d95445a158', 1, 1, 'appToken', '[]', 0, '2025-10-31 09:29:36', '2025-10-31 09:29:36', '2026-10-31 09:29:36'),
('80493ae81eeb2f927af6234b2f0467ee5977b48e6c597ca2a8df3a0fa01df708e5dbfdafe2624ffe', 47, 1, 'appToken', '[]', 0, '2025-10-24 09:35:38', '2025-10-24 09:35:38', '2026-10-24 09:35:38'),
('810819a640abc1ca1f48580230d12fa43374ecd1129b4208eb1474e93d9dd45bf8d85db7ff7fd97a', 44, 1, 'appToken', '[]', 0, '2025-10-10 13:51:31', '2025-10-10 13:51:31', '2026-10-10 13:51:31'),
('81787df7a7255f43733ffeb66991b4d1080fa791e44d4ef475068dfa503ae2aeccc0c6a5ce803171', 50, 1, 'appToken', '[]', 0, '2025-10-25 03:52:34', '2025-10-25 03:52:34', '2026-10-25 03:52:34'),
('818976de0867ebcc59e419c0bce649d0953b98baf739cb68a247d735eb93947c2f2418fb8e58585b', 1, 1, 'appToken', '[]', 0, '2025-09-24 09:51:41', '2025-09-24 09:51:41', '2026-09-24 09:51:41'),
('81f5178913fbc7dd0dc20157e06e1efc271a5841489b22f09500d5f6d0a6539c44826be76463ef5b', 79, 1, 'appToken', '[]', 0, '2025-11-15 21:48:07', '2025-11-15 21:48:07', '2026-11-15 21:48:07'),
('85d02bd1f3973555e599e6a990b293c0e882a4270b26597276d9c1de2a0a6b9cf17e2498357bac95', 1, 1, 'appToken', '[]', 0, '2025-10-31 08:05:53', '2025-10-31 08:05:53', '2026-10-31 08:05:53'),
('87b3cfd86fea32625744da6720e8288e1109c23f25ed4a9a876ca986154f0a4e93641ef781338657', 1, 1, 'appToken', '[]', 0, '2025-10-24 10:57:28', '2025-10-24 10:57:28', '2026-10-24 10:57:28'),
('885d37b8e30df477edf0df17e089c657276750bba7cfd9dc085f5304aeb8fd853054d678f4dd3ad0', 1, 1, 'appToken', '[]', 0, '2025-10-13 13:19:01', '2025-10-13 13:19:01', '2026-10-13 13:19:01'),
('88a10851d3499c591a75d82c09f2b64b9c8cb8bb3c4452b379a7672e76aba27ccea8fc2f67f2640f', 47, 1, 'appToken', '[]', 0, '2025-10-25 06:44:06', '2025-10-25 06:44:06', '2026-10-25 06:44:06'),
('88ffde994fb7942f59aef2eb3a7de01eb98480edaaa090247905ed5c73be90cbf0c30bc2161317d3', 1, 1, 'appToken', '[]', 0, '2025-05-28 03:06:42', '2025-05-28 03:06:42', '2026-05-28 08:36:42'),
('8c04fb85fa07925b4ce168345b1b000ffc5002b251d9d6d80cce427c0a46674fac3f84bf61496f99', 1, 1, 'appToken', '[]', 0, '2025-10-14 13:11:46', '2025-10-14 13:11:46', '2026-10-14 13:11:46'),
('8c69f0644ff7fc09d63a63e80249c03705b8c17867301b627bf427a9d849b7ac5466f997fd0e8e96', 46, 1, 'appToken', '[]', 0, '2025-10-08 11:43:40', '2025-10-08 11:43:40', '2026-10-08 11:43:40'),
('8f435db0ee179e4ec32d472bbf6ac63310df5d0a563a74ced9d9d9d8c7d7eb53e12559fc98f5ba9a', 1, 1, 'appToken', '[]', 0, '2025-10-13 13:17:30', '2025-10-13 13:17:30', '2026-10-13 13:17:30'),
('9122e1f6ad68bd9d25107e86271a2dc723dce73462b775eac8794a5781b45aa22ec8e174bcbaf008', 1, 1, 'appToken', '[]', 0, '2025-10-17 14:48:39', '2025-10-17 14:48:39', '2026-10-17 14:48:39'),
('9180cda9e6e8b9a02d899e4e53406fe08d80ea10216bfe4ead190373f806f6dfccf154e29a0cd51f', 48, 1, 'appToken', '[]', 0, '2025-10-13 10:34:45', '2025-10-13 10:34:45', '2026-10-13 10:34:45'),
('94ab2067a7ab2863cb2d6211e4108ee6b21dc8be88414580cb381f91b28b74b7e5cce591c26919fb', 1, 1, 'appToken', '[]', 0, '2025-11-05 07:51:34', '2025-11-05 07:51:35', '2026-11-05 07:51:34'),
('960fc3a086fea74bffaa13ce88284fb2bf1118e6936bd7bccc3ac5676c1a065d33f3ec5062780374', 47, 1, 'appToken', '[]', 0, '2025-10-24 15:34:59', '2025-10-24 15:34:59', '2026-10-24 15:34:59'),
('962595b8f36a869209ea109a6d04dd6e85a193c799a938e9df525c50058c041b58b639082757856c', 1, 1, 'appToken', '[]', 0, '2025-11-13 12:17:54', '2025-11-13 12:17:54', '2026-11-13 12:17:54'),
('9a4971a84e4398fb9f095b364a2002ef97a6f840601c41bcbe178841f2e6a4d00c81ac22f7b46ab6', 1, 1, 'appToken', '[]', 0, '2025-10-14 05:50:57', '2025-10-14 05:50:57', '2026-10-14 05:50:57'),
('9b427f8d653153f38c23f5d884c4ed5ffbdc13753ba12d5ac407f90f6c824ac624597e6bd748b852', 7, 1, 'appToken', '[]', 0, '2025-09-30 10:26:39', '2025-09-30 10:26:39', '2026-09-30 10:26:39'),
('9b54f9329aa8a89094a0ba61a044cce0fe91f89e9b664a1748fa79349b0d91c4abced375b57feb94', 47, 1, 'appToken', '[]', 0, '2025-10-18 11:37:27', '2025-10-18 11:37:27', '2026-10-18 11:37:27'),
('9ba2ff460ca342210e8f9329ba23506f908ba4a831eac5ff80118dec1a24c8a8a5695b1254f1ef23', 51, 1, 'appToken', '[]', 0, '2025-10-28 10:16:56', '2025-10-28 10:16:56', '2026-10-28 10:16:56'),
('9cf191a7f42697841e8949ddb10b92c8f7d7dd7de78ae55872485093cd98dde80176c91b6f66ddb2', 1, 1, 'appToken', '[]', 0, '2025-10-15 14:19:30', '2025-10-15 14:19:30', '2026-10-15 14:19:30'),
('9d182bb7cae43cfe9083bee038671c1f2c7f96efe19733807c308da618f002c738acaca06750bdc6', 1, 1, 'appToken', '[]', 0, '2025-10-24 09:27:10', '2025-10-24 09:27:10', '2026-10-24 09:27:10'),
('9daf15b926ebe4b2b05c63876da4b07b6e8b49a5950c4068fe536723295f2b6692c1c546f404179c', 1, 1, 'appToken', '[]', 0, '2025-11-04 09:47:37', '2025-11-04 09:47:37', '2026-11-04 09:47:37'),
('a35c9522e9841740782346f197becf2e0598af9a14b4bde9e54ec67f14393ecfb0997ed07e08369c', 1, 1, 'appToken', '[]', 0, '2025-10-24 09:57:22', '2025-10-24 09:57:22', '2026-10-24 09:57:22'),
('a469ae26dd8b6125aa476566293ac1f0fb06c2d65eb4356873d7048b9fff967e848baf73e6564435', 1, 1, 'appToken', '[]', 0, '2025-10-13 13:19:27', '2025-10-13 13:19:27', '2026-10-13 13:19:27'),
('a4ae303672207cd2cd6a4fd446f135e73d5e745f4d2208cf9094615516cf3a1f3da0b12ac75edf18', 56, 1, 'appToken', '[]', 0, '2025-10-29 13:44:59', '2025-10-29 13:44:59', '2026-10-29 13:44:59'),
('a53a665d7d2e6022f72671eb51e42dbf079e289921e7595ccd1d7929a8df9071063e6859cb318bc7', 57, 1, 'appToken', '[]', 0, '2025-10-30 15:07:49', '2025-10-30 15:07:49', '2026-10-30 15:07:49'),
('a5c43da992ce228f6633108c13b9d8cf09195668a6ce82f5733a49d4ad398af29718d31e0f4c6df6', 7, 1, 'appToken', '[]', 0, '2025-09-30 10:26:09', '2025-09-30 10:26:09', '2026-09-30 10:26:09'),
('a9d5212478e6f03bd0a674e63aac12b60dc5b01a1ec7c2194e4eb45cf02fdb184fea2835f836920c', 1, 1, 'appToken', '[]', 0, '2025-10-13 14:12:33', '2025-10-13 14:12:33', '2026-10-13 14:12:33'),
('ab52043d1a6ce521fdc3b1c5b063e18e446c490f21e6fd20d0c8867ba8a591fecf8cfca15c10448f', 7, 1, 'appToken', '[]', 0, '2025-09-30 10:56:43', '2025-09-30 10:56:43', '2026-09-30 10:56:43'),
('ab56c99abdd862ebbe03f89f839c33e86dd9d3dd4baaccb66170eb6381257fa3d086750a87688ca6', 1, 1, 'appToken', '[]', 0, '2025-11-08 07:38:57', '2025-11-08 07:38:57', '2026-11-08 07:38:57'),
('ab7e9e16621a663d1ba1c98452f603ef4f8d4e456bc0300f6721d0d4e72656670ad83ba5d59a28c8', 38, 1, 'appToken', '[]', 0, '2025-09-30 10:38:27', '2025-09-30 10:38:27', '2026-09-30 10:38:27'),
('ac4259c272efaed08a70a6bba10d6346552403b0305dd112cb0e486118b680d6240ff5ca158744cb', 47, 1, 'appToken', '[]', 0, '2025-10-21 04:03:34', '2025-10-21 04:03:34', '2026-10-21 04:03:34'),
('ace501ea8527cbf5f56e985dccab2dd4455d4c1340ca81323d58192e04e1f30e840becd675f44c29', 47, 1, 'appToken', '[]', 0, '2025-10-21 04:25:30', '2025-10-21 04:25:30', '2026-10-21 04:25:30'),
('ae11263fb9db9f10ce2b9fa3a498321143e32299d68ee19b1f18811c3653fbc43503be57565dea72', 1, 1, 'appToken', '[]', 0, '2025-10-15 17:58:22', '2025-10-15 17:58:22', '2026-10-15 17:58:22'),
('aeb6568e8857f0244d37c0acbd1f887ec48b03c5076b27adb4589ba077923ce94816dd76be201151', 51, 1, 'appToken', '[]', 0, '2025-10-30 12:42:19', '2025-10-30 12:42:19', '2026-10-30 12:42:19'),
('af60a4392181a3808dbcebc6ed96458135b05113062f42208ae0a16b11801d8c406fb8a406db16da', 76, 1, 'appToken', '[]', 0, '2025-10-31 12:14:13', '2025-10-31 12:14:13', '2026-10-31 12:14:13'),
('afb47b2d607e5cff956381b7ae43b601f733510fc95436d948b3d3c7b701b21d5c5b059704ef80f3', 7, 1, 'appToken', '[]', 0, '2025-09-30 11:42:25', '2025-09-30 11:42:25', '2026-09-30 11:42:25'),
('b008052c5d99a3d13640d6f8c3f43b52cdd30fa513b6aed3a8475b78977108e6d772a673e3c7461b', 5, 1, 'appToken', '[]', 0, '2025-05-27 04:10:37', '2025-05-27 04:10:37', '2026-05-27 09:40:37'),
('b4237939ebc4e8e7c168e4e23ec2ef50eb1d75041effe3b7485934295c813603aa5b07f868574a62', 45, 1, 'appToken', '[]', 0, '2025-10-04 09:59:37', '2025-10-04 09:59:37', '2026-10-04 09:59:37'),
('b4acdb2a8c6e8958c580aba6ad83a0cd4210318341e42e34d5a67978d1a50903e7e3520437289ff5', 1, 1, 'appToken', '[]', 0, '2025-11-28 04:30:38', '2025-11-28 04:30:38', '2026-11-28 04:30:38'),
('b6815d8bb58f053f63c51f2dc0c3297b712e4678f01291ff34532858d3606555c3d647d8b8bf046c', 51, 1, 'appToken', '[]', 0, '2025-10-24 15:00:29', '2025-10-24 15:00:29', '2026-10-24 15:00:29'),
('b6c5ca03ed80ff0c0509d93d6b50cc772b21830ca62506d13bef1df2a8cc60bad16adb503302a59e', 47, 1, 'appToken', '[]', 0, '2025-10-28 08:11:01', '2025-10-28 08:11:01', '2026-10-28 08:11:01'),
('b79a7c3f6234c3d57c1252fc65cedb088440a5cc897b423da1a9d5478dae0ac271bb58c92ab8caa1', 45, 1, 'appToken', '[]', 0, '2025-10-04 08:04:47', '2025-10-04 08:04:47', '2026-10-04 08:04:47'),
('b9160e68c1e63ef40b764d609b3bd2b92d3510176d6346b988165e513308666422a8cf47beec90a4', 50, 1, 'appToken', '[]', 0, '2025-10-24 15:29:38', '2025-10-24 15:29:38', '2026-10-24 15:29:38'),
('b9ae055654ffb617d83de631ad51f4d83392f70e84543679fc750b3b39fe52e02b4172906a493b6a', 7, 1, 'appToken', '[]', 0, '2025-09-30 10:29:11', '2025-09-30 10:29:11', '2026-09-30 10:29:11'),
('bcba17b39c7efaf692e1b6a2b7767f0705ee3f6dbf16220d45197471cdb84c88cbcef585ee3080f6', 79, 1, 'appToken', '[]', 0, '2025-11-19 21:14:17', '2025-11-19 21:14:17', '2026-11-19 21:14:17'),
('bcc8eb42ee7641ba8a0efc825f3806839bf845dc8cfb7a6230c61034e4753aadb43e74e6c0184013', 7, 1, 'appToken', '[]', 0, '2025-09-30 12:14:47', '2025-09-30 12:14:47', '2026-09-30 12:14:47'),
('bccb7a601451a40495fca5b635e19b692c06d7bc9a2172c7113b1220c236dd693afc476c67ae0648', 48, 1, 'appToken', '[]', 0, '2025-10-11 11:47:30', '2025-10-11 11:47:30', '2026-10-11 11:47:30'),
('be8b7532f98994714dc5163b3b2303dc35cbae22a97fd7ce3d7566007adb8c3cef8faaa096e8eb8e', 46, 1, 'appToken', '[]', 0, '2025-10-24 10:25:04', '2025-10-24 10:25:04', '2026-10-24 10:25:04'),
('bf002867085e0f057819c8dd2371af6cb278309917bba9d76e4f033636bf7f43b91a0feab6a39b55', 7, 1, 'appToken', '[]', 0, '2025-05-27 07:19:48', '2025-05-27 07:19:49', '2026-05-27 12:49:48'),
('bfd625816926f48c91e98f54f0015dc3216602aa9e425b379bf9d77a8adaec6e8741d41e80a7184c', 47, 1, 'appToken', '[]', 0, '2025-10-08 11:22:44', '2025-10-08 11:22:44', '2026-10-08 11:22:44'),
('c05727dde3e20fc78787dce809941238bd6c4ba836b2e0b08026ac7eee035cc502c603167fed0ea0', 7, 1, 'appToken', '[]', 0, '2025-09-30 11:40:08', '2025-09-30 11:40:08', '2026-09-30 11:40:08'),
('c0c10f04ea3b56c04045a9b390ec600e23e82fe202b0bd674ab1255afa44a3a28ba023120fa78363', 44, 1, 'appToken', '[]', 0, '2025-10-10 13:52:14', '2025-10-10 13:52:14', '2026-10-10 13:52:14'),
('c0e0eda503822f27268c95585fd58d187e3c4c6b633c0050e447151f6b4f8385f7518c30668027b4', 43, 1, 'appToken', '[]', 0, '2025-09-30 11:57:06', '2025-09-30 11:57:06', '2026-09-30 11:57:06'),
('c12fd3c92890cd2e48c858282cd97b5609d3ad86fb1d3b86c57ce662d26e3ee7048f3f4d67dda904', 7, 1, 'appToken', '[]', 0, '2025-09-30 11:44:19', '2025-09-30 11:44:19', '2026-09-30 11:44:19'),
('c29f26a53f79b592a2bd1bfbbce1843ad0ccb7083c2cfe709b92c0bb10126937f1d5102b5626b32c', 1, 1, 'appToken', '[]', 0, '2025-10-15 17:36:09', '2025-10-15 17:36:09', '2026-10-15 17:36:09'),
('c2a87c2cac493c1c04c5f80d74aab03472eb33c78780431f245f580e93629e1f0bc3c0bec4fa84cf', 43, 1, 'appToken', '[]', 0, '2025-09-30 12:01:35', '2025-09-30 12:01:35', '2026-09-30 12:01:35'),
('c2c4422b4b4701487aec25baa7dcbe6efe89e367f4823cc588710ad3425049a2d1643223280f33ee', 1, 1, 'appToken', '[]', 0, '2025-10-31 12:00:50', '2025-10-31 12:00:50', '2026-10-31 12:00:50'),
('c32b49eb1d3cb68a9fc0e357f9eb94649e2db81e4c32d107de98da50a9a33b5d8e9cb03c17a94a5e', 1, 1, 'appToken', '[]', 0, '2025-11-13 15:00:31', '2025-11-13 15:00:31', '2026-11-13 15:00:31'),
('c6684acd8d1ec657dd7b07a18de192db3ff2ac53382be36f3f18d3960ff1a528422aeb2500673aa0', 1, 1, 'appToken', '[]', 0, '2025-10-14 04:59:32', '2025-10-14 04:59:32', '2026-10-14 04:59:32'),
('c67d1d9092ef408e592e01bf3a9db9dff03ea75b9261a7e3374d0dc4467a8f5d53fd0d02ee844a72', 44, 1, 'appToken', '[]', 0, '2025-10-13 12:39:02', '2025-10-13 12:39:02', '2026-10-13 12:39:02'),
('c6f9eaad7a1fba7d5fd707ba414ccd5da3ab59dd52a9a76570ee65a69bafbcff2f9e9d2f737274dd', 37, 1, 'appToken', '[]', 0, '2025-09-30 10:36:15', '2025-09-30 10:36:15', '2026-09-30 10:36:15'),
('c9575d770e0439109693e14af8a7e553d5d806f507101f64d00c838ccd3ade31f48bb152edc7a981', 51, 1, 'appToken', '[]', 0, '2025-11-10 06:05:29', '2025-11-10 06:05:29', '2026-11-10 06:05:29'),
('ca96404537c60ccff1b0eddf8a8c0915adc2da77a46cf0164b02e45dfb82404bcea3c978f660934f', 1, 1, 'appToken', '[]', 0, '2025-10-14 05:51:10', '2025-10-14 05:51:10', '2026-10-14 05:51:10'),
('cb0732a1ab9a659f20827b0f505a7546612b27855e209066e7f741b4c6a6c1041255b1de647e1f42', 1, 1, 'appToken', '[]', 0, '2025-10-07 10:14:51', '2025-10-07 10:14:51', '2026-10-07 10:14:51'),
('d013f36efa904f13fba4b5cf134a0bcf1fd76a15671cee0d3ff2ef8fa34f4c1d1680c9cfbeefe436', 1, 1, 'appToken', '[]', 0, '2025-05-29 01:20:00', '2025-05-29 01:20:01', '2026-05-29 06:50:00'),
('d18078c64f3c18df2a46ad55cc9a09a9ed071c9d621c13c75381c4627d033b8c7a28857d3ee31de5', 51, 1, 'appToken', '[]', 0, '2025-11-08 10:45:44', '2025-11-08 10:45:44', '2026-11-08 10:45:44'),
('d349d1c7658e7191d2576b5cc2d33f260494177245bd2fff70624c196c79bc6a70d3b8df2c8dbb91', 51, 1, 'appToken', '[]', 0, '2025-10-30 09:06:19', '2025-10-30 09:06:19', '2026-10-30 09:06:19'),
('d38fed9ac15ad481536e4db00188ab4a4a420e89bec9acb1a3f8479e9f13523396fb346c05d29097', 1, 1, 'appToken', '[]', 1, '2025-05-28 03:00:53', '2025-05-28 03:25:05', '2026-05-28 08:30:53'),
('d3ccbafb0ace1d84956d050e511b30ea3f7472833b1b80050a10266f5c8706ff1f5c2af83c577819', 47, 1, 'appToken', '[]', 0, '2025-10-18 12:40:09', '2025-10-18 12:40:09', '2026-10-18 12:40:09'),
('d3f7c2ee965356d56fae5238552529e9489d86bd520fea7f7c5e4c9b7fa11ef624a5bbb5d8fbccd5', 47, 1, 'appToken', '[]', 0, '2025-10-18 11:36:13', '2025-10-18 11:36:14', '2026-10-18 11:36:13'),
('d420bf79e04455d85f4061d9e6988ba0a709775fbca5dac49734bf74b24225600da2b07e97daea0c', 7, 1, 'appToken', '[]', 0, '2025-09-30 11:43:50', '2025-09-30 11:43:50', '2026-09-30 11:43:50'),
('d4d966695a4fc47fe1bff156043ba1e477921c8f2416c8c159f1e78cd6af326b42f4f9d4c4187d7d', 1, 1, 'appToken', '[]', 0, '2025-05-28 03:26:54', '2025-05-28 03:26:54', '2026-05-28 08:56:54'),
('d536a129b0c0833f3971eca149d18322e2461220caed86b05466a0a4fba60ed912933c4a0f7b42a8', 48, 1, 'appToken', '[]', 0, '2025-10-11 11:47:41', '2025-10-11 11:47:41', '2026-10-11 11:47:41'),
('d550b955e0131de2d97651fb3dd8fe43452a3f50550ed80a4b9afbbd9d11f3ce3665304847f7c61f', 56, 1, 'appToken', '[]', 0, '2025-10-31 06:25:16', '2025-10-31 06:25:16', '2026-10-31 06:25:16'),
('d7942411032bda04df5bd1fab1cba99dfd912cbdf3b92f1ac80def14bc37275fa83c6966d043ab85', 1, 1, 'appToken', '[]', 0, '2025-10-14 14:04:12', '2025-10-14 14:04:12', '2026-10-14 14:04:12'),
('d794614984a621f777a8a0193253cdcda60625c6c333add58102858a8ee9a0cc8c38460f480db4d5', 77, 1, 'appToken', '[]', 0, '2025-11-04 12:24:25', '2025-11-04 12:24:25', '2026-11-04 12:24:25'),
('d86eebefd841182e78b093fe596e54df0d59e2f798b47707da1175794899685c745fb42bf3fa12ec', 7, 1, 'appToken', '[]', 0, '2025-10-03 04:42:51', '2025-10-03 04:42:51', '2026-10-03 04:42:51'),
('d9c3364676ad7495784fb61b35e2fd9f2206082fd42e4b353dbf93f4603a69cac0c3e2fd867de984', 52, 1, 'appToken', '[]', 0, '2025-10-29 07:21:32', '2025-10-29 07:21:32', '2026-10-29 07:21:32'),
('da5f7ebd244d8dfd739646c69431bec6b1569b8959b9ca99b2c6011feaac313cd6c2fc7f61391619', 44, 1, 'appToken', '[]', 0, '2025-10-04 05:39:51', '2025-10-04 05:39:51', '2026-10-04 05:39:51'),
('db8b8d800fc165fbb6e2bf368e706d7569feb07431fa8faf16c4bbdaebec57df356f50fa4a1c45d5', 1, 1, 'appToken', '[]', 0, '2025-10-13 13:23:22', '2025-10-13 13:23:22', '2026-10-13 13:23:22'),
('dd0edd72f3d8b0558eacb8f60be4ebc95e13feed0874838a02372a9cabf2275b63a70d8700464e3f', 1, 1, 'appToken', '[]', 0, '2025-11-27 16:56:22', '2025-11-27 16:56:22', '2026-11-27 16:56:22'),
('de084bfe119eff0eb1eaa50700c36e54c0b5f15167b98898d2fbed763d3d8fa9be9d2e1a8c55519b', 1, 1, 'appToken', '[]', 0, '2025-09-24 10:01:07', '2025-09-24 10:01:07', '2026-09-24 10:01:07'),
('de351e46cdb6fb8f87958b5a0fcbca8f82441f5b79645dd4d3b3cedee83dcb002be754486319fb10', 1, 1, 'appToken', '[]', 0, '2025-11-04 09:30:31', '2025-11-04 09:30:31', '2026-11-04 09:30:31'),
('de668b8e93e19cefbdd06cd8d6855140b044df70d78c109d1197d19c5bc163361e3a5f5fd4f2d2e3', 6, 1, 'appToken', '[]', 0, '2025-05-27 06:30:04', '2025-05-27 06:30:04', '2026-05-27 12:00:04'),
('e34605461269a48a1df6d5fe2b57e1bbc8d3d7bdb7566cef2f9c04308ddbd06149bb7f2603898849', 79, 1, 'appToken', '[]', 0, '2025-11-27 17:05:16', '2025-11-27 17:05:16', '2026-11-27 17:05:16'),
('e367a245105b0893516b4f355541fd3e120db40dfc89e183bbd38d856f2d4aee06dbbb621d845347', 79, 1, 'appToken', '[]', 0, '2025-11-07 14:40:49', '2025-11-07 14:40:49', '2026-11-07 14:40:49'),
('e4bd4792d5b88d72809597a57c02fb20c609cf2bb8d0cf31ed6722525eef4c50ad76fde13e59264d', 47, 1, 'appToken', '[]', 0, '2025-10-18 13:40:46', '2025-10-18 13:40:46', '2026-10-18 13:40:46'),
('e55b33ad83b1144527d83ec9b43cb78af9c46d1eeffa3d8e79f4b033b60c5505acab15cba265450d', 47, 1, 'appToken', '[]', 0, '2025-10-18 13:19:37', '2025-10-18 13:19:37', '2026-10-18 13:19:37'),
('e5976f47cd0a0acc581a0dfa910d7adefba9ae9803944bcf84c8fe2832c1a6a74e7837df4549cbce', 46, 1, 'appToken', '[]', 0, '2025-10-08 11:11:41', '2025-10-08 11:11:41', '2026-10-08 11:11:41'),
('e5f17d7ed1cba2761a5122bc6e3f6b937ddbfe739f056d6bdf825080ff8c986fff3f777316d9540a', 1, 1, 'appToken', '[]', 0, '2025-11-14 08:49:17', '2025-11-14 08:49:17', '2026-11-14 08:49:17'),
('e73a011fbb0f7638ab9967cdec234102f5c9462f8fcdbbceba31069082c346f455ed236674b6b123', 1, 1, 'appToken', '[]', 0, '2025-10-14 10:47:49', '2025-10-14 10:47:49', '2026-10-14 10:47:49'),
('e73c8b32a467e9912816bc774062028353d0f5934e363394e69cdc49135f1d71294aa658bfa42840', 1, 1, 'appToken', '[]', 0, '2025-09-30 11:05:40', '2025-09-30 11:05:41', '2026-09-30 11:05:40'),
('e87f86d07f1c0f9e30582ad437d04806304b9b9376b4206dcfb91da0b88d8a52db64945dc781e17c', 47, 1, 'appToken', '[]', 0, '2025-10-18 12:20:05', '2025-10-18 12:20:05', '2026-10-18 12:20:05'),
('e9470137f656f3ff5e6a271ff97a0efbefe595f7302f50eb2d685757394a3c7db97622abc23c10f6', 39, 1, 'appToken', '[]', 0, '2025-09-30 10:42:53', '2025-09-30 10:42:53', '2026-09-30 10:42:53'),
('e9a7855e9e2bbd9ca9ab6f5126341793a204a45c6670ef6ca77facc37ac6ff4194bea4314d4cae25', 15, 1, 'appToken', '[]', 0, '2025-05-28 03:25:37', '2025-05-28 03:25:37', '2026-05-28 08:55:37'),
('e9fe32834e090077184f88dbfa577fb4dc1e317a0afc5a64f57116e16e50bec2eb13c5112670c1b7', 1, 1, 'appToken', '[]', 0, '2025-11-28 04:39:07', '2025-11-28 04:39:07', '2026-11-28 04:39:07'),
('ec073e2bd8df8479a0c2cd7597482a18813aba135044ce5bd24143950ca11698a511a2b1a4969aa2', 1, 1, 'appToken', '[]', 0, '2025-10-30 15:45:26', '2025-10-30 15:45:26', '2026-10-30 15:45:26'),
('ec798a98791646366aff8b505866c529f357261a7dd1ee2b572719a61b7a53a7e4393f808e244f1a', 51, 1, 'appToken', '[]', 0, '2025-11-10 06:17:40', '2025-11-10 06:17:40', '2026-11-10 06:17:40'),
('ecced956c4cb753b23f37ee8ca41f300168e83b7c240f4a33f7b61be3b9fd040bf9817477f79a8c8', 51, 1, 'appToken', '[]', 0, '2025-10-28 12:56:16', '2025-10-28 12:56:16', '2026-10-28 12:56:16'),
('ed65123c932a79501403e982f99cfa2b9a9b0c1fce80024b2828a259ec739b2e702b44677d00b803', 7, 1, 'appToken', '[]', 0, '2025-09-30 11:48:50', '2025-09-30 11:48:50', '2026-09-30 11:48:50'),
('ed87ebf3ffe0c0424d47c6dcc78ec8225f3a879acdf3e7f1494d281fb43863a12065dc25155c7ade', 51, 1, 'appToken', '[]', 0, '2025-11-05 10:32:12', '2025-11-05 10:32:12', '2026-11-05 10:32:12'),
('eddf716e5a7a1891b50b7de9d1e960ebc2a3eaee415356409c6d1f3e7a5659cc41917bd79ea5e3f5', 77, 1, 'appToken', '[]', 0, '2025-11-29 07:44:56', '2025-11-29 07:44:56', '2026-11-29 07:44:56'),
('f19864a7290cd6bd7e0f34a74c95f3366a78dc8abf2309e933fb114100db551b95ffe7d404bc7328', 51, 1, 'appToken', '[]', 0, '2025-10-25 06:40:41', '2025-10-25 06:40:41', '2026-10-25 06:40:41'),
('f1c6dfd3c99883526ca681be526ea950f31053b376601615063db0fda20d9a02cfb471fdae179464', 76, 1, 'appToken', '[]', 0, '2025-10-31 12:09:24', '2025-10-31 12:09:24', '2026-10-31 12:09:24'),
('f223bad2f864741232e23e34300b72400d454eebc3368d9feb03f6143f54e1b58c719b062ae794d3', 51, 1, 'appToken', '[]', 0, '2025-11-11 04:23:51', '2025-11-11 04:23:51', '2026-11-11 04:23:51'),
('f253734b55d4e084ec2cf521e9acc48d67dd878f4a8e986eabebc9099f99b3e7ef3b0fee60c36f9f', 34, 1, 'appToken', '[]', 0, '2025-09-24 10:00:42', '2025-09-24 10:00:42', '2026-09-24 10:00:42'),
('f334c95306b5bfa9a9d9be2483fda94d06f08d3a64ee39068cd7e54691916d03b2a5977041d515bc', 52, 1, 'appToken', '[]', 0, '2025-10-29 07:16:59', '2025-10-29 07:16:59', '2026-10-29 07:16:59'),
('f356997c52c6c91b899c350c7119126280221d421c194485d9e0fdf1f9d1205c2baf5ccd32351e00', 47, 1, 'appToken', '[]', 0, '2025-10-24 09:19:58', '2025-10-24 09:19:58', '2026-10-24 09:19:58'),
('f36daa7d1e3db7379b4b4bec9b79365facb6a8661278dc28b4a6cd096780d849a9a223911e32a5b2', 47, 1, 'appToken', '[]', 0, '2025-10-28 13:38:26', '2025-10-28 13:38:26', '2026-10-28 13:38:26'),
('f424c9256f93276e706707f1f7bdd73b409b5161fa80125bd422ad11369b08babdf6b2e18a90c25f', 1, 1, 'appToken', '[]', 0, '2025-10-30 12:39:43', '2025-10-30 12:39:43', '2026-10-30 12:39:43'),
('f50a558cfba0f8dff090d04ae3a423c0c3b051777c1d2250472c85597e856beb643dbe1434eb0a00', 76, 1, 'appToken', '[]', 0, '2025-10-31 11:47:47', '2025-10-31 11:47:47', '2026-10-31 11:47:47'),
('f796c3df372d4e6c2961aaa800c21fb8146bbaf7c8f1879a3bc8a22a93843621f98618f4338be9cc', 51, 1, 'appToken', '[]', 0, '2025-10-25 06:17:46', '2025-10-25 06:17:46', '2026-10-25 06:17:46'),
('f8afd7f4b466df1d8e144b1244112756577f8e3c843079543aa951ac3db2e0b81dcfb6008b1830b1', 52, 1, 'appToken', '[]', 0, '2025-10-29 06:42:02', '2025-10-29 06:42:02', '2026-10-29 06:42:02'),
('f8f3a4a51d855498ef2ab6350467754a46118af69c5206d03ec54bcb39c23ee61420679cb887fb68', 45, 1, 'appToken', '[]', 0, '2025-10-06 14:05:33', '2025-10-06 14:05:33', '2026-10-06 14:05:33'),
('fa647925a222f34e9494c098c4854ce18a40d65d5d1e86842036f4b4e28f9e241189128a8e5641cf', 46, 1, 'appToken', '[]', 0, '2025-10-13 06:38:22', '2025-10-13 06:38:22', '2026-10-13 06:38:22'),
('fd7892a4032a93b2e38b01f88a7cafb17369be1db887a41ea9d9ce55c9f47111840b625dd1271c53', 50, 1, 'appToken', '[]', 0, '2025-10-24 14:48:40', '2025-10-24 14:48:40', '2026-10-24 14:48:40'),
('fe153e9149afa689f5c5019c2ab9f73e83c850b8d95d83242051133e1bf559d0e07b10c159609e64', 51, 1, 'appToken', '[]', 0, '2025-10-30 15:56:57', '2025-10-30 15:56:57', '2026-10-30 15:56:57'),
('fe8bd966c5d392d218b923030b7c6fb2463d99eb509fdceed3aba2eced1ebeb9c323407a63dbba7d', 79, 1, 'appToken', '[]', 0, '2025-11-06 14:48:21', '2025-11-06 14:48:21', '2026-11-06 14:48:21'),
('fed3d4032c9a0261c1341e347fc3b478ebd9bbfe6299c1862b173a53ebe353f9690f5868fc45e19c', 47, 1, 'appToken', '[]', 0, '2025-10-18 11:37:50', '2025-10-18 11:37:50', '2026-10-18 11:37:50'),
('feed7f04454696433c6fd2632f08b390d8fe2b633694e3ed015ad86e35f0c634a4674f13686574f1', 47, 1, 'appToken', '[]', 0, '2025-10-21 10:29:08', '2025-10-21 10:29:08', '2026-10-21 10:29:08');

-- --------------------------------------------------------

--
-- Table structure for table `oauth_auth_codes`
--

CREATE TABLE `oauth_auth_codes` (
  `id` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `client_id` bigint UNSIGNED NOT NULL,
  `scopes` text COLLATE utf8mb4_unicode_ci,
  `revoked` tinyint(1) NOT NULL,
  `expires_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `oauth_clients`
--

CREATE TABLE `oauth_clients` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `secret` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `provider` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `redirect` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `personal_access_client` tinyint(1) NOT NULL,
  `password_client` tinyint(1) NOT NULL,
  `revoked` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `oauth_clients`
--

INSERT INTO `oauth_clients` (`id`, `user_id`, `name`, `secret`, `provider`, `redirect`, `personal_access_client`, `password_client`, `revoked`, `created_at`, `updated_at`) VALUES
(1, NULL, 'zoikotelecom Personal Access Client', 'NhIgU7VlAkWUzjfC6KVJNJzSeXF9jrG3XUaVWGrL', NULL, 'http://localhost', 1, 0, 0, '2025-05-27 04:09:38', '2025-05-27 04:09:38'),
(2, NULL, 'zoikotelecom Password Grant Client', '9u9RyeBPjKgr1Ja1ehIVNyUhhWmVL6xLh1SDFpWp', 'users', 'http://localhost', 0, 1, 0, '2025-05-27 04:09:38', '2025-05-27 04:09:38');

-- --------------------------------------------------------

--
-- Table structure for table `oauth_personal_access_clients`
--

CREATE TABLE `oauth_personal_access_clients` (
  `id` bigint UNSIGNED NOT NULL,
  `client_id` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `oauth_personal_access_clients`
--

INSERT INTO `oauth_personal_access_clients` (`id`, `client_id`, `created_at`, `updated_at`) VALUES
(1, 1, '2025-05-27 04:09:38', '2025-05-27 04:09:38');

-- --------------------------------------------------------

--
-- Table structure for table `oauth_refresh_tokens`
--

CREATE TABLE `oauth_refresh_tokens` (
  `id` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `access_token_id` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `revoked` tinyint(1) NOT NULL,
  `expires_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `currency_id` bigint UNSIGNED DEFAULT NULL,
  `billing_address_id` bigint UNSIGNED DEFAULT NULL,
  `shipping_address_id` bigint UNSIGNED DEFAULT NULL,
  `payment_method` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `subtotal` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `total` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `discount` decimal(10,2) NOT NULL DEFAULT '0.00',
  `total_after_discount` decimal(10,2) DEFAULT NULL,
  `coupon_code` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `remarks` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `user_id`, `currency_id`, `billing_address_id`, `shipping_address_id`, `payment_method`, `subtotal`, `total`, `discount`, `total_after_discount`, `coupon_code`, `remarks`, `status`, `created_at`, `updated_at`) VALUES
(8, 1, 1, 1, 1, '2checkout', '450', '500', 0.00, NULL, NULL, NULL, 'completed', '2025-05-28 23:57:03', '2025-06-09 04:03:28'),
(9, 1, 1, 1, 1, NULL, NULL, '500', 0.00, NULL, NULL, NULL, 'pending', '2025-05-29 02:41:10', '2025-05-29 02:41:10'),
(10, 1, 1, 1, 1, NULL, NULL, '500', 0.00, NULL, NULL, NULL, 'pending', '2025-06-11 05:11:33', '2025-06-11 05:11:33'),
(11, 1, 1, 1, 1, NULL, NULL, '500', 0.00, NULL, NULL, NULL, 'pending', '2025-06-11 06:12:05', '2025-06-11 06:12:05'),
(12, 1, 1, 1, 1, NULL, NULL, '500', 0.00, NULL, NULL, NULL, 'pending', '2025-06-11 06:12:09', '2025-06-11 06:12:09'),
(13, 1, 1, 1, 1, NULL, NULL, '500', 0.00, NULL, NULL, NULL, 'pending', '2025-06-11 06:25:52', '2025-06-11 06:25:52'),
(15, 1, 1, 1, 1, NULL, NULL, NULL, 0.00, NULL, NULL, NULL, 'pending', '2025-06-11 06:37:37', '2025-06-11 06:37:37'),
(16, 1, 1, 1, 1, NULL, NULL, '500', 0.00, NULL, NULL, NULL, 'pending', '2025-06-11 06:39:58', '2025-06-11 06:39:58'),
(17, 1, 1, 1, 1, NULL, NULL, '500', 0.00, NULL, NULL, NULL, 'pending', '2025-06-11 06:40:05', '2025-06-11 06:40:05'),
(18, 1, 1, 1, 1, NULL, NULL, NULL, 0.00, NULL, NULL, NULL, 'pending', '2025-06-11 06:54:57', '2025-06-11 06:54:57'),
(19, 1, 1, 1, 1, 'COD', '0', '0', 0.00, NULL, NULL, 'aaaaaa', 'pending', '2025-06-11 07:02:19', '2025-06-11 07:02:19'),
(20, 1, 1, 1, 1, 'COD', '0', '0', 0.00, NULL, NULL, 'aaaaaa', 'pending', '2025-06-11 07:07:39', '2025-06-11 07:07:39'),
(21, 1, 1, 1, 1, 'COD', '0.00', '0.00', 0.00, NULL, NULL, 'aaaaaa', 'pending', '2025-06-11 07:17:48', '2025-06-11 07:17:48'),
(22, 1, 1, 1, 1, 'COD', '104.50', '104.50', 0.00, NULL, NULL, 'aaaaaa', 'pending', '2025-06-11 07:25:23', '2025-06-11 07:25:23'),
(23, 1, 1, 1, 1, 'COD', '3.00', '3.00', 0.00, NULL, NULL, 'aaaaaa', 'pending', '2025-06-11 07:27:55', '2025-06-11 07:27:55'),
(24, 1, 1, 1, 1, NULL, NULL, '500', 0.00, NULL, NULL, NULL, 'pending', '2025-06-12 01:01:57', '2025-06-12 01:01:57'),
(25, 1, 1, 1, 1, 'COD', '109.00', '109.00', 0.00, NULL, NULL, 'aaaaaa', 'pending', '2025-06-13 07:10:34', '2025-06-13 07:10:34'),
(26, 1, 1, 1, 1, 'COD', '100.00', '100.00', 0.00, NULL, NULL, 'aaaaaa', 'pending', '2025-06-13 07:12:56', '2025-06-13 07:12:56'),
(27, 1, 1, 1, 1, NULL, NULL, '500', 0.00, NULL, NULL, NULL, 'pending', '2025-06-16 01:15:26', '2025-06-16 01:15:26'),
(28, 1, 1, 1, 1, NULL, NULL, '500', 0.00, NULL, NULL, NULL, 'pending', '2025-06-16 01:40:01', '2025-06-16 01:40:01'),
(29, 1, 1, 1, 1, NULL, NULL, '500', 0.00, NULL, NULL, NULL, 'pending', '2025-10-22 15:14:57', '2025-10-22 15:14:57'),
(30, 1, 1, 1, 1, NULL, NULL, '500', 0.00, NULL, NULL, NULL, 'pending', '2025-10-22 15:18:40', '2025-10-22 15:18:40');

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `id` bigint UNSIGNED NOT NULL,
  `order_id` bigint UNSIGNED NOT NULL,
  `product_id` bigint UNSIGNED DEFAULT NULL,
  `quantity` bigint DEFAULT '1',
  `price` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `order_items`
--

INSERT INTO `order_items` (`id`, `order_id`, `product_id`, `quantity`, `price`, `created_at`, `updated_at`) VALUES
(4, 15, 1, 2, NULL, '2025-06-11 06:37:38', '2025-06-11 06:37:38'),
(5, 15, 3, 1, NULL, '2025-06-11 06:37:38', '2025-06-11 06:37:38'),
(6, 15, 4, 1, NULL, '2025-06-11 06:37:38', '2025-06-11 06:37:38'),
(7, 18, 4, 1, '0', '2025-06-11 06:54:57', '2025-06-11 06:54:57'),
(8, 18, 3, 1, '0', '2025-06-11 06:54:57', '2025-06-11 06:54:57'),
(9, 19, 3, 2, '0', '2025-06-11 07:02:19', '2025-06-11 07:02:19'),
(10, 19, 4, 1, '0', '2025-06-11 07:02:19', '2025-06-11 07:02:19'),
(11, 19, 8, 1, '0', '2025-06-11 07:02:19', '2025-06-11 07:02:19'),
(12, 20, 8, 1, '1.50', '2025-06-11 07:07:39', '2025-06-11 07:07:39'),
(13, 20, 4, 2, '1.50', '2025-06-11 07:07:39', '2025-06-11 07:07:39'),
(14, 21, 8, 1, '1.50', '2025-06-11 07:17:48', '2025-06-11 07:17:48'),
(15, 22, 1, 1, '100.00', '2025-06-11 07:25:23', '2025-06-11 07:25:23'),
(16, 22, 3, 2, '1.50', '2025-06-11 07:25:23', '2025-06-11 07:25:23'),
(17, 22, 4, 1, '1.50', '2025-06-11 07:25:23', '2025-06-11 07:25:23'),
(18, 23, 3, 2, '1.50', '2025-06-11 07:27:55', '2025-06-11 07:27:55'),
(19, 25, 3, 6, '1.50', '2025-06-13 07:10:34', '2025-06-13 07:10:34'),
(20, 25, 1, 1, '100.00', '2025-06-13 07:10:34', '2025-06-13 07:10:34'),
(21, 26, 1, 1, '100.00', '2025-06-13 07:12:56', '2025-06-13 07:12:56');

-- --------------------------------------------------------

--
-- Table structure for table `pages`
--

CREATE TABLE `pages` (
  `id` bigint UNSIGNED NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `content` text COLLATE utf8mb4_unicode_ci,
  `og_title` text COLLATE utf8mb4_unicode_ci,
  `og_type` text COLLATE utf8mb4_unicode_ci,
  `og_description` text COLLATE utf8mb4_unicode_ci,
  `meta_title` text COLLATE utf8mb4_unicode_ci,
  `meta_keywords` text COLLATE utf8mb4_unicode_ci,
  `meta_description` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `pages`
--

INSERT INTO `pages` (`id`, `title`, `content`, `og_title`, `og_type`, `og_description`, `meta_title`, `meta_keywords`, `meta_description`, `created_at`, `updated_at`) VALUES
(1, 'Updated Title   nnnnnnn   dfdfgdf fgbfggg erg', 'Updated Content   oooo dgegerere greg', 'Abc', 'bed', 'afg', 'khklj', 'hfhg', 'kkklll', '2025-05-27 04:57:56', '2025-06-02 01:02:09'),
(3, 'New Page2', 'This is a test page.', 'good', 'uuu', 'ffff', 'demo', 'eeeffddd', 'eeeee', '2025-05-27 05:00:00', '2025-06-02 01:02:51'),
(6, 'New Page3', 'This is a test page 3.', NULL, NULL, NULL, NULL, NULL, NULL, '2025-05-27 05:00:56', '2025-05-27 05:00:56'),
(8, 'New Page4', 'This is a test page 4.', NULL, NULL, NULL, NULL, NULL, NULL, '2025-05-27 05:02:21', '2025-05-27 05:02:21'),
(13, 'New Page9', 'This is a test page 3.', NULL, NULL, NULL, NULL, NULL, NULL, '2025-05-27 05:13:24', '2025-05-27 05:13:24'),
(14, 'New Page', 'This is a test page.', NULL, NULL, NULL, NULL, NULL, NULL, '2025-05-27 06:37:19', '2025-05-27 06:37:19'),
(16, 'New Page  13', 'This is a test page. dfg', NULL, NULL, NULL, NULL, NULL, NULL, '2025-05-28 03:30:23', '2025-05-28 03:30:23'),
(17, 'Test Page', '<p><em>Test Page Content</em></p>', 'Test', 'title', 'Test Og', 'Test Meta', 'test', 'Test meta desc', '2025-06-02 00:38:17', '2025-06-02 00:38:17'),
(18, 'New Page  13 hgff kuhkj', 'This is a test page. dfg jhgjgh', NULL, NULL, NULL, NULL, NULL, NULL, '2025-06-11 00:22:50', '2025-06-11 00:22:50'),
(19, 'New Page  13 hgff hopal var', 'This is a test page. dfg jhgjgh', NULL, NULL, NULL, NULL, NULL, NULL, '2025-07-01 03:42:03', '2025-07-01 03:42:03'),
(20, 'New Page  13 hgff hopal var iii', 'This is a test page. dfg jhgjgh', NULL, NULL, NULL, NULL, NULL, NULL, '2025-07-01 03:46:43', '2025-07-01 03:46:43'),
(21, 'Test Pagefff', '<p>Test Pagefff</p>', NULL, NULL, NULL, 'Test Pagefff', 'Test Pagefff', 'Test Pagefff', '2025-07-21 08:42:19', '2025-07-21 08:42:19'),
(22, 'New Pag 5', 'This is a test page. dfg jhgjgh', NULL, NULL, NULL, NULL, NULL, NULL, '2025-09-25 12:47:08', '2025-09-25 12:47:08');

-- --------------------------------------------------------

--
-- Table structure for table `partner_with_us_forms`
--

CREATE TABLE `partner_with_us_forms` (
  `id` bigint UNSIGNED NOT NULL,
  `company_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `website` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `street` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `city` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `state` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `zip` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `job` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `countrycode` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `years_in_business` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `monthly_sales` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `business_types` json DEFAULT NULL,
  `solutions` json DEFAULT NULL,
  `sale_other_carriers` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `target_market` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `preferred_partnership_model` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `bank_transfer` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `billing_contact` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `billing_email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `preferred_shipping_method` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `agree_eligibility` tinyint(1) NOT NULL DEFAULT '0',
  `agree_terms` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `password_resets`
--

CREATE TABLE `password_resets` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `permissions`
--

CREATE TABLE `permissions` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `guard_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'web',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `permissions`
--

INSERT INTO `permissions` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
(1, 'view users', 'web', '2025-05-27 03:56:50', '2025-05-27 03:56:50'),
(2, 'create users', 'web', '2025-05-27 03:56:50', '2025-05-27 03:56:50'),
(3, 'edit users', 'web', '2025-05-27 03:56:50', '2025-05-27 03:56:50'),
(4, 'delete users', 'web', '2025-05-27 03:56:50', '2025-05-27 03:56:50'),
(5, 'moderate', 'web', '2025-06-30 06:27:19', '2025-06-30 06:27:19'),
(6, 'manage_countries', 'web', '2025-07-11 04:19:37', '2025-07-11 04:19:37');

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `personal_access_tokens`
--

INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES
(1, 'App\\Models\\User', 3, 'admin tkn', '566', 'sdadadadf', NULL, '2025-08-01 06:41:17', '2025-07-02 01:11:29', '2025-07-02 01:15:05'),
(3, 'App\\Models\\User  ', 14, 'Us Doller', 'hhhh', 'yyyy', NULL, '2025-07-31 07:00:27', '2025-07-02 01:30:34', '2025-07-02 01:30:34');

-- --------------------------------------------------------

--
-- Table structure for table `plans`
--

CREATE TABLE `plans` (
  `id` bigint UNSIGNED NOT NULL,
  `bq_id` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `plan_type_id` bigint UNSIGNED DEFAULT NULL,
  `plan_type` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Plan type stored as text',
  `title` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `featured_image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Featured image path named by plan slug',
  `sub_title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tag` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `price` decimal(10,2) NOT NULL DEFAULT '0.00',
  `currency` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'USD',
  `duration_type` enum('day','week','month','year','mo') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'mo',
  `duration_value` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Comma-separated number of units for duration_type',
  `features` json DEFAULT NULL COMMENT 'Stores product features in JSON format. Example: [{"icon_url": "url", "text": "your text"}]',
  `status` enum('active','inactive','deleted') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `order` int NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `image_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `meta_title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `meta_slug` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `meta_description` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `plans`
--

INSERT INTO `plans` (`id`, `bq_id`, `plan_type_id`, `plan_type`, `title`, `slug`, `featured_image`, `sub_title`, `tag`, `price`, `currency`, `duration_type`, `duration_value`, `features`, `status`, `order`, `created_at`, `updated_at`, `image_url`, `meta_title`, `meta_slug`, `meta_description`) VALUES
(2, '3', 1, 'prepaid-plans', 'Zoiko Flex ', 'zoiko-flex', 'plans/zoiko-flex-featured.webp', 'Unlimited 5G Data', 'Unlimited', 13.00, '$', 'mo', '1', '[{\"text\": \"Unlimited High Speed 5G Data*\", \"icon_url\": \"features/01K6WDJZZP7HBJ8YSDNZMMFNH8.svg\"}, {\"text\": \"1500 Minutes Talk & 10000 Texts\", \"icon_url\": \"features/01K6WDJZZR249ZV0KMTTHQAKVP.svg\"}, {\"text\": \"4GB Premium Data(Speed May Reduce After)\", \"icon_url\": \"features/01K6WDJZZR249ZV0KMTTHQAKVQ.svg\"}, {\"text\": \"1GB Mobile Hotspot\", \"icon_url\": \"features/01K6WDW8DB1Z4VW14V13PT51M1.svg\"}, {\"text\": \"Free International Calls to 70+ Countries \", \"icon_url\": \"features/01K6WDW8DCCJ5206T385PD72QK.svg\"}, {\"text\": \"Free SIM Card\", \"icon_url\": \"features/01K6WDW8DDGC75Z9K7GYW5DSMG.svg\"}, {\"text\": \"Discounted Device Protection\", \"icon_url\": \"features/01K6WDW8DDGC75Z9K7GYW5DSMG.svg\"}, {\"text\": \"Free Delivery\", \"icon_url\": \"features/01K6WDW8DDGC75Z9K7GYW5DSMH.svg\"}, {\"text\": \"eSIM available\", \"icon_url\": \"features/01K6WDW8DDGC75Z9K7GYW5DSMJ.svg\"}]', 'active', 0, '2025-10-03 12:09:02', '2025-10-07 11:42:27', 'plans/01K6WDCRC18QJE61QZHPC6FS8B.png', 'Zoiko Flex Plan | Unlimited Data & Hotspot for $13', 'zoiko-flex', 'Zoiko Flex Plan offers unlimited 5G data, talk, text, and mobile hotspot for just $13/month. Stay connected with free international calls and more.'),
(3, '11', 1, 'prepaid-plans', 'Zoiko Essentials ', 'zoiko-essentials', 'plans/zoiko-essentials-featured.webp', 'Unlimited 5G Data', 'Unlimited', 20.00, '$', 'mo', '1', '[{\"text\": \"Unlimited High-Speed 5G Data\", \"icon_url\": \"features/01K6X0MXBR8QCETQXBDNYY2FA0.svg\"}, {\"text\": \"1500 Minutes Talk &  12000 Texts\", \"icon_url\": \"features/01K6X0MXBTA2A0PQE0F2MZZ4KN.svg\"}, {\"text\": \"Free International Calls to 100+ Countries\", \"icon_url\": \"features/01K6X0MXBTA2A0PQE0F2MZZ4KP.svg\"}, {\"text\": \"6GB Premium Data( Speed May Reduce After)\", \"icon_url\": \"features/01K6X0MXBTA2A0PQE0F2MZZ4KQ.svg\"}, {\"text\": \"3GB Mobile Hotspot\", \"icon_url\": \"features/01K6X0MXBVZ92ZXJAFQB5EK7M4.svg\"}, {\"text\": \"Priority Customer Support\", \"icon_url\": \"features/01K6X0MXBVZ92ZXJAFQB5EK7M5.svg\"}, {\"text\": \"Discounted Device Protection\", \"icon_url\": \"features/01K6WDW8DDGC75Z9K7GYW5DSMG.svg\"}, {\"text\": \"Free SIM Card\", \"icon_url\": \"features/01K6X0MXBVZ92ZXJAFQB5EK7M6.svg\"}, {\"text\": \"eSIM available\", \"icon_url\": \"features/01K6X0MXBVZ92ZXJAFQB5EK7M7.svg\"}]', 'active', 0, '2025-10-03 12:16:50', '2025-10-07 11:43:30', 'plans/01K6WE9EQGZYDX8BNXC84VMDFZ.png', 'Zoiko Essential Plan | Unlimited High-Speed 5G Data', 'zoiko-essentials', 'Stay connected with Zoiko Essential Plan. Get 5 GB data, talk, and text for just $20/month. Affordable mobile service with reliable coverage'),
(4, '12', 1, 'prepaid-plans', 'Zoiko Unlimited One ', 'zoiko-unlimited-one', 'plans/zoiko-unlimited-one-featured.webp', 'Unlimited 5G Data', 'Unlimited', 30.00, '$', 'mo', '1', '[{\"text\": \"Unlimited High-Speed Data 5G Data\", \"icon_url\": \"features/01K6WRWPX5VCRDWW1XBKJCYHHD.svg\"}, {\"text\": \"2000 Minutes Talk & 15000 Texts\", \"icon_url\": \"features/01K6WRWPX5VCRDWW1XBKJCYHHE.svg\"}, {\"text\": \"Free International Calls to 150+ Countries\", \"icon_url\": \"features/01K6X005JHQYH4YZF56HBT3HBD.svg\"}, {\"text\": \"13GB Premium Data(Speed May Reduce After)\", \"icon_url\": \"features/01K6X005JKYXCRCVS3W1BR152R.svg\"}, {\"text\": \"6GB Mobile Hotspot\", \"icon_url\": \"features/01K6X005JKYXCRCVS3W1BR152S.svg\"}, {\"text\": \"Roam Free in Canada & Mexico\", \"icon_url\": \"features/01K6X005JKYXCRCVS3W1BR152T.svg\"}, {\"text\": \"Discounted Device Protection\", \"icon_url\": \"features/01K6WDW8DDGC75Z9K7GYW5DSMG.svg\"}, {\"text\": \"$30/mo (taxes and fees included)\", \"icon_url\": \"features/01K6X005JMRZ307FR9Y9D1QP11.svg\"}, {\"text\": \"pSIM available\", \"icon_url\": \"features/01K6X005JMRZ307FR9Y9D1QP12.svg\"}, {\"text\": \"Free Delivery\", \"icon_url\": \"features/01K6X005JMRZ307FR9Y9D1QP13.svg\"}, {\"text\": \"eSIM available\", \"icon_url\": \"features/01K6X005JMRZ307FR9Y9D1QP14.svg\"}]', 'active', 0, '2025-10-03 12:22:09', '2025-10-07 11:51:24', 'plans/01K6WRWPX3B6YNJ9742C8S28F3.png', 'ZoiKo Unlimited One Plan | Unlimited Data & Talk', 'zoiko-unlimited-one', 'Enjoy unlimited 5G data, talk, and text with ZoiKo Unlimited One. Get nationwide coverage and mobile hotspot access for just $30/month.'),
(5, '13', 1, 'prepaid-plans', 'Zoiko Unlimited Plus', 'zoiko-unlimited-plus', 'plans/zoiko-unlimited-plus-featured.webp', 'Unlimited 5G Data', 'Unlimited', 45.00, '$', 'mo', '1', '[{\"text\": \"Unlimited High-Speed Data 5G Data\", \"icon_url\": \"features/01K6YHAKJRWGVJD4D9NXV8T8CM.svg\"}, {\"text\": \"2000 Minutes Talk & 2000 Texts\", \"icon_url\": \"features/01K6YHAKJS4WWXWVVRMJH2Q24Y.svg\"}, {\"text\": \"Free International Calls to 200+ Countries\", \"icon_url\": \"features/01K6YJ8FJTXZWNK60VVKM3GB9R.svg\"}, {\"text\": \"20GB Premium Data(Speed May Reduce After)\", \"icon_url\": \"features/01K6YJ8FJV1QZNRY9JVTN814CY.svg\"}, {\"text\": \"12GB Mobile Hotspot\", \"icon_url\": \"features/12gb-mobile-hotspot.svg\"}, {\"text\": \"Priority Support & Financing Options\", \"icon_url\": \"features/priority-support-financing-options.svg\"}, {\"text\": \"Roam Free in Canada & Mexico\", \"icon_url\": \"features/roam-free-in-canada-mexico.svg\"}, {\"text\": \"$45/mo (taxes and fees included)\", \"icon_url\": \"features/45mo-taxes-and-fees-included.svg\"}]', 'active', 0, '2025-10-07 05:11:54', '2025-10-08 07:08:02', 'plans/01K6YHAKJQECF74DSTZ3NV40NS.png', 'Get Unlimited 5G Data with Zoiko Unlimited Plus Plan', 'zoiko-unlimited-plus', 'Get unlimited 5G data and talk with the Zoiko Unlimited Plus Plan. Only $ 45/month for fast speeds, unlimited calls & reliable service with no limits.'),
(6, '14', 1, 'prepaid-plans', 'Zoiko Premium Unlimited', 'zoiko-premium-unlimited', 'plans/zoiko-premium-unlimited-featured.webp', 'Unlimited 5G Data ', 'Unlimited', 55.00, '$', 'mo', '1', '[{\"text\": \"Unlimited High-Speed Data (Speeds may reduce after 22GB)\", \"icon_url\": \"features/01K6YJMKMWTDBP6S42F5NA5PSH.svg\"}, {\"text\": \"Unlimited 5G Talk & Text\", \"icon_url\": \"features/unlimited-5g-talk-text.svg\"}, {\"text\": \"Free International Calls to 220+ Countries\", \"icon_url\": \"features/free-international-calls-to-220-countries.svg\"}, {\"text\": \"20GB Mobile Hotspot\", \"icon_url\": \"features/20gb-mobile-hotspot.svg\"}, {\"text\": \"VIP Customer Support\", \"icon_url\": \"features/vip-customer-support.svg\"}, {\"text\": \"Roam Free in Canada & Mexico\", \"icon_url\": \"features/roam-free-in-canada-mexico.svg\"}, {\"text\": \"$55/mo (taxes and fees included)\", \"icon_url\": \"features/55mo-taxes-and-fees-included.svg\"}]', 'active', 0, '2025-10-07 05:34:50', '2025-10-08 07:16:10', 'plans/01K6YJMKMVGJP3RJ8BJZ5BX4WX.png', 'Zoiko Premium Unlimited Plan with 20GB Mobile Hotspot', 'zoiko-premium-unlimited', 'Stay connected with Zoiko Unlimited Plus. Enjoy unlimited 5G data, talk, and text for just $55/month. Fast, reliable mobile service with no restrictions.'),
(7, '1', 2, 'postpaid-plans', 'Zoiko Lite', 'zoiko-lite', 'plans/zoiko-lite-featured.png', 'Unlimited 5G Data ', 'Unlimited', 15.00, '$', 'mo', '1', '[{\"text\": \"Unlimited High Speed 5G Data*\", \"icon_url\": \"features/01K6YKCQEYCZC48809RWEA8BAG.svg\"}, {\"text\": \"1500 Minutes Talk\", \"icon_url\": \"features/1500-minutes-talk.svg\"}, {\"text\": \"15000 Texts\", \"icon_url\": \"features/15000-texts.png\"}, {\"text\": \"2GB Mobile Hotspot\", \"icon_url\": \"features/2gb-mobile-hotspot.svg\"}, {\"text\": \"5GB Premium Data\", \"icon_url\": \"features/5gb-premium-data.svg\"}, {\"text\": \"Free International Calls to 200+ Countries\", \"icon_url\": \"features/free-international-calls-to-200-countries.svg\"}, {\"text\": \"Discounted Device Protection\", \"icon_url\": \"features/01K6WDW8DDGC75Z9K7GYW5DSMG.svg\"}, {\"text\": \"12-Month Contract\", \"icon_url\": \"features/12-month-contract.svg\"}, {\"text\": \"Reliable Customer Support\", \"icon_url\": \"features/reliable-customer-support.svg\"}]', 'active', 0, '2025-10-07 05:48:00', '2025-11-20 09:26:30', 'plans/01K6YKCQEWTQQVPCAYBAR468N1.jpg', 'Zoiko Lite Postpaid | Affordable Mobile Plan', 'zoiko-lite', 'Get the Zoiko Lite Postpaid Plan for just $15/month. Enjoy unlimited talk, text, 5G data, mobile hotspot, and international calling to 200+ countries.'),
(8, '5', 2, 'postpaid-plans', 'Zoiko Core', 'zoiko-core', 'plans/zoiko-core-featured.png', 'Unlimited 5G Data', 'Unlimited', 25.00, '$', 'mo', '1', '[{\"text\": \"Unlimited High Speed 5G Data*\", \"icon_url\": \"features/01K6YKT71CTX4BYKKPNW5RGJ2V.svg\"}, {\"text\": \"2000 Minutes Talk\", \"icon_url\": \"features/2000-minutes-talk.svg\"}, {\"text\": \"20000 Texts\", \"icon_url\": \"features/20000-texts.png\"}, {\"text\": \"4GB Mobile Hotspot\", \"icon_url\": \"features/4gb-mobile-hotspot.svg\"}, {\"text\": \"10GB Premium Data\", \"icon_url\": \"features/10gb-premium-data.svg\"}, {\"text\": \"Free International Calls to 100+ Countries\", \"icon_url\": \"features/free-international-calls-to-100-countries.svg\"}, {\"text\": \"Discounted Device Protection\", \"icon_url\": \"features/01K6WDW8DDGC75Z9K7GYW5DSMG.svg\"}, {\"text\": \"12/24-Month Contract\", \"icon_url\": \"features/1224-month-contract.svg\"}, {\"text\": \"Reliable Customer Support\", \"icon_url\": \"features/reliable-customer-support.svg\"}]', 'active', 0, '2025-10-07 05:55:22', '2025-11-20 09:21:32', 'plans/01K6YKT71BZDVS4FADMSTJHKAN.png', 'Zoiko Core Plan with 5 GB Unlimited Data | Save Money', 'zoiko-core', 'Get the Zoiko Core 5GB phone plan with powerful features, unlimited data, 2000 minutes of talk, 20,000 texts & free international calls to over 100+ countries.'),
(9, '6', 2, 'postpaid-plans', 'Zoiko Max', 'zoiko-max', 'plans/zoiko-max-featured.png', 'Unlimited 5G Data ', 'Unlimited', 50.00, '$', 'mo', '1', '[{\"text\": \"Unlimited High Speed 5G Data*\", \"icon_url\": \"features/01K6YM5SQY6Y832YX32R9C3GVD.svg\"}, {\"text\": \"2000 Minutes Talk\", \"icon_url\": \"features/2000-minutes-talk.svg\"}, {\"text\": \"30000 Texts\", \"icon_url\": \"features/30000-texts.png\"}, {\"text\": \"20GB Premium Data (Speed May Reduce After)\", \"icon_url\": \"features/20gb-premium-data-speed-may-reduce-after.svg\"}, {\"text\": \"10GB Mobile Hotspot\", \"icon_url\": \"features/10gb-mobile-hotspot.svg\"}, {\"text\": \"Free International Calls to 200+ Countries\", \"icon_url\": \"features/free-international-calls-to-200-countries.svg\"}, {\"text\": \"Discounted Device Protection\", \"icon_url\": \"features/01K6WDW8DDGC75Z9K7GYW5DSMG.svg\"}, {\"text\": \"24/12-Month Contract\", \"icon_url\": \"features/2412-month-contract.svg\"}, {\"text\": \"Reliable Customer Support\", \"icon_url\": \"features/reliable-customer-support.svg\"}, {\"text\": \"Free SIM Card\", \"icon_url\": \"features/free-sim-card.svg\"}, {\"text\": \"Free Delivery\", \"icon_url\": \"features/free-delivery.svg\"}, {\"text\": \"eSIM available\", \"icon_url\": \"features/esim-available.svg\"}]', 'active', 0, '2025-10-07 06:01:42', '2025-11-20 09:22:26', 'plans/01K6YM5SQW62AMZCWVQPJ2R7W2.png', 'Affordable Zoiko Max Plans| Unlimited 5G Data', 'zoiko-max', 'Discover the Zoiko Max Plan – unlimited 5G, free global calling, and no contracts. Experience seamless connectivity with Zoiko Mobile’s prepaid plans.'),
(10, '7', 2, 'postpaid-plans', 'Zoiko Infinity', 'zoiko-infinity', 'plans/zoiko-infinity-featured.png', 'Unlimited 5G Data ', 'Unlimited', 65.00, '$', 'mo', '1', '[{\"text\": \"Unlimited High Speed 5G Data\", \"icon_url\": \"features/01K6YMD6PYE1NXB1CYWJ1X5FA2.svg\"}, {\"text\": \"2000 Talk & 32000 Text\", \"icon_url\": \"features/2000-talk-32000-text.svg\"}, {\"text\": \"Unlimited Free International Calls\", \"icon_url\": \"features/unlimited-free-international-calls.png\"}, {\"text\": \"30GB Premium Data(Speed May Reduce After)\", \"icon_url\": \"features/30gb-premium-dataspeed-may-reduce-after.svg\"}, {\"text\": \"15GB Mobile Hotspot\", \"icon_url\": \"features/15gb-mobile-hotspot.svg\"}, {\"text\": \"Free Roaming in Canada & Mexico\", \"icon_url\": \"features/free-roaming-in-canada-mexico.svg\"}, {\"text\": \"VIP Customer Support\", \"icon_url\": \"features/vip-customer-support.svg\"}, {\"text\": \"Device Financing Available\", \"icon_url\": \"features/device-financing-available.svg\"}, {\"text\": \"$65/line/month (taxes and fees included)\", \"icon_url\": \"features/65linemonth-taxes-and-fees-included.svg\"}, {\"text\": \"24-Month Contract\", \"icon_url\": \"features/24-month-contract.svg\"}]', 'active', 0, '2025-10-07 06:05:45', '2025-11-20 09:23:12', 'plans/01K6YMD6PXN1K0Q0NVY9XM2NGN.png', 'Zoiko Infinity Plan | Unlimited Free International Calls', 'zoiko-infinity', 'Stay connected with Zoiko Infinity Plan: unlimited 5G, free global calls, and budget-friendly prepaid plans with no contracts or credit checks required.'),
(11, '8', 2, 'postpaid-plans', 'Zoiko Supreme Unlimited', 'zoiko-supreme-unlimited', 'plans/zoiko-supreme-unlimited-featured.png', 'Unlimited 5G Data', 'Unlimited', 72.00, '$', 'mo', '1', '[{\"text\": \"Unlimited High-Speed 5G Data\", \"icon_url\": \"features/01K6YMNJH1EB12AC1H8ZS3WXCB.svg\"}, {\"text\": \"3000 Talk & 35000 Texts\", \"icon_url\": \"features/3000-talk-35000-texts.svg\"}, {\"text\": \"Unlimited Free International Calls\", \"icon_url\": \"features/unlimited-free-international-calls.png\"}, {\"text\": \"35GB Premium Data\", \"icon_url\": \"features/35gb-premium-data.svg\"}, {\"text\": \"25GB Mobile Hotspot\", \"icon_url\": \"features/25gb-mobile-hotspot.svg\"}, {\"text\": \"Free Roaming in Canada & Mexico\", \"icon_url\": \"features/free-roaming-in-canada-mexico.svg\"}, {\"text\": \"VIP Customer Support\", \"icon_url\": \"features/vip-customer-support.svg\"}, {\"text\": \"Device Financing Available\", \"icon_url\": \"features/device-financing-available.svg\"}, {\"text\": \"$72/line/month (taxes and fees included)\", \"icon_url\": \"features/72linemonth-taxes-and-fees-included.svg\"}, {\"text\": \"24-Month Contract\", \"icon_url\": \"features/24-month-contract.svg\"}]', 'active', 0, '2025-10-07 06:10:19', '2025-11-20 09:24:13', 'plans/01K6YMNJH0JGP1JRYQ4B82JP20.png', 'Get Zoiko Supreme Unlimited | Data Without Limits', 'zoiko-supreme-unlimited', 'Get unlimited data with Zoiko Supreme Unlimited. Fast speeds, reliable service, and no limits on data. Perfect for heavy use, streaming, and more!'),
(12, '4', 3, 'business-plans', 'Zoiko Business Starter', 'zoiko-business-starter', 'plans/zoiko-business-starter-featured.webp', 'Unlimited 5G Data ', 'Unlimited', 35.00, '$', 'mo', '12,24', '[{\"text\": \"Unlimited High-Speed 5G Data\", \"icon_url\": \"features/01K6YQSX214GG8FTMZ5W3M2YWK.svg\"}, {\"text\": \"2000 Minutes Talk &15000 Texts\", \"icon_url\": \"features/2000-minutes-talk-15000-texts.svg\"}, {\"text\": \"Unlimited Free International Calls\", \"icon_url\": \"features/unlimited-free-international-calls.png\"}, {\"text\": \"15GB Premium Data(Speed May Reduce After)\", \"icon_url\": \"features/15gb-premium-dataspeed-may-reduce-after.svg\"}, {\"text\": \"10GB Mobile Hotspot\", \"icon_url\": \"features/10gb-mobile-hotspot.svg\"}, {\"text\": \"Dedicated Business Support & Account Manager\", \"icon_url\": \"features/dedicated-business-support-account-manager.svg\"}, {\"text\": \"Discounted Device Protection\", \"icon_url\": \"features/01K6WDW8DDGC75Z9K7GYW5DSMG.svg\"}, {\"text\": \"$35/line/month (taxes and fees included)\", \"icon_url\": \"features/35linemonth-taxes-and-fees-included.svg\"}, {\"text\": \"12/24-Month Contract\", \"icon_url\": \"features/1224-month-contract.svg\"}]', 'active', 0, '2025-10-07 07:05:06', '2025-10-08 09:57:59', 'plans/01K6YQSX20Q5F7G06KY1Q52ZR3.png', 'Zoiko Business Starter Postpaid Plan | Stay Connected', 'zoiko-business-starter', 'Connect your business with Zoiko’s postpaid Business Starter Plan. Unlimited mobile service with flexible terms—no credit checks required.'),
(13, '9', 3, 'business-plans', 'Zoiko Business Advanced', 'zoiko-business-advanced', 'plans/zoiko-business-advanced-featured.webp', 'Unlimited 5G Data ', 'Unlimited', 67.00, '$', 'mo', '24', '[{\"text\": \"Unlimted High-Speed 5G Data\", \"icon_url\": \"features/01K6YR1BFWMTZA81MJQCFMEC49.svg\"}, {\"text\": \"3000 Talk & 20000 Texts\", \"icon_url\": \"features/3000-talk-20000-texts.svg\"}, {\"text\": \"Unlimited Free International Calls\", \"icon_url\": \"features/unlimited-free-international-calls.png\"}, {\"text\": \"35GB Premium Data(Speed May Reduce After)\", \"icon_url\": \"features/35gb-premium-dataspeed-may-reduce-after.svg\"}, {\"text\": \"20GB Mobile Hotspot\", \"icon_url\": \"features/20gb-mobile-hotspot.svg\"}, {\"text\": \"BYOD or Device Financing Options\", \"icon_url\": \"features/byod-or-device-financing-options.svg\"}, {\"text\": \"Discounted Device Protection\", \"icon_url\": \"features/01K6WDW8DDGC75Z9K7GYW5DSMG.svg\"}, {\"text\": \"Enhanced Security Features & Dedicated Account Manager\", \"icon_url\": \"features/enhanced-security-features-dedicated-account-manager.svg\"}, {\"text\": \"$67/line/month (taxes and fees included)\", \"icon_url\": \"features/67linemonth-taxes-and-fees-included.svg\"}, {\"text\": \"24-Month Contract\", \"icon_url\": \"features/24-month-contract.svg\"}]', 'active', 0, '2025-10-07 07:09:11', '2025-10-08 10:07:20', 'plans/01K6YR1BFTY2YP0X8TXN0B4185.png', 'Zoiko Business Advanced Plan | Advanced Connectivity', 'zoiko-business-advanced', 'Stay connected with Zoiko Business Advanced. Designed for business needs, offering robust data, priority access, and enterprise-grade reliability.'),
(14, '10', 3, 'business-plans', 'Zoiko Business Infinite', 'zoiko-business-infinite', 'plans/zoiko-business-infinite-featured.webp', 'Unlimited 5G Data ', 'Unlimited', 74.00, '$', 'mo', '24', '[{\"text\": \"Unlimited High-Speed 5G Data\", \"icon_url\": \"features/01K6YRKDMGKYVJ4R25N18BYEY3.svg\"}, {\"text\": \"4000 Minutes Talk &40000 Text\", \"icon_url\": \"features/4000-minutes-talk-40000-text.svg\"}, {\"text\": \"Unlimited Free International Calls\", \"icon_url\": \"features/unlimited-free-international-calls.png\"}, {\"text\": \"Unlimited Premium Data\", \"icon_url\": \"features/unlimited-premium-data.svg\"}, {\"text\": \"30GB Mobile Hotspot\", \"icon_url\": \"features/30gb-mobile-hotspot.svg\"}, {\"text\": \"Zoiko Protect (Device Insurance) - $9.99/device/month\", \"icon_url\": \"features/zoiko-protect-device-insurance-999devicemonth.svg\"}, {\"text\": \"Discounted Device Protection\", \"icon_url\": \"features/01K6WDW8DDGC75Z9K7GYW5DSMG.svg\"}, {\"text\": \"24/7 Dedicated Support & On-site Service Options\", \"icon_url\": \"features/247-dedicated-support-on-site-service-options.svg\"}, {\"text\": \"$74/line/month (taxes and fees included)\", \"icon_url\": \"features/74linemonth-taxes-and-fees-included.svg\"}, {\"text\": \"24-Month Contract\", \"icon_url\": \"features/24-month-contract.svg\"}]', 'active', 0, '2025-10-07 07:19:03', '2025-10-08 10:12:26', 'plans/01K6YRKDME4JGK5W5K9ZJDST5F.png', 'Zoiko Business Infinite Plan | Unlimited Data & Calls', 'zoiko-business-infinite', 'Get unlimited data, calls, and texts with Zoiko Business Infinite Plan. Power your business with reliable connectivity and fast speeds wherever you are.'),
(15, NULL, 4, 'travel-plans', 'Zoiko Daily Adventure Pass', 'zoiko-daily-adventure-pass', 'plans/daily-adventure-pass-featured.webp', 'Unlimited 5G Data ', 'Unlimited', 7.50, 'USD', 'day', '1', '[{\"text\": \"Unlimited Data\", \"icon_url\": \"features/01K6YS0732HWT1XQ97DN3Z8V4G.svg\"}, {\"text\": \"50 Free Texts & Minutes\", \"icon_url\": \"features/50-free-texts-minutes.svg\"}, {\"text\": \"Free International Calls to 200+ Countries\", \"icon_url\": \"features/free-international-calls-to-200-countries.svg\"}, {\"text\": \"500MB Premium Data\", \"icon_url\": \"features/500mb-premium-data.svg\"}, {\"text\": \"Unlimited Business Support\", \"icon_url\": \"features/unlimited-business-support.svg\"}, {\"text\": \"$7.50mo (taxes and fees included)\", \"icon_url\": \"features/750mo-taxes-and-fees-included.svg\"}, {\"text\": \"Discounted Device Protection\", \"icon_url\": \"features/01K6WDW8DDGC75Z9K7GYW5DSMG.svg\"}]', 'active', 0, '2025-10-07 07:26:02', '2025-10-08 10:29:06', 'plans/01K6YS0730H7KATTR4GTY9FJXN.png', 'Zoiko Daily Adventure Pass', 'zoiko-daily-adventure-pass', 'Stay connected during your travels with Zoiko Daily Adventure Pass. Enjoy the freedom of daily roaming data access wherever your journey takes you.'),
(16, NULL, 4, 'travel-plans', 'Zoiko Daily Explorer Pass', 'zoiko-daily-explorer-pass', 'plans/zoiko-daily-explorer-pass-featured.webp', 'Unlimited 5G Data ', NULL, 52.00, 'USD', 'day', '1', '[{\"text\": \"Unlimited Data\", \"icon_url\": \"features/01K6YS0732HWT1XQ97DN3Z8V4G.svg\"}, {\"text\": \"50 Free Texts & Minutes\", \"icon_url\": \"features/50-free-texts-minutes.svg\"}, {\"text\": \"Free International Calls to 200+ Countries\", \"icon_url\": \"features/free-international-calls-to-200-countries.svg\"}, {\"text\": \"15GB of Premium Data for 14 days\", \"icon_url\": \"features/500mb-premium-data.svg\"}, {\"text\": \"Unlimited Business Support\", \"icon_url\": \"features/unlimited-business-support.svg\"}, {\"text\": \"$7.50mo (taxes and fees included)\", \"icon_url\": \"features/750mo-taxes-and-fees-included.svg\"}, {\"text\": \"Discounted Device Protection\", \"icon_url\": \"features/01K6WDW8DDGC75Z9K7GYW5DSMG.svg\"}]', 'active', 0, '2025-10-07 07:30:15', '2025-10-08 10:34:35', 'plans/01K6YS7YQYHDV5EP0WSACEGGMT.png', 'Daily Explorer Pass | Stay Connected with Zoiko Mobile', 'zoiko-daily-explorer-pass', 'No more roaming worries! The Zoiko Daily Explorer Pass gives you daily high-speed data access across the globe, hassle-free.'),
(17, NULL, 4, 'travel-plans', 'Zoiko Voyager Pass', 'zoiko-voyager-pass', 'plans/zoiko-voyager-pass-featured.webp', 'Unlimited 5G Data ', 'Unlimited', 16.00, 'USD', 'day', '1', '[{\"text\": \"Unlimited Data\", \"icon_url\": \"features/01K6YS0732HWT1XQ97DN3Z8V4G.svg\"}, {\"text\": \"50 Free Texts & Minutes\", \"icon_url\": \"features/50-free-texts-minutes.svg\"}, {\"text\": \"Free International Calls to 200+ Countries\", \"icon_url\": \"features/free-international-calls-to-200-countries.svg\"}, {\"text\": \"2GB of Premium Data for 7 days\", \"icon_url\": \"features/500mb-premium-data.svg\"}, {\"text\": \"Unlimited Business Support\", \"icon_url\": \"features/unlimited-business-support.svg\"}, {\"text\": \"$7.50mo (taxes and fees included)\", \"icon_url\": \"features/750mo-taxes-and-fees-included.svg\"}, {\"text\": \"Discounted Device Protection\", \"icon_url\": \"features/01K6WDW8DDGC75Z9K7GYW5DSMG.svg\"}]', 'active', 0, '2025-10-07 07:37:17', '2025-10-08 10:39:36', 'plans/01K6Z0YSJQXC0WN11T3RXTF7JE.png', 'Zoiko Voyager Pass Plan | 2GB Premium Data Per Day', 'zoiko-voyager-pass', 'Enjoy the freedom of travel with Zoiko Voyager Pass. Get 2GB premium data daily and easily stay online across borders.'),
(18, NULL, 4, 'travel-plans', 'Zoiko Global Connect', 'zoiko-global-connect', 'plans/zoiko-global-connect-featured.webp', 'Unlimited 5G Data', NULL, 65.00, 'USD', 'day', '1', '[{\"text\": \"10GB High-Speed Data\", \"icon_url\": \"features/01K6YSRMFJ3EP0HAMK98RV1ZNA.svg\"}, {\"text\": \"750 Minutes & 750 Texts\", \"icon_url\": \"features/750-minutes-750-texts.svg\"}, {\"text\": \"Free International Calls\", \"icon_url\": \"features/free-international-calls.svg\"}, {\"text\": \"Price Varies based on destination\", \"icon_url\": \"features/price-varies-based-on-destination.svg\"}]', 'active', 0, '2025-10-07 07:39:22', '2025-10-08 10:43:53', 'plans/01K6Z17B22KBQM2Q7M9JD3QCPF.png', 'Zoiko Global Connect Plan | 10GB High-Speed Data', 'zoiko-global-connect', 'Roam freely with Zoiko Voyager Pass. Get uninterrupted 10GB High-Speed Data and enjoy mobile freedom while traveling without any complex setup'),
(19, '22', 6, 'add-on', 'Device Protection', 'device-protection', NULL, 'Device Protection', NULL, 8.99, 'USD', 'mo', '1', '[]', 'active', 0, '2025-10-27 17:16:41', '2025-10-29 08:31:17', NULL, 'Device Protection', 'device-protection', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `plan_types`
--

CREATE TABLE `plan_types` (
  `id` bigint UNSIGNED NOT NULL,
  `parent_id` int UNSIGNED DEFAULT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `plan_types`
--

INSERT INTO `plan_types` (`id`, `parent_id`, `name`, `slug`, `created_at`, `updated_at`) VALUES
(1, NULL, 'Prepaid Plans', 'prepaid-plans', '2025-10-06 08:53:46', '2025-10-06 08:53:46'),
(2, NULL, 'Postpaid Plans', 'postpaid-plans', '2025-10-06 08:54:35', '2025-10-06 08:54:35'),
(3, NULL, 'Business Plans', 'business-plans', '2025-10-06 08:55:15', '2025-10-06 08:55:15'),
(4, NULL, 'Travel Plans', 'travel-plans', '2025-10-06 08:55:38', '2025-10-06 08:55:38'),
(5, NULL, 'Consumer Plans', 'consumer-plans', '2025-10-06 08:56:11', '2025-10-06 08:56:11'),
(6, NULL, 'Add On', 'add-on', '2025-10-27 17:12:03', '2025-10-27 17:14:30');

-- --------------------------------------------------------

--
-- Table structure for table `postal_service_workers`
--

CREATE TABLE `postal_service_workers` (
  `id` bigint UNSIGNED NOT NULL,
  `data` json NOT NULL,
  `file_path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` bigint UNSIGNED NOT NULL,
  `product_category_id` int UNSIGNED DEFAULT NULL,
  `product_type` enum('digital','physical') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'physical',
  `image_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `images` json DEFAULT NULL,
  `plan_id` bigint UNSIGNED DEFAULT NULL,
  `product_discount_type_id` int UNSIGNED DEFAULT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `model_number` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `network` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sku` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `variants` json DEFAULT NULL,
  `technical_specs` json DEFAULT NULL,
  `perks` json DEFAULT NULL,
  `faqs` json DEFAULT NULL,
  `whats_included` json DEFAULT NULL,
  `related_products` json DEFAULT NULL,
  `short_description` text COLLATE utf8mb4_unicode_ci,
  `price_uk` decimal(8,2) NOT NULL,
  `price_usa` decimal(8,2) NOT NULL,
  `discount` decimal(8,2) DEFAULT NULL,
  `featured` tinyint DEFAULT NULL,
  `in_stock` tinyint(1) NOT NULL DEFAULT '1',
  `warranty` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `condition_label` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `product_category_id`, `product_type`, `image_url`, `images`, `plan_id`, `product_discount_type_id`, `name`, `slug`, `model_number`, `network`, `sku`, `description`, `variants`, `technical_specs`, `perks`, `faqs`, `whats_included`, `related_products`, `short_description`, `price_uk`, `price_usa`, `discount`, `featured`, `in_stock`, `warranty`, `condition_label`, `created_at`, `updated_at`) VALUES
(1, 1, 'physical', 'products/galaxy-s22-plus-5g.jpg', '[\"products/galaxy-s22-plus-5g-1-1764218007.jpg\", \"products/galaxy-s22-plus-5g-2-1764218007.jpg\"]', NULL, NULL, 'Galaxy S22+ 5G', 'galaxy-s22-plus-5g', 'S906U', 'GSM Unlocked', NULL, 'Test description ll', '[{\"color\": \"hhh\", \"colors\": [\"Pink\", \"Gold\"], \"quality\": \"Premium Quality\", \"storage\": null, \"storages\": [\"128GB\", \"256GB\"], \"condition\": null, \"starting_price\": \"397.59\", \"device_conditions\": [\"A2-Excellent\"]}]', '[{\"label\": \"SAMSUNG Galaxy S22+5G\", \"value\": \"<div class=\\\"mobile-products-section\\\"> <h1>SAMSUNG Galaxy S22+5G</h1> <h2>Verified refurbished</h2> <p><strong>Unlocked-GSM</strong></p> <p>Certified Unboxed &amp; <strong>Refurbished </strong>devices are like new – are thoroughly tested, 100% functional before they go out for delivery, and restored to supper functional condition. You get what it says on the box or your money back. Shop refurbished devices online at discounted prices.</p>  <div class=\\\"mobile-products-benefits\\\"> <ul>  \\t<li>Colour:   </li> <li>Pink Gold\\t</li> </ul>  \\t<ul><li>Display:   </li> \\t<li> 6.6 inch Always-On (AMOLED) LED  <i>display </i></li>  </ul>  \\t<ul><li>Resolution:    </li> <li>2340 X 1080 pixel</li> </ul>  \\t<ul><li>Storage: </li> <li>128GB</li> </ul>  \\t<ul><li> Memory: </li> <li>8 GB RAM</li>  </ul>  \\t<ul><li>Model:  </li> <li>Galaxy S22+ 5G</li>  </ul>  \\t<ul><li>Rear Camera:</li> <li>12MP Ultra Wide, 50MP Wide-angle, 10MP Telephoto camera</li></ul>  \\t<ul><li>Front Camera: </li> <li>10MP</li> </ul> <ul><li>Processor: </li> <li>Qualcomm Snapdragon 8 Gen 1 </li> </ul>  \\t<ul><li>OS: </li> <li>Android</li> </ul>  \\t<ul><li>Battery: </li> <li>.Rechargeable 4500mAh lithium-ion</li> </ul>  \\t<ul><li>Quick Charging: </li> <li>YES</li> </ul>  \\t<ul><li>Network: </li> <li>5G</li> </ul>  \\t<ul><li>SIM Type:</li> <li>Single SIM</li> </ul>  \\t<ul><li> Hybrid SIM Slot: </li><li>No</li></ul>  \\t<ul><li>Product type: </li><li>Refurbished</li></ul>   <p>Refurbished phones are not guaranteed to maintain their waterproof seal!</p>   </div> </div>\"}]', '[{\"title\": \"Included Services\", \"description\": \"<div class=\\\"warranty-services-container\\\">\\n<h3>Included Services</h3>\\n<div class=\\\"warranty-services-container-2\\\">\\n<ul>\\n\\t<li><h2>6 months\' refurbisher warranty</h2>\\n<p>If your item develops a technical fault within the first\\nyear, we\'ll repair or replace it.</p></li>\\n\\t<li><h2>30 days to change your mind</h2>\\n<p>Return your item for any reason within the first 30 days\\nof receiving it. Simple as that!</p></li>\\n\\t<li><h2>Free standard delivery</h2>\\n<p>Fast, free delivery!</p></li>\\n\\t<li><h2>Customer Support</h2>\\n<p>You can count on us to always get back to you\\nwithin 1 business day.</p></li>\\n\\t<li><h2>Easy Payment Options</h2>\\n\\n<p>Spread the cost with easy monthly payments over\\n3, 6 or 12 months.</p></li>\\n</ul>\\n\\n</div>\\n</div>\\nReturn your item for any reason within the first 30 days\\nof receiving it. Simple as that!\\n\\nFree standard delivery\\n\\nFast, free delivery!\\n\\nCustomer Support\\n\\nYou can count on us to always get back to you\\nwithin 1 business day.\\n\\nEasy Payment Options\\n\\nSpread the cost with easy monthly payments over\\n3, 6 or 12 months.\"}]', '[{\"answer\": \"Refurbished is not the same thing as used or second-hand. The sellers we partner with are held to rigorous quality guidelines that ensure every item we sell runs like new. The refurbishment process they adhere to includes meticulously cleaning, testing, and assessing every item, as well as replacing ageing parts with high-quality new components. Meanwhile, with second-hand or used items, you\'re left to the private seller\'s word as to their true condition, and with no guarantee or warranty.\", \"question\": \"What are refurbished devices?\"}, {\"answer\": \"The seller warranty is limited to defects and issues with parts and proper functioning of your tablet or phone. A big plus is that all phones and tablets sold on Zoiko Mobile are guaranteed to have at least 80% battery health at the time of purchase. The warranty doesn\'t cover accidental breakage or compatibility and software upgrade issues, so make sure you read up about the limits of older models and check your phone carrier\'s website for models they don\'t support.\\n\\n\", \"question\": \"What does the 6-month seller warranty cover?\"}, {\"answer\": \"Yes! This device is compatible with the latest software updates.\\n\\n\", \"question\": \"Will I be able to update the software on this phone?\"}, {\"answer\": \"Zoiko Mobile accepts Visa, MasterCard, Discover, and American Express. We also accept PayPal if offered by the seller. Zoiko Mobile does not accept payments via bank transfer, check, or cash.\", \"question\": \"Which payment methods are available?\"}]', '[{\"item\": \"<div class=\\\"test-included\\\">  Your <strong>SAMSUNG Galaxy S22+5G - Unlocked-GSM </strong>will come in a secure and padded box, and will include the following FREE items: <ul>  \\t<li>USB cable - For connecting to a computer and charging</li>  \\t<li>We will ensure your item is quality checked, cleaned and ready to use. All you need to do is put in your SIM card and give it a full charge.</li> </ul> </div>\"}]', '[\"28\", \"26\", \"31\", \"34\"]', 'good', 0.00, 0.00, 0.00, 1, 1, NULL, NULL, '2025-05-28 06:48:17', '2025-11-27 04:33:27'),
(3, 1, 'physical', 'products/iphone-13-pro-max.webp', '[\"products/iphone-13-pro-max-1.jpg\", \"products/iphone-13-pro-max-2.jpg\", \"products/iphone-13-pro-max-3.jpg\", \"products/iphone-13-pro-max-4.jpg\"]', NULL, NULL, 'iPhone 13 Pro Max', 'iphone-13-pro-max', 'A2484', 'GSM Unlocked', NULL, 'Test description', '[{\"colors\": [\"Green\"], \"quality\": \"Premium Quality\", \"storages\": [\"256GB\"], \"starting_price\": \"700.25\", \"device_conditions\": [\"A2-Excellent\"]}]', '[{\"label\": null, \"value\": \"<h4>iPhone 13 Pro Max</h4>\\n&nbsp;\\n<h5><b>Verified Refurbished </b></h5>\\n<span style=\\\"font-weight: 400;\\\">Certified Unboxed &amp; Refurbished devices are like new – are thoroughly tested, 100% functional before they go out for delivery, and restored to supper functional condition. You get what it says on the box or your money back. Shop refurbished devices online at discounted prices. </span>\\n<ul>\\n \\t<li><span style=\\\"font-weight: 400;\\\">Colour: Green</span></li>\\n \\t<li><span style=\\\"font-weight: 400;\\\">Display: 6.1‑inch OLED display</span> <b><i> </i></b></li>\\n \\t<li><span style=\\\"font-weight: 400;\\\"> Resolution:  </span>2778x1284<span style=\\\"font-weight: 400;\\\"> pixels</span></li>\\n \\t<li><span style=\\\"font-weight: 400;\\\">Storage: 256GB</span></li>\\n \\t<li><span style=\\\"font-weight: 400;\\\"> Memory: 6 GB RAM</span></li>\\n \\t<li><span style=\\\"font-weight: 400;\\\">Model: iPhone 13 Pro Max</span></li>\\n \\t<li><span style=\\\"font-weight: 400;\\\">Rear Camera: 12MP/12 MP/12 MP  </span></li>\\n \\t<li><span style=\\\"font-weight: 400;\\\">Front Camera: 12MP </span></li>\\n \\t<li><span style=\\\"font-weight: 400;\\\">Processor: A15 Bionic chip</span></li>\\n \\t<li><span style=\\\"font-weight: 400;\\\">OS: iOS 17.2</span></li>\\n \\t<li><span style=\\\"font-weight: 400;\\\">Battery: Rechargeable Li-Ion 4352 mAh</span></li>\\n \\t<li><span style=\\\"font-weight: 400;\\\">Quick Charging: YES</span></li>\\n \\t<li><span style=\\\"font-weight: 400;\\\"> Network:  5G </span></li>\\n \\t<li><span style=\\\"font-weight: 400;\\\">SIM Type: Dual SIM</span></li>\\n \\t<li><span style=\\\"font-weight: 400;\\\"> Hybrid SIM Slot: Yes</span></li>\\n \\t<li><span style=\\\"font-weight: 400;\\\">Product type: Refurbished </span></li>\\n</ul>\\n<span style=\\\"font-weight: 400;\\\">Refurbished phones are not guaranteed to maintain their waterproof seal!</span>\"}]', '[{\"title\": null, \"description\": \"<h3>Included Services</h3>\\n<div class=\\\"warranty-services-container-2\\\">\\n<ul>\\n \\t<li>\\n<h2>6 months\' refurbisher warranty</h2>\\nIf your item develops a technical fault within the first\\nyear, we\'ll repair or replace it.</li>\\n \\t<li>\\n<h2>30 days to change your mind</h2>\\nReturn your item for any reason within the first 30 days\\nof receiving it. Simple as that!</li>\\n \\t<li>\\n<h2>Free standard delivery</h2>\\nFast, free delivery!</li>\\n \\t<li>\\n<h2>Customer Support</h2>\\nYou can count on us to always get back to you\\nwithin 1 business day.</li>\\n \\t<li>\\n<h2>Easy Payment Options</h2>\\nSpread the cost with easy monthly payments over\\n3, 6 or 12 months.</li>\\n</ul>\\n</div>\"}]', '[{\"answer\": \"Refurbished is not the same thing as used or second-hand. The sellers we partner with are held to rigorous quality guidelines that ensure every item we sell runs like new. The refurbishment process they adhere to includes meticulously cleaning, testing, and assessing every item, as well as replacing ageing parts with high-quality new components. Meanwhile, with second-hand or used items, you\'re left to the private seller\'s word as to their true condition, and with no guarantee or warranty.\\n\\n\", \"question\": \"What are refurbished devices?\"}, {\"answer\": \"The seller warranty is limited to defects and issues with parts and proper functioning of your tablet or phone. A big plus is that all phones and tablets sold on Zoiko Mobile are guaranteed to have at least 80% battery health at the time of purchase. The warranty doesn\'t cover accidental breakage or compatibility and software upgrade issues, so make sure you read up about the limits of older models and check your phone carrier\'s website for models they don\'t support.\\n\\n\", \"question\": \"What does the 6-month seller warranty cover?\"}, {\"answer\": \"Yes! This device is compatible with the latest software updates.\\n\\n\", \"question\": \"Will I be able to update the software on this phone?\"}, {\"answer\": \"Zoiko Mobile accepts Visa, MasterCard, Discover, and American Express. We also accept PayPal if offered by the seller. Zoiko Mobile does not accept payments via bank transfer, check, or cash.\", \"question\": \"Which payment methods are available?\"}]', '[{\"item\": \"Your <strong>iPhone 13 Pro</strong><b> </b><strong> </strong>will come in a secure and padded box, and will include the following FREE items:\\n<ul>\\n \\t<li>USB cable - For connecting to a computer and charging</li>\\n \\t<li>We will ensure your item is quality checked, cleaned and ready to use. All you need to do is put in your SIM card and give it a full charge.</li>\\n</ul>\"}]', '[\"27\", \"1\", \"28\", \"30\"]', 'test', 0.00, 0.00, 0.00, 1, 1, NULL, NULL, '2025-05-28 06:49:13', '2025-11-27 12:06:30'),
(4, 1, 'physical', 'products/iphone-12-pro-max.webp', '[\"products/iphone-12-pro-max-1.jpg\"]', NULL, NULL, 'iPhone 12 Pro Max', 'iphone-12-pro-max', 'A2342', 'GSM Unlocked', NULL, '<strong>Device Condition: A2-Excellent</strong>\n<strong>Model Number: A2342</strong>\n<strong>Internal Storage:256GB</strong>', '[{\"colors\": [\"Graphite\"], \"quality\": \"Premium Quality\", \"storages\": [\"256GB\"], \"starting_price\": \"563\", \"device_conditions\": [\"A2-Excellent\"]}]', '[{\"label\": null, \"value\": \"<div class=\\\"mobile-products-section\\\">\\n<h1>iPhone 12 Pro Max</h1>\\n<h2>Verified refurbished</h2>\\n\\n<p>Certified Unboxed &amp; <b>Refurbished</b> devices are like new – are thoroughly tested, 100% functional before they go out for delivery, and restored to supper functional condition. You get what it says on the box or your money back. Shop <b>refurbished</b> devices online at discounted prices. </p>\\n\\n<div class=\\\"mobile-products-benefits\\\">\\n<ul>\\n \\t<li>Colour: </li>\\n    <li>Graphite</li>\\n    </ul>\\n    <ul>\\n \\t<li>Display: </li>\\n    <li>6.7 inch OLED display</li>\\n    </ul>\\n    <ul>\\n \\t<li>Resolution: </li>\\n    <li>2532 × 1170 pixel</li>\\n    </ul>\\n    <ul>\\n \\t<li>Storage: </li>\\n    <li>256GB</li>\\n    </ul>\\n    <ul>\\n \\t<li>Memory: </li>\\n    <li>6 GB RAM</li>\\n    </ul>\\n    <ul>\\n \\t<li>Model:</li>\\n    <li>iPhone 12 Pro Max</li>\\n    </ul>\\n    <ul>\\n \\t<li>Rear Camera: </li>\\n    <li>12 MP / 12 MP / 12 MP</li>\\n    </ul>\\n    <ul>\\n \\t<li>Front Camera: </li>\\n    <li>12MP</li>\\n    </ul>\\n    <ul>\\n \\t<li>Processor:</li>\\n    <li>A14 Bionic</li>\\n    </ul>\\n    <ul>\\n \\t<li>OS: </li>\\n    <li>iOS 14.1</li>\\n    </ul>\\n    <ul>\\n \\t<li>Battery: </li>\\n    <li>Rechargeable Li-Ion 3687 mAh</li>\\n    </ul>\\n    <ul>\\n \\t<li>Quick Charging: </li>\\n    <li>YES</li>\\n    </ul>\\n    <ul>\\n \\t<li>Network: </li>\\n    <li>4G/ LTE</li>\\n    </ul>\\n    <ul>\\n \\t<li>SIM Type: </li>\\n    <li>Dual SIM</li>\\n    </ul>\\n    <ul>\\n \\t<li>Hybrid SIM Slot: </li>\\n    <li>Yes</li>\\n    </ul>\\n    <ul>\\n \\t<li>Product type: </li>\\n    <li>Refurbished</li>\\n</ul>\\n<p>Refurbished phones are not guaranteed to maintain their waterproof seal!</p>\\n\\n</div></div>\"}]', '[{\"title\": null, \"description\": \"<div class=\\\"warranty-services-container\\\">\\n<h3>Included Services</h3>\\n<div class=\\\"warranty-services-container-2\\\">\\n<ul>\\n<li><h2>6 months\' refurbisher warranty</h2>\\n<p>If your item develops a technical fault within the first\\nyear, we\'ll repair or replace it.</p>\\n</li>\\n<li><h2>30 days to change your mind</h2>\\n<p>Return your item for any reason within the first 30 days\\nof receiving it. Simple as that!</p></li>\\n\\n<li><h2>Free standard delivery</h2>\\n<p>Fast, free delivery!</p></li>\\n\\n<li><h2>Customer Support</h2>\\n<p>You can count on us to always get back to you\\nwithin 1 business day.</p></li>\\n\\n<li><h2>Easy Payment Options</h2>\\n<p>Spread the cost with easy monthly payments over\\n3, 6 or 12 months.<p></li>\\n</ul>\\n</div>\\n</div>\"}]', '[{\"answer\": \"Refurbished is not the same thing as used or second-hand. The sellers we partner with are held to rigorous quality guidelines that ensure every item we sell runs like new. The refurbishment process they adhere to includes meticulously cleaning, testing, and assessing every item, as well as replacing ageing parts with high-quality new components. Meanwhile, with second-hand or used items, you\'re left to the private seller\'s word as to their true condition, and with no guarantee or warranty.\\n\\nRefurbished is not the same thing as used or second-hand. The sellers we partner with are held to rigorous quality guidelines that ensure every item we sell runs like new. The refurbishment process they adhere to includes meticulously cleaning, testing, and assessing every item, as well as replacing ageing parts with high-quality new components. Meanwhile, with second-hand or used items, you\'re left to the private seller\'s word as to their true condition, and with no guarantee or warranty.\\n\\n\", \"question\": \"What are refurbished devices?\"}, {\"answer\": \"The seller warranty is limited to defects and issues with parts and proper functioning of your tablet or phone. A big plus is that all phones and tablets sold on Zoiko Mobile are guaranteed to have at least 80% battery health at the time of purchase. The warranty doesn\'t cover accidental breakage or compatibility and software upgrade issues, so make sure you read up about the limits of older models and check your phone carrier\'s website for models they don\'t support.\\n\\n\", \"question\": \"What does the 6-month seller warranty cover?\"}, {\"answer\": \"Yes! This device is compatible with the latest software updates.\\n\\n\", \"question\": \"Will I be able to update the software on this phone?\"}, {\"answer\": \"Zoiko Mobile accepts Visa, MasterCard, Discover, and American Express. We also accept PayPal if offered by the seller. Zoiko Mobile does not accept payments via bank transfer, check, or cash.\", \"question\": \"Which payment methods are available?\"}]', '[{\"item\": \"<div class=\\\"test-included\\\">\\n<p>Your  <strong>iPhone 12 Pro Max- Unlocked-GSM</strong> will come in a secure and padded box, and will include the following FREE items:</p>\\n<ul>\\n \\t<li>USB cable - For connecting to a computer and charging</li>\\n \\t<li>We will ensure your item is quality checked, cleaned and ready to use. All you need to do is put in your SIM card and give it a full charge.</li>\\n</ul>\\n</div>\"}]', '[\"1\"]', 'description', 0.00, 0.00, 0.00, 1, 1, NULL, NULL, '2025-05-28 06:49:27', '2025-11-26 08:53:12'),
(25, 1, 'physical', 'products/iphone-12-mini.webp', '[\"products/iphone-12-mini-1.jpg\"]', NULL, NULL, 'iPhone 12 Mini', 'iphone-12-mini', 'A2176', 'GSM Unlocked', NULL, 'test', '[{\"colors\": [\"Black\", \"Blue\", \"Red\"], \"quality\": \"Premium Quality\", \"storages\": [\"64GB\", \"128GB\", \"256GB\"], \"starting_price\": \"277.25\", \"device_conditions\": [\"A1-Flawless\", \"A2-Excellent\"]}]', '[{\"label\": null, \"value\": \"<strong>iPhone 12 Mini</strong>\\n\\n<span style=\\\"font-weight: 400;\\\">Certified Unboxed &amp; </span><b><i>Refurbished</i></b><span style=\\\"font-weight: 400;\\\"> devices are like new – are thoroughly tested, 100% functional before they go out for delivery, and restored to supper functional condition. You get what it says on the box or your money back. Shop </span><b><i>refurbished</i></b><span style=\\\"font-weight: 400;\\\"> devices online at discounted prices. </span>\\n\\n<span style=\\\"font-weight: 400;\\\">Verified refurbished</span>\\n<ul>\\n \\t<li>Colour: Red</li>\\n \\t<li>Display: 5.4 Inch Super Retina XDR <i>display</i></li>\\n \\t<li> Resolution: 2340 x 1080 pixel</li>\\n \\t<li>Storage: 128GB</li>\\n \\t<li> Memory:  4 GB RAM</li>\\n \\t<li>Model:  iPhone 12 Mini</li>\\n \\t<li>Rear Camera:  12 MP</li>\\n \\t<li>Front Camera: 12MP</li>\\n \\t<li>Processor: A14 Bionic</li>\\n \\t<li>OS:  iOS 17.4.1,</li>\\n \\t<li>Battery: Rechargeable 2,227 mAh Li-Ion</li>\\n \\t<li>Quick Charging: YES</li>\\n \\t<li> Network: 5G</li>\\n \\t<li>SIM Type:  Dual SIM</li>\\n \\t<li> Hybrid SIM Slot:  Yes</li>\\n \\t<li>Product type: Refurbished</li>\\n</ul>\\n&nbsp;\\n\\n<span style=\\\"font-weight: 400;\\\">Refurbished phones are not guaranteed to maintain their waterproof seal</span>\"}]', '[{\"title\": null, \"description\": \"Included Services\\n6 months\' refurbisher warranty\\n\\nIf your item develops a technical fault within the first\\nyear, we\'ll repair or replace it.\\n\\n30 days to change your mind\\n\\nReturn your item for any reason within the first 30 days\\nof receiving it. Simple as that!\\n\\nFree standard delivery\\n\\nFast, free delivery!\\n\\nCustomer Support\\n\\nYou can count on us to always get back to you\\nwithin 1 business day.\\n\\nEasy Payment Options\\n\\nSpread the cost with easy monthly payments over\\n3, 6 or 12 months.\"}]', '[{\"answer\": \"Refurbished is not the same thing as used or second-hand. The sellers we partner with are held to rigorous quality guidelines that ensure every item we sell runs like new. The refurbishment process they adhere to includes meticulously cleaning, testing, and assessing every item, as well as replacing ageing parts with high-quality new components. Meanwhile, with second-hand or used items, you\'re left to the private seller\'s word as to their true condition, and with no guarantee or warranty.\\n\\n\", \"question\": \"What are refurbished devices?\"}, {\"answer\": \"The seller warranty is limited to defects and issues with parts and proper functioning of your tablet or phone. A big plus is that all phones and tablets sold on Zoiko Mobile are guaranteed to have at least 80% battery health at the time of purchase. The warranty doesn\'t cover accidental breakage or compatibility and software upgrade issues, so make sure you read up about the limits of older models and check your phone carrier\'s website for models they don\'t support.\\n\\n\", \"question\": \"What does the 6-month seller warranty cover?\"}, {\"answer\": \"Yes! This device is compatible with the latest software updates.\\n\\n\", \"question\": \"Will I be able to update the software on this phone?\"}, {\"answer\": \"Zoiko Mobile accepts Visa, MasterCard, Discover, and American Express. We also accept PayPal if offered by the seller. Zoiko Mobile does not accept payments via bank transfer, check, or cash.\", \"question\": \"Which payment methods are available?\"}]', '[{\"item\": \"Your  <strong>iPhone 12 Mini- Unlocked-GSM</strong>\\n\\n<strong> </strong>will come in a secure and padded box, and will include the following FREE items:\\n<ul>\\n \\t<li>USB cable - For connecting to a computer and charging</li>\\n \\t<li>We will ensure your item is quality checked, cleaned and ready to use. All you need to do is put in your SIM card and give it a full charge.</li>\\n</ul>\"}]', '[\"33\", \"37\", \"28\"]', 'test', 0.00, 0.00, 0.00, 0, 1, NULL, NULL, '2025-11-13 13:17:01', '2025-11-27 11:50:38'),
(26, 1, 'physical', 'products/iphone-11-pro.webp', '[\"products/iphone-11-pro-1.jpg\"]', NULL, NULL, 'iPhone 11 Pro', 'iphone-11-pro', 'A2111', 'GSM Unlocked', NULL, '<strong>Device Condition:A2- Excellent</strong>\n\n<strong>Model Number:A2111</strong>\n\n<strong>Lock Status: </strong>GSM Unlocked', '[{\"colors\": [\"Gold\", \"Grey\", \"Green\", \"Silver\"], \"quality\": \"Premium Quality\", \"storages\": [\"64GB\", \"128GB\", \"256GB\", \"512GB\"], \"starting_price\": \"328.25\", \"device_conditions\": [\"A1-Flawless\", \"A2-Excellent\"]}]', '[{\"label\": null, \"value\": \"<div class=\\\"mobile-products-section\\\">\\n<h1>iPhone 11</h1>\\n<h2>Verified refurbished</h2>\\n<p><strong>Unlocked-GSM</strong></p>\\n<p>Certified Unboxed &amp; <strong>Refurbished </strong>devices are like new – are thoroughly tested, 100% functional before they go out for delivery, and restored to supper functional condition. You get what it says on the box or your money back. Shop refurbished devices online at discounted prices.</p>\\n\\n<div class=\\\"mobile-products-benefits\\\">\\n<ul>\\n \\t<li>Colour:   </li>\\n<li>Yellow</li>\\n</ul>\\n \\t<ul><li>Display:   </li>\\n\\t<li>6.1-inch LCD display <i>display </i></li>\\n\\n</ul>\\n \\t<ul><li>Resolution:    </li>\\n<li>1792 × 828 pixel</li>\\n</ul>\\n \\t<ul><li>Storage: </li>\\n<li>128GB</li>\\n</ul>\\n \\t<ul><li> Memory: </li>\\n<li>4 GB RAM</li>\\n\\n</ul>\\n \\t<ul><li>Model:  </li>\\n<li>iPhone 11</li>\\n\\n</ul>\\n \\t<ul><li>Rear Camera:</li>\\n<li>12MP <i>camera</i></li></ul>\\n \\t<ul><li>Front Camera: </li>\\n<li>12MP</li>\\n</ul>\\n \\t<ul><li>Processor: </li>\\n<li>A13 Bionic chip</li>\\n</ul>\\n \\t<ul><li>OS: </li>\\n<li>iOS 13</li>\\n</ul>\\n \\t<ul><li>Battery: </li>\\n<li>Rechargeable 3110 mAh Li-Ion battery</li>\\n</ul>\\n \\t<ul><li>Quick Charging: </li>\\n<li>YES</li>\\n</ul>\\n \\t<ul><li>Network: </li>\\n<li>4G LTE</li>\\n</ul>\\n \\t<ul><li>SIM Type:</li>\\n<li>Dual SIM</li>\\n</ul>\\n \\t<ul><li> Hybrid SIM Slot: </li><li>Yes</li></ul>\\n \\t<ul><li>Product type: </li><li>Refurbished</li></ul>\\n\\n\\n<p>Refurbished phones are not guaranteed to maintain their waterproof seal!</p>\\n\\n\\n</div>\\n</div>\\n\\n\\n\\n\\n\\n\\n\\n\\n\\n\\n\\n\\n\\n\\n\\n\\n\\n\\n\\n\\n\\n\\n\\n\"}]', '[{\"title\": null, \"description\": \"Included Services\\n6 months\' refurbisher warranty\\n\\nIf your item develops a technical fault within the first\\nyear, we\'ll repair or replace it.\\n\\n30 days to change your mind\\n\\nReturn your item for any reason within the first 30 days\\nof receiving it. Simple as that!\\n\\nFree standard delivery\\n\\nFast, free delivery!\\n\\nCustomer Support\\n\\n<div class=\\\"warranty-services-container\\\">\\n<h3>Included Services</h3>\\n<div class=\\\"warranty-services-container-2\\\">\\n<ul>\\n\\t<li><h2>6 months\' refurbisher warranty</h2>\\n<p>If your item develops a technical fault within the first\\nyear, we\'ll repair or replace it.</p></li>\\n\\t<li><h2>30 days to change your mind</h2>\\n<p>Return your item for any reason within the first 30 days\\nof receiving it. Simple as that!</p></li>\\n\\t<li><h2>Free standard delivery</h2>\\n<p>Fast, free delivery!</p></li>\\n\\t<li><h2>Customer Support</h2>\\n<p>You can count on us to always get back to you\\nwithin 1 business day.</p></li>\\n\\t<li><h2>Easy Payment Options</h2>\\n\\n<p>Spread the cost with easy monthly payments over\\n3, 6 or 12 months.</p></li>\\n</ul>\\n\\n</div>\\n</div>\"}]', '[{\"answer\": \"Refurbished is not the same thing as used or second-hand. The sellers we partner with are held to rigorous quality guidelines that ensure every item we sell runs like new. The refurbishment process they adhere to includes meticulously cleaning, testing, and assessing every item, as well as replacing ageing parts with high-quality new components. Meanwhile, with second-hand or used items, you\'re left to the private seller\'s word as to their true condition, and with no guarantee or warranty.\\n\\n\", \"question\": \"What are refurbished devices?\"}, {\"answer\": \"The seller warranty is limited to defects and issues with parts and proper functioning of your tablet or phone. A big plus is that all phones and tablets sold on Zoiko Mobile are guaranteed to have at least 80% battery health at the time of purchase. The warranty doesn\'t cover accidental breakage or compatibility and software upgrade issues, so make sure you read up about the limits of older models and check your phone carrier\'s website for models they don\'t support.\\n\\n\", \"question\": \"What does the 6-month seller warranty cover?\"}, {\"answer\": \"Yes! This device is compatible with the latest software updates.\\n\\n\", \"question\": \"Will I be able to update the software on this phone?\"}, {\"answer\": \"Zoiko Mobile accepts Visa, MasterCard, Discover, and American Express. We also accept PayPal if offered by the seller. Zoiko Mobile does not accept payments via bank transfer, check, or cash.\", \"question\": \"Which payment methods are available?\"}]', '[{\"item\": \"<div class=\\\"test-included\\\">\\n\\nYour <strong>iPhone 11- Unlocked-GSM </strong>will come in a secure and padded box, and will include the following FREE items:\\n<ul>\\n \\t<li>USB cable - For connecting to a computer and charging</li>\\n \\t<li>We will ensure your item is quality checked, cleaned and ready to use. All you need to do is put in your SIM card and give it a full charge.</li>\\n</ul>\\n</div>\"}]', '[\"27\", \"33\"]', 'test', 0.00, 0.00, 0.00, 0, 1, NULL, NULL, '2025-11-13 13:23:12', '2025-11-27 04:28:33'),
(27, 1, 'physical', 'products/galaxy-s23-plus.webp', '[\"products/galaxy-s23-plus-1.jpg\"]', NULL, NULL, 'Galaxy S23+', 'galaxy-s23-plus', 'S918U1', 'GSM Unlocked', NULL, '<strong>Model Number: S918U1</strong>\n<strong>Lock Status:</strong> <strong>GSM Unlocked</strong>\n<b>Available color: Lavender</b>', '[{\"colors\": [\"Lavender\"], \"quality\": \"Premium Quality\", \"storages\": [\"256GB\"], \"starting_price\": \"573\", \"device_conditions\": [\"A1-Flawless\", \"A2-Excellent\"]}]', '[{\"label\": null, \"value\": \"<div class=\\\"mobile-products-section\\\">\\n<h1>Samsung Galaxy S23+</h1>\\n<h2>Verified refurbished</h2>\\n<p><strong>Unlocked-GSM</strong></p>\\n<p>Certified Unboxed &amp; <strong>Refurbished </strong>devices are like new – are thoroughly tested, 100% functional before they go out for delivery, and restored to supper functional condition. You get what it says on the box or your money back. Shop refurbished devices online at discounted prices.</p>\\n\\n<div class=\\\"mobile-products-benefits\\\">\\n<ul>\\n \\t<li>Colour:   </li>\\n<li>Lavender</li>\\n</ul>\\n \\t<ul><li>Display:   </li>\\n\\t<li>6.6 Inches, Dynamic AMOLED 2X <i>display </i></li>\\n\\n</ul>\\n \\t<ul><li>Resolution:    </li>\\n<li>2340 x 1080 pixel </li>\\n</ul>\\n \\t<ul><li>Storage: </li>\\n<li>256 GB</li>\\n</ul>\\n \\t<ul><li> Memory: </li>\\n<li>8 GB RAM</li>\\n\\n</ul>\\n \\t<ul><li>Model:  </li>\\n<li> Galaxy S23+</li>\\n\\n</ul>\\n \\t<ul><li>Rear Camera:</li>\\n<li>50 MP, 12 MP, 10 MP <i>camera</i></li></ul>\\n \\t<ul><li>Front Camera: </li>\\n<li>12MP</li>\\n</ul>\\n \\t<ul><li>Processor: </li>\\n<li> Snapdragon 8 Gen 2</li>\\n</ul>\\n \\t<ul><li>OS: </li>\\n<li> Android 13</li>\\n</ul>\\n \\t<ul><li>Battery: </li>\\n<li>Rechargeable 4,700mAh Lithium-ion</li>\\n</ul>\\n \\t<ul><li>Quick Charging: </li>\\n<li>YES</li>\\n</ul>\\n \\t<ul><li>Network: </li>\\n<li>5G</li>\\n</ul>\\n \\t<ul><li>SIM Type:</li>\\n<li>Dual eSIM</li>\\n</ul>\\n \\t<ul><li> Hybrid SIM Slot: </li><li>Yes</li></ul>\\n \\t<ul><li>Product type: </li><li>Refurbished</li></ul>\\n\\n\\n<p>Refurbished phones are not guaranteed to maintain their waterproof seal!</p>\\n\\n\\n</div>\\n</div>\\n\\n\"}]', '[{\"title\": null, \"description\": \"<div class=\\\"warranty-services-container\\\">\\n<h3>Included Services</h3>\\n<div class=\\\"warranty-services-container-2\\\">\\n<ul>\\n\\t<li><h2>6 months\' refurbisher warranty</h2>\\n<p>If your item develops a technical fault within the first\\nyear, we\'ll repair or replace it.</p></li>\\n\\t<li><h2>30 days to change your mind</h2>\\n<p>Return your item for any reason within the first 30 days\\nof receiving it. Simple as that!</p></li>\\n\\t<li><h2>Free standard delivery</h2>\\n<p>Fast, free delivery!</p></li>\\n\\t<li><h2>Customer Support</h2>\\n<p>You can count on us to always get back to you\\nwithin 1 business day.</p></li>\\n\\t<li><h2>Easy Payment Options</h2>\\n\\n<p>Spread the cost with easy monthly payments over\\n3, 6 or 12 months.</p></li>\\n</ul>\\n\\n</div>\\n</div>\"}]', '[{\"answer\": \"Refurbished is not the same thing as used or second-hand. The sellers we partner with are held to rigorous quality guidelines that ensure every item we sell runs like new. The refurbishment process they adhere to includes meticulously cleaning, testing, and assessing every item, as well as replacing ageing parts with high-quality new components. Meanwhile, with second-hand or used items, you\'re left to the private seller\'s word as to their true condition, and with no guarantee or warranty.\\n\\n\", \"question\": \"What are refurbished devices?\"}, {\"answer\": \"The seller warranty is limited to defects and issues with parts and proper functioning of your tablet or phone. A big plus is that all phones and tablets sold on Zoiko Mobile are guaranteed to have at least 80% battery health at the time of purchase. The warranty doesn\'t cover accidental breakage or compatibility and software upgrade issues, so make sure you read up about the limits of older models and check your phone carrier\'s website for models they don\'t support.\\n\\n\", \"question\": \"What does the 6-month seller warranty cover?\"}, {\"answer\": \"Yes! This device is compatible with the latest software updates.\\n\\n\", \"question\": \"Will I be able to update the software on this phone?\"}, {\"answer\": \"Zoiko Mobile accepts Visa, MasterCard, Discover, and American Express. We also accept PayPal if offered by the seller. Zoiko Mobile does not accept payments via bank transfer, check, or cash.\", \"question\": \"Which payment methods are available?\"}]', '[{\"item\": \"<div class=\\\"test-included\\\">\\n\\nYour <strong>Samsung Galaxy S23+ - Unlocked-GSM </strong>will come in a secure and padded box, and will include the following FREE items:\\n<ul>\\n \\t<li>USB cable - For connecting to a computer and charging</li>\\n \\t<li>We will ensure your item is quality checked, cleaned and ready to use. All you need to do is put in your SIM card and give it a full charge.</li>\\n</ul>\\n</div>\"}]', '[\"30\", \"36\"]', 'test', 0.00, 0.00, 0.00, 0, 1, NULL, NULL, '2025-11-13 13:25:55', '2025-11-27 04:15:43'),
(28, 1, 'physical', 'products/galaxy-s23-fe.webp', '[\"products/galaxy-s23-fe-1.jpg\", \"products/galaxy-s23-fe-2.jpg\", \"products/galaxy-s23-fe-3.jpg\"]', NULL, NULL, 'Galaxy S23 FE', 'galaxy-s23-fe', 'S711U', 'GSM Unlocked', NULL, '<strong>Device Condition: A1-Flawless|A2-Excellent</strong>\n<strong>Model Number: S711U</strong>\n<strong>Internal Storage: 128GB</strong>', '[{\"colors\": [\"Graphite\"], \"quality\": \"Premium Quality\", \"storages\": [\"128GB\"], \"starting_price\": \"402.25\", \"device_conditions\": [\"A1-Flawless\", \"A2-Excellent\"]}]', '[{\"label\": null, \"value\": \"<div class=\\\"mobile-products-section\\\">\\n<h1>Galaxy S23 FE</h1>\\n<h2>Verified refurbished</h2>\\n<p><strong>Unlocked-GSM</strong></p>\\n<p>Certified Unboxed &amp; <strong>Refurbished </strong>devices are like new – are thoroughly tested, 100% functional before they go out for delivery, and restored to supper functional condition. You get what it says on the box or your money back. Shop refurbished devices online at discounted prices.</p>\\n\\n<div class=\\\"mobile-products-benefits\\\">\\n<ul>\\n \\t<li>Colour:   </li>\\n<li>Graphite</li>\\n</ul>\\n \\t<ul><li>Display:   </li>\\n\\t<li>6.4 Inches, AMOLED 2X, Adaptive 120Hz FHD <i>display </i></li>\\n\\n</ul>\\n \\t<ul><li>Resolution:    </li>\\n<li>1080x2340 pixel </li>\\n</ul>\\n \\t<ul><li>Storage: </li>\\n<li>128GB</li>\\n</ul>\\n \\t<ul><li> Memory: </li>\\n<li>8 GB RAM</li>\\n\\n</ul>\\n \\t<ul><li>Model:  </li>\\n<li>Galaxy S23 FE</li>\\n\\n</ul>\\n \\t<ul><li>Rear Camera:</li>\\n<li>50 MP, 12 MP, 8 MP <i>camera</i></li></ul>\\n \\t<ul><li>Front Camera: </li>\\n<li>10MP</li>\\n</ul>\\n \\t<ul><li>Processor: </li>\\n<li>Exynos 2200</li>\\n</ul>\\n \\t<ul><li>OS: </li>\\n<li>Android 13</li>\\n</ul>\\n \\t<ul><li>Battery: </li>\\n<li>.Rechargeable 4500mAh lithium-ion</li>\\n</ul>\\n \\t<ul><li>Quick Charging: </li>\\n<li>YES</li>\\n</ul>\\n \\t<ul><li>Network: </li>\\n<li>5G</li>\\n</ul>\\n \\t<ul><li>SIM Type:</li>\\n<li>Dual eSIM</li>\\n</ul>\\n \\t<ul><li> Hybrid SIM Slot: </li><li>Yes</li></ul>\\n \\t<ul><li>Product type: </li><li>Refurbished</li></ul>\\n\\n\\n<p>Refurbished phones are not guaranteed to maintain their waterproof seal!</p>\\n\\n\\n</div>\\n</div>\\n\\n\\n\\n\\n\\n\"}]', '[{\"title\": null, \"description\": \"<div class=\\\"warranty-services-container\\\">\\n<h3>Included Services</h3>\\n<div class=\\\"warranty-services-container-2\\\">\\n<ul>\\n\\t<li><h2>6 months\' refurbisher warranty</h2>\\n<p>If your item develops a technical fault within the first\\nyear, we\'ll repair or replace it.</p></li>\\n\\t<li><h2>30 days to change your mind</h2>\\n<p>Return your item for any reason within the first 30 days\\nof receiving it. Simple as that!</p></li>\\n\\t<li><h2>Free standard delivery</h2>\\n<p>Fast, free delivery!</p></li>\\n\\t<li><h2>Customer Support</h2>\\n<p>You can count on us to always get back to you\\nwithin 1 business day.</p></li>\\n\\t<li><h2>Easy Payment Options</h2>\\n\\n<p>Spread the cost with easy monthly payments over\\n3, 6 or 12 months.</p></li>\\n</ul>\\n\\n</div>\\n</div>.\"}]', '[{\"answer\": \"Refurbished is not the same thing as used or second-hand. The sellers we partner with are held to rigorous quality guidelines that ensure every item we sell runs like new. The refurbishment process they adhere to includes meticulously cleaning, testing, and assessing every item, as well as replacing ageing parts with high-quality new components. Meanwhile, with second-hand or used items, you\'re left to the private seller\'s word as to their true condition, and with no guarantee or warranty.\\n\\n\", \"question\": \"What are refurbished devices?\"}, {\"answer\": \"The seller warranty is limited to defects and issues with parts and proper functioning of your tablet or phone. A big plus is that all phones and tablets sold on Zoiko Mobile are guaranteed to have at least 80% battery health at the time of purchase. The warranty doesn\'t cover accidental breakage or compatibility and software upgrade issues, so make sure you read up about the limits of older models and check your phone carrier\'s website for models they don\'t support.\\n\\n\", \"question\": \"What does the 6-month seller warranty cover?\"}, {\"answer\": \"Yes! This device is compatible with the latest software updates.\\n\\n\", \"question\": \"Will I be able to update the software on this phone?\"}, {\"answer\": \"Zoiko Mobile accepts Visa, MasterCard, Discover, and American Express. We also accept PayPal if offered by the seller. Zoiko Mobile does not accept payments via bank transfer, check, or cash.\", \"question\": \"Which payment methods are available?\"}]', '[{\"item\": \"<div class=\\\"test-included\\\">\\n\\nYour <strong>Galaxy S23-FE- Unlocked-GSM </strong>will come in a secure and padded box, and will include the following FREE items:\\n<ul>\\n \\t<li>USB cable - For connecting to a computer and charging</li>\\n \\t<li>We will ensure your item is quality checked, cleaned and ready to use. All you need to do is put in your SIM card and give it a full charge.</li>\\n</ul>\\n</div>\\n</ul>\\n</div>\"}]', '[\"34\", \"26\"]', 'test', 0.00, 0.00, 0.00, 0, 1, NULL, NULL, '2025-11-13 13:35:39', '2025-11-26 11:45:09'),
(29, 1, 'physical', 'products/iphone-se-3.webp', '[\"products/iphone-se-3-1.jpg\", \"products/iphone-se-3-2.jpg\"]', NULL, NULL, 'iPhone SE 3', 'iphone-se-3', 'A2595', NULL, NULL, '<strong>Device Condition: A2-Excellent</strong>\n<strong>Model Number: A2595</strong>\n<strong>Internal Storage: 64GB</strong>', '[{\"colors\": [\"Red\"], \"quality\": \"Premium Quality\", \"storages\": [\"64GB\"], \"starting_price\": \"257\", \"device_conditions\": [\"A2-Excellent\"]}]', '[{\"label\": null, \"value\": \"<div class=\\\"mobile-products-section\\\">\\n    <h1>iPhone SE 3</h1>\\n    <h2>Verified refurbished</h2>\\n    \\n    <p>Verified Refurbished &amp; Certified Unboxed &amp; Refurbished devices are like new – are thoroughly tested, 100% functional before they go out for delivery, and restored to supper functional condition. You get what it says on the box or your money back. Shop refurbished devices online at discounted prices.</p>\\n    \\n    <div class=\\\"mobile-products-benefits\\\">\\n    <ul>\\n         <li>Colour: </li>\\n        <li>Red</li>\\n        </ul>\\n        <ul>\\n         <li>Display: </li>\\n        <li>4.7”-inch Retina HD display</li>\\n        </ul>\\n        <ul>\\n         <li>Resolution: </li>\\n        <li>1334 x 750 pixel</li>\\n        </ul>\\n        <ul>\\n         <li>Storage: </li>\\n        <li>64GB</li>\\n        </ul>\\n        <ul>\\n         <li>Memory: </li>\\n        <li>4 GB RAM</li>\\n        </ul>\\n        <ul>\\n         <li>Model:</li>\\n        <li>iPhone SE 3rd Gen</li>\\n        </ul>\\n        <ul>\\n         <li>Rear Camera: </li>\\n        <li>12MP</li>\\n        </ul>\\n        <ul>\\n         <li>Front Camera: </li>\\n        <li>7MP</li>\\n        </ul>\\n        <ul>\\n         <li>Processor:</li>\\n        <li>A15 Bionic Chip</li>\\n        </ul>\\n        <ul>\\n         <li>OS: </li>\\n        <li>iOS 15.4</li>\\n        </ul>\\n        <ul>\\n         <li>Battery: </li>\\n        <li>Rechargeable Li-Ion 3300mAh</li>\\n        </ul>\\n        <ul>\\n         <li>Quick Charging: </li>\\n        <li>YES</li>\\n        </ul>\\n        <ul>\\n         <li>Network: </li>\\n        <li>Gigabit LTE, 4G LTE, VoLTE, and Wi‑Fi calling</li>\\n        </ul>\\n        <ul>\\n         <li>SIM Type: </li>\\n        <li>Nano SIM slot and a built-in eSIM</li>\\n        </ul>\\n        <ul>\\n         <li>Hybrid SIM Slot: </li>\\n        <li> no</li>\\n        </ul>\\n        <ul>\\n         <li>Product type: </li>\\n        <li>Refurbished</li>\\n    </ul>\\n    <p>Refurbished phones are not guaranteed to maintain their waterproof seal!</p>\\n    \\n    </div></div>\"}]', '[{\"title\": null, \"description\": \"<h3>Included Services</h3>\\n<div class=\\\"warranty-services-container-2\\\">\\n<ul>\\n \\t<li>\\n<h2>6 months\' refurbisher warranty</h2>\\nIf your item develops a technical fault within the first\\nyear, we\'ll repair or replace it.</li>\\n \\t<li>\\n<h2>30 days to change your mind</h2>\\nReturn your item for any reason within the first 30 days\\nof receiving it. Simple as that!</li>\\n \\t<li>\\n<h2>Free standard delivery</h2>\\nFast, free delivery!</li>\\n \\t<li>\\n<h2>Customer Support</h2>\\nYou can count on us to always get back to you\\nwithin 1 business day.</li>\\n \\t<li>\\n<h2>Easy Payment Options</h2>\\nSpread the cost with easy monthly payments over\\n3, 6 or 12 months.</li>\\n</ul>\\n</div>\"}]', '[{\"answer\": \"Refurbished is not the same thing as used or second-hand. The sellers we partner with are held to rigorous quality guidelines that ensure every item we sell runs like new. The refurbishment process they adhere to includes meticulously cleaning, testing, and assessing every item, as well as replacing ageing parts with high-quality new components. Meanwhile, with second-hand or used items, you\'re left to the private seller\'s word as to their true condition, and with no guarantee or warranty.\\n\\n\", \"question\": \"Frequently Asked Questions X What are refurbished devices?\"}, {\"answer\": \"The seller warranty is limited to defects and issues with parts and proper functioning of your tablet or phone. A big plus is that all phones and tablets sold on Zoiko Mobile are guaranteed to have at least 80% battery health at the time of purchase. The warranty doesn\'t cover accidental breakage or compatibility and software upgrade issues, so make sure you read up about the limits of older models and check your phone carrier\'s website for models they don\'t support.\\n\\n\", \"question\": \"What does the 6-month seller warranty cover?\"}, {\"answer\": \"Yes! This device is compatible with the latest software updates.\\n\\n\", \"question\": \"Will I be able to update the software on this phone?\"}, {\"answer\": \"Zoiko Mobile accepts Visa, MasterCard, Discover, and American Express. We also accept PayPal if offered by the seller. Zoiko Mobile does not accept payments via bank transfer, check, or cash.\", \"question\": \"Which payment methods are available?\"}]', '[{\"item\": \"Your <strong>iPhone SE 3</strong><b> </b><strong> </strong>will come in a secure and padded box, and will include the following FREE items:\\n<ul>\\n \\t<li>USB cable - For connecting to a computer and charging</li>\\n \\t<li>We will ensure your item is quality checked, cleaned and ready to use. All you need to do is put in your SIM card and give it a full charge.</li>\\n</ul>\"}]', '[\"4\"]', 'test', 0.00, 0.00, 0.00, 0, 1, NULL, NULL, '2025-11-13 13:37:58', '2025-11-26 10:58:16'),
(30, 1, 'physical', 'products/pixel-8-pro.webp', '[\"products/pixel-8-pro-1.jpg\"]', NULL, NULL, 'Pixel 8 Pro', 'pixel-8-pro', 'GA03878', 'GSM-Unlocked', NULL, '<strong>Device Condition: A2-Excellent</strong>\n<strong>Model Number: GA03878</strong>\n<strong>Internal Storage: 128GB</strong>', '[{\"colors\": [\"Obsidian\"], \"quality\": \"Premium Quality\", \"storages\": [\"128GB\"], \"starting_price\": \"584\", \"device_conditions\": [\"A2-Excellent\"]}]', '[{\"label\": null, \"value\": \"<div class=\\\"mobile-products-section\\\">\\n    <h1>Pixel Pro</h1>\\n    <h2>Verified Refurbished </h2>\\n    \\n    <p>Verified Refurbished &amp; Certified Unboxed &amp; Refurbished devices are like new – are thoroughly tested, 100% functional before they go out for delivery, and restored to supper functional condition. You get what it says on the box or your money back. Shop refurbished devices online at discounted prices.</p>\\n    \\n    <div class=\\\"mobile-products-benefits\\\">\\n    <ul>\\n         <li>Colour: </li>\\n        <li>Obsidian</li>\\n        </ul>\\n        <ul>\\n         <li>Display: </li>\\n        <li>6.7-inch curved-edge display</li>\\n        </ul>\\n        <ul>\\n         <li>Resolution: </li>\\n        <li>2992 x 1344 pixels</li>\\n        </ul>\\n        <ul>\\n         <li>Storage: </li>\\n        <li>128GB</li>\\n        </ul>\\n        <ul>\\n         <li>Memory: </li>\\n        <li>12 GB RAM</li>\\n        </ul>\\n        <ul>\\n         <li>Model:</li>\\n        <li>Pixel 8 Pro</li>\\n        </ul>\\n        <ul>\\n         <li>Rear Camera: </li>\\n        <li>50 MP/ 48MP / 48MP</li>\\n        </ul>\\n        <ul>\\n         <li>Front Camera: </li>\\n        <li>10.5 MP dual PD selfie camera</li>\\n        </ul>\\n        <ul>\\n         <li>Processor:</li>\\n        <li>Google Tensor G3</li>\\n        </ul>\\n        <ul>\\n         <li>OS: </li>\\n        <li>Android 14</li>\\n        </ul>\\n        <ul>\\n         <li>Battery: </li>\\n        <li>Rechargeable 5050 mAh</li>\\n        </ul>\\n        <ul>\\n         <li>Quick Charging: </li>\\n        <li>YES</li>\\n        </ul>\\n        <ul>\\n         <li>Network: </li>\\n        <li>5G and 4G LTE</li>\\n        </ul>\\n        <ul>\\n         <li>SIM Type: </li>\\n        <li>Nano SIM slot and a built-in eSIM</li>\\n        </ul>\\n        <ul>\\n         <li>Hybrid SIM Slot: </li>\\n        <li> no</li>\\n        </ul>\\n        <ul>\\n         <li>Product type: </li>\\n        <li>Refurbished</li>\\n    </ul>\\n    <p>Refurbished phones are not guaranteed to maintain their waterproof seal!</p>\\n    \\n    </div></div>\"}]', '[{\"title\": null, \"description\": \"<h3>Included Services</h3>\\n<div class=\\\"warranty-services-container-2\\\">\\n<ul>\\n \\t<li>\\n<h2>6 months\' refurbisher warranty</h2>\\nIf your item develops a technical fault within the first\\nyear, we\'ll repair or replace it.</li>\\n \\t<li>\\n<h2>30 days to change your mind</h2>\\nReturn your item for any reason within the first 30 days\\nof receiving it. Simple as that!</li>\\n \\t<li>\\n<h2>Free standard delivery</h2>\\nFast, free delivery!</li>\\n \\t<li>\\n<h2>Customer Support</h2>\\nYou can count on us to always get back to you\\nwithin 1 business day.</li>\\n \\t<li>\\n<h2>Easy Payment Options</h2>\\nSpread the cost with easy monthly payments over\\n3, 6 or 12 months.</li>\\n</ul>\\n</div>\"}]', '[{\"answer\": \"Refurbished is not the same thing as used or second-hand. The sellers we partner with are held to rigorous quality guidelines that ensure every item we sell runs like new. The refurbishment process they adhere to includes meticulously cleaning, testing, and assessing every item, as well as replacing ageing parts with high-quality new components. Meanwhile, with second-hand or used items, you\'re left to the private seller\'s word as to their true condition, and with no guarantee or warranty.\\n\\n\", \"question\": \"What are refurbished devices?\"}, {\"answer\": \"The seller warranty is limited to defects and issues with parts and proper functioning of your tablet or phone. A big plus is that all phones and tablets sold on Zoiko Mobile are guaranteed to have at least 80% battery health at the time of purchase. The warranty doesn\'t cover accidental breakage or compatibility and software upgrade issues, so make sure you read up about the limits of older models and check your phone carrier\'s website for models they don\'t support.\\n\\n\", \"question\": \"What does the 6-month seller warranty cover?\"}, {\"answer\": \"Yes! This device is compatible with the latest software updates.\", \"question\": \"Will I be able to update the software on this phone?\"}, {\"answer\": \"Zoiko Mobile accepts Visa, MasterCard, Discover, and American Express. We also accept PayPal if offered by the seller. Zoiko Mobile does not accept payments via bank transfer, check, or cash.\", \"question\": \"Which payment methods are available?\"}]', '[{\"item\": \"Your <strong>Pixel 8 Pro</strong><b> </b><strong> </strong>will come in a secure and padded box, and will include the following FREE items:\\n<ul>\\n \\t<li>USB cable - For connecting to a computer and charging</li>\\n \\t<li>We will ensure your item is quality checked, cleaned and ready to use. All you need to do is put in your SIM card and give it a full charge.</li>\\n</ul>\"}]', '[\"4\", \"3\"]', 'test', 0.00, 0.00, 0.00, 0, 1, NULL, NULL, '2025-11-13 13:40:22', '2025-11-26 11:31:57');
INSERT INTO `products` (`id`, `product_category_id`, `product_type`, `image_url`, `images`, `plan_id`, `product_discount_type_id`, `name`, `slug`, `model_number`, `network`, `sku`, `description`, `variants`, `technical_specs`, `perks`, `faqs`, `whats_included`, `related_products`, `short_description`, `price_uk`, `price_usa`, `discount`, `featured`, `in_stock`, `warranty`, `condition_label`, `created_at`, `updated_at`) VALUES
(31, 1, 'physical', 'products/iphone-13-mini-1764146354.jpg', '[\"products/iphone-13-mini-1-1764146354.jpg\"]', NULL, NULL, 'iPhone 13 Mini', 'iphone-13-mini', 'A2481', 'GSM Unlocked', NULL, '<strong>Device Condition: A1-Flawless| A2-Excellent</strong>\n<strong>Model Number: A2481</strong>\n<strong>Internal Storage: 128GB|256GB|512GB</strong>', '[{\"colors\": [\"Black\", \"Blue\", \"Pink\", \"Red\", \"White\"], \"quality\": \"Premium Quality\", \"storages\": [\"128GB\", \"256GB\", \"512GB\"], \"starting_price\": \"381\", \"device_conditions\": [\"A1-Flawless\", \"A2-Excellent\"]}]', '[{\"label\": \"iPhone 13 Mini\", \"value\": \"<div class=\\\"mobile-products-section\\\">\\n<h1>iPhone 13 Mini</h1>\\n<h2>Verified refurbished</h2>\\n<p><strong>Unlocked-GSM</strong></p>\\n<p>Certified Unboxed &amp; <strong>Refurbished </strong>devices are like new – are thoroughly tested, 100% functional before they go out for delivery, and restored to supper functional condition. You get what it says on the box or your money back. Shop refurbished devices online at discounted prices.</p>\\n\\n<div class=\\\"mobile-products-benefits\\\">\\n<ul>\\n \\t<li>Available Colour:   </li>\\n<li>Blue, Black, Pink, Red, White</li>\\n</ul>\\n \\t<ul><li>Display:   </li>\\n\\t<li>5.4‑inch Super Retina XDR <i>display </i></li>\\n\\n</ul>\\n \\t<ul><li>Resolution:    </li>\\n<li>2340×1080 pixel</li>\\n</ul>\\n \\t<ul><li>Available Storage: </li>\\n<li>128GB, 256GB, 512GB</li>\\n</ul>\\n \\t<ul><li> Memory: </li>\\n<li>4 GB RAM</li>\\n\\n</ul>\\n \\t<ul><li>Model:  </li>\\n<li>iPhone 13 Mini</li>\\n\\n</ul>\\n \\t<ul><li>Rear Camera:</li>\\n<li>12MP dual-lens <i>camera</i></li></ul>\\n \\t<ul><li>Front Camera: </li>\\n<li>12MP</li>\\n</ul>\\n \\t<ul><li>Processor: </li>\\n<li>A15 Bionic chip</li>\\n</ul>\\n \\t<ul><li>OS: </li>\\n<li>iOS 15</li>\\n</ul>\\n \\t<ul><li>Battery: </li>\\n<li>Rechargeable Li-Ion 2,438 mAh</li>\\n</ul>\\n \\t<ul><li>Quick Charging: </li>\\n<li>YES</li>\\n</ul>\\n \\t<ul><li>Network: </li>\\n<li>4G LTE/5G</li>\\n</ul>\\n \\t<ul><li>SIM Type:</li>\\n<li>Dual eSIM</li>\\n</ul>\\n \\t<ul><li> Hybrid SIM Slot: </li><li>Yes</li></ul>\\n \\t<ul><li>Product type: </li><li>Refurbished</li></ul>\\n\\n\\n<p>Refurbished phones are not guaranteed to maintain their waterproof seal!</p>\\n\\n\\n</div>\\n</div>\"}]', '[{\"title\": \"Included Services\", \"description\": \"<div class=\\\"warranty-services-container\\\">\\n<h3>Included Services</h3>\\n<div class=\\\"warranty-services-container-2\\\">\\n<ul>\\n\\t<li><h2>6 months\' refurbisher warranty</h2>\\n<p>If your item develops a technical fault within the first\\nyear, we\'ll repair or replace it.</p></li>\\n\\t<li><h2>30 days to change your mind</h2>\\n<p>Return your item for any reason within the first 30 days\\nof receiving it. Simple as that!</p></li>\\n\\t<li><h2>Free standard delivery</h2>\\n<p>Fast, free delivery!</p></li>\\n\\t<li><h2>Customer Support</h2>\\n<p>You can count on us to always get back to you\\nwithin 1 business day.</p></li>\\n\\t<li><h2>Easy Payment Options</h2>\\n\\n<p>Spread the cost with easy monthly payments over\\n3, 6 or 12 months.</p></li>\\n</ul>\\n\\n</div>\\n</div>\"}]', '[{\"answer\": \"Refurbished is not the same thing as used or second-hand. The sellers we partner with are held to rigorous quality guidelines that ensure every item we sell runs like new. The refurbishment process they adhere to includes meticulously cleaning, testing, and assessing every item, as well as replacing ageing parts with high-quality new components. Meanwhile, with second-hand or used items, you\'re left to the private seller\'s word as to their true condition, and with no guarantee or warranty.\\n\", \"question\": \"What are refurbished devices?\"}, {\"answer\": \"The seller warranty is limited to defects and issues with parts and proper functioning of your tablet or phone. A big plus is that all phones and tablets sold on Zoiko Mobile are guaranteed to have at least 80% battery health at the time of purchase. The warranty doesn\'t cover accidental breakage or compatibility and software upgrade issues, so make sure you read up about the limits of older models and check your phone carrier\'s website for models they don\'t support.\\n\\n\", \"question\": \"What does the 6-month seller warranty cover?\"}, {\"answer\": \"Zoiko Mobile accepts Visa, MasterCard, Discover, and American Express. We also accept PayPal if offered by the seller. Zoiko Mobile does not accept payments via bank transfer, check, or cash\", \"question\": \"Will I be able to update the software on this phone?\"}]', '[{\"item\": \"<div class=\\\"test-included\\\">\\n\\nYour <strong>iPhone 13 mini - Unlocked-GSM </strong>will come in a secure and padded box, and will include the following FREE items:\\n<ul>\\n \\t<li>USB cable - For connecting to a computer and charging</li>\\n \\t<li>We will ensure your item is quality checked, cleaned and ready to use. All you need to do is put in your SIM card and give it a full charge.</li>\\n</ul>\\n</div>\"}]', '[\"29\", \"4\"]', '<strong>Device Condition: A1-Flawless| A2-Excellent</strong>\n<strong>Model Number: A2481</strong>\n<strong>Internal Storage: 128GB|256GB|512GB</strong>', 0.00, 0.00, 0.00, 0, 1, NULL, NULL, '2025-11-26 08:22:14', '2025-11-26 08:39:14'),
(32, 1, 'physical', 'products/galaxy-s22.jpg', '[\"products/galaxy-s22-1.jpg\", \"products/galaxy-s22-2.jpg\", \"products/galaxy-s22-3.jpg\"]', NULL, NULL, 'Galaxy S22', 'galaxy-s22', 'S901U', 'GSM Unlocked', NULL, '<strong>Device Condition: A1-Flawless| A2-Excellent</strong>\n<strong>Model Number: S901U</strong>\n<strong>Internal Storage: 128GB|256GB</strong>', '[{\"colors\": [\"Purple\", \"White\"], \"quality\": \"Premium Quality\", \"storages\": [\"128GB\", \"256GB\"], \"starting_price\": \"347\", \"device_conditions\": [\"A1-Flawless\", \"A2-Excellent\"]}]', '[{\"label\": null, \"value\": \"<div class=\\\"mobile-products-section\\\">\\n    <h1>SAMSUNG Galaxy S22</h1>\\n    <h2>Verified Refurbished </h2>\\n    \\n    <p>Verified Refurbished &amp; Certified Unboxed &amp; Refurbished devices are like new – are thoroughly tested, 100% functional before they go out for delivery, and restored to supper functional condition. You get what it says on the box or your money back. Shop refurbished devices online at discounted prices.</p>\\n    \\n    <div class=\\\"mobile-products-benefits\\\">\\n    <ul>\\n         <li>Colour: </li>\\n        <li>Purple</li>\\n        </ul>\\n        <ul>\\n         <li>Display: </li>\\n        <li>6.1 inches, Always-On (AOD) LED display</li>\\n        </ul>\\n        <ul>\\n         <li>Resolution: </li>\\n        <li>2340 X 1080 pixel</li>\\n        </ul>\\n        <ul>\\n         <li>Storage: </li>\\n        <li>256 GB</li>\\n        </ul>\\n        <ul>\\n         <li>Memory: </li>\\n        <li>8GB RAM</li>\\n        </ul>\\n        <ul>\\n         <li>Model:</li>\\n        <li>Galaxy S22</li>\\n        </ul>\\n        <ul>\\n         <li>Rear Camera: </li>\\n        <li>50.0 MP, 10.0 MP, 12.0 MP</li>\\n        </ul>\\n        <ul>\\n         <li>Front Camera: </li>\\n        <li>10 MP</li>\\n        </ul>\\n        <ul>\\n         <li>Processor:</li>\\n        <li>Snapdragon 8 Gen 1 </li>\\n        </ul>\\n        <ul>\\n         <li>OS: </li>\\n        <li>Android 13</li>\\n        </ul>\\n        <ul>\\n         <li>Battery: </li>\\n        <li>Rechargeable 4000mAh lithium-ion</li>\\n        </ul>\\n        <ul>\\n         <li>Quick Charging: </li>\\n        <li>YES</li>\\n        </ul>\\n        <ul>\\n         <li>Network: </li>\\n        <li>5G</li>\\n        </ul>\\n        <ul>\\n         <li>Product type: </li>\\n        <li>Refurbished</li>\\n    </ul>\\n    <p>Refurbished phones are not guaranteed to maintain their waterproof seal!</p>\\n    \\n    </div></div>\"}]', '[{\"title\": null, \"description\": \"Included Services\\n6 months\' refurbisher warranty\\n\\nIf your item develops a technical fault within the first\\nyear, we\'ll repair or replace it.\\n\\n30 days to change your mind\\n\\nReturn your item for any reason within the first 30 days\\nof receiving it. Simple as that!\\n\\nFree standard delivery\\n\\nFast, free delivery!\\n\\nCustomer Support\\n\\nYou can count on us to always get back to you\\nwithin 1 business day.\\n\\nEasy Payment Options\\n\\nSpread the cost with easy monthly payments over\\n3, 6 or 12 months.\"}]', '[{\"answer\": \"Refurbished is not the same thing as used or second-hand. The sellers we partner with are held to rigorous quality guidelines that ensure every item we sell runs like new. The refurbishment process they adhere to includes meticulously cleaning, testing, and assessing every item, as well as replacing ageing parts with high-quality new components. Meanwhile, with second-hand or used items, you\'re left to the private seller\'s word as to their true condition, and with no guarantee or warranty.\\n\\n\", \"question\": \"What are refurbished devices?\"}, {\"answer\": \"The seller warranty is limited to defects and issues with parts and proper functioning of your tablet or phone. A big plus is that all phones and tablets sold on Zoiko Mobile are guaranteed to have at least 80% battery health at the time of purchase. The warranty doesn\'t cover accidental breakage or compatibility and software upgrade issues, so make sure you read up about the limits of older models and check your phone carrier\'s website for models they don\'t support.\\n\\n\", \"question\": \"What does the 6-month seller warranty cover?\"}, {\"answer\": \"Yes! This device is compatible with the latest software updates.\\n\\n\", \"question\": \"Will I be able to update the software on this phone?\"}, {\"answer\": \"Zoiko Mobile accepts Visa, MasterCard, Discover, and American Express. We also accept PayPal if offered by the seller. Zoiko Mobile does not accept payments via bank transfer, check, or cash.\", \"question\": \"Which payment methods are available?\"}]', '[{\"item\": \"Your  <strong>SAMSUNG Galaxy S22  - Unlocked-GSM</strong>\\n\\n<strong> </strong>will come in a secure and padded box, and will include the following FREE items:\\n<ul>\\n \\t<li>USB cable - For connecting to a computer and charging</li>\\n \\t<li>We will ensure your item is quality checked, cleaned and ready to use. All you need to do is put in your SIM card and give it a full charge.</li>\\n</ul>\"}]', '[\"1\", \"29\"]', NULL, 0.00, 0.00, 0.00, 0, 1, NULL, NULL, '2025-11-26 09:29:14', '2025-11-26 09:42:02'),
(33, 1, 'physical', 'products/iphone-14-pro.jpg', '[\"products/iphone-14-pro-1.jpg\"]', NULL, NULL, 'iPhone 14 Pro', 'iphone-14-pro', 'A2650', 'GSM Unlocked', NULL, '<strong>Device Condition: A1-Stock|A2-Flawless</strong>\n<strong>Model Number: A2650</strong>\n<strong>Internal Storage: 1TB</strong>', '[{\"colors\": [\"Black\", \"Gold\"], \"quality\": \"Premium Quality\", \"storages\": [\"1TB\"], \"starting_price\": \"845\", \"device_conditions\": [\"A1-Flawless\", \"A2-Excellent\"]}]', '[{\"label\": null, \"value\": \"<table width=\\\"118\\\">\\n<tbody>\\n<tr>\\n<td width=\\\"118\\\">\\n<h3><strong>iPhone 14 Pro</strong></h3>\\n</td>\\n</tr>\\n</tbody>\\n</table>\\n<h3><b>Verified Refurbished </b></h3>\\n<span style=\\\"font-weight: 400;\\\">Certified Unboxed &amp; Refurbished devices are like new – are thoroughly tested, 100% functional before they go out for delivery, and restored to supper functional condition. You get what it says on the box or your money back. Shop refurbished devices online at discounted prices. </span>\"}]', '[{\"title\": null, \"description\": \"<h3>Included Services</h3>\\n<div class=\\\"warranty-services-container-2\\\">\\n<ul>\\n \\t<li>\\n<h2>6 months\' refurbisher warranty</h2>\\nIf your item develops a technical fault within the first\\nyear, we\'ll repair or replace it.</li>\\n \\t<li>\\n<h2>30 days to change your mind</h2>\\nReturn your item for any reason within the first 30 days\\nof receiving it. Simple as that!</li>\\n \\t<li>\\n<h2>Free standard delivery</h2>\\nFast, free delivery!</li>\\n \\t<li>\\n<h2>Customer Support</h2>\\nYou can count on us to always get back to you\\nwithin 1 business day.</li>\\n \\t<li>\\n<h2>Easy Payment Options</h2>\\nSpread the cost with easy monthly payments over\\n3, 6 or 12 months.</li>\\n</ul>\\n</div>\"}]', '[{\"answer\": \"Refurbished is not the same thing as used or second-hand. The sellers we partner with are held to rigorous quality guidelines that ensure every item we sell runs like new. The refurbishment process they adhere to includes meticulously cleaning, testing, and assessing every item, as well as replacing ageing parts with high-quality new components. Meanwhile, with second-hand or used items, you\'re left to the private seller\'s word as to their true condition, and with no guarantee or warranty.\\n\\n\", \"question\": \"What are refurbished devices?\"}, {\"answer\": \"The seller warranty is limited to defects and issues with parts and proper functioning of your tablet or phone. A big plus is that all phones and tablets sold on Zoiko Mobile are guaranteed to have at least 80% battery health at the time of purchase. The warranty doesn\'t cover accidental breakage or compatibility and software upgrade issues, so make sure you read up about the limits of older models and check your phone carrier\'s website for models they don\'t support.\\n\\n\", \"question\": \"What does the 6-month seller warranty cover?\"}, {\"answer\": \"Yes! This device is compatible with the latest software updates.\\n\\n\", \"question\": \"Will I be able to update the software on this phone?\"}, {\"answer\": \"Zoiko Mobile accepts Visa, MasterCard, Discover, and American Express. We also accept PayPal if offered by the seller. Zoiko Mobile does not accept payments via bank transfer, check, or cash.\", \"question\": \"Which payment methods are available?\"}]', '[{\"item\": \"Your<strong> iPhone 14 Pro</strong><b> </b><strong> </strong>will come in a secure and padded box, and will include the following FREE items:\\n<ul>\\n \\t<li>USB cable - For connecting to a computer and charging</li>\\n \\t<li>We will ensure your item is quality checked, cleaned and ready to use. All you need to do is put in your SIM card and give it a full charge.</li>\\n</ul>\"}]', '[\"30\", \"29\", \"27\"]', NULL, 0.00, 0.00, 0.00, 0, 1, NULL, NULL, '2025-11-26 09:49:27', '2025-11-26 10:08:47'),
(34, 1, 'physical', 'products/iphone-14-pro-max.jpg', '[\"products/iphone-14-pro-max-1.jpg\", \"products/iphone-14-pro-max-2.jpg\"]', NULL, NULL, 'iPhone 14 Pro Max', 'iphone-14-pro-max', 'A2651', 'GSM Unlocked', NULL, '<strong>Device Condition: A1-Flawless|A2-Excellent</strong>\n<strong>Model Number: A2651</strong>\n<strong>Internal Storage: 512GB</strong>', '[{\"colors\": [\"Black\", \"Gold\", \"Purple\"], \"quality\": \"Premium Quality\", \"storages\": [\"512GB\"], \"starting_price\": \"958\", \"device_conditions\": [\"A1-Flawless\", \"A2-Excellent\"]}]', '[{\"label\": null, \"value\": \"<div class=\\\"mobile-products-section\\\">\\n    <h1>iPhone 14 Pro Max</h1>\\n    <h2>Verified refurbished</h2>\\n    \\n    <p>Verified Refurbished &amp; Certified Unboxed &amp; Refurbished devices are like new – are thoroughly tested, 100% functional before they go out for delivery, and restored to supper functional condition. You get what it says on the box or your money back. Shop refurbished devices online at discounted prices.</p>\\n    \\n    <div class=\\\"mobile-products-benefits\\\">\\n    <ul>\\n         <li>Colour: </li>\\n        <li>Black/Purple/Gold</li>\\n        </ul>\\n        <ul>\\n         <li>Display: </li>\\n        <li>6.7-inch OLED display</li>\\n        </ul>\\n        <ul>\\n         <li>Resolution: </li>\\n        <li>2796 x 1290 pixel</li>\\n        </ul>\\n        <ul>\\n         <li>Storage: </li>\\n        <li>512GB</li>\\n        </ul>\\n        <ul>\\n         <li>Memory: </li>\\n        <li>6 GB RAM</li>\\n        </ul>\\n        <ul>\\n         <li>Model:</li>\\n        <li>iPhone 14 Pro Max</li>\\n        </ul>\\n        <ul>\\n         <li>Rear Camera: </li>\\n        <li>48MP</li>\\n        </ul>\\n        <ul>\\n         <li>Front Camera: </li>\\n        <li>12MP</li>\\n        </ul>\\n        <ul>\\n         <li>Processor:</li>\\n        <li>A16 Bionic chip</li>\\n        </ul>\\n        <ul>\\n         <li>OS: </li>\\n        <li>iOS 16</li>\\n        </ul>\\n        <ul>\\n         <li>Battery: </li>\\n        <li>Rechargeable Li-Ion 4323 mAh</li>\\n        </ul>\\n        <ul>\\n         <li>Quick Charging: </li>\\n        <li>YES</li>\\n        </ul>\\n        <ul>\\n         <li>Network: </li>\\n        <li>5G/4G-LET</li>\\n        </ul>\\n        <ul>\\n         <li>SIM Type: </li>\\n        <li>Dual SIM (Embedded eSIM )</li>\\n        </ul>\\n        <ul>\\n         <li>Hybrid SIM Slot: </li>\\n        <li> Doesn\'t have a physical SIM card slot</li>\\n        </ul>\\n        <ul>\\n         <li>Product type: </li>\\n        <li>Refurbished</li>\\n    </ul>\\n    <p>Refurbished phones are not guaranteed to maintain their waterproof seal!</p>\\n    \\n    </div></div>\"}]', '[{\"title\": null, \"description\": \"<h3>Included Services</h3>\\n<div class=\\\"warranty-services-container-2\\\">\\n<ul>\\n \\t<li>\\n<h2>6 months\' refurbisher warranty</h2>\\nIf your item develops a technical fault within the first\\nyear, we\'ll repair or replace it.</li>\\n \\t<li>\\n<h2>30 days to change your mind</h2>\\nReturn your item for any reason within the first 30 days\\nof receiving it. Simple as that!</li>\\n \\t<li>\\n<h2>Free standard delivery</h2>\\nFast, free delivery!</li>\\n \\t<li>\\n<h2>Customer Support</h2>\\nYou can count on us to always get back to you\\nwithin 1 business day.</li>\\n \\t<li>\\n<h2>Easy Payment Options</h2>\\nSpread the cost with easy monthly payments over\\n3, 6 or 12 months.</li>\\n</ul>\\n</div>\"}]', '[{\"answer\": \"Refurbished is not the same thing as used or second-hand. The sellers we partner with are held to rigorous quality guidelines that ensure every item we sell runs like new. The refurbishment process they adhere to includes meticulously cleaning, testing, and assessing every item, as well as replacing ageing parts with high-quality new components. Meanwhile, with second-hand or used items, you\'re left to the private seller\'s word as to their true condition, and with no guarantee or warranty.\\n\\n\", \"question\": \"What are refurbished devices?\"}, {\"answer\": \"The seller warranty is limited to defects and issues with parts and proper functioning of your tablet or phone. A big plus is that all phones and tablets sold on Zoiko Mobile are guaranteed to have at least 80% battery health at the time of purchase. The warranty doesn\'t cover accidental breakage or compatibility and software upgrade issues, so make sure you read up about the limits of older models and check your phone carrier\'s website for models they don\'t support.\\n\\n\", \"question\": \"What does the 6-month seller warranty cover?\"}, {\"answer\": \"Yes! This device is compatible with the latest software updates.\\n\\n\", \"question\": \"Will I be able to update the software on this phone?\"}, {\"answer\": \"Zoiko Mobile accepts Visa, MasterCard, Discover, and American Express. We also accept PayPal if offered by the seller. Zoiko Mobile does not accept payments via bank transfer, check, or cash.\", \"question\": \"Which payment methods are available?\"}]', '[{\"item\": \"Your<strong> iPhone 14 Pro Max</strong>  will come in a secure and padded box, and will include the following FREE items:\\n\\nUSB cable - For connecting to a computer and charging\\nWe will ensure your item is quality checked, cleaned and ready to use. All you need to do is put in your SIM card and give it a full charge.\"}]', '[\"4\", \"3\", \"31\"]', NULL, 0.00, 0.00, 0.00, 0, 1, NULL, NULL, '2025-11-26 10:34:32', '2025-11-26 10:44:10'),
(35, 1, 'physical', 'products/iphone-11-pro-max.jpg', '[\"products/iphone-11-pro-max-1.jpg\"]', NULL, NULL, 'iPhone 11 Pro Max', 'iphone-11-pro-max', 'A2161', NULL, NULL, '<strong>Device Condition:A2-Excellent</strong>\n<strong>Model Number: A2161</strong>\n<strong>Internal Storage: 512GB</strong>', '[{\"colors\": [\"Green\", \"Grey\"], \"quality\": \"Premium Quality\", \"storages\": [\"512GB\"], \"starting_price\": \"421\", \"device_conditions\": [\"A2-Excellent\"]}]', '[{\"label\": null, \"value\": \"<div class=\\\"mobile-products-section\\\">\\n    <h1>iPhone 11 Pro Max</h1>\\n    <h2>Verified Refurbished </h2>\\n    \\n    <p>Verified Refurbished &amp; Certified Unboxed &amp; Refurbished devices are like new – are thoroughly tested, 100% functional before they go out for delivery, and restored to supper functional condition. You get what it says on the box or your money back. Shop refurbished devices online at discounted prices.</p>\\n    \\n    <div class=\\\"mobile-products-benefits\\\">\\n    <ul>\\n         <li>Colour: </li>\\n        <li>Green</li>\\n        </ul>\\n        <ul>\\n         <li>Display: </li>\\n        <li>5.8 Inch Super Retina XDR <i>display</i></li>\\n        </ul>\\n        <ul>\\n         <li>Resolution: </li>\\n        <li>2688 x 1242 pixel</li>\\n        </ul>\\n        <ul>\\n         <li>Storage: </li>\\n        <li>512GB</li>\\n        </ul>\\n        <ul>\\n         <li>Memory: </li>\\n        <li>4 GB RAM</li>\\n        </ul>\\n        <ul>\\n         <li>Model:</li>\\n        <li>iPhone 11 Pro Max</li>\\n        </ul>\\n        <ul>\\n         <li>Rear Camera: </li>\\n        <li>12 MP</li>\\n        </ul>\\n        <ul>\\n         <li>Front Camera: </li>\\n        <li>12 MP</li>\\n        </ul>\\n        <ul>\\n         <li>Processor:</li>\\n        <li>A13 Bionic</li>\\n        </ul>\\n        <ul>\\n         <li>OS: </li>\\n        <li>iOS 13</li>\\n        </ul>\\n        <ul>\\n         <li>Battery: </li>\\n        <li>Rechargeable 3046 mAh Li-Ion</li>\\n        </ul>\\n        <ul>\\n         <li>Quick Charging: </li>\\n        <li>YES</li>\\n        </ul>\\n        <ul>\\n         <li>Network: </li>\\n        <li>4G/ LTE</li>\\n        </ul>\\n        <ul>\\n         <li>SIM Type: </li>\\n        <li>Dual SIM</li>\\n        </ul>\\n        <ul>\\n         <li>Hybrid SIM Slot: </li>\\n        <li>Yes</li>\\n        </ul>\\n        <ul>\\n         <li>Product type: </li>\\n        <li>Refurbished</li>\\n    </ul>\\n    <p>Refurbished phones are not guaranteed to maintain their waterproof seal!</p>\\n    \\n    </div></div>\"}]', '[{\"title\": null, \"description\": \"Included Services\\n6 months\' refurbisher warranty\\n\\nIf your item develops a technical fault within the first\\nyear, we\'ll repair or replace it.\\n\\n30 days to change your mind\\n\\nReturn your item for any reason within the first 30 days\\nof receiving it. Simple as that!\\n\\nFree standard delivery\\n\\nFast, free delivery!\\n\\nCustomer Support\\n\\nYou can count on us to always get back to you\\nwithin 1 business day.\\n\\nEasy Payment Options\\n\\nSpread the cost with easy monthly payments over\\n3, 6 or 12 months.\"}]', '[{\"answer\": \"Refurbished is not the same thing as used or second-hand. The sellers we partner with are held to rigorous quality guidelines that ensure every item we sell runs like new. The refurbishment process they adhere to includes meticulously cleaning, testing, and assessing every item, as well as replacing ageing parts with high-quality new components. Meanwhile, with second-hand or used items, you\'re left to the private seller\'s word as to their true condition, and with no guarantee or warranty.\\n\\n\", \"question\": \"What are refurbished devices?\"}, {\"answer\": \"The seller warranty is limited to defects and issues with parts and proper functioning of your tablet or phone. A big plus is that all phones and tablets sold on Zoiko Mobile are guaranteed to have at least 80% battery health at the time of purchase. The warranty doesn\'t cover accidental breakage or compatibility and software upgrade issues, so make sure you read up about the limits of older models and check your phone carrier\'s website for models they don\'t support.\\n\\n\", \"question\": \"What does the 6-month seller warranty cover?\"}, {\"answer\": \"Yes! This device is compatible with the latest software updates.\\n\\n\", \"question\": \"Will I be able to update the software on this phone?\"}, {\"answer\": \"Zoiko Mobile accepts Visa, MasterCard, Discover, and American Express. We also accept PayPal if offered by the seller. Zoiko Mobile does not accept payments via bank transfer, check, or cash.\", \"question\": \"Which payment methods are available?\"}]', '[{\"item\": \"Your  <strong>iPhone 11 Pro Max- Unlocked-GSM</strong>\\n\\n<strong> </strong>will come in a secure and padded box, and will include the following FREE items:\\n<ul>\\n \\t<li>USB cable - For connecting to a computer and charging</li>\\n \\t<li>We will ensure your item is quality checked, cleaned and ready to use. All you need to do is put in your SIM card and give it a full charge.</li>\\n</ul>\"}]', '[\"25\", \"29\"]', NULL, 0.00, 0.00, 0.00, 0, 1, NULL, NULL, '2025-11-26 11:53:06', '2025-11-26 11:58:04'),
(36, 1, 'physical', 'products/international-plan.jpg', '[]', NULL, NULL, 'International plan', 'international-plan', NULL, NULL, NULL, 'Test', '[{\"colors\": [], \"quality\": \"Premium Quality\", \"storages\": [], \"starting_price\": \"14\", \"device_conditions\": []}]', '[{\"label\": null, \"value\": null}]', '[{\"title\": null, \"description\": null}]', '[{\"answer\": null, \"question\": null}]', '[{\"item\": null}]', '[]', NULL, 0.00, 0.00, 0.00, 0, 1, NULL, NULL, '2025-11-26 12:07:00', '2025-11-26 12:09:43'),
(37, 1, 'physical', 'products/iphone-15.jpg', '[\"products/iphone-15-1.jpg\"]', NULL, NULL, 'iPhone 15', 'iphone-15', NULL, 'GSM Unlocked', NULL, 'Test', '[{\"colors\": [\"Yellow\"], \"quality\": \"Premium Quality\", \"storages\": [\"128GB\"], \"starting_price\": \"686\", \"device_conditions\": [\"A1-Flawless\", \"A2-Excellent\"]}]', '[{\"label\": null, \"value\": \"\\n<div class=\\\"mobile-products-section\\\"> \\n<h3>iPhone 15</h3>\\n<h3></h3>\\n<h3><b>Verified Refurbished </b></h3>\\n<span style=\\\"font-weight: 400;\\\">Certified Unboxed &amp; Refurbished devices are like new – are thoroughly tested, 100% functional before they go out for delivery, and restored to supper functional condition. You get what it says on the box or your money back. Shop refurbished devices online at discounted prices. </span>\\n<ul>\\n \\t<li>Colour: Yellow</li>\\n \\t<li>Display: 6.1-inch OLED <i>display</i> <i> </i></li>\\n \\t<li> Resolution: 2556 x 1179 pixel</li>\\n \\t<li>Storage: 128GB</li>\\n \\t<li>  Memory: 6 GB RAM</li>\\n \\t<li>Model: iPhone 15</li>\\n \\t<li>Rear Camera: 48MP.</li>\\n \\t<li>Front Camera: 12MP</li>\\n \\t<li>Processor: A16 Bionic</li>\\n \\t<li>OS: iOS 17</li>\\n \\t<li>Battery:Rechargeable Li-Ion 3367 mAh</li>\\n \\t<li>Quick Charging: YES</li>\\n \\t<li> Network: 5G</li>\\n \\t<li>SIM Type: Dual SIM (Embedded eSIM )</li>\\n \\t<li> Hybrid SIM Slot: Doesn\'t have a physical SIM card slot</li>\\n \\t<li>Product type: Refurbished</li>\\n</ul>\\n<span style=\\\"font-weight: 400;\\\">Refurbished phones are not guaranteed to maintain their waterproof seal!</span>\\n</div>\"}]', '[{\"title\": null, \"description\": \"<h3>Included Services</h3>\\n<div class=\\\"warranty-services-container-2\\\">\\n<ul>\\n \\t<li>\\n<h2>6 months\' refurbisher warranty</h2>\\nIf your item develops a technical fault within the first\\nyear, we\'ll repair or replace it.</li>\\n \\t<li>\\n<h2>30 days to change your mind</h2>\\nReturn your item for any reason within the first 30 days\\nof receiving it. Simple as that!</li>\\n \\t<li>\\n<h2>Free standard delivery</h2>\\nFast, free delivery!</li>\\n \\t<li>\\n<h2>Customer Support</h2>\\nYou can count on us to always get back to you\\nwithin 1 business day.</li>\\n \\t<li>\\n<h2>Easy Payment Options</h2>\\nSpread the cost with easy monthly payments over\\n3, 6 or 12 months.</li>\\n</ul>\\n</div>\"}]', '[{\"answer\": \"Refurbished is not the same thing as used or second-hand. The sellers we partner with are held to rigorous quality guidelines that ensure every item we sell runs like new. The refurbishment process they adhere to includes meticulously cleaning, testing, and assessing every item, as well as replacing ageing parts with high-quality new components. Meanwhile, with second-hand or used items, you\'re left to the private seller\'s word as to their true condition, and with no guarantee or warranty.\\n\\n\", \"question\": \"What are refurbished devices?\"}, {\"answer\": \"The seller warranty is limited to defects and issues with parts and proper functioning of your tablet or phone. A big plus is that all phones and tablets sold on Zoiko Mobile are guaranteed to have at least 80% battery health at the time of purchase. The warranty doesn\'t cover accidental breakage or compatibility and software upgrade issues, so make sure you read up about the limits of older models and check your phone carrier\'s website for models they don\'t support.\\n\\n\", \"question\": \"What does the 6-month seller warranty cover?\"}, {\"answer\": \"Yes! This device is compatible with the latest software updates.\\n\\n\", \"question\": \"Will I be able to update the software on this phone?\"}, {\"answer\": \"Zoiko Mobile accepts Visa, MasterCard, Discover, and American Express. We also accept PayPal if offered by the seller. Zoiko Mobile does not accept payments via bank transfer, check, or cash.\", \"question\": \"Which payment methods are available?\"}]', '[{\"item\": \"Your <strong>iphone 15</strong><b> </b><strong> </strong>will come in a secure and padded box, and will include the following FREE items:\\n<ul>\\n \\t<li>USB cable - For connecting to a computer and charging</li>\\n \\t<li>We will ensure your item is quality checked, cleaned and ready to use. All you need to do is put in your SIM card and give it a full charge.</li>\\n</ul>\"}]', '[\"33\", \"25\", \"3\"]', NULL, 0.00, 0.00, 0.00, 0, 1, NULL, NULL, '2025-11-27 04:42:57', '2025-11-27 04:55:51'),
(38, 1, 'physical', 'products/iphone-14-pro-5g.jpg', '[\"products/iphone-14-pro-5g-1.jpg\"]', NULL, NULL, 'iPhone 14 Pro 5G', 'iphone-14-pro-5g', NULL, NULL, NULL, 'Test', '[{\"colors\": [\"Deep Purple\"], \"quality\": \"Premium Quality\", \"storages\": [\"128GB\"], \"starting_price\": \"539\", \"device_conditions\": [\"B1-Good\"]}]', '[{\"label\": null, \"value\": null}]', '[{\"title\": null, \"description\": null}]', '[{\"answer\": null, \"question\": null}]', '[{\"item\": null}]', '[]', NULL, 0.00, 0.00, 0.00, 0, 1, NULL, NULL, '2025-11-27 05:09:39', '2025-11-27 05:11:07'),
(39, NULL, 'physical', 'products/iphone-14-plus.jpg', '[\"products/iphone-14-plus-1.jpg\", \"products/iphone-14-plus-2.jpg\"]', NULL, NULL, 'iPhone 14 Plus', 'iphone-14-plus', 'A2632', 'GSM Unlocked', NULL, '<strong>Device Condition:A1-Flawless | A2-Excellent</strong>\n\n<strong>Model Number:A2632</strong>\n\n<strong>Lock Status: </strong>GSM Unlocked', '[{\"colors\": [\"Red\", \"Yellow\", \"Blue\", \"Black\", \"Purple\", \"White\"], \"quality\": \"Premium Quality\", \"storages\": [\"128GB\", \"256GB\", \"512GB\"], \"starting_price\": \"619\", \"device_conditions\": [\"A1-Flawless\", \"A2-Excellent\"]}]', '[{\"label\": null, \"value\": \"<h4>iPhone 14 Plus</h4>\\n&nbsp;\\n<h3><b>Verified Refurbished </b></h3>\\n<span style=\\\"font-weight: 400;\\\">Certified Unboxed &amp; Refurbished devices are like new – are thoroughly tested, 100% functional before they go out for delivery, and restored to supper functional condition. You get what it says on the box or your money back. Shop refurbished devices online at discounted prices. </span>\\n<ul>\\n \\t<li>Colour: Red/Yellow</li>\\n \\t<li>Display: 6.7‑inch OLED <i>display</i> <i> </i></li>\\n \\t<li> Resolution: 2778x1284 pixels</li>\\n \\t<li>Storage: 128GB</li>\\n \\t<li> Memory: 6 GB RAM</li>\\n \\t<li>Model: iPhone 14 Plus</li>\\n \\t<li>Rear Camera: 12MP</li>\\n \\t<li>Front Camera: 12MP</li>\\n \\t<li>Processor: A15 Bionic</li>\\n \\t<li>OS: iOS 16</li>\\n \\t<li>Battery: Rechargeable Li-Ion 4323 mAh</li>\\n \\t<li>Quick Charging: YES</li>\\n \\t<li> Network: 5G</li>\\n \\t<li>SIM Type: Dual SIM (Embedded eSIM )</li>\\n \\t<li> Hybrid SIM Slot: Yes</li>\\n \\t<li>Product type: Refurbished</li>\\n</ul>\\n<span style=\\\"font-weight: 400;\\\">Refurbished phones are not guaranteed to maintain their waterproof seal!</span>\"}]', '[{\"title\": null, \"description\": \"<h3>Included Services</h3>\\n<div class=\\\"warranty-services-container-2\\\">\\n<ul>\\n \\t<li>\\n<h2>6 months\' refurbisher warranty</h2>\\nIf your item develops a technical fault within the first\\nyear, we\'ll repair or replace it.</li>\\n \\t<li>\\n<h2>30 days to change your mind</h2>\\nReturn your item for any reason within the first 30 days\\nof receiving it. Simple as that!</li>\\n \\t<li>\\n<h2>Free standard delivery</h2>\\nFast, free delivery!</li>\\n \\t<li>\\n<h2>Customer Support</h2>\\nYou can count on us to always get back to you\\nwithin 1 business day.</li>\\n \\t<li>\\n<h2>Easy Payment Options</h2>\\nSpread the cost with easy monthly payments over\\n3, 6 or 12 months.</li>\\n</ul>\\n</div>\"}]', '[{\"answer\": \"Refurbished is not the same thing as used or second-hand. The sellers we partner with are held to rigorous quality guidelines that ensure every item we sell runs like new. The refurbishment process they adhere to includes meticulously cleaning, testing, and assessing every item, as well as replacing ageing parts with high-quality new components. Meanwhile, with second-hand or used items, you\'re left to the private seller\'s word as to their true condition, and with no guarantee or warranty.\\n\\n\", \"question\": \"What are refurbished devices?\"}, {\"answer\": \"The seller warranty is limited to defects and issues with parts and proper functioning of your tablet or phone. A big plus is that all phones and tablets sold on Zoiko Mobile are guaranteed to have at least 80% battery health at the time of purchase. The warranty doesn\'t cover accidental breakage or compatibility and software upgrade issues, so make sure you read up about the limits of older models and check your phone carrier\'s website for models they don\'t support.\\n\\n\", \"question\": \"What does the 6-month seller warranty cover?\"}, {\"answer\": \"Yes! This device is compatible with the latest software updates.\\n\\n\", \"question\": \"Will I be able to update the software on this phone?\"}, {\"answer\": \"Zoiko Mobile accepts Visa, MasterCard, Discover, and American Express. We also accept PayPal if offered by the seller. Zoiko Mobile does not accept payments via bank transfer, check, or cash.\", \"question\": \"Which payment methods are available?\"}]', '[{\"item\": \"Your <strong>iPhone 14 Plus </strong>will come in a secure and padded box, and will include the following FREE items:\\n<ul>\\n \\t<li>USB cable - For connecting to a computer and charging</li>\\n \\t<li>We will ensure your item is quality checked, cleaned and ready to use. All you need to do is put in your SIM card and give it a full charge.</li>\\n</ul>\"}]', '[\"37\", \"32\", \"25\", \"3\"]', NULL, 0.00, 0.00, 0.00, 0, 1, NULL, NULL, '2025-11-27 10:30:20', '2025-11-27 10:52:40'),
(40, NULL, 'physical', 'products/iphone-14-1764242004.jpg', '[\"products/iphone-14-1-1764242004.jpg\", \"products/iphone-14-2-1764242004.jpg\"]', NULL, NULL, 'iPhone 14', 'iphone-14', NULL, NULL, NULL, 'Test', '[{\"colors\": [\"Red\", \"Yellow\", \"Bule\", \"Purple\", \"Black\"], \"quality\": \"Premium Quality\", \"storages\": [\"128GB\", \"256GB\", \"512GB\"], \"starting_price\": \"563\", \"device_conditions\": [\"A1-Flawless\", \"A2-Excellent\"]}]', '[{\"label\": null, \"value\": \"<h4>iPhone 14</h4>\\n&nbsp;\\n<h4><b>Verified Refurbished </b></h4>\\n&nbsp;\\n\\n<span style=\\\"font-weight: 400;\\\">Certified Unboxed &amp; Refurbished devices are like new – are thoroughly tested, 100% functional before they go out for delivery, and restored to supper functional condition. You get what it says on the box or your money back. Shop refurbished devices online at discounted prices. </span>\\n<ul>\\n \\t<li>Colour: Red/Yellow</li>\\n \\t<li>Display:  6.1‑inch OLED <i>display</i> <i> </i></li>\\n \\t<li> Resolution:  2532x1170 pixels</li>\\n \\t<li>Storage: 128GB</li>\\n \\t<li> Memory: 6 GB RAM</li>\\n \\t<li>Model: iPhone 14</li>\\n \\t<li>Rear Camera: 12MP</li>\\n \\t<li>Front Camera: 12MP</li>\\n \\t<li>Processor: A15 Bionic chip</li>\\n \\t<li>OS: iOS 16</li>\\n \\t<li>Battery: Rechargeable Li-Ion 3279 mAh</li>\\n \\t<li>Quick Charging: YES</li>\\n \\t<li> Network: 5G</li>\\n \\t<li>SIM Type: Dual SIM (Embedded eSIM )</li>\\n \\t<li> Hybrid SIM Slot: Yes</li>\\n \\t<li>Product type: Refurbished</li>\\n</ul>\\n<span style=\\\"font-weight: 400;\\\">Refurbished phones are not guaranteed to maintain their waterproof seal!</span>\"}]', '[{\"title\": null, \"description\": \"<h3>Included Services</h3>\\n<div class=\\\"warranty-services-container-2\\\">\\n<ul>\\n \\t<li>\\n<h2>6 months\' refurbisher warranty</h2>\\nIf your item develops a technical fault within the first\\nyear, we\'ll repair or replace it.</li>\\n \\t<li>\\n<h2>30 days to change your mind</h2>\\nReturn your item for any reason within the first 30 days\\nof receiving it. Simple as that!</li>\\n \\t<li>\\n<h2>Free standard delivery</h2>\\nFast, free delivery!</li>\\n \\t<li>\\n<h2>Customer Support</h2>\\nYou can count on us to always get back to you\\nwithin 1 business day.</li>\\n \\t<li>\\n<h2>Easy Payment Options</h2>\\nSpread the cost with easy monthly payments over\\n3, 6 or 12 months.</li>\\n</ul>\\n</div>\"}]', '[{\"answer\": \"Refurbished is not the same thing as used or second-hand. The sellers we partner with are held to rigorous quality guidelines that ensure every item we sell runs like new. The refurbishment process they adhere to includes meticulously cleaning, testing, and assessing every item, as well as replacing ageing parts with high-quality new components. Meanwhile, with second-hand or used items, you\'re left to the private seller\'s word as to their true condition, and with no guarantee or warranty.\\n\\n\", \"question\": \"What are refurbished devices?\"}, {\"answer\": \"The seller warranty is limited to defects and issues with parts and proper functioning of your tablet or phone. A big plus is that all phones and tablets sold on Zoiko Mobile are guaranteed to have at least 80% battery health at the time of purchase. The warranty doesn\'t cover accidental breakage or compatibility and software upgrade issues, so make sure you read up about the limits of older models and check your phone carrier\'s website for models they don\'t support.\\n\\n\", \"question\": \"What does the 6-month seller warranty cover?\"}, {\"answer\": \"Yes! This device is compatible with the latest software updates.\", \"question\": \"Will I be able to update the software on this phone?\"}, {\"answer\": \"Zoiko Mobile accepts Visa, MasterCard, Discover, and American Express. We also accept PayPal if offered by the seller. Zoiko Mobile does not accept payments via bank transfer, check, or cash.\", \"question\": \"Which payment methods are available?\"}]', '[{\"item\": \"Your <strong>iPhone 14</strong><b> </b><strong> </strong>will come in a secure and padded box, and will include the following FREE items:\\n<ul>\\n \\t<li>USB cable - For connecting to a computer and charging</li>\\n \\t<li>We will ensure your item is quality checked, cleaned and ready to use. All you need to do is put in your SIM card and give it a full charge.</li>\\n</ul>\"}]', '[\"39\", \"26\", \"31\"]', NULL, 0.00, 0.00, 0.00, 0, 1, NULL, NULL, '2025-11-27 11:04:01', '2025-11-27 11:13:24'),
(41, 1, 'physical', 'products/iphone-13.jpg', '[\"products/iphone-13-1.jpg\"]', NULL, NULL, 'iPhone 13', 'iphone-13', 'A2482', 'GSM Unlocked', NULL, 'Test', '[{\"colors\": [\"Pink\", \"White\"], \"quality\": \"Premium Quality\", \"storages\": [\"128GB\", \"256GB\"], \"starting_price\": \"460\", \"device_conditions\": [\"A1-Flawless\", \"A2-Excellent\"]}]', '[{\"label\": null, \"value\": \"<div class=\\\"mobile-products-section\\\">\\n<h1>iPhone 13 </h1>\\n<h2>Verified refurbished</h2>\\n<p><strong>Unlocked-GSM</strong></p>\\n<p>Certified Unboxed &amp; <strong>Refurbished </strong>devices are like new – are thoroughly tested, 100% functional before they go out for delivery, and restored to supper functional condition. You get what it says on the box or your money back. Shop refurbished devices online at discounted prices.</p>\\n\\n<div class=\\\"mobile-products-benefits\\\">\\n<ul>\\n \\t<li>Colour:   </li>\\n<li>Pink ,white</li>\\n</ul>\\n \\t<ul><li>Display:   </li>\\n\\t<li>6.1‑inch OLED  <i>display </i></li>\\n\\n</ul>\\n \\t<ul><li>Resolution:    </li>\\n<li>2532x1170 pixel</li>\\n</ul>\\n \\t<ul><li>Storage: </li>\\n<li>128GB</li>\\n</ul>\\n \\t<ul><li> Memory: </li>\\n<li>4 GB RAM</li>\\n\\n</ul>\\n \\t<ul><li>Model:  </li>\\n<li>iPhone 13</li>\\n\\n</ul>\\n \\t<ul><li>Rear Camera:</li>\\n<li>12MP dual-lens <i>camera</i></li></ul>\\n \\t<ul><li>Front Camera: </li>\\n<li>12MP</li>\\n</ul>\\n \\t<ul><li>Processor: </li>\\n<li>A14 Bionic  </li>\\n</ul>\\n \\t<ul><li>OS: </li>\\n<li>iOS 15</li>\\n</ul>\\n \\t<ul><li>Battery: </li>\\n<li>Rechargeable Li-Ion 3240 mAh</li>\\n</ul>\\n \\t<ul><li>Quick Charging: </li>\\n<li>YES</li>\\n</ul>\\n \\t<ul><li>Network: </li>\\n<li>4G LTE/5G</li>\\n</ul>\\n \\t<ul><li>SIM Type:</li>\\n<li>Dual eSIM</li>\\n</ul>\\n \\t<ul><li> Hybrid SIM Slot: </li><li>Yes</li></ul>\\n \\t<ul><li>Product type: </li><li>Refurbished</li></ul>\\n\\n\\n<p>Refurbished phones are not guaranteed to maintain their waterproof seal!</p>\\n\\n\\n</div>\\n</div>\\n\"}]', '[{\"title\": null, \"description\": \"<div class=\\\"warranty-services-container\\\">\\n<h3>Included Services</h3>\\n<div class=\\\"warranty-services-container-2\\\">\\n<ul>\\n\\t<li><h2>6 months\' refurbisher warranty</h2>\\n<p>If your item develops a technical fault within the first\\nyear, we\'ll repair or replace it.</p></li>\\n\\t<li><h2>30 days to change your mind</h2>\\n<p>Return your item for any reason within the first 30 days\\nof receiving it. Simple as that!</p></li>\\n\\t<li><h2>Free standard delivery</h2>\\n<p>Fast, free delivery!</p></li>\\n\\t<li><h2>Customer Support</h2>\\n<p>You can count on us to always get back to you\\nwithin 1 business day.</p></li>\\n\\t<li><h2>Easy Payment Options</h2>\\n\\n<p>Spread the cost with easy monthly payments over\\n3, 6 or 12 months.</p></li>\\n</ul>\\n\\n</div>\\n</div>\\n\\n\\n\"}]', '[{\"answer\": \"Refurbished is not the same thing as used or second-hand. The sellers we partner with are held to rigorous quality guidelines that ensure every item we sell runs like new. The refurbishment process they adhere to includes meticulously cleaning, testing, and assessing every item, as well as replacing ageing parts with high-quality new components. Meanwhile, with second-hand or used items, you\'re left to the private seller\'s word as to their true condition, and with no guarantee or warranty.\\n\\n\", \"question\": \"What are refurbished devices?\"}, {\"answer\": \"The seller warranty is limited to defects and issues with parts and proper functioning of your tablet or phone. A big plus is that all phones and tablets sold on Zoiko Mobile are guaranteed to have at least 80% battery health at the time of purchase. The warranty doesn\'t cover accidental breakage or compatibility and software upgrade issues, so make sure you read up about the limits of older models and check your phone carrier\'s website for models they don\'t support.\\n\\n\", \"question\": \"What does the 6-month seller warranty cover?\"}, {\"answer\": \"Yes! This device is compatible with the latest software updates.\\n\\n\", \"question\": \"Will I be able to update the software on this phone?\"}, {\"answer\": \"Zoiko Mobile accepts Visa, MasterCard, Discover, and American Express. We also accept PayPal if offered by the seller. Zoiko Mobile does not accept payments via bank transfer, check, or cash.\", \"question\": \"Which payment methods are available?\"}]', '[{\"item\": \"<div class=\\\"test-included\\\">\\n\\nYour <strong>iPhone 13 - Unlocked-GSM </strong>will come in a secure and padded box, and will include the following FREE items:\\n<ul>\\n \\t<li>USB cable - For connecting to a computer and charging</li>\\n \\t<li>We will ensure your item is quality checked, cleaned and ready to use. All you need to do is put in your SIM card and give it a full charge.</li>\\n</ul>\\n</div>\"}]', '[\"40\", \"39\", \"37\", \"27\"]', NULL, 0.00, 0.00, 0.00, 0, 1, NULL, NULL, '2025-11-27 12:18:07', '2025-11-27 12:26:56');
INSERT INTO `products` (`id`, `product_category_id`, `product_type`, `image_url`, `images`, `plan_id`, `product_discount_type_id`, `name`, `slug`, `model_number`, `network`, `sku`, `description`, `variants`, `technical_specs`, `perks`, `faqs`, `whats_included`, `related_products`, `short_description`, `price_uk`, `price_usa`, `discount`, `featured`, `in_stock`, `warranty`, `condition_label`, `created_at`, `updated_at`) VALUES
(42, 1, 'physical', 'products/iphone-13-pro.jpg', '[\"products/iphone-13-pro-1.jpg\", \"products/iphone-13-pro-2.jpg\"]', NULL, NULL, 'iPhone 13 Pro', 'iphone-13-pro', 'A2483', 'GSM Unlocked', NULL, '<strong> Device Condition: A2-Excellent</strong>\n\n<strong>Model Number: A2483</strong>\n\n<strong>Lock Status: </strong>GSM Unlocked', '[{\"colors\": [\"Blue\", \"Gold\", \"Graphite\", \"Green\"], \"quality\": \"Premium Quality\", \"storages\": [\"128GB\", \"256GB\", \"512GB\"], \"starting_price\": \"551\", \"device_conditions\": [\"A2-Excellent\"]}]', '[{\"label\": null, \"value\": \"<div class=\\\"mobile-products-section\\\">\\n<h1>iPhone 13 Pro</h1>\\n<h2>Verified refurbished</h2>\\n<p><strong>Unlocked-GSM</strong></p>\\n<p>Certified Unboxed &amp; <strong>Refurbished </strong>devices are like new – are thoroughly tested, 100% functional before they go out for delivery, and restored to supper functional condition. You get what it says on the box or your money back. Shop refurbished devices online at discounted prices.</p>\\n\\n<div class=\\\"mobile-products-benefits\\\">\\n<ul>\\n \\t<li>Colour:   </li>\\n<li>Green</li>\\n</ul>\\n \\t<ul><li>Display:   </li>\\n\\t<li> 6.1‑inch OLED<i>display </i></li>\\n\\n</ul>\\n \\t<ul><li>Resolution:    </li>\\n<li> 2532 x 1170 pixels</li>\\n</ul>\\n \\t<ul><li>Storage: </li>\\n<li>512GB</li>\\n</ul>\\n \\t<ul><li> Memory: </li>\\n<li>6 GB RAM</li>\\n\\n</ul>\\n \\t<ul><li>Model:  </li>\\n<li>iPhone 13 Pro</li>\\n\\n</ul>\\n \\t<ul><li>Rear Camera:</li>\\n<li>12MP <i>camera</i></li></ul>\\n \\t<ul><li>Front Camera: </li>\\n<li>12MP</li>\\n</ul>\\n \\t<ul><li>Processor: </li>\\n<li>A15 Bionic chip</li>\\n</ul>\\n \\t<ul><li>OS: </li>\\n<li>iOS 15</li>\\n</ul>\\n \\t<ul><li>Battery: </li>\\n<li>Rechargeable Li-Ion 3095 mAh</li>\\n</ul>\\n \\t<ul><li>Quick Charging: </li>\\n<li>YES</li>\\n</ul>\\n \\t<ul><li>Network: </li>\\n<li>5G</li>\\n</ul>\\n \\t<ul><li>SIM Type:</li>\\n<li>Dual eSIM</li>\\n</ul>\\n \\t<ul><li> Hybrid SIM Slot: </li><li> No</li></ul>\\n \\t<ul><li>Product type: </li><li>Refurbished</li></ul>\\n\\n\\n<p>Refurbished phones are not guaranteed to maintain their waterproof seal!</p>\\n\\n\\n</div>\\n</div>\\n\\n\"}]', '[{\"title\": null, \"description\": \"<div class=\\\"warranty-services-container\\\">\\n<h3>Included Services</h3>\\n<div class=\\\"warranty-services-container-2\\\">\\n<ul>\\n\\t<li><h2>6 months\' refurbisher warranty</h2>\\n<p>If your item develops a technical fault within the first\\nyear, we\'ll repair or replace it.</p></li>\\n\\t<li><h2>30 days to change your mind</h2>\\n<p>Return your item for any reason within the first 30 days\\nof receiving it. Simple as that!</p></li>\\n\\t<li><h2>Free standard delivery</h2>\\n<p>Fast, free delivery!</p></li>\\n\\t<li><h2>Customer Support</h2>\\n<p>You can count on us to always get back to you\\nwithin 1 business day.</p></li>\\n\\t<li><h2>Easy Payment Options</h2>\\n\\n<p>Spread the cost with easy monthly payments over\\n3, 6 or 12 months.</p></li>\\n</ul>\\n\\n</div>\\n</div>\\n\\n\\n\\n\\n\\n\\n\\n\"}]', '[{\"answer\": \"Refurbished is not the same thing as used or second-hand. The sellers we partner with are held to rigorous quality guidelines that ensure every item we sell runs like new. The refurbishment process they adhere to includes meticulously cleaning, testing, and assessing every item, as well as replacing ageing parts with high-quality new components. Meanwhile, with second-hand or used items, you\'re left to the private seller\'s word as to their true condition, and with no guarantee or warranty.\\n\\n\", \"question\": \"What are refurbished devices?\"}, {\"answer\": \"The seller warranty is limited to defects and issues with parts and proper functioning of your tablet or phone. A big plus is that all phones and tablets sold on Zoiko Mobile are guaranteed to have at least 80% battery health at the time of purchase. The warranty doesn\'t cover accidental breakage or compatibility and software upgrade issues, so make sure you read up about the limits of older models and check your phone carrier\'s website for models they don\'t support.\\n\\n\", \"question\": \"What does the 6-month seller warranty cover?\"}, {\"answer\": \"Yes! This device is compatible with the latest software updates.\\n\\n\", \"question\": \"Will I be able to update the software on this phone?\"}, {\"answer\": \"Zoiko Mobile accepts Visa, MasterCard, Discover, and American Express. We also accept PayPal if offered by the seller. Zoiko Mobile does not accept payments via bank transfer, check, or cash.\", \"question\": \"Which payment methods are available?\"}]', '[{\"item\": \"<div class=\\\"test-included\\\">\\n\\nYour <strong>iPhone 13 Pro - Unlocked-GSM </strong>will come in a secure and padded box, and will include the following FREE items:\\n<ul>\\n \\t<li>USB cable - For connecting to a computer and charging</li>\\n \\t<li>We will ensure your item is quality checked, cleaned and ready to use. All you need to do is put in your SIM card and give it a full charge.</li>\\n</ul>\\n</div>\"}]', '[\"29\", \"32\", \"35\", \"41\"]', NULL, 0.00, 0.00, 0.00, 0, 1, NULL, NULL, '2025-11-27 12:32:32', '2025-11-27 12:40:39');

-- --------------------------------------------------------

--
-- Table structure for table `product_attributes`
--

CREATE TABLE `product_attributes` (
  `id` bigint UNSIGNED NOT NULL,
  `product_id` int DEFAULT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `unit` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `product_categories`
--

CREATE TABLE `product_categories` (
  `id` int UNSIGNED NOT NULL,
  `parent_id` int UNSIGNED DEFAULT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `product_categories`
--

INSERT INTO `product_categories` (`id`, `parent_id`, `name`, `slug`, `created_at`, `updated_at`) VALUES
(1, NULL, 'Refurbished Smartphones', NULL, '2025-05-28 07:22:08', '2025-11-13 12:59:26');

-- --------------------------------------------------------

--
-- Table structure for table `reset_code_passwords`
--

CREATE TABLE `reset_code_passwords` (
  `id` bigint UNSIGNED NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `code` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `reset_code_passwords`
--

INSERT INTO `reset_code_passwords` (`id`, `email`, `code`, `created_at`, `updated_at`) VALUES
(7, 'user@example.com', '209686', '2025-10-28 05:12:49', '2025-10-28 05:12:49'),
(62, 'anowar1.euronox@gmail.com', '941348', '2025-10-31 07:52:30', '2025-10-31 07:52:30'),
(66, 'kallol@euronoxxgroup.com', '550491', '2025-10-31 09:03:34', '2025-10-31 09:03:34'),
(74, 'anowar.vista@gmail.com', '369868', '2025-10-31 13:33:46', '2025-10-31 13:33:46'),
(75, 'skm888@abc.com', '385106', '2025-11-07 03:53:52', '2025-11-07 03:53:52');

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `guard_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'web',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
(1, 'admin', 'web', '2025-05-27 03:56:50', '2025-05-27 03:56:50'),
(2, 'customer', 'web', '2025-05-27 03:56:50', '2025-05-27 03:56:50'),
(3, 'subscriber', 'web', '2025-05-27 03:56:50', '2025-05-27 03:56:50'),
(4, 'moderator', 'web', '2025-06-30 06:27:55', '2025-06-30 06:27:55');

-- --------------------------------------------------------

--
-- Table structure for table `role_has_permissions`
--

CREATE TABLE `role_has_permissions` (
  `permission_id` bigint UNSIGNED NOT NULL,
  `role_id` bigint UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `role_has_permissions`
--

INSERT INTO `role_has_permissions` (`permission_id`, `role_id`) VALUES
(1, 1),
(2, 1),
(3, 1),
(4, 1),
(6, 1),
(5, 4);

-- --------------------------------------------------------

--
-- Table structure for table `states`
--

CREATE TABLE `states` (
  `id` int UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `country_id` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `states`
--

INSERT INTO `states` (`id`, `name`, `country_id`, `created_at`, `updated_at`) VALUES
(1, 'West Bengal', 1, '2025-05-28 05:29:51', '2025-05-28 05:29:51'),
(2, 'Himachal P', 1, '2025-05-28 05:30:52', '2025-05-28 05:33:38'),
(4, 'Albania', 5, '2025-06-02 05:15:16', '2025-06-02 05:15:16'),
(5, 'Punjab', 1, '2025-06-09 00:38:45', '2025-06-09 00:38:45'),
(6, 'Hariyana', 1, '2025-06-17 07:56:50', '2025-06-17 07:56:50'),
(7, 'Maharastra', 1, '2025-06-17 07:57:28', '2025-06-17 07:57:28'),
(8, 'Colorodo', 5, '2025-06-17 07:58:03', '2025-06-17 07:58:03'),
(9, 'Uttar Pradesh', 1, '2025-07-13 23:52:12', '2025-07-13 23:52:12'),
(10, 'Alaska', 5, '2025-07-13 23:53:39', '2025-07-13 23:53:39'),
(11, 'test state', 1, '2025-08-19 11:20:54', '2025-08-19 11:20:54');

-- --------------------------------------------------------

--
-- Table structure for table `student_discount_forms`
--

CREATE TABLE `student_discount_forms` (
  `id` bigint UNSIGNED NOT NULL,
  `fname` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `countrycode` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `statusproof` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `school` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `yos` date NOT NULL,
  `keepnumber` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `plan` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cat` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `concent` tinyint(1) NOT NULL DEFAULT '0',
  `terms` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `student_discount_forms`
--

INSERT INTO `student_discount_forms` (`id`, `fname`, `email`, `countrycode`, `phone`, `statusproof`, `school`, `yos`, `keepnumber`, `plan`, `cat`, `concent`, `terms`, `created_at`, `updated_at`) VALUES
(8, 'Sumon Anowar hh', 'anowkar.euronox@gmail.com', '+1', '08798765456', 'student_ids/xmOegG0yejl2EZIDlv8TqBxY4iBQbNdrzexEZOu1.png', 'Techno', '2025-10-31', 'yes', 'prepaid', 'essential', 1, 1, '2025-11-14 10:35:03', '2025-11-14 10:35:03'),
(9, 'Anowar Sadat', 'anowar.euronox@gmail.com', '+1', '878798767888', 'student_ids/KYpWf1xJOEW6vV7feKsWGYL59EqX0P3MGnD7qUC3.png', 'Techno', '2025-11-02', 'yes', 'business-plans', 'zoiko-business-advanced', 1, 1, '2025-11-14 11:53:13', '2025-11-14 11:53:13'),
(10, 'Anowar Sadat hh', 'anowar.euronox@gmail.com', '+1', '878798767888', 'student_ids/4ZEqCZzYJvJACbzn31Y3Ijk4oSqn6D3YyiUelL8o.png', 'Techno', '2025-11-01', 'yes', 'business-plans', 'zoiko-business-starter', 1, 1, '2025-11-14 12:05:02', '2025-11-14 12:05:02'),
(11, 'Sumon Anowar SAdat', 'anowar.euronox@gmail.com', '+1', '08798765456', 'student_ids/iw3BSyCqaqU9anF9obv3Xo5KGsYTbW3s9yJ39OVn.png', 'Techno', '2025-11-02', 'no', 'business-plans', 'zoiko-business-advanced', 1, 1, '2025-11-14 12:13:55', '2025-11-14 12:13:55');

-- --------------------------------------------------------

--
-- Table structure for table `subscribers`
--

CREATE TABLE `subscribers` (
  `id` bigint UNSIGNED NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `subscribers`
--

INSERT INTO `subscribers` (`id`, `email`, `created_at`, `updated_at`) VALUES
(1, 'anowar@zoikogroup.com', '2025-11-17 04:27:55', '2025-11-17 04:27:55'),
(2, 'anowar.euronox@gmail.com', '2025-11-27 06:56:56', '2025-11-27 06:56:56');

-- --------------------------------------------------------

--
-- Table structure for table `switch_saves`
--

CREATE TABLE `switch_saves` (
  `id` bigint UNSIGNED NOT NULL,
  `fname` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `msisdn` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `simno` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `plan` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cat` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ospno` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `osppass` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `addr1` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `addr2` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `city` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `state` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `zip` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `concent` tinyint(1) NOT NULL DEFAULT '0',
  `terms` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `test`
--

CREATE TABLE `test` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `score` int NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint UNSIGNED NOT NULL,
  `subscriber_id` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_type` enum('super_admin','admin','customer','subscriber') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'customer',
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` tinyint NOT NULL DEFAULT '1',
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `subscriber_id`, `user_type`, `name`, `email`, `email_verified_at`, `password`, `status`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, NULL, 'customer', 'Super Admin', 'anowar.euronox@gmail.com', NULL, '$2y$12$7K/ldVR/0e1YivLLXwzbwOHTf8dlWzWVNlPf6FQrLu6KVpBw5eg6e', 1, 'b1AgfjPC2OBQnamtJjKedkoaNcUv1TY2nejhaLXJP3aTS4AJ7mn8eEGMRDv2', '2025-05-27 03:56:59', '2025-10-31 08:16:33'),
(57, NULL, 'customer', 'kanchan', 'meshramkanchan1978.km@gmail.com', NULL, '$2y$12$pKzW3m9bHi3GL/96.h5swuenz/C3hZhcOOgnkdw7wsyB4ODk6FdbK', 1, NULL, '2025-10-30 14:51:28', '2025-10-30 14:51:28'),
(77, NULL, 'customer', 'noxxfusion', 'noxxfusion@gmail.com', '2025-11-01 17:44:02', '$2y$12$QQGXQDFDDZSxlOlYS0MVJ./UcdPhxzsW96cRXiiAfjVKJ1.MDCgaC', 1, NULL, '2025-11-01 17:24:07', '2025-11-01 17:44:02'),
(79, NULL, 'customer', 'GoLite Mobile Inc.', 'info@golitemobile.com', '2025-11-06 14:47:59', '$2y$12$0IV5MSUXTAGfRSdg4VWHCOpMEA3YiV9nUZrEZTVnrdRUShdRVOgvi', 1, NULL, '2025-11-06 14:47:30', '2025-11-06 14:47:59');

-- --------------------------------------------------------

--
-- Table structure for table `user_addresses`
--

CREATE TABLE `user_addresses` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `street` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `zip_code` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `city` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `state` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `country` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user_profiles`
--

CREATE TABLE `user_profiles` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `first_name` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `last_name` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nickname` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `locale` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'en',
  `phone` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `city` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `state` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `country` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `postal_code` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `avatar` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `animal_partnerships`
--
ALTER TABLE `animal_partnerships`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `animal_worker_registrations`
--
ALTER TABLE `animal_worker_registrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `become_affiliate_forms`
--
ALTER TABLE `become_affiliate_forms`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `become_retailer_forms`
--
ALTER TABLE `become_retailer_forms`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `black_friday_form_submissions`
--
ALTER TABLE `black_friday_form_submissions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `bqorders`
--
ALTER TABLE `bqorders`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `carts`
--
ALTER TABLE `carts`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `carts_user_id_unique` (`user_id`);

--
-- Indexes for table `cart_items`
--
ALTER TABLE `cart_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `cart_items_cart_id_foreign` (`cart_id`),
  ADD KEY `cart_items_product_id_foreign` (`product_id`);

--
-- Indexes for table `cities`
--
ALTER TABLE `cities`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `contacts`
--
ALTER TABLE `contacts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `countries`
--
ALTER TABLE `countries`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `countries_name_unique` (`name`);

--
-- Indexes for table `coupons`
--
ALTER TABLE `coupons`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `coupons_slug_unique` (`slug`),
  ADD KEY `coupons_user_id_foreign` (`user_id`);

--
-- Indexes for table `currencies`
--
ALTER TABLE `currencies`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `currencies_name_unique` (`name`),
  ADD KEY `currencies_country_id_foreign` (`country_id`);

--
-- Indexes for table `customer_cards`
--
ALTER TABLE `customer_cards`
  ADD PRIMARY KEY (`id`),
  ADD KEY `customer_cards_user_id_foreign` (`user_id`);

--
-- Indexes for table `discount_types`
--
ALTER TABLE `discount_types`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `discount_types_name_unique` (`name`);

--
-- Indexes for table `email_templates`
--
ALTER TABLE `email_templates`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `faqs`
--
ALTER TABLE `faqs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `faqs_product_id_foreign` (`product_id`),
  ADD KEY `faqs_page_id_foreign` (`page_id`);

--
-- Indexes for table `menus`
--
ALTER TABLE `menus`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `menus_name_unique` (`name`);

--
-- Indexes for table `menu_items`
--
ALTER TABLE `menu_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `menu_items_menu_id_foreign` (`menu_id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `military_discount_forms`
--
ALTER TABLE `military_discount_forms`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`model_id`,`model_type`),
  ADD KEY `model_has_permissions_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indexes for table `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD PRIMARY KEY (`role_id`,`model_id`,`model_type`),
  ADD KEY `model_has_roles_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indexes for table `oauth_access_tokens`
--
ALTER TABLE `oauth_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD KEY `oauth_access_tokens_user_id_index` (`user_id`);

--
-- Indexes for table `oauth_auth_codes`
--
ALTER TABLE `oauth_auth_codes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `oauth_auth_codes_user_id_index` (`user_id`);

--
-- Indexes for table `oauth_clients`
--
ALTER TABLE `oauth_clients`
  ADD PRIMARY KEY (`id`),
  ADD KEY `oauth_clients_user_id_index` (`user_id`);

--
-- Indexes for table `oauth_personal_access_clients`
--
ALTER TABLE `oauth_personal_access_clients`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `oauth_refresh_tokens`
--
ALTER TABLE `oauth_refresh_tokens`
  ADD PRIMARY KEY (`id`),
  ADD KEY `oauth_refresh_tokens_access_token_id_index` (`access_token_id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `orders_user_id_foreign` (`user_id`),
  ADD KEY `orders_currency_id_foreign` (`currency_id`),
  ADD KEY `orders_billing_address_id_foreign` (`billing_address_id`),
  ADD KEY `orders_shipping_address_id_foreign` (`shipping_address_id`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_items_order_id_foreign` (`order_id`);

--
-- Indexes for table `pages`
--
ALTER TABLE `pages`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `pages_title_unique` (`title`);

--
-- Indexes for table `partner_with_us_forms`
--
ALTER TABLE `partner_with_us_forms`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_resets`
--
ALTER TABLE `password_resets`
  ADD KEY `password_resets_email_index` (`email`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `permissions_name_guard_name_unique` (`name`,`guard_name`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Indexes for table `plans`
--
ALTER TABLE `plans`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `plans_slug_unique` (`slug`),
  ADD KEY `plans_plan_type_id_foreign` (`plan_type_id`);

--
-- Indexes for table `plan_types`
--
ALTER TABLE `plan_types`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `plan_types_slug_unique` (`slug`);

--
-- Indexes for table `postal_service_workers`
--
ALTER TABLE `postal_service_workers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `products_name_unique` (`name`),
  ADD UNIQUE KEY `products_slug_unique` (`slug`),
  ADD KEY `products_product_category_id_foreign` (`product_category_id`),
  ADD KEY `products_plan_id_foreign` (`plan_id`);

--
-- Indexes for table `product_attributes`
--
ALTER TABLE `product_attributes`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `product_categories`
--
ALTER TABLE `product_categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `product_categories_slug_unique` (`slug`);

--
-- Indexes for table `reset_code_passwords`
--
ALTER TABLE `reset_code_passwords`
  ADD PRIMARY KEY (`id`),
  ADD KEY `reset_code_passwords_email_index` (`email`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `roles_name_guard_name_unique` (`name`,`guard_name`);

--
-- Indexes for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`role_id`),
  ADD KEY `role_has_permissions_role_id_foreign` (`role_id`);

--
-- Indexes for table `states`
--
ALTER TABLE `states`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `student_discount_forms`
--
ALTER TABLE `student_discount_forms`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `subscribers`
--
ALTER TABLE `subscribers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `subscribers_email_unique` (`email`);

--
-- Indexes for table `switch_saves`
--
ALTER TABLE `switch_saves`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `test`
--
ALTER TABLE `test`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- Indexes for table `user_addresses`
--
ALTER TABLE `user_addresses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_addresses_user_id_foreign` (`user_id`);

--
-- Indexes for table `user_profiles`
--
ALTER TABLE `user_profiles`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_profiles_user_id_foreign` (`user_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `animal_partnerships`
--
ALTER TABLE `animal_partnerships`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `animal_worker_registrations`
--
ALTER TABLE `animal_worker_registrations`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `become_affiliate_forms`
--
ALTER TABLE `become_affiliate_forms`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `become_retailer_forms`
--
ALTER TABLE `become_retailer_forms`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `black_friday_form_submissions`
--
ALTER TABLE `black_friday_form_submissions`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `bqorders`
--
ALTER TABLE `bqorders`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- AUTO_INCREMENT for table `carts`
--
ALTER TABLE `carts`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `cart_items`
--
ALTER TABLE `cart_items`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT for table `cities`
--
ALTER TABLE `cities`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `contacts`
--
ALTER TABLE `contacts`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=39;

--
-- AUTO_INCREMENT for table `countries`
--
ALTER TABLE `countries`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `coupons`
--
ALTER TABLE `coupons`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `currencies`
--
ALTER TABLE `currencies`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `customer_cards`
--
ALTER TABLE `customer_cards`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `discount_types`
--
ALTER TABLE `discount_types`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `email_templates`
--
ALTER TABLE `email_templates`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `faqs`
--
ALTER TABLE `faqs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `menus`
--
ALTER TABLE `menus`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `menu_items`
--
ALTER TABLE `menu_items`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=83;

--
-- AUTO_INCREMENT for table `military_discount_forms`
--
ALTER TABLE `military_discount_forms`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `oauth_clients`
--
ALTER TABLE `oauth_clients`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `oauth_personal_access_clients`
--
ALTER TABLE `oauth_personal_access_clients`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `pages`
--
ALTER TABLE `pages`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `partner_with_us_forms`
--
ALTER TABLE `partner_with_us_forms`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `plans`
--
ALTER TABLE `plans`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `plan_types`
--
ALTER TABLE `plan_types`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `postal_service_workers`
--
ALTER TABLE `postal_service_workers`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=43;

--
-- AUTO_INCREMENT for table `product_attributes`
--
ALTER TABLE `product_attributes`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `product_categories`
--
ALTER TABLE `product_categories`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `reset_code_passwords`
--
ALTER TABLE `reset_code_passwords`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=76;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `states`
--
ALTER TABLE `states`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `student_discount_forms`
--
ALTER TABLE `student_discount_forms`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `subscribers`
--
ALTER TABLE `subscribers`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `switch_saves`
--
ALTER TABLE `switch_saves`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `test`
--
ALTER TABLE `test`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=80;

--
-- AUTO_INCREMENT for table `user_addresses`
--
ALTER TABLE `user_addresses`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `user_profiles`
--
ALTER TABLE `user_profiles`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `cart_items`
--
ALTER TABLE `cart_items`
  ADD CONSTRAINT `cart_items_cart_id_foreign` FOREIGN KEY (`cart_id`) REFERENCES `carts` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `cart_items_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `coupons`
--
ALTER TABLE `coupons`
  ADD CONSTRAINT `coupons_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `currencies`
--
ALTER TABLE `currencies`
  ADD CONSTRAINT `currencies_country_id_foreign` FOREIGN KEY (`country_id`) REFERENCES `countries` (`id`);

--
-- Constraints for table `customer_cards`
--
ALTER TABLE `customer_cards`
  ADD CONSTRAINT `customer_cards_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `faqs`
--
ALTER TABLE `faqs`
  ADD CONSTRAINT `faqs_page_id_foreign` FOREIGN KEY (`page_id`) REFERENCES `pages` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `faqs_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `menu_items`
--
ALTER TABLE `menu_items`
  ADD CONSTRAINT `menu_items_menu_id_foreign` FOREIGN KEY (`menu_id`) REFERENCES `menus` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD CONSTRAINT `model_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD CONSTRAINT `model_has_roles_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_billing_address_id_foreign` FOREIGN KEY (`billing_address_id`) REFERENCES `user_addresses` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `orders_currency_id_foreign` FOREIGN KEY (`currency_id`) REFERENCES `currencies` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `orders_shipping_address_id_foreign` FOREIGN KEY (`shipping_address_id`) REFERENCES `user_addresses` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `orders_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `plans`
--
ALTER TABLE `plans`
  ADD CONSTRAINT `plans_plan_type_id_foreign` FOREIGN KEY (`plan_type_id`) REFERENCES `plan_types` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_plan_id_foreign` FOREIGN KEY (`plan_id`) REFERENCES `plans` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `products_product_category_id_foreign` FOREIGN KEY (`product_category_id`) REFERENCES `product_categories` (`id`);

--
-- Constraints for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD CONSTRAINT `role_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `role_has_permissions_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `user_addresses`
--
ALTER TABLE `user_addresses`
  ADD CONSTRAINT `user_addresses_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `user_profiles`
--
ALTER TABLE `user_profiles`
  ADD CONSTRAINT `user_profiles_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
