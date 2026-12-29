CREATE TABLE `clazz` (
  `clazz_id` int(11) NOT NULL AUTO_INCREMENT,
  `clazz_name` varchar(100) DEFAULT NULL,
  `note` varchar(300) DEFAULT NULL,
  PRIMARY KEY (`clazz_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8;

CREATE TABLE `evaluate` (
  `evaluate_id` int(11) NOT NULL AUTO_INCREMENT,
  `evaluate_year` int(11) DEFAULT NULL,
  `evaluate_year_half` int(11) DEFAULT NULL,
  `teacher_id` int(11) DEFAULT NULL,
  `student_id` int(11) DEFAULT NULL,
  `quality_score` int(11) DEFAULT NULL,
  `post_score` int(11) DEFAULT NULL,
  `skill_score` int(11) DEFAULT NULL,
  `coach_score` int(11) DEFAULT NULL,
  `plan_score` int(11) DEFAULT NULL,
  `effect_score` int(11) DEFAULT NULL,
  `vivid_score` int(11) DEFAULT NULL,
  `knowledge_score` int(11) DEFAULT NULL,
  PRIMARY KEY (`evaluate_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8;

CREATE TABLE `user` (
  `user_id` int(11) NOT NULL AUTO_INCREMENT,
  `user_name` varchar(50) NOT NULL,
  `user_pass` varchar(200) NOT NULL,
  `real_name` varchar(50) DEFAULT NULL,
  `user_sex` int(11) DEFAULT '1' COMMENT '1：男  2：女',
  `user_age` int(11) DEFAULT '22',
  `clazz_id` int(11) DEFAULT '0',
  `user_score` varchar(50) DEFAULT NULL,
  `user_gscore` varchar(50) DEFAULT NULL,
  `reg_date` datetime DEFAULT '0000-00-00 00:00:00' COMMENT '2：管理员 1：注册用户',
  `user_type` int(11) DEFAULT '1' COMMENT '1：学生 2：教师 3：系统管理员 ',
  `user_question` varchar(300) DEFAULT NULL,
  `user_answer` varchar(300) DEFAULT NULL,
  `note` varchar(300) DEFAULT NULL,
  PRIMARY KEY (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8;