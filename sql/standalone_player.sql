CREATE TABLE IF NOT EXISTS `pzfx_players` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(50) DEFAULT NULL,
  `spells` longtext DEFAULT NULL,
  `race` varchar(50) DEFAULT NULL,
  `rank` varchar(50) DEFAULT NULL,
  `clan` varchar(50) DEFAULT NULL,
  `firstlearn` int(11) DEFAULT 0,
  `settings` longtext DEFAULT NULL,
  `identifier` longtext NOT NULL,
  `pedcustom` varchar(50) DEFAULT NULL,
  `pedmuta` varchar(50) DEFAULT NULL,
  `creatureapp` longtext DEFAULT NULL,
  `mutaapp` longtext DEFAULT NULL,
  `components` longtext DEFAULT NULL,
  `props` longtext DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `name` (`name`),
  KEY `identifier` (`identifier`(768))
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

