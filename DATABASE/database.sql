-- create Database 

CREATE DATABASE IF NOT EXISTS data_security;
USE data_security;

-- `downloads` table 

DROP TABLE IF EXISTS `downloads`;
CREATE TABLE `downloads` (
  `id` int(10) unsigned NOT NULL auto_increment,
  `filename` varchar(45) NOT NULL,
  `username` varchar(45) NOT NULL,
  `time` varchar(45) NOT NULL,
  PRIMARY KEY  (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- Definition of table `reg`

DROP TABLE IF EXISTS `reg`;
CREATE TABLE `reg` (
  `id` int(10) unsigned NOT NULL auto_increment,
  `Name` varchar(45) NOT NULL,
  `Email` varchar(45) NOT NULL,
  `DOB` varchar(45) NOT NULL,
  `Gender` varchar(45) NOT NULL,
  `UserName` varchar(45) NOT NULL,
  `spass` varchar(45) NOT NULL,
  `state` varchar(45) NOT NULL,
  `country` varchar(45) NOT NULL,
  `phone` varchar(45) NOT NULL,
  `otp` varchar(45) default NULL,
  `request` varchar(45) default NULL,
  PRIMARY KEY  (`id`,`Name`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 ROW_FORMAT=DYNAMIC;

-- Definition of table `request`

DROP TABLE IF EXISTS `request`;
CREATE TABLE `request` (
  `id` int(10) unsigned NOT NULL auto_increment,
  `name` varchar(45) NOT NULL,
  `mail` varchar(45) NOT NULL,
  `state` varchar(45) NOT NULL,
  `country` varchar(45) NOT NULL,
  `fname` varchar(45) NOT NULL,
  `secretkey` varchar(45) NOT NULL,
  `status` varchar(45) NOT NULL,
  `algo` varchar(45) NOT NULL,
  `ackey` varchar(200) default 'Not Generated',
  PRIMARY KEY  (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- Definition of table `uploads`

DROP TABLE IF EXISTS `uploads`;
CREATE TABLE `uploads` (
  `fileid` int(10) unsigned NOT NULL auto_increment,
  `filename` varchar(45) NOT NULL,
  `filedata` longblob NOT NULL,
  `date` varchar(45) NOT NULL,
  `secretkey` varchar(45) NOT NULL,
  `cname` varchar(45) default NULL,
  `algo` varchar(45) NOT NULL,
  PRIMARY KEY  (`fileid`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
