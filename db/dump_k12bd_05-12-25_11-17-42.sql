# ************************************************************
# Sequel Ace SQL dump
# Version 20095
#
# https://sequel-ace.com/
# https://github.com/Sequel-Ace/Sequel-Ace
#
# Host: localhost (MySQL 5.7.33-0ubuntu0.16.04.1)
# Database: k12bd
# Generation Time: 2025-12-05 14:17:42 +0000
# ************************************************************


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
SET NAMES utf8mb4;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE='NO_AUTO_VALUE_ON_ZERO', SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


# Dump of table AnonymousUser
# ------------------------------------------------------------

CREATE TABLE `AnonymousUser` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `emailAddress` varchar(256) DEFAULT NULL,
  `name` varchar(256) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table Answer
# ------------------------------------------------------------

CREATE TABLE `Answer` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `question_id` bigint(20) NOT NULL,
  `qualification` float DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FK:Answer-Question` (`question_id`),
  CONSTRAINT `FK:Answer-Question` FOREIGN KEY (`question_id`) REFERENCES `Question` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table AnswerChoice
# ------------------------------------------------------------

CREATE TABLE `AnswerChoice` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `question_id` bigint(20) DEFAULT NULL,
  `text` varchar(255) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FK:AnswerChoice-MultipleChoiceQuestion` (`question_id`),
  CONSTRAINT `FK:AnswerChoice-MultipleChoiceQuestion` FOREIGN KEY (`question_id`) REFERENCES `MultipleChoiceQuestion` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table Comment
# ------------------------------------------------------------

CREATE TABLE `Comment` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `postedDate` datetime DEFAULT NULL,
  `publishedDate` datetime DEFAULT NULL,
  `text` longtext,
  `author_id` int(11) DEFAULT NULL,
  `container_forId` bigint(20) DEFAULT NULL,
  `container_forType` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FK9BDE863FF7E498BF` (`container_forId`,`container_forType`),
  KEY `FK9BDE863F4D4C4EBA` (`author_id`),
  CONSTRAINT `FK9BDE863F4D4C4EBA` FOREIGN KEY (`author_id`) REFERENCES `User` (`id`),
  CONSTRAINT `FK9BDE863FF7E498BF` FOREIGN KEY (`container_forId`, `container_forType`) REFERENCES `Comments` (`forId`, `forType`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table Comments
# ------------------------------------------------------------

CREATE TABLE `Comments` (
  `forId` bigint(20) NOT NULL,
  `forType` varchar(255) NOT NULL,
  `active` bit(1) NOT NULL,
  `showComments` bit(1) NOT NULL,
  PRIMARY KEY (`forId`,`forType`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table Comments_Comment
# ------------------------------------------------------------

CREATE TABLE `Comments_Comment` (
  `Comments_forId` bigint(20) NOT NULL,
  `Comments_forType` varchar(255) NOT NULL,
  `comments_id` bigint(20) NOT NULL,
  UNIQUE KEY `comments_id` (`comments_id`),
  KEY `FK30571B14DCB54705` (`comments_id`),
  KEY `FK30571B142B2A7665` (`Comments_forId`,`Comments_forType`),
  CONSTRAINT `FK30571B142B2A7665` FOREIGN KEY (`Comments_forId`, `Comments_forType`) REFERENCES `Comments` (`forId`, `forType`),
  CONSTRAINT `FK30571B14DCB54706` FOREIGN KEY (`comments_id`) REFERENCES `Comment` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table ContactForm
# ------------------------------------------------------------

CREATE TABLE `ContactForm` (
  `description` varchar(255) DEFAULT NULL,
  `destinationEmail` varchar(255) DEFAULT NULL,
  `title` varchar(255) DEFAULT NULL,
  `id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FK65D33CE4990B03C9` (`id`),
  CONSTRAINT `FK65D33CE4990B03C9` FOREIGN KEY (`id`) REFERENCES `Resource` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table Content
# ------------------------------------------------------------

CREATE TABLE `Content` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(50) DEFAULT NULL,
  `description` varchar(5000) NOT NULL,
  `unit_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FK:Content-Unit` (`unit_id`),
  CONSTRAINT `FK:Content-Unit` FOREIGN KEY (`unit_id`) REFERENCES `Unit` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table DeliveryData
# ------------------------------------------------------------

CREATE TABLE `DeliveryData` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `observations` longtext,
  `file_id` bigint(20) DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL,
  `anonymousUser_id` bigint(20) DEFAULT NULL,
  `deliveredAt` datetime DEFAULT NULL,
  `feedbackSent` bit(1) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FK3269B9DE7DE009A6` (`file_id`),
  KEY `FK3269B9DEEC935C7A` (`user_id`),
  KEY `FK:AnonymousUser-DeliveryData` (`anonymousUser_id`),
  CONSTRAINT `FK3269B9DE7DE009A6` FOREIGN KEY (`file_id`) REFERENCES `EmbeddedFile` (`id`),
  CONSTRAINT `FK3269B9DEEC935C7A` FOREIGN KEY (`user_id`) REFERENCES `User` (`id`),
  CONSTRAINT `FK:AnonymousUser-DeliveryData` FOREIGN KEY (`anonymousUser_id`) REFERENCES `AnonymousUser` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='InnoDB free: 9216 kB; (`file_id`) REFER `k12bd/EmbeddedFile`';



# Dump of table DocRequest
# ------------------------------------------------------------

CREATE TABLE `DocRequest` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `owner_id` int(11) NOT NULL,
  `site_id` int(11) NOT NULL,
  `docRequestType_id` bigint(20) NOT NULL,
  `documentComment` varchar(1024) DEFAULT NULL,
  `requestDate` datetime DEFAULT NULL,
  `requestState` varchar(255) NOT NULL,
  `commentToUser` varchar(1024) DEFAULT NULL,
  `lastChangedBy_id` int(11) DEFAULT NULL,
  `lastChangeDate` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FK:User-DocRequest#Owner` (`owner_id`),
  KEY `FK:User-DocRequest#LastChange` (`lastChangedBy_id`),
  KEY `FK:Site-DocRequest#Site` (`site_id`),
  KEY `FK:DocRequest-DocRequestType` (`docRequestType_id`),
  CONSTRAINT `FK:DocRequest-DocRequestType` FOREIGN KEY (`docRequestType_id`) REFERENCES `DocRequestType` (`id`) ON UPDATE CASCADE,
  CONSTRAINT `FK:Site-DocRequest#Site` FOREIGN KEY (`site_id`) REFERENCES `Site` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `FK:User-DocRequest#LastChange` FOREIGN KEY (`lastChangedBy_id`) REFERENCES `User` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `FK:User-DocRequest#Owner` FOREIGN KEY (`owner_id`) REFERENCES `User` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table DocRequestActivation
# ------------------------------------------------------------

CREATE TABLE `DocRequestActivation` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `supporter_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FK:DocRequestActivation-Supporter` (`supporter_id`),
  CONSTRAINT `FK:DocRequestActivation-Supporter` FOREIGN KEY (`supporter_id`) REFERENCES `Supporter` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table DocRequestPermission
# ------------------------------------------------------------

CREATE TABLE `DocRequestPermission` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) DEFAULT NULL,
  `site_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `OneForUserPerSiteIndex` (`user_id`,`site_id`),
  KEY `FK:Site-DocRequestPermission` (`site_id`),
  CONSTRAINT `FK:Site-DocRequestPermission` FOREIGN KEY (`site_id`) REFERENCES `Site` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `FK:User-DocRequestPermission` FOREIGN KEY (`user_id`) REFERENCES `User` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table DocRequestType
# ------------------------------------------------------------

CREATE TABLE `DocRequestType` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `supporter_id` int(11) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `active` bit(1) NOT NULL DEFAULT b'1',
  PRIMARY KEY (`id`),
  UNIQUE KEY `NoRepeatedDocRequestTypesForSitesIndex` (`name`,`supporter_id`),
  KEY `FK:Supporter-DocumentType` (`supporter_id`),
  CONSTRAINT `FK:Supporter-DocumentType` FOREIGN KEY (`supporter_id`) REFERENCES `Supporter` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table Document
# ------------------------------------------------------------

CREATE TABLE `Document` (
  `id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FK3737353B990B03C9` (`id`),
  CONSTRAINT `FK3737353B990B03C9` FOREIGN KEY (`id`) REFERENCES `Resource` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table EmbeddedFile
# ------------------------------------------------------------

CREATE TABLE `EmbeddedFile` (
  `fileId` bigint(20) NOT NULL,
  `id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FK6B3F83461E59B873` (`id`),
  CONSTRAINT `FK6B3F83461E59B873` FOREIGN KEY (`id`) REFERENCES `EmbeddedResource` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table EmbeddedResource
# ------------------------------------------------------------

CREATE TABLE `EmbeddedResource` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `embeddedResourceIndex` int(11) DEFAULT NULL,
  `size` bigint(20) NOT NULL,
  `embeddedResourceContainer_id` bigint(20) DEFAULT NULL,
  `resource_id` bigint(20) NOT NULL,
  `site_id` int(11) NOT NULL,
  `type_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FK54B5CD8AC3ADE3A` (`embeddedResourceContainer_id`),
  KEY `FK54B5CD87282DAFA` (`site_id`),
  KEY `FK54B5CD885B322F2` (`type_id`),
  KEY `FK54B5CD8E2A0819A` (`resource_id`),
  CONSTRAINT `FK54B5CD87282DAFA` FOREIGN KEY (`site_id`) REFERENCES `Site` (`id`),
  CONSTRAINT `FK54B5CD885B322F2` FOREIGN KEY (`type_id`) REFERENCES `EmbeddedResourceType` (`id`),
  CONSTRAINT `FK54B5CD8AC3ADE3A` FOREIGN KEY (`embeddedResourceContainer_id`) REFERENCES `EmbeddedResourceContainer` (`id`),
  CONSTRAINT `FK54B5CD8E2A0819A` FOREIGN KEY (`resource_id`) REFERENCES `Resource` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table EmbeddedResourceContainer
# ------------------------------------------------------------

CREATE TABLE `EmbeddedResourceContainer` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table EmbeddedResourceType
# ------------------------------------------------------------

CREATE TABLE `EmbeddedResourceType` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) DEFAULT NULL,
  `version` smallint(6) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`,`version`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table ExtensionHeader
# ------------------------------------------------------------

CREATE TABLE `ExtensionHeader` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `extension` varchar(255) NOT NULL,
  `name` varchar(30) NOT NULL,
  `version` smallint(6) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `extension` (`extension`,`name`,`version`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table File
# ------------------------------------------------------------

CREATE TABLE `File` (
  `id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FK21699C990B03C9` (`id`),
  CONSTRAINT `FK21699C990B03C9` FOREIGN KEY (`id`) REFERENCES `Resource` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table Folder
# ------------------------------------------------------------

CREATE TABLE `Folder` (
  `id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FK7DC2088E990B03C9` (`id`),
  CONSTRAINT `FK7DC2088E990B03C9` FOREIGN KEY (`id`) REFERENCES `Resource` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table FormBox
# ------------------------------------------------------------

CREATE TABLE `FormBox` (
  `instructions` longtext NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `allowAnonymousDeliveries` bit(1) NOT NULL,
  `id` bigint(20) NOT NULL,
  `file_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FK3AD72A477DE009A6` (`file_id`),
  KEY `FK3AD72A47990B03C9` (`id`),
  CONSTRAINT `FK3AD72A477DE009A6` FOREIGN KEY (`file_id`) REFERENCES `EmbeddedFile` (`id`),
  CONSTRAINT `FK3AD72A47990B03C9` FOREIGN KEY (`id`) REFERENCES `Resource` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table FormBoxData
# ------------------------------------------------------------

CREATE TABLE `FormBoxData` (
  `formbox_id` bigint(20) NOT NULL,
  `deliveries_id` bigint(20) NOT NULL,
  UNIQUE KEY `deliveries_id` (`deliveries_id`),
  KEY `FK4B3B129127F352BB` (`formbox_id`),
  KEY `FK4B3B129161A444C5` (`deliveries_id`),
  CONSTRAINT `FK4B3B129127F352BB` FOREIGN KEY (`formbox_id`) REFERENCES `FormBox` (`id`),
  CONSTRAINT `FK4B3B129161A444C5` FOREIGN KEY (`deliveries_id`) REFERENCES `DeliveryData` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table GeneratedAsset
# ------------------------------------------------------------

CREATE TABLE `GeneratedAsset` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `defaultAsset` varchar(255) DEFAULT NULL,
  `defaultAssetSource` varchar(255) DEFAULT NULL,
  `path` varchar(255) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `path` (`path`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table GenericProfile
# ------------------------------------------------------------

CREATE TABLE `GenericProfile` (
  `id` int(11) NOT NULL,
  `type` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  CONSTRAINT `FK:GenericProfile-Profile` FOREIGN KEY (`id`) REFERENCES `Profile` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table Grade
# ------------------------------------------------------------

CREATE TABLE `Grade` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table Grade_Subject
# ------------------------------------------------------------

CREATE TABLE `Grade_Subject` (
  `grades_id` int(11) NOT NULL,
  `subjects_id` int(11) NOT NULL,
  PRIMARY KEY (`grades_id`,`subjects_id`),
  KEY `FK:Grade_Subject-Subject` (`subjects_id`),
  CONSTRAINT `FK:Grade_Subject-Grade` FOREIGN KEY (`grades_id`) REFERENCES `Grade` (`id`),
  CONSTRAINT `FK:Grade_Subject-Subject` FOREIGN KEY (`subjects_id`) REFERENCES `Subject` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table Group
# ------------------------------------------------------------

CREATE TABLE `Group` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `joinPolicy` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `system` bit(1) NOT NULL,
  `site_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`,`site_id`),
  KEY `FK41E065F7282DAFA` (`site_id`),
  CONSTRAINT `FK41E065F7282DAFA` FOREIGN KEY (`site_id`) REFERENCES `Site` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table GroupAccessLevel
# ------------------------------------------------------------

CREATE TABLE `GroupAccessLevel` (
  `resourcePermission` bigint(20) NOT NULL,
  `accessLevel` int(11) DEFAULT NULL,
  `group` int(11) NOT NULL,
  PRIMARY KEY (`resourcePermission`,`group`),
  KEY `FK6BCF4A1BAD0BE5E` (`group`),
  KEY `FK6BCF4A15426E77A` (`resourcePermission`),
  CONSTRAINT `FK6BCF4A15426E77A` FOREIGN KEY (`resourcePermission`) REFERENCES `ResourcePermission` (`id`),
  CONSTRAINT `FK6BCF4A1BAD0BE5E` FOREIGN KEY (`group`) REFERENCES `Group` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table GroupOwners
# ------------------------------------------------------------

CREATE TABLE `GroupOwners` (
  `groups_id` int(11) NOT NULL,
  `users_id` int(11) NOT NULL,
  PRIMARY KEY (`groups_id`,`users_id`),
  UNIQUE KEY `groups_id` (`groups_id`,`users_id`),
  KEY `FK8A00D35F5C991F45` (`groups_id`),
  KEY `FK8A00D35FE584351D` (`users_id`),
  CONSTRAINT `FK8A00D35F5C991F45` FOREIGN KEY (`groups_id`) REFERENCES `Group` (`id`),
  CONSTRAINT `FK8A00D35FE584351D` FOREIGN KEY (`users_id`) REFERENCES `User` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table Group_User
# ------------------------------------------------------------

CREATE TABLE `Group_User` (
  `groups_id` int(11) NOT NULL,
  `users_id` int(11) NOT NULL,
  PRIMARY KEY (`groups_id`,`users_id`),
  UNIQUE KEY `groups_id` (`groups_id`,`users_id`),
  KEY `FKC33535CB5C991F45` (`groups_id`),
  KEY `FKC33535CBE584351D` (`users_id`),
  CONSTRAINT `FKC33535CB5C991F45` FOREIGN KEY (`groups_id`) REFERENCES `Group` (`id`),
  CONSTRAINT `FKC33535CBE584351D` FOREIGN KEY (`users_id`) REFERENCES `User` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table MainSite
# ------------------------------------------------------------

CREATE TABLE `MainSite` (
  `id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  CONSTRAINT `FK:MainSite-Site` FOREIGN KEY (`id`) REFERENCES `Site` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table Menu
# ------------------------------------------------------------

CREATE TABLE `Menu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table MenuItem
# ------------------------------------------------------------

CREATE TABLE `MenuItem` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `container` bit(1) NOT NULL,
  `externalURL` varchar(255) DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `resourceId` bigint(20) DEFAULT NULL,
  `sortOrder` smallint(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table MenuItem_MenuItem
# ------------------------------------------------------------

CREATE TABLE `MenuItem_MenuItem` (
  `MenuItem_id` bigint(20) NOT NULL,
  `menuItems_id` bigint(20) NOT NULL,
  UNIQUE KEY `menuItems_id` (`menuItems_id`),
  KEY `FK3EE2699F8F4E280B` (`menuItems_id`),
  KEY `FK3EE2699FFD2B1B3A` (`MenuItem_id`),
  CONSTRAINT `FK3EE2699F8F4E280B` FOREIGN KEY (`menuItems_id`) REFERENCES `MenuItem` (`id`),
  CONSTRAINT `FK3EE2699FFD2B1B3A` FOREIGN KEY (`MenuItem_id`) REFERENCES `MenuItem` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table Menu_MenuItem
# ------------------------------------------------------------

CREATE TABLE `Menu_MenuItem` (
  `Menu_id` bigint(20) NOT NULL,
  `menuItems_id` bigint(20) NOT NULL,
  UNIQUE KEY `menuItems_id` (`menuItems_id`),
  KEY `FK4B9287F22DFA03FA` (`Menu_id`),
  KEY `FK4B9287F28F4E280B` (`menuItems_id`),
  CONSTRAINT `FK4B9287F22DFA03FA` FOREIGN KEY (`Menu_id`) REFERENCES `Menu` (`id`),
  CONSTRAINT `FK4B9287F28F4E280B` FOREIGN KEY (`menuItems_id`) REFERENCES `MenuItem` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table Message
# ------------------------------------------------------------

CREATE TABLE `Message` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `body` varchar(4096) DEFAULT NULL,
  `sentAt` datetime DEFAULT NULL,
  `subject` varchar(255) NOT NULL,
  `from_id` int(11) NOT NULL,
  `replyOf_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FK9C2397E7D1EBB03B` (`from_id`),
  KEY `FK9C2397E73FAA2940` (`replyOf_id`),
  CONSTRAINT `FK9C2397E7D1EBB03B` FOREIGN KEY (`from_id`) REFERENCES `User` (`id`),
  CONSTRAINT `FK:Message_replyOf-Message` FOREIGN KEY (`replyOf_id`) REFERENCES `Message` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table MessageBox
# ------------------------------------------------------------

CREATE TABLE `MessageBox` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `owner_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `owner_id` (`owner_id`),
  KEY `FK120B1064587A0C92` (`owner_id`),
  CONSTRAINT `FK120B1064587A0C92` FOREIGN KEY (`owner_id`) REFERENCES `User` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table MessageBoxInbox
# ------------------------------------------------------------

CREATE TABLE `MessageBoxInbox` (
  `messagebox` bigint(20) NOT NULL,
  `readed` bit(1) DEFAULT NULL,
  `message` bigint(20) NOT NULL,
  PRIMARY KEY (`messagebox`,`message`),
  KEY `FK793BC0829875F96E` (`message`),
  KEY `FK793BC0828CFEB48` (`messagebox`),
  CONSTRAINT `FK793BC0828CFEB48` FOREIGN KEY (`messagebox`) REFERENCES `MessageBox` (`id`),
  CONSTRAINT `FK793BC0829875F96E` FOREIGN KEY (`message`) REFERENCES `Message` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table MessageBoxSentMessage
# ------------------------------------------------------------

CREATE TABLE `MessageBoxSentMessage` (
  `messagebox` bigint(20) NOT NULL,
  `sent_id` bigint(20) NOT NULL,
  UNIQUE KEY `sent_id` (`sent_id`),
  KEY `FKEF82BE4BD5955489` (`sent_id`),
  KEY `FKEF82BE4B8CFEB48` (`messagebox`),
  CONSTRAINT `FKEF82BE4B8CFEB48` FOREIGN KEY (`messagebox`) REFERENCES `MessageBox` (`id`),
  CONSTRAINT `FKEF82BE4BD5955489` FOREIGN KEY (`sent_id`) REFERENCES `Message` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table MessageDestinataries
# ------------------------------------------------------------

CREATE TABLE `MessageDestinataries` (
  `Message_id` bigint(20) NOT NULL,
  `destinataries_id` int(11) NOT NULL,
  PRIMARY KEY (`Message_id`,`destinataries_id`),
  KEY `FK573FFAE594A69119` (`destinataries_id`),
  KEY `FK573FFAE5FAC499BA` (`Message_id`),
  CONSTRAINT `FK573FFAE594A69119` FOREIGN KEY (`destinataries_id`) REFERENCES `User` (`id`),
  CONSTRAINT `FK573FFAE5FAC499BA` FOREIGN KEY (`Message_id`) REFERENCES `Message` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table MessageDestiny
# ------------------------------------------------------------

CREATE TABLE `MessageDestiny` (
  `message` bigint(20) NOT NULL,
  `readed` bit(1) DEFAULT NULL,
  `destinataries` int(11) NOT NULL,
  PRIMARY KEY (`message`,`destinataries`),
  KEY `FK54301C2B9875F96E` (`message`),
  KEY `FK54301C2B72E81F7` (`destinataries`),
  CONSTRAINT `FK54301C2B72E81F7` FOREIGN KEY (`destinataries`) REFERENCES `User` (`id`),
  CONSTRAINT `FK54301C2B9875F96E` FOREIGN KEY (`message`) REFERENCES `Message` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table MessageFiles
# ------------------------------------------------------------

CREATE TABLE `MessageFiles` (
  `message_id` bigint(20) NOT NULL,
  `file_id` bigint(20) NOT NULL,
  KEY `FK:Message_MessageFiles` (`message_id`),
  CONSTRAINT `FK:Message_MessageFiles` FOREIGN KEY (`message_id`) REFERENCES `Message` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table ModerationHistory
# ------------------------------------------------------------

CREATE TABLE `ModerationHistory` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `action` varchar(255) NOT NULL,
  `datetime` datetime DEFAULT NULL,
  `message` varchar(255) DEFAULT NULL,
  `user_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FK98DBE06EEC935C7A` (`user_id`),
  CONSTRAINT `FK98DBE06EEC935C7A` FOREIGN KEY (`user_id`) REFERENCES `User` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table ModerationInfo
# ------------------------------------------------------------

CREATE TABLE `ModerationInfo` (
  `entityClass` varchar(255) NOT NULL,
  `objectId` bigint(20) NOT NULL,
  `type` int(11) NOT NULL,
  `site_id` int(11) NOT NULL,
  PRIMARY KEY (`entityClass`,`objectId`,`type`),
  KEY `FK98D887147282DAFA` (`site_id`),
  CONSTRAINT `FK98D887147282DAFA` FOREIGN KEY (`site_id`) REFERENCES `Site` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table ModerationInfo_ModerationHistory
# ------------------------------------------------------------

CREATE TABLE `ModerationInfo_ModerationHistory` (
  `ModerationInfo_entityClass` varchar(255) NOT NULL,
  `ModerationInfo_objectId` bigint(20) NOT NULL,
  `ModerationInfo_type` int(11) NOT NULL,
  `history_id` bigint(20) NOT NULL,
  `historyIndex` int(11) NOT NULL,
  PRIMARY KEY (`ModerationInfo_entityClass`,`ModerationInfo_objectId`,`ModerationInfo_type`,`historyIndex`),
  UNIQUE KEY `history_id` (`history_id`),
  KEY `FK88B33403E8519388` (`ModerationInfo_entityClass`,`ModerationInfo_objectId`,`ModerationInfo_type`),
  KEY `FK88B3340315E1B694` (`history_id`),
  CONSTRAINT `FK88B3340315E1B694` FOREIGN KEY (`history_id`) REFERENCES `ModerationHistory` (`id`),
  CONSTRAINT `FK88B33403E8519388` FOREIGN KEY (`ModerationInfo_entityClass`, `ModerationInfo_objectId`, `ModerationInfo_type`) REFERENCES `ModerationInfo` (`entityClass`, `objectId`, `type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table MultipleChoiceAnswer
# ------------------------------------------------------------

CREATE TABLE `MultipleChoiceAnswer` (
  `id` bigint(20) NOT NULL,
  `answerChoice_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FK:MultipleChoiceAnswer-AnswerChoice` (`answerChoice_id`),
  CONSTRAINT `FK:MultipleChoiceAnswer-Answer` FOREIGN KEY (`id`) REFERENCES `Answer` (`id`),
  CONSTRAINT `FK:MultipleChoiceAnswer-AnswerChoice` FOREIGN KEY (`answerChoice_id`) REFERENCES `AnswerChoice` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table MultipleChoiceQuestion
# ------------------------------------------------------------

CREATE TABLE `MultipleChoiceQuestion` (
  `id` bigint(20) NOT NULL,
  `correctAnswer_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FK:MultipleChoiceQuestion-AnswerChoice` (`correctAnswer_id`),
  CONSTRAINT `FK:MultipleChoiceQuestion-AnswerChoice` FOREIGN KEY (`correctAnswer_id`) REFERENCES `AnswerChoice` (`id`),
  CONSTRAINT `FK:MultipleChoiceQuestion-Question` FOREIGN KEY (`id`) REFERENCES `Question` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table MultipleChoiceQuizSection
# ------------------------------------------------------------

CREATE TABLE `MultipleChoiceQuizSection` (
  `id` bigint(20) NOT NULL,
  `alternativesQuantity` tinyint(4) NOT NULL,
  `wrongsDiscount` tinyint(4) DEFAULT NULL,
  PRIMARY KEY (`id`),
  CONSTRAINT `FK:MultipleChoiceQuizSection-QuizSection` FOREIGN KEY (`id`) REFERENCES `QuizSection` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table MultipleChoiceQuizSectionResult
# ------------------------------------------------------------

CREATE TABLE `MultipleChoiceQuizSectionResult` (
  `id` bigint(20) NOT NULL,
  `correctAnswers` int(11) NOT NULL,
  `wrongAnswers` int(11) NOT NULL,
  `omittedAnswers` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  CONSTRAINT `FK:MultipleChoiceQuizSectionResult-QuizSectionResult` FOREIGN KEY (`id`) REFERENCES `QuizSectionResult` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table MultipleChoiceQuizSection_MultipleChoiceQuestion
# ------------------------------------------------------------

CREATE TABLE `MultipleChoiceQuizSection_MultipleChoiceQuestion` (
  `MultipleChoiceQuizSection_id` bigint(20) NOT NULL,
  `questions_id` bigint(20) NOT NULL,
  `sortOrder` int(11) NOT NULL,
  PRIMARY KEY (`MultipleChoiceQuizSection_id`,`sortOrder`),
  KEY `FK:Multi-MultipleChoiceQuestion` (`questions_id`),
  CONSTRAINT `FK:Multi-MultipleChoiceQuestion` FOREIGN KEY (`questions_id`) REFERENCES `MultipleChoiceQuestion` (`id`),
  CONSTRAINT `FK:Multi-MultipleChoiceQuizSection` FOREIGN KEY (`MultipleChoiceQuizSection_id`) REFERENCES `MultipleChoiceQuizSection` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table News
# ------------------------------------------------------------

CREATE TABLE `News` (
  `description` varchar(255) DEFAULT NULL,
  `supportAnonymousComments` bit(1) NOT NULL,
  `supportComments` bit(1) NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FK24FEF3990B03C9` (`id`),
  CONSTRAINT `FK24FEF3990B03C9` FOREIGN KEY (`id`) REFERENCES `Resource` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table NewsPost
# ------------------------------------------------------------

CREATE TABLE `NewsPost` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `modifiedDate` datetime DEFAULT NULL,
  `published` bit(1) NOT NULL,
  `publishedDate` datetime DEFAULT NULL,
  `title` varchar(255) NOT NULL,
  `content_id` bigint(20) NOT NULL,
  `moreContent_id` bigint(20) DEFAULT NULL,
  `newsParent_id` bigint(20) NOT NULL,
  `publishedBy_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `content_id` (`content_id`),
  KEY `FK56FC5A33C09B156B` (`content_id`),
  KEY `FK56FC5A33278D2109` (`newsParent_id`),
  KEY `FK56FC5A33822FEA80` (`moreContent_id`),
  KEY `FK56FC5A331A2E4340` (`publishedBy_id`),
  CONSTRAINT `FK56FC5A331A2E4340` FOREIGN KEY (`publishedBy_id`) REFERENCES `User` (`id`),
  CONSTRAINT `FK56FC5A33278D2109` FOREIGN KEY (`newsParent_id`) REFERENCES `News` (`id`),
  CONSTRAINT `FK56FC5A33822FEA80` FOREIGN KEY (`moreContent_id`) REFERENCES `SimpleTextEmbeddedResourceContainer` (`id`),
  CONSTRAINT `FK56FC5A33C09B156B` FOREIGN KEY (`content_id`) REFERENCES `SimpleTextEmbeddedResourceContainer` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table Notification
# ------------------------------------------------------------

CREATE TABLE `Notification` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `message` varchar(4096) NOT NULL,
  `sentAt` datetime DEFAULT NULL,
  `from_id` int(11) NOT NULL,
  `subject` varchar(256) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FK2D45DD0BD1EBB03B` (`from_id`),
  CONSTRAINT `FK2D45DD0BD1EBB03B` FOREIGN KEY (`from_id`) REFERENCES `User` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table NotificationContainer
# ------------------------------------------------------------

CREATE TABLE `NotificationContainer` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `unreadCount` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table Parent
# ------------------------------------------------------------

CREATE TABLE `Parent` (
  `id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  CONSTRAINT `FK:Parent-Profile` FOREIGN KEY (`id`) REFERENCES `Profile` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table PhotoAlbum
# ------------------------------------------------------------

CREATE TABLE `PhotoAlbum` (
  `description` varchar(255) DEFAULT NULL,
  `supportAnonymousComments` bit(1) NOT NULL,
  `supportComments` bit(1) NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FK56E63B7D990B03C9` (`id`),
  CONSTRAINT `FK56E63B7D990B03C9` FOREIGN KEY (`id`) REFERENCES `Resource` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table PhotoAlbumImageData
# ------------------------------------------------------------

CREATE TABLE `PhotoAlbumImageData` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `description` longtext,
  `height` int(11) NOT NULL,
  `width` int(11) NOT NULL,
  `image_id` bigint(20) DEFAULT NULL,
  `author_id` int(11) NOT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime DEFAULT NULL,
  `deleted` bit(1) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FK83DB68A87D99D567` (`image_id`),
  CONSTRAINT `FK83DB68A87D99D567` FOREIGN KEY (`image_id`) REFERENCES `EmbeddedFile` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table PhotoAlbum_EmbeddedFile
# ------------------------------------------------------------

CREATE TABLE `PhotoAlbum_EmbeddedFile` (
  `PhotoAlbum_id` bigint(20) NOT NULL,
  `images_id` bigint(20) NOT NULL,
  `embeddedResourceIndex` int(11) NOT NULL,
  PRIMARY KEY (`PhotoAlbum_id`,`embeddedResourceIndex`),
  UNIQUE KEY `images_id` (`images_id`),
  KEY `FKE37C04C87C8C8B2A` (`images_id`),
  KEY `FKE37C04C8B4B79AFD` (`PhotoAlbum_id`),
  CONSTRAINT `FKE37C04C87C8C8B2A` FOREIGN KEY (`images_id`) REFERENCES `EmbeddedFile` (`id`),
  CONSTRAINT `FKE37C04C8B4B79AFD` FOREIGN KEY (`PhotoAlbum_id`) REFERENCES `PhotoAlbum` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table PhotoAlbum_PhotoAlbumImageData
# ------------------------------------------------------------

CREATE TABLE `PhotoAlbum_PhotoAlbumImageData` (
  `PhotoAlbum_id` bigint(20) NOT NULL,
  `imagesData_id` bigint(20) NOT NULL,
  PRIMARY KEY (`PhotoAlbum_id`,`imagesData_id`),
  UNIQUE KEY `imagesData_id` (`imagesData_id`),
  KEY `FKC81490E6BEE24DFD` (`imagesData_id`),
  KEY `FKC81490E6B4B79AFD` (`PhotoAlbum_id`),
  CONSTRAINT `FKC81490E6B4B79AFD` FOREIGN KEY (`PhotoAlbum_id`) REFERENCES `PhotoAlbum` (`id`),
  CONSTRAINT `FKC81490E6BEE24DFD` FOREIGN KEY (`imagesData_id`) REFERENCES `PhotoAlbumImageData` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table Profile
# ------------------------------------------------------------

CREATE TABLE `Profile` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `userSiteRelationship_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FK:Profile-UserSiteRelationship` (`userSiteRelationship_id`),
  CONSTRAINT `FK:Profile-UserSiteRelationship` FOREIGN KEY (`userSiteRelationship_id`) REFERENCES `UserSiteRelationship` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table Question
# ------------------------------------------------------------

CREATE TABLE `Question` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `container_id` bigint(20) NOT NULL,
  `content_id` int(11) NOT NULL,
  `complexity` varchar(255) DEFAULT NULL,
  `closed` bit(1) NOT NULL DEFAULT b'0',
  `author_id` int(11) NOT NULL,
  `createdAt` datetime NOT NULL,
  `lastModified` datetime NOT NULL,
  `plainText` varchar(200) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FK:Question-SimpleTextEmbeddedResourceContainer` (`container_id`),
  KEY `FK:Question-Content` (`content_id`),
  KEY `FK:Question-User` (`author_id`),
  CONSTRAINT `FK:Question-Content` FOREIGN KEY (`content_id`) REFERENCES `Content` (`id`),
  CONSTRAINT `FK:Question-SimpleTextEmbeddedResourceContainer` FOREIGN KEY (`container_id`) REFERENCES `SimpleTextEmbeddedResourceContainer` (`id`),
  CONSTRAINT `FK:Question-User` FOREIGN KEY (`author_id`) REFERENCES `User` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table Quiz
# ------------------------------------------------------------

CREATE TABLE `Quiz` (
  `id` bigint(20) NOT NULL,
  `title` varchar(150) DEFAULT NULL,
  `description` varchar(1000) DEFAULT NULL,
  `instructions` text,
  `allowAnonymousUsers` bit(1) NOT NULL DEFAULT b'0',
  `minutesToComplete` smallint(6) DEFAULT NULL,
  `grade_id` int(11) DEFAULT NULL,
  `subject_id` int(11) DEFAULT NULL,
  `status` varchar(255) NOT NULL,
  `approved` bit(1) NOT NULL DEFAULT b'0',
  `demandLevel` tinyint(4) DEFAULT NULL,
  `minimumQualification` tinyint(4) DEFAULT NULL,
  `maximumScore` tinyint(4) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FK:Quiz-Grade` (`grade_id`),
  KEY `FK:Quiz-Subject` (`subject_id`),
  CONSTRAINT `FK:Quiz-Grade` FOREIGN KEY (`grade_id`) REFERENCES `Grade` (`id`),
  CONSTRAINT `FK:Quiz-Resource` FOREIGN KEY (`id`) REFERENCES `Resource` (`id`),
  CONSTRAINT `FK:Quiz-Subject` FOREIGN KEY (`subject_id`) REFERENCES `Subject` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table QuizSection
# ------------------------------------------------------------

CREATE TABLE `QuizSection` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `title` varchar(150) DEFAULT NULL,
  `instructions` text,
  `sortOrder` smallint(6) NOT NULL,
  `quiz_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FK:QuizSection-Quiz` (`quiz_id`),
  CONSTRAINT `FK:QuizSection-Quiz` FOREIGN KEY (`quiz_id`) REFERENCES `Quiz` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table QuizSectionResult
# ------------------------------------------------------------

CREATE TABLE `QuizSectionResult` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `quizSection_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FK:QuizSectionResult-QuizSection` (`quizSection_id`),
  CONSTRAINT `FK:QuizSectionResult-QuizSection` FOREIGN KEY (`quizSection_id`) REFERENCES `QuizSection` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table Quiz_Content
# ------------------------------------------------------------

CREATE TABLE `Quiz_Content` (
  `Quiz_id` bigint(20) NOT NULL,
  `contents_id` int(11) NOT NULL,
  PRIMARY KEY (`Quiz_id`,`contents_id`),
  KEY `FK:Quiz_Content-Content` (`contents_id`),
  CONSTRAINT `FK:Quiz_Content-Content` FOREIGN KEY (`contents_id`) REFERENCES `Content` (`id`),
  CONSTRAINT `FK:Quiz_Content-Quiz` FOREIGN KEY (`Quiz_id`) REFERENCES `Quiz` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table RealFile
# ------------------------------------------------------------

CREATE TABLE `RealFile` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `contentType` varchar(255) NOT NULL,
  `owner_id` bigint(20) DEFAULT NULL,
  `filename` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FKD08F285AFC2C94D5` (`owner_id`),
  CONSTRAINT `FKD08F285AFC2C94D5` FOREIGN KEY (`owner_id`) REFERENCES `Resource` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table Registry
# ------------------------------------------------------------

CREATE TABLE `Registry` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `actionExtension` varchar(255) NOT NULL,
  `actionName` varchar(255) NOT NULL,
  `actionRequiredAccessLevel` varchar(255) NOT NULL,
  `datetime` datetime NOT NULL,
  `relatedObjects` varchar(255) NOT NULL,
  `resource` varchar(255) NOT NULL,
  `actionExtensionReference_id` int(11) DEFAULT NULL,
  `resourceReference_id` bigint(20) DEFAULT NULL,
  `site_id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FKDAB6945D9A67004B` (`resourceReference_id`),
  KEY `FKDAB6945DEC935C7A` (`user_id`),
  KEY `FKDAB6945D99F958E4` (`actionExtensionReference_id`),
  KEY `FKDAB6945D7282DAFA` (`site_id`),
  KEY `INDICE_MANUAL_actionName` (`actionName`),
  CONSTRAINT `FKDAB6945D7282DAFA` FOREIGN KEY (`site_id`) REFERENCES `Site` (`id`),
  CONSTRAINT `FKDAB6945D99F958E4` FOREIGN KEY (`actionExtensionReference_id`) REFERENCES `ExtensionHeader` (`id`),
  CONSTRAINT `FKDAB6945D9A67004B` FOREIGN KEY (`resourceReference_id`) REFERENCES `Resource` (`id`),
  CONSTRAINT `FKDAB6945DEC935C7A` FOREIGN KEY (`user_id`) REFERENCES `User` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table Resource
# ------------------------------------------------------------

CREATE TABLE `Resource` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `createdAt` datetime NOT NULL,
  `dirty` bit(1) NOT NULL,
  `lastModified` datetime NOT NULL,
  `name` varchar(255) NOT NULL,
  `publishedDate` datetime DEFAULT NULL,
  `parent_id` bigint(20) DEFAULT NULL,
  `permission_id` bigint(20) NOT NULL,
  `site_id` int(11) NOT NULL,
  `type_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `permission_id` (`permission_id`),
  UNIQUE KEY `site_id` (`site_id`,`name`,`parent_id`),
  KEY `FKEF86282E4E603CA8` (`permission_id`),
  KEY `FKEF86282E7282DAFA` (`site_id`),
  KEY `FKEF86282E6582D348` (`type_id`),
  KEY `FKEF86282ED184F23D` (`parent_id`),
  CONSTRAINT `FKEF86282E4E603CA8` FOREIGN KEY (`permission_id`) REFERENCES `ResourcePermission` (`id`),
  CONSTRAINT `FKEF86282E6582D348` FOREIGN KEY (`type_id`) REFERENCES `ResourceType` (`id`),
  CONSTRAINT `FKEF86282E7282DAFA` FOREIGN KEY (`site_id`) REFERENCES `Site` (`id`),
  CONSTRAINT `FKEF86282ED184F23D` FOREIGN KEY (`parent_id`) REFERENCES `Folder` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='InnoDB free: 8192 kB; (`permission_id`) REFER `k12bd/Resourc';



# Dump of table ResourceIndex
# ------------------------------------------------------------

CREATE TABLE `ResourceIndex` (
  `resource_id` bigint(20) NOT NULL DEFAULT '0',
  `ancestor_id` bigint(20) NOT NULL DEFAULT '0',
  PRIMARY KEY (`ancestor_id`,`resource_id`),
  KEY `FK68C9FD44E2A0819A` (`resource_id`),
  KEY `FK68C9FD449A527474` (`ancestor_id`),
  CONSTRAINT `FK68C9FD449A527474` FOREIGN KEY (`ancestor_id`) REFERENCES `Folder` (`id`),
  CONSTRAINT `FK68C9FD44E2A0819A` FOREIGN KEY (`resource_id`) REFERENCES `Resource` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table ResourcePermission
# ------------------------------------------------------------

CREATE TABLE `ResourcePermission` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `everyoneAccess` int(11) NOT NULL,
  `usersAccess` int(11) NOT NULL,
  `owner_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FK9503E89D587A0C92` (`owner_id`),
  CONSTRAINT `FK9503E89D587A0C92` FOREIGN KEY (`owner_id`) REFERENCES `User` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table ResourceTemplate
# ------------------------------------------------------------

CREATE TABLE `ResourceTemplate` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `content` longblob,
  `lastModified` datetime DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `generatedAsset_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FK143F4AC8876FB89A` (`generatedAsset_id`),
  CONSTRAINT `FK143F4AC8876FB89A` FOREIGN KEY (`generatedAsset_id`) REFERENCES `GeneratedAsset` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table ResourceType
# ------------------------------------------------------------

CREATE TABLE `ResourceType` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) DEFAULT NULL,
  `version` smallint(6) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`,`version`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table Result
# ------------------------------------------------------------

CREATE TABLE `Result` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `quiz_id` bigint(20) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `anonymousUser_id` bigint(20) DEFAULT NULL,
  `createdAt` datetime NOT NULL,
  `completedAt` datetime DEFAULT NULL,
  `seed` bigint(20) NOT NULL,
  `score` float DEFAULT NULL,
  `qualification` float DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FK:Result-Quiz` (`quiz_id`),
  KEY `FK:Result-User` (`user_id`),
  KEY `FK:Result-AnonymousUser` (`anonymousUser_id`),
  CONSTRAINT `FK:Result-AnonymousUser` FOREIGN KEY (`anonymousUser_id`) REFERENCES `AnonymousUser` (`id`),
  CONSTRAINT `FK:Result-Quiz` FOREIGN KEY (`quiz_id`) REFERENCES `Quiz` (`id`),
  CONSTRAINT `FK:Result-User` FOREIGN KEY (`user_id`) REFERENCES `User` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table Result_Answer
# ------------------------------------------------------------

CREATE TABLE `Result_Answer` (
  `result_id` bigint(20) NOT NULL,
  `answer_id` bigint(20) NOT NULL,
  PRIMARY KEY (`result_id`,`answer_id`),
  KEY `FK:Result_Answer-Answer` (`answer_id`),
  CONSTRAINT `FK:Result_Answer-Answer` FOREIGN KEY (`answer_id`) REFERENCES `Answer` (`id`),
  CONSTRAINT `FK:Result_Answer-Result` FOREIGN KEY (`result_id`) REFERENCES `Result` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table Result_QuizSectionResult
# ------------------------------------------------------------

CREATE TABLE `Result_QuizSectionResult` (
  `result_id` bigint(20) NOT NULL,
  `quizSectionResult_id` bigint(20) NOT NULL,
  PRIMARY KEY (`result_id`,`quizSectionResult_id`),
  KEY `FK:Result_QuizSectionResult-QuizSectionResult` (`quizSectionResult_id`),
  CONSTRAINT `FK:Result_QuizSectionResult-QuizSectionResult` FOREIGN KEY (`quizSectionResult_id`) REFERENCES `QuizSectionResult` (`id`),
  CONSTRAINT `FK:Result_QuizSectionResult-Result` FOREIGN KEY (`result_id`) REFERENCES `Result` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table School
# ------------------------------------------------------------

CREATE TABLE `School` (
  `id` int(11) NOT NULL,
  `supporter_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FK:School-Supporter` (`supporter_id`),
  CONSTRAINT `FK:School-Site` FOREIGN KEY (`id`) REFERENCES `Site` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `FK:School-Supporter` FOREIGN KEY (`supporter_id`) REFERENCES `Supporter` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table SchoolEducationTypes
# ------------------------------------------------------------

CREATE TABLE `SchoolEducationTypes` (
  `School_id` int(11) NOT NULL,
  `element` int(11) DEFAULT NULL,
  KEY `FK:SchoolEducationTypes-School` (`School_id`),
  CONSTRAINT `FK:SchoolEducationTypes-School` FOREIGN KEY (`School_id`) REFERENCES `School` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table SchoolInformation
# ------------------------------------------------------------

CREATE TABLE `SchoolInformation` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `code` varchar(7) DEFAULT NULL,
  `detailType` varchar(255) DEFAULT NULL,
  `type` varchar(255) DEFAULT NULL,
  `site_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FK554B10F87282DAFA` (`site_id`),
  CONSTRAINT `FK554B10F87282DAFA` FOREIGN KEY (`site_id`) REFERENCES `Site` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table SimpleTextEmbeddedResourceContainer
# ------------------------------------------------------------

CREATE TABLE `SimpleTextEmbeddedResourceContainer` (
  `text` longtext NOT NULL,
  `id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FK9068354A5C891124` (`id`),
  CONSTRAINT `FK9068354A5C891124` FOREIGN KEY (`id`) REFERENCES `EmbeddedResourceContainer` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table Site
# ------------------------------------------------------------

CREATE TABLE `Site` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `webTrackingCode` varchar(255) DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `currentConfiguration_id` int(11) DEFAULT NULL,
  `rootFolder_id` bigint(20) DEFAULT NULL,
  `trashFolder_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `webTrackingCode` (`webTrackingCode`),
  KEY `FK275367F4943C1` (`trashFolder_id`),
  KEY `FK27536752D6CECC` (`currentConfiguration_id`),
  KEY `FK275367425F7557` (`rootFolder_id`),
  CONSTRAINT `FK275367425F7557` FOREIGN KEY (`rootFolder_id`) REFERENCES `Folder` (`id`),
  CONSTRAINT `FK27536752D6CECC` FOREIGN KEY (`currentConfiguration_id`) REFERENCES `SiteConfiguration` (`id`),
  CONSTRAINT `FK275367F4943C1` FOREIGN KEY (`trashFolder_id`) REFERENCES `Folder` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table SiteConfiguration
# ------------------------------------------------------------

CREATE TABLE `SiteConfiguration` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `indexResource_id` bigint(20) DEFAULT NULL,
  `mainMenu_id` bigint(20) NOT NULL,
  `site_id` int(11) DEFAULT NULL,
  `skin_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `mainMenu_id` (`mainMenu_id`),
  KEY `FK22A650CFF3560188` (`indexResource_id`),
  KEY `FK22A650CF9600CC21` (`mainMenu_id`),
  KEY `FK22A650CF7282DAFA` (`site_id`),
  KEY `FK22A650CF7555A73A` (`skin_id`),
  CONSTRAINT `FK22A650CF7282DAFA` FOREIGN KEY (`site_id`) REFERENCES `Site` (`id`),
  CONSTRAINT `FK22A650CF7555A73A` FOREIGN KEY (`skin_id`) REFERENCES `Skin` (`id`),
  CONSTRAINT `FK22A650CF9600CC21` FOREIGN KEY (`mainMenu_id`) REFERENCES `Menu` (`id`),
  CONSTRAINT `FK22A650CFF3560188` FOREIGN KEY (`indexResource_id`) REFERENCES `Resource` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table SiteHostname
# ------------------------------------------------------------

CREATE TABLE `SiteHostname` (
  `Site_id` int(11) NOT NULL,
  `hostname` varchar(255) DEFAULT NULL,
  `siteHostnameIndex` int(11) NOT NULL,
  PRIMARY KEY (`Site_id`,`siteHostnameIndex`),
  UNIQUE KEY `hostname` (`hostname`),
  KEY `FKB2A8BCBA7282DAFA` (`Site_id`),
  CONSTRAINT `FKB2A8BCBA7282DAFA` FOREIGN KEY (`Site_id`) REFERENCES `Site` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table SiteNotification
# ------------------------------------------------------------

CREATE TABLE `SiteNotification` (
  `id` bigint(20) NOT NULL,
  `owner_id` int(11) NOT NULL,
  `publicNotification` bit(1) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FK9CC04DF2D2BF78A6` (`id`),
  KEY `FK9CC04DF25879000E` (`owner_id`),
  CONSTRAINT `FK9CC04DF25879000E` FOREIGN KEY (`owner_id`) REFERENCES `Site` (`id`),
  CONSTRAINT `FK9CC04DF2D2BF78A6` FOREIGN KEY (`id`) REFERENCES `Notification` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table SiteNotificationContainer
# ------------------------------------------------------------

CREATE TABLE `SiteNotificationContainer` (
  `id` bigint(20) NOT NULL,
  `owner_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FK1EA6AEAF893CDA51` (`id`),
  KEY `FK1EA6AEAF5879000E` (`owner_id`),
  CONSTRAINT `FK1EA6AEAF5879000E` FOREIGN KEY (`owner_id`) REFERENCES `Site` (`id`),
  CONSTRAINT `FK1EA6AEAF893CDA51` FOREIGN KEY (`id`) REFERENCES `NotificationContainer` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table SiteNotificationContainer_Notification
# ------------------------------------------------------------

CREATE TABLE `SiteNotificationContainer_Notification` (
  `SiteNotificationContainer_id` bigint(20) NOT NULL,
  `sentNotifications_id` bigint(20) NOT NULL,
  UNIQUE KEY `sentNotifications_id` (`sentNotifications_id`),
  KEY `FK34A62C9B686EDEF5` (`sentNotifications_id`),
  KEY `FK34A62C9B5213B47A` (`SiteNotificationContainer_id`),
  CONSTRAINT `FK34A62C9B5213B47A` FOREIGN KEY (`SiteNotificationContainer_id`) REFERENCES `SiteNotificationContainer` (`id`),
  CONSTRAINT `FK34A62C9B686EDEF5` FOREIGN KEY (`sentNotifications_id`) REFERENCES `Notification` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table SiteNotificationContainer_receivedNotifications
# ------------------------------------------------------------

CREATE TABLE `SiteNotificationContainer_receivedNotifications` (
  `SiteNotificationContainer_id` bigint(20) NOT NULL,
  `readStatus` bit(1) DEFAULT NULL,
  `notification` bigint(20) NOT NULL,
  PRIMARY KEY (`SiteNotificationContainer_id`,`notification`),
  KEY `FKA5D2E2F7F639F476` (`notification`),
  KEY `FKA5D2E2F75213B47A` (`SiteNotificationContainer_id`),
  CONSTRAINT `FKA5D2E2F75213B47A` FOREIGN KEY (`SiteNotificationContainer_id`) REFERENCES `SiteNotificationContainer` (`id`),
  CONSTRAINT `FKA5D2E2F7F639F476` FOREIGN KEY (`notification`) REFERENCES `Notification` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table SiteNotification_Site
# ------------------------------------------------------------

CREATE TABLE `SiteNotification_Site` (
  `SiteNotification_id` bigint(20) NOT NULL,
  `destinataries_id` int(11) NOT NULL,
  PRIMARY KEY (`SiteNotification_id`,`destinataries_id`),
  KEY `FK62BEA594F538233A` (`SiteNotification_id`),
  KEY `FK62BEA59494A58495` (`destinataries_id`),
  CONSTRAINT `FK62BEA59494A58495` FOREIGN KEY (`destinataries_id`) REFERENCES `Site` (`id`),
  CONSTRAINT `FK62BEA594F538233A` FOREIGN KEY (`SiteNotification_id`) REFERENCES `SiteNotification` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table SiteResourceType
# ------------------------------------------------------------

CREATE TABLE `SiteResourceType` (
  `site` int(11) NOT NULL,
  `active` bit(1) DEFAULT NULL,
  `resourceType` int(11) NOT NULL,
  PRIMARY KEY (`site`,`resourceType`),
  KEY `FK625CD56FF58D412E` (`site`),
  KEY `FK625CD56F81818F50` (`resourceType`),
  CONSTRAINT `FK625CD56F81818F50` FOREIGN KEY (`resourceType`) REFERENCES `ResourceType` (`id`),
  CONSTRAINT `FK625CD56FF58D412E` FOREIGN KEY (`site`) REFERENCES `Site` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table Site_ExtensionHeader
# ------------------------------------------------------------

CREATE TABLE `Site_ExtensionHeader` (
  `Site_id` int(11) NOT NULL,
  `availableExtensions_id` int(11) NOT NULL,
  PRIMARY KEY (`Site_id`,`availableExtensions_id`),
  KEY `FK10A832B4A529BA09` (`availableExtensions_id`),
  KEY `FK10A832B47282DAFA` (`Site_id`),
  CONSTRAINT `FK10A832B47282DAFA` FOREIGN KEY (`Site_id`) REFERENCES `Site` (`id`),
  CONSTRAINT `FK10A832B4A529BA09` FOREIGN KEY (`availableExtensions_id`) REFERENCES `ExtensionHeader` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table Skin
# ------------------------------------------------------------

CREATE TABLE `Skin` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `lastModified` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table SkinCSS
# ------------------------------------------------------------

CREATE TABLE `SkinCSS` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `css` longtext NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table SkinParams
# ------------------------------------------------------------

CREATE TABLE `SkinParams` (
  `skin_id` int(11) NOT NULL,
  `paramValue` varchar(255) DEFAULT NULL,
  `paramKey` varchar(255) NOT NULL DEFAULT '',
  PRIMARY KEY (`skin_id`,`paramKey`),
  KEY `FK10C2D5837555A73A` (`skin_id`),
  CONSTRAINT `FK10C2D5837555A73A` FOREIGN KEY (`skin_id`) REFERENCES `Skin` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table Skin_GeneratedAsset_ResourceTemplate
# ------------------------------------------------------------

CREATE TABLE `Skin_GeneratedAsset_ResourceTemplate` (
  `skin_id` int(11) NOT NULL,
  `generatedAssets_id` int(11) NOT NULL,
  `generatedAsset_id` int(11) NOT NULL,
  PRIMARY KEY (`skin_id`,`generatedAsset_id`),
  UNIQUE KEY `generatedAssets_id` (`generatedAssets_id`),
  KEY `FKCE8071E4876FB89A` (`generatedAsset_id`),
  KEY `FKCE8071E46188FBF0` (`generatedAssets_id`),
  KEY `FKCE8071E47555A73A` (`skin_id`),
  CONSTRAINT `FKCE8071E46188FBF0` FOREIGN KEY (`generatedAssets_id`) REFERENCES `ResourceTemplate` (`id`),
  CONSTRAINT `FKCE8071E47555A73A` FOREIGN KEY (`skin_id`) REFERENCES `Skin` (`id`),
  CONSTRAINT `FKCE8071E4876FB89A` FOREIGN KEY (`generatedAsset_id`) REFERENCES `GeneratedAsset` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table Student
# ------------------------------------------------------------

CREATE TABLE `Student` (
  `id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  CONSTRAINT `FK:Student-Profile` FOREIGN KEY (`id`) REFERENCES `Profile` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table Subject
# ------------------------------------------------------------

CREATE TABLE `Subject` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table Supporter
# ------------------------------------------------------------

CREATE TABLE `Supporter` (
  `id` int(11) NOT NULL,
  `rut` varchar(13) DEFAULT NULL,
  `type` varchar(255) NOT NULL,
  PRIMARY KEY (`id`),
  CONSTRAINT `FK:Supporter-Site` FOREIGN KEY (`id`) REFERENCES `Site` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table Teacher
# ------------------------------------------------------------

CREATE TABLE `Teacher` (
  `id` int(11) NOT NULL,
  `master` bit(1) DEFAULT NULL,
  PRIMARY KEY (`id`),
  CONSTRAINT `FK:Teacher-Profile` FOREIGN KEY (`id`) REFERENCES `Profile` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table TextEmbeddedResourceContainer
# ------------------------------------------------------------

CREATE TABLE `TextEmbeddedResourceContainer` (
  `ERLStringData` longtext,
  `endTextData` longtext NOT NULL,
  `id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FKE5CF69DC5C891124` (`id`),
  CONSTRAINT `FKE5CF69DC5C891124` FOREIGN KEY (`id`) REFERENCES `EmbeddedResourceContainer` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table TextEmbeddedResourceContainer_textData
# ------------------------------------------------------------

CREATE TABLE `TextEmbeddedResourceContainer_textData` (
  `TextEmbeddedResourceContainer_id` bigint(20) NOT NULL,
  `element` longtext,
  `textDataIndex` int(11) NOT NULL,
  PRIMARY KEY (`TextEmbeddedResourceContainer_id`,`textDataIndex`),
  KEY `FKB1F697A445E753A` (`TextEmbeddedResourceContainer_id`),
  CONSTRAINT `FKB1F697A445E753A` FOREIGN KEY (`TextEmbeddedResourceContainer_id`) REFERENCES `TextEmbeddedResourceContainer` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table Unit
# ------------------------------------------------------------

CREATE TABLE `Unit` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `grade_id` int(11) NOT NULL,
  `subject_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FK:Unit-Grade` (`grade_id`),
  KEY `FK:Unit-Subject` (`subject_id`),
  CONSTRAINT `FK:Unit-Grade` FOREIGN KEY (`grade_id`) REFERENCES `Grade` (`id`),
  CONSTRAINT `FK:Unit-Subject` FOREIGN KEY (`subject_id`) REFERENCES `Subject` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table User
# ------------------------------------------------------------

CREATE TABLE `User` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `active` bit(1) NOT NULL,
  `modifiable` bit(1) NOT NULL DEFAULT b'1',
  `displayName` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `username` varchar(255) NOT NULL,
  `rut` varchar(255) DEFAULT NULL,
  `birthday` date DEFAULT NULL,
  `firstName` varchar(255) DEFAULT NULL,
  `lastName` varchar(255) DEFAULT NULL,
  `secondLastName` varchar(255) DEFAULT NULL,
  `phoneNumber` varchar(20) DEFAULT NULL,
  `cellNumber` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username_unique` (`username`),
  UNIQUE KEY `email_unique` (`email`),
  UNIQUE KEY `rut_unique` (`rut`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table UserAccessLevel
# ------------------------------------------------------------

CREATE TABLE `UserAccessLevel` (
  `resourcePermission` bigint(20) NOT NULL,
  `accessLevel` int(11) DEFAULT NULL,
  `user` int(11) NOT NULL,
  PRIMARY KEY (`resourcePermission`,`user`),
  KEY `FKF8176B955426E77A` (`resourcePermission`),
  KEY `FKF8176B95F58F5A36` (`user`),
  CONSTRAINT `FKF8176B955426E77A` FOREIGN KEY (`resourcePermission`) REFERENCES `ResourcePermission` (`id`),
  CONSTRAINT `FKF8176B95F58F5A36` FOREIGN KEY (`user`) REFERENCES `User` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table UserSiteRelationship
# ------------------------------------------------------------

CREATE TABLE `UserSiteRelationship` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `site_id` int(11) NOT NULL,
  `type` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FK:UserSiteRelationship-User` (`user_id`),
  KEY `FK:UserSiteRelationship-Site` (`site_id`),
  CONSTRAINT `FK:UserSiteRelationship-Site` FOREIGN KEY (`site_id`) REFERENCES `Site` (`id`),
  CONSTRAINT `FK:UserSiteRelationship-User` FOREIGN KEY (`user_id`) REFERENCES `User` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table Version
# ------------------------------------------------------------

CREATE TABLE `Version` (
  `name` varchar(50) NOT NULL,
  `value` varchar(50) NOT NULL,
  PRIMARY KEY (`name`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8;



# Dump of table VersionedDocumentData
# ------------------------------------------------------------

CREATE TABLE `VersionedDocumentData` (
  `title` varchar(255) NOT NULL,
  `id` bigint(20) NOT NULL,
  `container_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `container_id` (`container_id`),
  KEY `FKFB7AAC5C907FBC6A` (`id`),
  KEY `FKFB7AAC5C307DA063` (`container_id`),
  CONSTRAINT `FKFB7AAC5C307DA063` FOREIGN KEY (`container_id`) REFERENCES `SimpleTextEmbeddedResourceContainer` (`id`),
  CONSTRAINT `FKFB7AAC5C907FBC6A` FOREIGN KEY (`id`) REFERENCES `VersionedResourceData` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table VersionedFileData
# ------------------------------------------------------------

CREATE TABLE `VersionedFileData` (
  `fileId` bigint(20) NOT NULL,
  `id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FKD9ADCBBD907FBC6A` (`id`),
  CONSTRAINT `FKD9ADCBBD907FBC6A` FOREIGN KEY (`id`) REFERENCES `VersionedResourceData` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table VersionedResourceData
# ------------------------------------------------------------

CREATE TABLE `VersionedResourceData` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `size` bigint(20) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table VersionedResourceDataIndex
# ------------------------------------------------------------

CREATE TABLE `VersionedResourceDataIndex` (
  `version` int(11) NOT NULL,
  `resource_id` bigint(20) NOT NULL,
  `versionedResourceData_id` bigint(20) NOT NULL,
  PRIMARY KEY (`resource_id`,`version`),
  UNIQUE KEY `versionedResourceData_id` (`versionedResourceData_id`),
  KEY `FK519E94433CA1B8FA` (`versionedResourceData_id`),
  KEY `FK519E9443E2A0819A` (`resource_id`),
  CONSTRAINT `FK519E94433CA1B8FA` FOREIGN KEY (`versionedResourceData_id`) REFERENCES `VersionedResourceData` (`id`),
  CONSTRAINT `FK519E9443E2A0819A` FOREIGN KEY (`resource_id`) REFERENCES `Resource` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



# Dump of table com_eroi_migrate_migrate4j
# ------------------------------------------------------------

CREATE TABLE `com_eroi_migrate_migrate4j` (
  `project` varchar(200) COLLATE utf8_spanish_ci NOT NULL,
  `version` int(11) DEFAULT NULL,
  PRIMARY KEY (`project`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_spanish_ci;




/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;
/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
