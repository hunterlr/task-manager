-- 补齐 dump 中缺失的任务表（结构与 app/index/model/task 中的字段一致），并造演示数据
CREATE TABLE IF NOT EXISTS `ml_dsptask` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(255) NOT NULL DEFAULT '',
  `description` text,
  `pic` varchar(255) NOT NULL DEFAULT '',
  `upload_count` int(11) NOT NULL DEFAULT '0',
  `claim_count` int(11) NOT NULL DEFAULT '0',
  `status` tinyint(1) NOT NULL DEFAULT '1',
  `create_time` int(11) NOT NULL DEFAULT '0',
  `delete_time` int(11) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `ml_dsptask_pro` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `dsptask_id` int(11) NOT NULL DEFAULT '0',
  `title` varchar(255) NOT NULL DEFAULT '',
  `description` text,
  `pic` varchar(255) NOT NULL DEFAULT '',
  `upload_count` int(11) NOT NULL DEFAULT '0',
  `passed_count` int(11) NOT NULL DEFAULT '0',
  `content` text,
  `user_id` int(11) NOT NULL DEFAULT '0',
  `leader_id` int(11) NOT NULL DEFAULT '0',
  `status` tinyint(1) NOT NULL DEFAULT '1',
  `create_time` int(11) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  KEY `dsptask_id` (`dsptask_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `ml_dsptask` (`title`, `description`, `pic`, `upload_count`, `claim_count`, `status`, `create_time`) VALUES
('抖音好物短视频 · 15 秒口播', '按脚本口播一款家居好物，竖屏 1080×1920，时长 15 秒左右，画面清晰、无第三方水印。', '', 2, 8, 1, UNIX_TIMESTAMP()),
('小红书图文笔记 · 3 图 + 200 字', '拍摄 3 张产品场景图并撰写 200 字笔记正文，风格清爽，不含违禁词。', '', 3, 5, 1, UNIX_TIMESTAMP()),
('视频批量剪辑 · 5 条', '把提供的素材剪成 5 条 30 秒短视频，统一片头片尾，字幕需对齐口播。', '', 5, 12, 1, UNIX_TIMESTAMP()),
('产品开箱素材拍摄', '在自然光下拍一组开箱照，含包装、产品、细节各一张，横竖版各一套。', '', 4, 3, 1, UNIX_TIMESTAMP()),
('直播间切片 · 3 段', '从 2 小时直播回放中剪出 3 段高光切片，每段 60 秒内，需带字幕。', '', 3, 9, 1, UNIX_TIMESTAMP()),
('短视频字幕校对', '校对 4 条已生成字幕，修正错别字与断句，导出 srt 即可。', '', 4, 2, 1, UNIX_TIMESTAMP());

-- 演示账号 id=4（用户名 123）已领取 1 条任务，用于展示"进行中"状态
INSERT INTO `ml_dsptask_pro` (`dsptask_id`, `title`, `description`, `pic`, `upload_count`, `passed_count`, `content`, `user_id`, `leader_id`, `status`, `create_time`)
SELECT id, title, description, pic, upload_count, 1, '[]', 4, 0, 2, UNIX_TIMESTAMP() - 3600
FROM `ml_dsptask` WHERE `title` LIKE '视频批量剪辑%' LIMIT 1;