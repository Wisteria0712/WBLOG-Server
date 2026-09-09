-- MySQL dump 10.13  Distrib 8.0.45, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: wblog
-- ------------------------------------------------------
-- Server version	8.0.45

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
-- Table structure for table `blog_album`
--

DROP TABLE IF EXISTS `blog_album`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `blog_album`
(
    `id`     bigint                                                        NOT NULL AUTO_INCREMENT COMMENT '相册唯一ID',
    `title`  varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '相册标题',
    `status` tinyint unsigned DEFAULT '0' COMMENT '状态: 0-启用, 1-禁用',
    PRIMARY KEY (`id`) USING BTREE,
    KEY      `idx_status` (`status`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='博客相册表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `blog_album`
--

LOCK
TABLES `blog_album` WRITE;
/*!40000 ALTER TABLE `blog_album` DISABLE KEYS */;
INSERT INTO `blog_album` (`id`, `title`, `status`)
VALUES (1, '洛天依', 0),
       (2, '言和', 0),
       (3, '乐正绫', 0),
       (4, '墨清弦', 0),
       (5, '徵羽摩柯', 1),
       (6, '乐正龙牙', 1),
       (7, 'Forza Horizon 4', 0);
/*!40000 ALTER TABLE `blog_album` ENABLE KEYS */;
UNLOCK
TABLES;

--
-- Table structure for table `blog_announcement`
--

DROP TABLE IF EXISTS `blog_announcement`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `blog_announcement`
(
    `id`          bigint                                                        NOT NULL AUTO_INCREMENT COMMENT '公告唯一ID，主键自增',
    `title`       varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '公告标题，最大长度255字符',
    `content`     text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci COMMENT '公告正文内容，支持长文本（HTML或纯文本）',
    `status`      tinyint unsigned DEFAULT '0' COMMENT '发布状态：0-已发布，1-未发布',
    `priority`    tinyint unsigned DEFAULT '1' COMMENT '优先级：0-低，1-中，2-高；用于排序展示',
    `public_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP COMMENT '发布时间，自动填充为创建时的时间',
    `updatetime`  timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '最后更新时间，修改时自动更新',
    PRIMARY KEY (`id`) USING BTREE,
    KEY           `idx_status` (`status`) USING BTREE,
    KEY           `idx_priority` (`priority`) USING BTREE,
    KEY           `idx_public_time` (`public_time`) USING BTREE,
    KEY           `idx_status_priority_time` (`status`,`priority`,`public_time` DESC) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='博客系统公告表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `blog_announcement`
--

LOCK
TABLES `blog_announcement` WRITE;
/*!40000 ALTER TABLE `blog_announcement` DISABLE KEYS */;
INSERT INTO `blog_announcement` (`id`, `title`, `content`, `status`, `priority`, `public_time`, `updatetime`)
VALUES (2, '加入友链方法',
        '<p>亲爱的博友：​</p><p>		若你愿以链为绳，系起我们的文字小筑，不妨点击页面「联系方式」中的邮箱，捎来一封诚意邮件。信里请告知申请友链的来意，再附上你的站点名称、访问地址、专属 logo，以及个性签名（若无，备注「个性签名无」即可）。​</p><p>		静候每一份温暖联结，盼与你共赴文字的山海。</p>',
        0, 2, '2025-10-01 16:00:00', '2025-10-01 21:49:59'),
       (8, '站点声明', '<p><img src=\"/dev-api/profile/upload/2025/10/03/哆啦A梦头像_20251003154121A002.jpg\"></p>', 0,
        2, '2025-10-02 16:00:00', '2025-10-02 23:41:22');
/*!40000 ALTER TABLE `blog_announcement` ENABLE KEYS */;
UNLOCK
TABLES;

--
-- Table structure for table `blog_article`
--

DROP TABLE IF EXISTS `blog_article`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `blog_article`
(
    `id`               bigint                                                        NOT NULL AUTO_INCREMENT COMMENT '文章唯一标识符，主键自增',
    `title`            varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '文章标题',
    `subtitle`         varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '文章副标题，可选',
    `introduce`        text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci COMMENT '文章简介，支持长文本',
    `img_type`         tinyint unsigned DEFAULT '0' COMMENT '封面图类型: 0-上传文件, 1-外部链接',
    `img`              varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '本地上传的封面图片路径',
    `img_link`         varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '封面图外部链接',
    `content`          text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci COMMENT '文章正文内容（HTML格式）',
    `content_markdown` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci COMMENT '文章正文内容（Markdown格式）',
    `views`            int unsigned DEFAULT '0' COMMENT '文章阅读量',
    `words`            int unsigned DEFAULT '0' COMMENT '文章字数统计（自动计算）',
    `type`             tinyint unsigned DEFAULT '0' COMMENT '文章类型: 0-原创, 1-转载',
    `source`           varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '转载源地址（当type=1时有效）',
    `editor`           varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '使用的编辑器名称（Markdown/富文本）',
    `status`           tinyint unsigned DEFAULT '0' COMMENT '文章状态: 0-已发布, 1-未发布',
    `tags`             varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '文章关联标签（逗号分隔）',
    `columns_list`     varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '关联专栏（逗号分隔column_id列表）',
    `classify`         varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '文章关联分类',
    `is_top`           tinyint unsigned DEFAULT '0' COMMENT '是否推荐: 0-否, 1-是',
    `createtime`       timestamp NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `updatetime`       timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (`id`) USING BTREE,
    KEY                `idx_status` (`status`) USING BTREE,
    KEY                `idx_is_top` (`is_top`) USING BTREE,
    KEY                `idx_createtime` (`createtime`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='博客文章表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `blog_article`
--

LOCK
TABLES `blog_article` WRITE;
/*!40000 ALTER TABLE `blog_article` DISABLE KEYS */;
INSERT INTO `blog_article` (`id`, `title`, `subtitle`, `introduce`, `img_type`, `img`, `img_link`, `content`,
                            `content_markdown`, `views`, `words`, `type`, `source`, `editor`, `status`, `tags`,
                            `columns_list`, `classify`, `is_top`, `createtime`, `updatetime`)
VALUES (3, '谷歌安卓原生 Linux Terminal 终端应用上线', NULL,
        '3 月 7 日消息，科技媒体 Android Police 今天(3 月 7 日)发布博文，报道称谷歌为安卓系统发布了原生 Linux Terminal 终端应用，支持在虚拟机中运行 Debian 系统。',
        1, NULL,
        'https://img-baofun.zhhainiao.com/pcwallpaper_ugc/static/3c9af28d3519b1d93665872fed1cc43b.jpg?x-oss-process=image%2fresize%2cm_lfit%2cw_3840%2ch_2160',
        NULL, NULL, 3, 0, 1, 'https://www.kafan.cn/news/25001.html', '0', 0, 'JavaScript,Vue', '1', '1', 1,
        '2025-09-26 12:46:34', '2025-09-26 12:46:34'),
       (4, 'C语言-类型转换问题', '类型转换', '本文介绍了C语言的类型转换', 0,
        '/profile/upload/2025/09/29/15359500093244100_a700x398_20250929215107A001.jpg', NULL,
        '<div data-inline-code-theme=\"red\" data-code-block-theme=\"tomorrow-night\"><h3 data-lines=\"1\" data-sign=\"ec126321a81ee64fc162216ad45b92f6\" id=\"%E5%85%B3%E9%94%AE%E8%AF%8D\"><a href=\"#%E5%85%B3%E9%94%AE%E8%AF%8D\" class=\"anchor\"></a>关键词</h3>\n<ul class=\"cherry-list__default\" data-sign=\"3d83990612248603aa2b55ffbceefb59\" data-lines=\"2\"><li><p>浮点数的数据储存方式</p></li><li><p>变量的自动转化</p></li></ul><h2 data-lines=\"1\" data-sign=\"ac9c1a41756496c3f855bf3ca6a73eff\" id=\"%E5%89%8D%E8%A8%80\"><a href=\"#%E5%89%8D%E8%A8%80\" class=\"anchor\"></a>前言</h2><p data-lines=\"1\" data-type=\"p\" data-sign=\"9d5aba8c294734c375d342ee2e1780b21\">为了探究变量自动转换的问题，我们首先需要知道为什么程序中需要有变量类型的存在？</p><p data-lines=\"2\" data-type=\"p\" data-sign=\"88a1381182777fe1beae78530fe090b72\">我们知道，人类发明的目的是为了更好得改善生活体验，其创造出的每个东西都有其存在的目的和价值。发明文字，是为了更好去进行个体交流；发明纸笔，是为了更好去传承经验和文明；而对于编程，其诞生的目的就是描述现实中的问题并丢给计算机快速解决。比如说，小明想要尽快搭车去学校，对于这个问题，由于选取的路线、车辆不同，转场时机不同，最后的结果可能有多种。对于人而言，一个个去模拟计算这个过程耗时极大的。而编程就是用计算机语言去描述这个问题，再利用计算机高效的处理效率快速解决问题。</p><p data-lines=\"2\" data-type=\"p\" data-sign=\"d649c1cf4c0d35e0bcd99502b08769742\">为了描述这个问题，我们需要先创建问题的主体（小明）以及主体作用的对象（学校）和行为（搭校车）。这里的主体和作用对象就是程序中需要声明的变量，而行为就是程序另外一个重要组成部分——函数。</p><p data-lines=\"2\" data-type=\"p\" data-sign=\"9c3e992a8712992743ec7d06818ac5542\">由于现实中对象的特征不同，因此转化为计算机变量对应的类型也不一样，常见的种类大致可以划分为：整型变量类型、字符串变量类型、浮点变量类型。本文主要围绕的，即是整型变量和浮点变量间的关系</p><h3 data-lines=\"1\" data-sign=\"65330317858b993c12952081c90c2020\" id=\"%E5%8F%98%E9%87%8F%E7%9A%84%E5%82%A8%E5%AD%98%E6%96%B9%E5%BC%8F\"><a href=\"#%E5%8F%98%E9%87%8F%E7%9A%84%E5%82%A8%E5%AD%98%E6%96%B9%E5%BC%8F\" class=\"anchor\"></a>变量的储存方式</h3><p data-lines=\"1\" data-type=\"p\" data-sign=\"882577c91528f74f753e19ac1cf318ca1\">我们都知道，计算机处理器的核心组件为二极管，本质上只能表示和处理二进制数据。而我们现在接触的编程语言之所以能够表示更加复杂的内容，是因为经过了计算机操作系统等软硬件的层层封装，把底层的二进制实现给隐藏起来。知道变量的二进制储存形式，将会对我们的代码理解、算法设计带来巨大的好处。</p><p data-lines=\"2\" data-type=\"p\" data-sign=\"36bd28600cd1767be3d51f2da4569cfd2\">计算机上的所有文件本质都是一串01二进制码，变量也不例外。</p><p data-lines=\"2\" data-type=\"p\" data-sign=\"7e4b5ad34ebfe98df86c78eaebd4ba5f2\">在学习字符串部分，我们不难知道，在相同编码规范下的字符，其实际储存的数值和真实数据之间是一个一一映射的关系。拿ASCLL编码举例，字符a对应数值97，二进制数值01100001（8bit，1Byte），于是我们可以通过这样的映射规则去利用二进制编码储存我们想要的数据。</p><p data-lines=\"2\" data-type=\"p\" data-sign=\"57896b89112b115097593191e3f64f462\">整型变量类型和浮点变量类型都是数的类型，本身组成部分就可以用二进制来表示，因此不需要实际数据和储存数据之间的转化关系表，只需要处理其中的正负值、小数值即可。</p><h4 data-lines=\"1\" data-sign=\"11c9bc8392ec4c7e4c03500a43870748\" id=\"%E6%95%B4%E5%9E%8B%E5%8F%98%E9%87%8F%E7%9A%84%E5%82%A8%E5%AD%98%E6%96%B9%E5%BC%8F\"><a href=\"#%E6%95%B4%E5%9E%8B%E5%8F%98%E9%87%8F%E7%9A%84%E5%82%A8%E5%AD%98%E6%96%B9%E5%BC%8F\" class=\"anchor\"></a>整型变量的储存方式</h4><p data-lines=\"1\" data-type=\"p\" data-sign=\"3d5d6c68e5b1ba9cb199389e1ee10d551\">按照需求，整型变量需要能表示一定范围内的整数，包括正数以及负数。正数可以直接用二进制码进行表示，而为了解决负数表示的问题，编程语言开发者引入了一个补码的形式</p><h5 data-lines=\"2\" data-sign=\"78ebb3b3b07816e50ff8ec1b0a52ab03\" id=\"%E8%A1%A5%E7%A0%81\"><a href=\"#%E8%A1%A5%E7%A0%81\" class=\"anchor\"></a>补码</h5><p data-lines=\"12\" data-type=\"p\" data-sign=\"9dc04fbe62ffed15260ed18db0d258c612\">补码的目的是实现正负数的储存、将减法转变为加法以及统一正负数的储存与运算，转换规则如下：<br><strong>正数补码:</strong>与原码相同<br>例如：十进制 <code>5</code>（假设用 8 位存储）<br>原码 = 补码 = <code>00000101</code><br><strong>负数补码</strong>：先取其绝对值原码，再按位取反，最后加1<br>例如：十进制 <code>-5</code>（8 位存储）<br>绝对值原码：<code>00000101</code><br>反码：（按位取反）：<code>11111010</code><br>补码（反码 + 1）：<code>11111011</code><br>按位取反后的反码与源码相加能溢出归零，因此这里的取反相当于取了一个可消去原码数值的”负数，实现了负数的表示（类比自然数中的相反数定义：两个数相加等于零，则一个数就是另一个数的负值）<br>同时，取反前后的二进制码普遍的特点是第一个二进制位正数为0，负数为1。为了统一规范，定第一个二进制位为符号位，因此，n字节的整型变量可表示范围为<br><span class=\"Cherry-InlineMath\" data-type=\"mathBlock\"\n        data-lines=\"2\">$-2^{(n-1)} \\sim 2^{(n-1)}-1$</span><br><span class=\"Cherry-InlineMath\" data-type=\"mathBlock\"\n        data-lines=\"2\">$Range : -32768 \\sim 32767$</span><br>int 变量类型对应4字节空间，可以储存的整数数范围为：<br><span class=\"Cherry-InlineMath\" data-type=\"mathBlock\"\n        data-lines=\"2\">$Boundary = 2^{(n-1)} =2^{ (4*4-1)} = 2^{15} = 32768$</span></p>\n\n<h3 data-lines=\"1\" data-sign=\"2a6174a0333c398b333dce677e27b10a\" id=\"%E6%B5%AE%E7%82%B9%E6%95%B0%E5%82%A8%E5%AD%98%E6%96%B9%E5%BC%8F\"><a href=\"#%E6%B5%AE%E7%82%B9%E6%95%B0%E5%82%A8%E5%AD%98%E6%96%B9%E5%BC%8F\" class=\"anchor\"></a>浮点数储存方式</h3>\n\n<blockquote data-lines=\"2\" data-sign=\"b295c4a56d28aa4fcb6ac73671e62a53_2\">因为本人也没有系统性了解浮点数储存方式，因此暂贴一篇文章，留待后面进行补充</blockquote><p data-lines=\"2\" data-type=\"p\" data-sign=\"35c9e170a62c4eb1dab5b5b0e979878f2\">参考资料：<a href=\"https://zhuanlan.zhihu.com/p/343033661\">zhuanlan.zhihu.com</a></p>\n\n<h2 data-lines=\"1\" data-sign=\"6f12aef79787bb0c37dfd1edf4342b94\" id=\"%E5%8F%98%E9%87%8F%E7%9A%84%E8%87%AA%E5%8A%A8%E8%BD%AC%E5%8C%96\"><a href=\"#%E5%8F%98%E9%87%8F%E7%9A%84%E8%87%AA%E5%8A%A8%E8%BD%AC%E5%8C%96\" class=\"anchor\"></a>变量的自动转化</h2><p data-lines=\"3\" data-type=\"p\" data-sign=\"9c1bde1a0193d0a96c6a476223e568a33\">在计算机编程中，时常会遇到不同类型的数值变量计算问题。对于这个问题，理论上应该是先把所有参与运算的变量统一为标准类型，然后再进行计算，确保计算方式以及存储精度的统一。<br>不过，刚刚学习C语言的小家伙往往意识不到变量不统一带来的问题，经常出现计算表达式中int、float、double互用的场景，但又能正常运行，这是什么原因呢？</p>\n\n<h3 data-lines=\"1\" data-sign=\"75e3db6b8c11eab3c41d95996c6eb34c\" id=\"%E4%B8%87%E8%83%BD%E7%9A%84%E7%BC%96%E8%AF%91%E5%99%A8\"><a href=\"#%E4%B8%87%E8%83%BD%E7%9A%84%E7%BC%96%E8%AF%91%E5%99%A8\" class=\"anchor\"></a>万能的编译器</h3>\n\n<blockquote data-lines=\"2\" data-sign=\"6842e5f248ae40f79946b13918cf23e7_2\">现代编译器设计十分完备，在代码进行编译前会进行错误检查。对于一些常见的错误，编译器会自动进行纠正，例如这里的变量类型转换。</blockquote><p data-lines=\"2\" data-type=\"p\" data-sign=\"49a0f6dd47d62df0e89d59c6c85545562\">从编写程序代码到在机器上运行，其中不可或缺的步骤就是利用编译器进行编译（链接）。编译器编译过程大致分为以下几个阶段：</p><ol class=\"cherry-list__default\" start=\"1\" data-sign=\"dccc068755f383dab5606915e7da908e\" data-lines=\"5\"><li><p>词法分析</p></li><li><p>语法分析</p></li><li><p>语义分析</p></li><li><p>中间代码生成</p></li><li><p>代码优化目标代码生成</p></li></ol><p data-lines=\"4\" data-type=\"p\" data-sign=\"8cc6e61afa4f4cb150dcb0b60f194cc24\"><img alt=\"image 1\" src=\"https://img2024.cnblogs.com/blog/3672454/202509/3672454-20250926205521816-1804090514.png\"><br>其中，语义分析到目标代码生成过程，编译器会自动检查并进行必要的类型转换。在语义分析阶段，编译器会检查抽象语法树，检查表达式中的操作数的数据类型是否匹配，如果不匹配，则触发转换逻辑。<br>触发转换逻辑后，编译器首先会检查是否符合<strong>语言的隐式转换规则</strong>（如“拓宽转换”允许int → float，但是“缩窄转换可能被禁止或者警告，如flota → int），然后<strong>在生成中间代码时插入专门的转换指令</strong></p><blockquote data-lines=\"1\" data-sign=\"4b86810cb3916a5acf32ae98bf8382e7_1\">编写代码时可以注意制定正确的变量类型，避免不必要的类型转换指令开销</blockquote><p data-lines=\"2\" data-type=\"p\" data-sign=\"ead4815f83611e840f792231a4a79db12\"><img alt=\"image 2\" src=\"https://img2024.cnblogs.com/blog/3672454/202509/3672454-20250926205552143-194560758.png\"></p>\n\n<h3 data-lines=\"1\" data-sign=\"3068eed0b157b22a230f04fdc2405347\" id=\"%E5%85%81%E8%AE%B8%E7%9A%84%E8%BD%AC%E6%8D%A2%E8%A7%84%E5%88%99\"><a href=\"#%E5%85%81%E8%AE%B8%E7%9A%84%E8%BD%AC%E6%8D%A2%E8%A7%84%E5%88%99\" class=\"anchor\"></a>允许的转换规则</h3><p data-lines=\"2\" data-type=\"p\" data-sign=\"447b3104038e54e78439940af2749cfd2\">编译器支持显式转换和隐式转换两种方式。显式转换即程序员在代码中使用<code>(&quot;指定转换类型&quot;)</code>将变量转换为指定类型。</p><p data-lines=\"4\" data-type=\"p\" data-sign=\"2f1f2d2fa724be6c7868de207cabeded4\"><code>`\nchar ch = &#x27;a&#x27;;\nint temp;\ntemp = (int)ch;\n// temp 接收&#x27;a&#x27;对应转换为int型变量的值\n// 字符 --&gt; 整型的值对应字符对应的ASCLL码值\n// &#x27;a&#x27;对应ASCLL码表值为97，因此这里temp值对应更新为97\n`</code>由于这种类型转换是程序员手动进行的，程序员知悉其转换对应带来的信息损失，评估并解决其潜在问题，因此编译器相信程序员的选择，不会出现问题报错。<br>隐式转换即程序员没有指定变量数据类型转换，但在程序计算部分需要进行数据转换的地方，编译器会根据一定规则进行安全的自动转换。<br>隐式数据类型转换一般遵循“大范围类型” --&gt; “大范围类型”的转换，避免数据丢失。</p><blockquote data-lines=\"1\" data-sign=\"0170e8ad50dfc197dd58b8ea20b9d0e3_1\">这里的“范围”可以看做变量能够蕴含的信息量。例如，整型变量只能表达整数，而浮点型变量可以表达所有实数，因此范围：浮点型 &gt; 整型</blockquote><p data-lines=\"10\" data-type=\"p\" data-sign=\"44f86e049f24d197617c956b379a9b1f10\">当程序需要进行“大范围类型”--&gt;“小范围类型”的隐式操作时，编译器不确定这样的转换操作带来的信息缺失/变换是否会对程序产生危害，因此输出错误报错，提示程序员可能存在的问题，有程序员定夺是否进行变量转换。<br>常见允许的转换规则如下：<br>拓宽转换：<br>bool → char/int/long<br>char → short/int/long<br>int → long/float/double<br>float → double<br>缩窄转换<br>int → char</p><blockquote data-lines=\"1\" data-sign=\"92fb2f4e020e5d4cfc4ed745fe459fda_1\">注意，待转换变量值需要在目标类型变量的取值范围内。例如，char接受（-128~127）范围内的值，则待转换的int类型变量值不能超过这个范围，否则会报错</blockquote>\n\n<h2 data-lines=\"2\" data-sign=\"5ed01ee3188551bb6d7f71a03f8d01bf\" id=\"%E6%80%BB%E7%BB%93\"><a href=\"#%E6%80%BB%E7%BB%93\" class=\"anchor\"></a>总结</h2><p data-lines=\"3\" data-type=\"p\" data-sign=\"a11a41e3de8ac8948a6fd453f0685fde3\">总而言之，编译器在编译程序的过程中需要确保生成的二进制文件在运行时不会出现重大错误，因此编译器对于隐式转换错误部分会直接产生报错退出，而对于程序员手动操作的显式转换部分，则相信程序员的设计不进行报错。理解这个point也就不难理解显式/隐式类型转换之间的关系。<br>在计算机编程中我们经常会遇到类似难以理解区分的概念，此时我们不妨去了解一下概念底层相关的计算机软硬件设计。在了解这些设计过程中你一定会对原有的问题和概念有深刻而清晰的认知。毕竟，现在计算机理论应用都是基于计算机体系机构一层层的封装与继承，了解底层，就掌握了程序运行的心脏。</p>\n\n<h2 data-lines=\"1\" data-sign=\"207c0ff6ee1d552b8f6915da6bf31504\" id=\"%E5%8F%82%E8%80%83%E6%96%87%E7%8C%AE\"><a href=\"#%E5%8F%82%E8%80%83%E6%96%87%E7%8C%AE\" class=\"anchor\"></a>参考文献</h2><p data-lines=\"3\" data-type=\"p\" data-sign=\"eb32630f6b9c36d244c7a3fc803898073\"><a href=\"https://zhuanlan.zhihu.com/p/343033661\">zhuanlan.zhihu.com</a><br><a href=\"https://zhuanlan.zhihu.com/p/602969106?share_code=aTTlaYdyjhBg&amp;utm_psn=1954629083469176983\">zhuanlan.zhihu.com</a></p>\n</div>',
        '### 关键词\n- 浮点数的数据储存方式\n- 变量的自动转化\n## 前言\n为了探究变量自动转换的问题，我们首先需要知道为什么程序中需要有变量类型的存在？\n\n我们知道，人类发明的目的是为了更好得改善生活体验，其创造出的每个东西都有其存在的目的和价值。发明文字，是为了更好去进行个体交流；发明纸笔，是为了更好去传承经验和文明；而对于编程，其诞生的目的就是描述现实中的问题并丢给计算机快速解决。比如说，小明想要尽快搭车去学校，对于这个问题，由于选取的路线、车辆不同，转场时机不同，最后的结果可能有多种。对于人而言，一个个去模拟计算这个过程耗时极大的。而编程就是用计算机语言去描述这个问题，再利用计算机高效的处理效率快速解决问题。\n\n为了描述这个问题，我们需要先创建问题的主体（小明）以及主体作用的对象（学校）和行为（搭校车）。这里的主体和作用对象就是程序中需要声明的变量，而行为就是程序另外一个重要组成部分——函数。\n\n由于现实中对象的特征不同，因此转化为计算机变量对应的类型也不一样，常见的种类大致可以划分为：整型变量类型、字符串变量类型、浮点变量类型。本文主要围绕的，即是整型变量和浮点变量间的关系\n### 变量的储存方式\n我们都知道，计算机处理器的核心组件为二极管，本质上只能表示和处理二进制数据。而我们现在接触的编程语言之所以能够表示更加复杂的内容，是因为经过了计算机操作系统等软硬件的层层封装，把底层的二进制实现给隐藏起来。知道变量的二进制储存形式，将会对我们的代码理解、算法设计带来巨大的好处。\n\n计算机上的所有文件本质都是一串01二进制码，变量也不例外。\n\n在学习字符串部分，我们不难知道，在相同编码规范下的字符，其实际储存的数值和真实数据之间是一个一一映射的关系。拿ASCLL编码举例，字符a对应数值97，二进制数值01100001（8bit，1Byte），于是我们可以通过这样的映射规则去利用二进制编码储存我们想要的数据。\n\n整型变量类型和浮点变量类型都是数的类型，本身组成部分就可以用二进制来表示，因此不需要实际数据和储存数据之间的转化关系表，只需要处理其中的正负值、小数值即可。\n#### 整型变量的储存方式\n按照需求，整型变量需要能表示一定范围内的整数，包括正数以及负数。正数可以直接用二进制码进行表示，而为了解决负数表示的问题，编程语言开发者引入了一个补码的形式\n\n##### 补码\n补码的目的是实现正负数的储存、将减法转变为加法以及统一正负数的储存与运算，转换规则如下：\n**正数补码:**与原码相同\n例如：十进制 `5`（假设用 8 位存储）\n原码 = 补码 = `00000101`\n**负数补码**：先取其绝对值原码，再按位取反，最后加1\n例如：十进制 `-5`（8 位存储）\n绝对值原码：`00000101`\n反码：（按位取反）：`11111010`\n补码（反码 + 1）：`11111011`\n按位取反后的反码与源码相加能溢出归零，因此这里的取反相当于取了一个可消去原码数值的”负数，实现了负数的表示（类比自然数中的相反数定义：两个数相加等于零，则一个数就是另一个数的负值）\n同时，取反前后的二进制码普遍的特点是第一个二进制位正数为0，负数为1。为了统一规范，定第一个二进制位为符号位，因此，n字节的整型变量可表示范围为\n$-2^{(n-1)} \\sim 2^{(n-1)}-1$\n$Range : -32768 \\sim 32767$\nint 变量类型对应4字节空间，可以储存的整数数范围为：\n$Boundary = 2^{(n-1)} =2^{ (4*4-1)} = 2^{15} = 32768$\n### 浮点数储存方式\n\n>因为本人也没有系统性了解浮点数储存方式，因此暂贴一篇文章，留待后面进行补充\n\n参考资料：[zhuanlan.zhihu.com](https://zhuanlan.zhihu.com/p/343033661)\n## 变量的自动转化\n\n在计算机编程中，时常会遇到不同类型的数值变量计算问题。对于这个问题，理论上应该是先把所有参与运算的变量统一为标准类型，然后再进行计算，确保计算方式以及存储精度的统一。\n不过，刚刚学习C语言的小家伙往往意识不到变量不统一带来的问题，经常出现计算表达式中int、float、double互用的场景，但又能正常运行，这是什么原因呢？\n### 万能的编译器\n\n>现代编译器设计十分完备，在代码进行编译前会进行错误检查。对于一些常见的错误，编译器会自动进行纠正，例如这里的变量类型转换。\n\n从编写程序代码到在机器上运行，其中不可或缺的步骤就是利用编译器进行编译（链接）。编译器编译过程大致分为以下几个阶段：\n1. 词法分析\n2. 语法分析\n3. 语义分析\n4. 中间代码生成\n5. 代码优化目标代码生成\n\n![image 1](https://img2024.cnblogs.com/blog/3672454/202509/3672454-20250926205521816-1804090514.png)\n其中，语义分析到目标代码生成过程，编译器会自动检查并进行必要的类型转换。在语义分析阶段，编译器会检查抽象语法树，检查表达式中的操作数的数据类型是否匹配，如果不匹配，则触发转换逻辑。\n触发转换逻辑后，编译器首先会检查是否符合**语言的隐式转换规则**（如“拓宽转换”允许int → float，但是“缩窄转换可能被禁止或者警告，如flota → int），然后**在生成中间代码时插入专门的转换指令**\n>编写代码时可以注意制定正确的变量类型，避免不必要的类型转换指令开销\n\n![image 2](https://img2024.cnblogs.com/blog/3672454/202509/3672454-20250926205552143-194560758.png)\n### 允许的转换规则\n\n编译器支持显式转换和隐式转换两种方式。显式转换即程序员在代码中使用`(\"指定转换类型\")`将变量转换为指定类型。\n\n```\nchar ch = \'a\';\nint temp;\ntemp = (int)ch;\n// temp 接收\'a\'对应转换为int型变量的值\n// 字符 --> 整型的值对应字符对应的ASCLL码值\n// \'a\'对应ASCLL码表值为97，因此这里temp值对应更新为97\n```由于这种类型转换是程序员手动进行的，程序员知悉其转换对应带来的信息损失，评估并解决其潜在问题，因此编译器相信程序员的选择，不会出现问题报错。\n隐式转换即程序员没有指定变量数据类型转换，但在程序计算部分需要进行数据转换的地方，编译器会根据一定规则进行安全的自动转换。\n隐式数据类型转换一般遵循“大范围类型” --> “大范围类型”的转换，避免数据丢失。\n>这里的“范围”可以看做变量能够蕴含的信息量。例如，整型变量只能表达整数，而浮点型变量可以表达所有实数，因此范围：浮点型 > 整型\n\n当程序需要进行“大范围类型”-->“小范围类型”的隐式操作时，编译器不确定这样的转换操作带来的信息缺失/变换是否会对程序产生危害，因此输出错误报错，提示程序员可能存在的问题，有程序员定夺是否进行变量转换。\n常见允许的转换规则如下：\n拓宽转换：\nbool → char/int/long\nchar → short/int/long\nint → long/float/double\nfloat → double\n缩窄转换\nint → char\n>注意，待转换变量值需要在目标类型变量的取值范围内。例如，char接受（-128~127）范围内的值，则待转换的int类型变量值不能超过这个范围，否则会报错\n\n## 总结\n\n总而言之，编译器在编译程序的过程中需要确保生成的二进制文件在运行时不会出现重大错误，因此编译器对于隐式转换错误部分会直接产生报错退出，而对于程序员手动操作的显式转换部分，则相信程序员的设计不进行报错。理解这个point也就不难理解显式/隐式类型转换之间的关系。\n在计算机编程中我们经常会遇到类似难以理解区分的概念，此时我们不妨去了解一下概念底层相关的计算机软硬件设计。在了解这些设计过程中你一定会对原有的问题和概念有深刻而清晰的认知。毕竟，现在计算机理论应用都是基于计算机体系机构一层层的封装与继承，了解底层，就掌握了程序运行的心脏。\n## 参考文献\n\n[zhuanlan.zhihu.com](https://zhuanlan.zhihu.com/p/343033661)\n[zhuanlan.zhihu.com](https://zhuanlan.zhihu.com/p/602969106?share_code=aTTlaYdyjhBg&utm_psn=1954629083469176983)',
        29, 2629, 0, NULL, '1', 0, '', '4', '3', 0, '2025-09-26 13:49:58', '2025-09-26 13:49:58'),
       (6, '测试', '测试', '测试', 0,
        '/profile/upload/2025/10/04/4DF0CBE089611AD19959AA4ABDC88E2D_20251004130654A001.jpg', NULL, '<p>测试文章</p>',
        NULL, 6, 4, 0, NULL, '0', 0, 'HTML,CSS', '4', '2', 0, '2025-10-04 05:07:17', '2025-10-04 05:07:17');
/*!40000 ALTER TABLE `blog_article` ENABLE KEYS */;
UNLOCK
TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trig_blog_article_before_insert` BEFORE INSERT ON `blog_article` FOR EACH ROW BEGIN
    -- 根据编辑器类型自动计算字数
    IF NEW.editor = '富文本' AND NEW.content IS NOT NULL THEN
        SET NEW.words = CHAR_LENGTH(remove_html_tags(NEW.content));  -- 去除HTML后计算字符数
    ELSEIF NEW.editor = 'Markdown' AND NEW.content_markdown IS NOT NULL THEN
        SET NEW.words = CHAR_LENGTH(NEW.content_markdown);  -- 直接计算Markdown字符数
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trig_blog_article_before_update` BEFORE UPDATE ON `blog_article` FOR EACH ROW BEGIN
    -- 仅当内容发生变更时重新计算
    IF NEW.content != OLD.content OR NEW.content_markdown != OLD.content_markdown THEN
        IF NEW.editor = '富文本' AND NEW.content IS NOT NULL THEN
            SET NEW.words = CHAR_LENGTH(remove_html_tags(NEW.content));
        ELSEIF NEW.editor = 'Markdown' AND NEW.content_markdown IS NOT NULL THEN
            SET NEW.words = CHAR_LENGTH(NEW.content_markdown);
        END IF;
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `blog_classify`
--

DROP TABLE IF EXISTS `blog_classify`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `blog_classify`
(
    `id`        bigint unsigned NOT NULL AUTO_INCREMENT COMMENT '分类唯一标识符，主键，自增',
    `name`      varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '分类名称，最大长度255字符',
    `status`    tinyint(1) NOT NULL DEFAULT '0' COMMENT '分类状态：0-启用，1-弃用，默认为0',
    `introduce` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci COMMENT '分类详细介绍，支持较长文本内容',
    `img`       varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '分类封面图片URL，最大长度500字符，支持完整路径',
    `color`     varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '分类标题颜色代码（如#66ccff），格式为#后接6位十六进制',
    PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='博客分类信息表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `blog_classify`
--

LOCK
TABLES `blog_classify` WRITE;
/*!40000 ALTER TABLE `blog_classify` DISABLE KEYS */;
INSERT INTO `blog_classify` (`id`, `name`, `status`, `introduce`, `img`, `color`)
VALUES (1, 'Java', 0, '与Java相关的文章',
        '/profile/upload/2025/09/15/9E74DA649C561B348DFFE62F58964A28_20250915230118A001.jpg', 'rgba(102, 204, 255, 1)'),
       (2, '二次元', 0, '收录与二刺螈相关的文章',
        '/profile/upload/2025/09/15/{e84fb869-5751-a948-9ed0-5106137a7e06}_20250915230411A002.jpg',
        'rgba(0, 217, 255, 1)'),
       (3, 'Vue', 0, '本分类收集一些与Vue相关的文章', '/profile/upload/2025/09/26/preview2_20250926223042A002.jpg',
        'rgba(30, 255, 0, 1)');
/*!40000 ALTER TABLE `blog_classify` ENABLE KEYS */;
UNLOCK
TABLES;

--
-- Table structure for table `blog_column`
--

DROP TABLE IF EXISTS `blog_column`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `blog_column`
(
    `id`        bigint unsigned NOT NULL AUTO_INCREMENT COMMENT '专栏唯一标识符，主键，自增',
    `name`      varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '专栏名称，最大长度255字符',
    `status`    tinyint(1) NOT NULL DEFAULT '0' COMMENT '专栏状态：0-启用，1-弃用，默认为0',
    `introduce` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci COMMENT '专栏详细介绍，支持较长文本内容',
    `img`       varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '专栏封面图片URL，最大长度500字符，支持完整路径',
    PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='博客专栏信息表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `blog_column`
--

LOCK
TABLES `blog_column` WRITE;
/*!40000 ALTER TABLE `blog_column` DISABLE KEYS */;
INSERT INTO `blog_column` (`id`, `name`, `status`, `introduce`, `img`)
VALUES (1, 'Vsinger', 0, '这个专栏用于介绍与虚拟歌姬相关的内容',
        '/profile/upload/2025/09/15/Vsinger全员11_20250915224434A001.png'),
       (2, '游记', 1, '这个专栏用于收录站长的游记', NULL),
       (4, '地平线', 0, '地平线',
        '/profile/upload/2025/09/26/a8ec8a13632762d0f703154e2fb41ffa513d279768b3_20250926223654A003.jpg');
/*!40000 ALTER TABLE `blog_column` ENABLE KEYS */;
UNLOCK
TABLES;

--
-- Table structure for table `blog_config`
--

DROP TABLE IF EXISTS `blog_config`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `blog_config`
(
    `id`                  bigint NOT NULL AUTO_INCREMENT COMMENT '配置ID',
    `avatar`              varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '头像路径',
    `motto`               varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '个人格言',
    `site_name`           varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '网站名称',
    `blogger_name`        varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '博主姓名',
    `comment_enabled`     tinyint unsigned DEFAULT '1' COMMENT '是否开启留言板（0-关闭，1-开启）',
    `note_enabled`        tinyint unsigned DEFAULT '1' COMMENT '是否开启随笔（0-关闭，1-开启）',
    `friend_link_enabled` tinyint unsigned DEFAULT '1' COMMENT '是否开启友链（0-关闭，1-开启）',
    `album_enabled`       tinyint unsigned DEFAULT '1' COMMENT '是否开启图库（0-关闭，1-开启）',
    `intro_bg_img`        varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '个人简介背景',
    `personal_site`       varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '个人站点',
    `filing_information`  varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '备案信息',
    PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='博客系统配置表（无时间字段）';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `blog_config`
--

LOCK
TABLES `blog_config` WRITE;
/*!40000 ALTER TABLE `blog_config` DISABLE KEYS */;
INSERT INTO `blog_config` (`id`, `avatar`, `motto`, `site_name`, `blogger_name`, `comment_enabled`, `note_enabled`,
                           `friend_link_enabled`, `album_enabled`, `intro_bg_img`, `personal_site`,
                           `filing_information`)
VALUES (1, '/profile/upload/2025/10/02/哆啦A梦_20251002205816A002.jpg', '挑战无处不在，为梦越战越勇！', 'Wisteria\'s Blog','Wisteria',1,1,1,1,'/profile/upload/2025/10/02/3f06da5ffa977f859773484b208eff02_20251002205847A003.png','https://www.wisteria0712.top','zanwu');
/*!40000 ALTER TABLE `blog_config` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `blog_essay`
--

DROP TABLE IF EXISTS `blog_essay`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `blog_essay` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT COMMENT '随笔唯一标识符，主键，自增',
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '随笔标题，最大长度255字符',
  `status` tinyint(1) NOT NULL DEFAULT '0' COMMENT '随笔状态：0-已发布，1-未发布，默认为0',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci COMMENT '随笔主体内容，支持长文本，允许为空',
  `color` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '随笔标题颜色代码（如#66ccff），格式为#后接6位十六进制',
  `createtime` timestamp NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间，自动插入当前时间',
  `updatetime` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间，自动插入并随更新修改',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='博客随笔信息表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `blog_essay`
--

LOCK TABLES `blog_essay` WRITE;
/*!40000 ALTER TABLE `blog_essay` DISABLE KEYS */;
INSERT INTO `blog_essay` (`id`, `title`, `status`, `content`, `color`, `createtime`, `updatetime`) VALUES (1,'我的鬼点子',0,'<p>demo  好好好</p>','rgba(255, 0, 0, 1)','2025-09-15 15:28:13','2025-09-15 15:28:13'),(2,'整蛊大法',0,'<p>嗨嗨嗨<img src=\"/dev-api/profile/upload/2025/09/15/4F47BDA4C1C14641789CB612D442AF9B_20250915232846A001.jpg\"></p>','rgba(0, 255, 21, 1)','2025-09-15 15:28:47','2025-09-30 06:28:27'),(3,'丹东',0,'<p>得到的</p>','rgba(168, 25, 25, 1)','2025-09-26 07:58:19','2025-09-26 07:58:19');
/*!40000 ALTER TABLE `blog_essay` ENABLE KEYS */;
UNLOCK
TABLES;

--
-- Table structure for table `blog_friend_links`
--

DROP TABLE IF EXISTS `blog_friend_links`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `blog_friend_links`
(
    `id`       bigint unsigned NOT NULL AUTO_INCREMENT COMMENT '友链唯一标识符，主键，自增',
    `name`     varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '友链名称，最大长度255字符',
    `sentence` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci COMMENT '友链个性签名，支持长文本内容',
    `status`   tinyint(1) NOT NULL DEFAULT '0' COMMENT '友链状态：0-已公布，1-未公布，默认为0',
    `color`    varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '友链主色调代码（如#66ccff），格式为#后接6位十六进制',
    `address`  varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '友链地址，最大长度500字符，支持完整URL路径',
    `img`      varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '友链展示图片URL，最大长度500字符',
    PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='博客友情链接信息表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `blog_friend_links`
--

LOCK
TABLES `blog_friend_links` WRITE;
/*!40000 ALTER TABLE `blog_friend_links` DISABLE KEYS */;
INSERT INTO `blog_friend_links` (`id`, `name`, `sentence`, `status`, `color`, `address`, `img`)
VALUES (4, '藤Wisteria', '挑战无处不在，为梦越战越勇！', 0, 'rgba(102, 204, 255, 1)',
        'https://space.bilibili.com/1048720659?spm_id_from=333.1007.0.0',
        '/profile/upload/2025/10/01/哆啦A梦头像_20251001000550A001.jpg');
/*!40000 ALTER TABLE `blog_friend_links` ENABLE KEYS */;
UNLOCK
TABLES;

--
-- Table structure for table `blog_guestbook`
--

DROP TABLE IF EXISTS `blog_guestbook`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `blog_guestbook`
(
    `id`          bigint                                                       NOT NULL AUTO_INCREMENT COMMENT '留言ID',
    `content`     text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '留言内容',
    `nickname`    varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '昵称',
    `email`       varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '邮箱（可选）',
    `parent_id`   bigint                                                        DEFAULT '0' COMMENT '父留言ID（0=根留言）',
    `status`      tinyint unsigned DEFAULT '0' COMMENT '状态：0-已审核，1-已删除，2-待审核',
    `uid`         varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '用户id',
    `public_time` datetime                                                     NOT NULL ON UPDATE CURRENT_TIMESTAMP COMMENT '发布时间',
    PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='博客留言板表（无时间字段）';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `blog_guestbook`
--

LOCK
TABLES `blog_guestbook` WRITE;
/*!40000 ALTER TABLE `blog_guestbook` DISABLE KEYS */;
INSERT INTO `blog_guestbook` (`id`, `content`, `nickname`, `email`, `parent_id`, `status`, `uid`, `public_time`)
VALUES (19, '<p>你好</p>', 'Wisteria', '', 0, 0, '1', '2025-10-04 00:37:03');
/*!40000 ALTER TABLE `blog_guestbook` ENABLE KEYS */;
UNLOCK
TABLES;

--
-- Table structure for table `blog_images`
--

DROP TABLE IF EXISTS `blog_images`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `blog_images`
(
    `id`       bigint                                                        NOT NULL AUTO_INCREMENT COMMENT '图片唯一ID',
    `title`    varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '图片标题',
    `status`   tinyint unsigned DEFAULT '0' COMMENT '状态: 0-已发布, 1-未发布',
    `pid`      bigint                                                        NOT NULL COMMENT '所属相册ID（关联blog_album.id）',
    `img_path` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '图片存储路径（必须字段）',
    PRIMARY KEY (`id`) USING BTREE,
    KEY        `idx_pid` (`pid`) USING BTREE,
    KEY        `idx_status` (`status`) USING BTREE,
    CONSTRAINT `fk_album` FOREIGN KEY (`pid`) REFERENCES `blog_album` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
    CONSTRAINT `chk_status` CHECK ((`status` in (0, 1)))
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='博客相册图片表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `blog_images`
--

LOCK
TABLES `blog_images` WRITE;
/*!40000 ALTER TABLE `blog_images` DISABLE KEYS */;
INSERT INTO `blog_images` (`id`, `title`, `status`, `pid`, `img_path`)
VALUES (1, '洛天依1', 0, 1, '/profile/upload/2025/10/02/洛天依_20251002142641A001.jpg'),
       (2, '洛天依2', 0, 1, '/profile/upload/2025/10/02/Luo Tianyi_20251002142850A002.jpg'),
       (3, '洛天依3', 0, 1, '/profile/upload/2025/10/02/洛天依7_20251002142923A003.png'),
       (4, '言和1', 0, 2, '/profile/upload/2025/10/02/言和1_20251002142947A004.png'),
       (5, '言和2', 0, 2, '/profile/upload/2025/10/02/言和2_20251002142957A005.png'),
       (6, '言和3', 1, 2, '/profile/upload/2025/10/02/言和3_20251002143009A006.png'),
       (7, 'FH4-1', 0, 7, '/profile/upload/2025/10/02/微信图片_20251002153613_7_238_20251002155129A001.jpg'),
       (8, 'FH4-2', 0, 7, '/profile/upload/2025/10/02/微信图片_20251002153704_9_238_20251002155140A002.jpg'),
       (9, 'FH4-3', 0, 7, '/profile/upload/2025/10/02/微信图片_20251002153717_11_238_20251002155151A003.jpg'),
       (10, 'FH4-4', 0, 7, '/profile/upload/2025/10/02/微信图片_20251002153751_12_238_20251002155202A004.jpg'),
       (11, 'FH4-5', 0, 7, '/profile/upload/2025/10/02/微信图片_20251002153752_13_238_20251002155216A005.jpg'),
       (12, 'FH4-6', 0, 7, '/profile/upload/2025/10/02/微信图片_20251002153922_15_238_20251002155231A006.jpg'),
       (13, 'FH4-7', 0, 7, '/profile/upload/2025/10/02/微信图片_20251002154005_16_238_20251002155245A007.jpg'),
       (14, 'FH4-8', 0, 7, '/profile/upload/2025/10/02/微信图片_20251002154016_17_238_20251002155256A008.jpg'),
       (15, 'FH4-9', 0, 7, '/profile/upload/2025/10/02/微信图片_20251002154137_19_238_20251002155308A009.jpg'),
       (16, 'FH4-10', 0, 7, '/profile/upload/2025/10/02/微信图片_20251002154142_22_238_20251002155325A010.jpg'),
       (17, 'FH4-11', 0, 7, '/profile/upload/2025/10/02/微信图片_20251002154202_30_238_20251002155337A011.jpg'),
       (18, 'FH4-12', 0, 7, '/profile/upload/2025/10/02/微信图片_20251002154207_32_238_20251002155420A012.jpg'),
       (19, 'FH4-13', 0, 7, '/profile/upload/2025/10/02/微信图片_20251002154439_37_238_20251002155433A013.jpg'),
       (20, 'FH4-14', 0, 7, '/profile/upload/2025/10/02/微信图片_20251002154451_39_238_20251002155443A014.jpg'),
       (21, 'FH4-15', 0, 7, '/profile/upload/2025/10/02/微信图片_20251002154534_40_238_20251002155454A015.jpg');
/*!40000 ALTER TABLE `blog_images` ENABLE KEYS */;
UNLOCK
TABLES;

--
-- Table structure for table `blog_tag`
--

DROP TABLE IF EXISTS `blog_tag`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `blog_tag`
(
    `id`     bigint unsigned NOT NULL AUTO_INCREMENT COMMENT '标签id',
    `name`   varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '标签名称',
    `status` tinyint(1) DEFAULT '0' COMMENT '标签状态',
    `color`  varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '标签颜色',
    PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='标签表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `blog_tag`
--

LOCK
TABLES `blog_tag` WRITE;
/*!40000 ALTER TABLE `blog_tag` DISABLE KEYS */;
INSERT INTO `blog_tag` (`id`, `name`, `status`, `color`)
VALUES (5, 'Vue', 0, 'rgba(0, 255, 8, 1)'),
       (6, 'HTML', 0, 'rgba(255, 221, 0, 1)'),
       (7, 'CSS', 0, 'rgba(0, 204, 255, 1)'),
       (8, 'JavaScript', 0, 'rgba(234, 255, 0, 1)'),
       (9, '洛天依', 0, 'rgba(102, 204, 255, 1)');
/*!40000 ALTER TABLE `blog_tag` ENABLE KEYS */;
UNLOCK
TABLES;

--
-- Table structure for table `email_codes`
--

DROP TABLE IF EXISTS `email_codes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `email_codes`
(
    `email`       varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
    `code`        varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
    `create_time` datetime                                                      DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
    `status`      tinyint(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `email_codes`
--

LOCK
TABLES `email_codes` WRITE;
/*!40000 ALTER TABLE `email_codes` DISABLE KEYS */;
INSERT INTO `email_codes` (`email`, `code`, `create_time`, `status`)
VALUES ('', '420979', '2025-10-03 22:36:53', 1),
       ('', '341475', '2025-10-03 22:53:23', 0);
/*!40000 ALTER TABLE `email_codes` ENABLE KEYS */;
UNLOCK
TABLES;

--
-- Table structure for table `gen_table`
--

DROP TABLE IF EXISTS `gen_table`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `gen_table`
(
    `table_id`          bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
    `table_name`        varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci  DEFAULT '' COMMENT '表名称',
    `table_comment`     varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci  DEFAULT '' COMMENT '表描述',
    `sub_table_name`    varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci   DEFAULT NULL COMMENT '关联子表的表名',
    `sub_table_fk_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci   DEFAULT NULL COMMENT '子表关联的外键名',
    `class_name`        varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci  DEFAULT '' COMMENT '实体类名称',
    `tpl_category`      varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci  DEFAULT 'crud' COMMENT '使用的模板（crud单表操作 tree树表操作）',
    `tpl_web_type`      varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci   DEFAULT '' COMMENT '前端模板类型（element-ui模版 element-plus模版）',
    `package_name`      varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci  DEFAULT NULL COMMENT '生成包路径',
    `module_name`       varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci   DEFAULT NULL COMMENT '生成模块名',
    `business_name`     varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci   DEFAULT NULL COMMENT '生成业务名',
    `function_name`     varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci   DEFAULT NULL COMMENT '生成功能名',
    `function_author`   varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci   DEFAULT NULL COMMENT '生成功能作者',
    `gen_type`          char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci       DEFAULT '0' COMMENT '生成代码方式（0zip压缩包 1自定义路径）',
    `gen_path`          varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci  DEFAULT '/' COMMENT '生成路径（不填默认项目路径）',
    `options`           varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '其它生成选项',
    `create_by`         varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci   DEFAULT '' COMMENT '创建者',
    `create_time`       datetime                                                       DEFAULT NULL COMMENT '创建时间',
    `update_by`         varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci   DEFAULT '' COMMENT '更新者',
    `update_time`       datetime                                                       DEFAULT NULL COMMENT '更新时间',
    `remark`            varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci  DEFAULT NULL COMMENT '备注',
    PRIMARY KEY (`table_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='代码生成业务表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gen_table`
--

LOCK
TABLES `gen_table` WRITE;
/*!40000 ALTER TABLE `gen_table` DISABLE KEYS */;
INSERT INTO `gen_table` (`table_id`, `table_name`, `table_comment`, `sub_table_name`, `sub_table_fk_name`, `class_name`,
                         `tpl_category`, `tpl_web_type`, `package_name`, `module_name`, `business_name`,
                         `function_name`, `function_author`, `gen_type`, `gen_path`, `options`, `create_by`,
                         `create_time`, `update_by`, `update_time`, `remark`)
VALUES (1, 'blog_tag', '标签表', NULL, NULL, 'BlogTag', 'crud', 'element-plus', 'com.wisteria.cms', 'cms', 'blogTags',
        '标签管理', '', '0', '/', '{\"parentMenuId\":2000}', 'admin', '2025-09-15 21:39:23', '', '2025-09-15 21:52:45',
        '标签表'),
       (2, 'blog_column', '博客专栏信息表', NULL, NULL, 'BlogColumn', 'crud', 'element-plus', 'com.wisteria.cms', 'cms',
        'blogColumn', '专栏管理', '', '0', '/', '{\"parentMenuId\":2000}', 'admin', '2025-09-15 22:31:34', '',
        '2025-09-15 22:35:18', '博客专栏信息表'),
       (3, 'blog_classify', '博客分类信息表', NULL, NULL, 'BlogClassify', 'crud', 'element-plus', 'com.wisteria.cms',
        'cms', 'blogClassify', '分类管理', '', '0', '/', '{\"parentMenuId\":2000}', 'admin', '2025-09-15 22:50:17', '',
        '2025-09-15 22:53:47', '博客分类信息表'),
       (4, 'blog_essay', '博客随笔信息表', NULL, NULL, 'BlogEssay', 'crud', 'element-plus', 'com.wisteria.cms', 'cms',
        'blogEssay', '随笔管理', '', '0', '/', '{\"parentMenuId\":2000}', 'admin', '2025-09-15 23:11:02', '',
        '2025-09-15 23:16:06', '博客随笔信息表'),
       (5, 'blog_friend_links', '博客友情链接信息表', NULL, NULL, 'BlogFriendLinks', 'crud', 'element-plus',
        'com.wisteria.cms', 'cms', 'blogFriendLinks', '友链管理', '', '0', '/', '{\"parentMenuId\":0}', 'admin',
        '2025-09-16 14:26:27', '', '2025-09-16 14:30:36', '博客友情链接信息表'),
       (9, 'blog_article', '博客文章表', NULL, NULL, 'BlogArticle', 'crud', 'element-plus', 'com.wisteria.cms', 'cms',
        'blogArticle', '文章管理', '', '0', '/', '{\"parentMenuId\":2000}', 'admin', '2025-09-26 17:01:38', '',
        '2025-09-26 17:04:35', '博客文章表'),
       (10, 'blog_announcement', '博客系统公告表', NULL, NULL, 'BlogAnnouncement', 'crud', 'element-plus',
        'com.wisteria.cms', 'cms', 'blogAnnouncement', '公告管理', '', '0', '/', '{\"parentMenuId\":2000}', 'admin',
        '2025-10-02 12:42:13', '', '2025-10-02 12:48:40', '博客系统公告表'),
       (11, 'blog_album', '博客相册表', NULL, NULL, 'BlogAlbum', 'crud', 'element-plus', 'com.wisteria.gallery',
        'gallery', 'blogGalleryAlbum', '博客相册', '', '0', '/', '{\"parentMenuId\":2061}', 'admin',
        '2025-10-02 13:44:41', '', '2025-10-02 13:53:42', '博客相册表'),
       (12, 'blog_images', '博客相册图片表', NULL, NULL, 'BlogImages', 'crud', 'element-plus', 'com.wisteria.gallery',
        'gallery', 'blogGalleryImages', '图片管理', '', '0', '/', '{\"parentMenuId\":2061}', 'admin',
        '2025-10-02 14:04:16', '', '2025-10-02 14:06:50', '博客相册图片表'),
       (13, 'blog_config', '博客系统配置表', NULL, NULL, 'BlogConfig', 'crud', 'element-plus', 'com.wisteria.config',
        'config', 'blogConfig', '全局配置', '', '0', '/', '{\"parentMenuId\":0}', 'admin', '2025-10-02 17:55:26', '',
        '2025-10-03 18:16:49', '博客系统配置表'),
       (14, 'blog_guestbook', '博客留言板表', NULL, NULL, 'BlogGuestbook', 'crud', 'element-plus',
        'com.wisteria.guestbook', 'guestbook', 'blogGuestbook', '留言管理', '', '0', '/', '{\"parentMenuId\":0}',
        'admin', '2025-10-02 21:15:03', '', '2025-10-02 21:30:00', '博客留言板表'),
       (15, 'email_codes', '邮箱验证码表', NULL, NULL, 'EmailCodes', 'crud', 'element-plus', 'com.wisteria.email',
        'email', 'blogEmailCodes', '邮箱验证码管理', '', '0', '/', '{}', 'admin', '2025-10-02 22:17:30', '',
        '2025-10-02 22:18:38', '邮箱验证码表');
/*!40000 ALTER TABLE `gen_table` ENABLE KEYS */;
UNLOCK
TABLES;

--
-- Table structure for table `gen_table_column`
--

DROP TABLE IF EXISTS `gen_table_column`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `gen_table_column`
(
    `column_id`      bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
    `table_id`       bigint                                                        DEFAULT NULL COMMENT '归属表编号',
    `column_name`    varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '列名称',
    `column_comment` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '列描述',
    `column_type`    varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '列类型',
    `java_type`      varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT 'JAVA类型',
    `java_field`     varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT 'JAVA字段名',
    `is_pk`          char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci      DEFAULT NULL COMMENT '是否主键（1是）',
    `is_increment`   char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci      DEFAULT NULL COMMENT '是否自增（1是）',
    `is_required`    char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci      DEFAULT NULL COMMENT '是否必填（1是）',
    `is_insert`      char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci      DEFAULT NULL COMMENT '是否为插入字段（1是）',
    `is_edit`        char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci      DEFAULT NULL COMMENT '是否编辑字段（1是）',
    `is_list`        char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci      DEFAULT NULL COMMENT '是否列表字段（1是）',
    `is_query`       char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci      DEFAULT NULL COMMENT '是否查询字段（1是）',
    `query_type`     varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT 'EQ' COMMENT '查询方式（等于、不等于、大于、小于、范围）',
    `html_type`      varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '显示类型（文本框、文本域、下拉框、复选框、单选框、日期控件）',
    `dict_type`      varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '字典类型',
    `sort`           int                                                           DEFAULT NULL COMMENT '排序',
    `create_by`      varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci  DEFAULT '' COMMENT '创建者',
    `create_time`    datetime                                                      DEFAULT NULL COMMENT '创建时间',
    `update_by`      varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci  DEFAULT '' COMMENT '更新者',
    `update_time`    datetime                                                      DEFAULT NULL COMMENT '更新时间',
    PRIMARY KEY (`column_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=153 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='代码生成业务表字段';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gen_table_column`
--

LOCK
TABLES `gen_table_column` WRITE;
/*!40000 ALTER TABLE `gen_table_column` DISABLE KEYS */;
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`,
                                `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`,
                                `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`,
                                `update_by`, `update_time`)
VALUES (1, 1, 'id', '标签id', 'bigint unsigned', 'String', 'id', '1', '1', '0', '0', NULL, NULL, NULL, 'EQ', NULL, '',
        1, 'admin', '2025-09-15 21:39:23', '', '2025-09-15 21:52:45'),
       (2, 1, 'name', '标签名称', 'varchar(255)', 'String', 'name', '0', '0', '1', '1', '1', '1', '1', 'LIKE', 'input',
        '', 2, 'admin', '2025-09-15 21:39:23', '', '2025-09-15 21:52:45'),
       (3, 1, 'status', '标签状态', 'tinyint(1)', 'Integer', 'status', '0', '0', '1', '1', '1', '1', '1', 'EQ',
        'select', 'blog_tags_status', 3, 'admin', '2025-09-15 21:39:23', '', '2025-09-15 21:52:45'),
       (4, 1, 'color', '标签颜色', 'varchar(255)', 'String', 'color', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input',
        '', 4, 'admin', '2025-09-15 21:39:23', '', '2025-09-15 21:52:45'),
       (5, 1, 'createtime', '创建时间', 'timestamp', 'Date', 'createtime', '0', '0', '0', '0', '0', '0', '0', 'EQ',
        'datetime', '', 5, 'admin', '2025-09-15 21:39:23', '', '2025-09-15 21:52:45'),
       (6, 1, 'updatetime', '更新时间', 'timestamp', 'Date', 'updatetime', '0', '0', '0', '0', '0', '0', '0', 'EQ',
        'datetime', '', 6, 'admin', '2025-09-15 21:39:23', '', '2025-09-15 21:52:45'),
       (7, 2, 'id', '专栏ID', 'bigint unsigned', 'String', 'id', '1', '1', '0', '0', NULL, NULL, NULL, 'EQ', NULL, '',
        1, 'admin', '2025-09-15 22:31:34', '', '2025-09-15 22:35:18'),
       (8, 2, 'name', '专栏名称', 'varchar(255)', 'String', 'name', '0', '0', '1', '1', '1', '1', '1', 'LIKE', 'input',
        '', 2, 'admin', '2025-09-15 22:31:34', '', '2025-09-15 22:35:18'),
       (9, 2, 'status', '专栏状态', 'tinyint(1)', 'Integer', 'status', '0', '0', '1', '1', '1', '1', '1', 'EQ',
        'select', 'blog_column_status', 3, 'admin', '2025-09-15 22:31:34', '', '2025-09-15 22:35:18'),
       (10, 2, 'introduce', '专栏介绍', 'text', 'String', 'introduce', '0', '0', '0', '1', '1', '1', '0', 'EQ',
        'textarea', '', 4, 'admin', '2025-09-15 22:31:34', '', '2025-09-15 22:35:18'),
       (11, 2, 'img', '专栏封面', 'varchar(500)', 'String', 'img', '0', '0', '0', '1', '1', '1', '0', 'EQ',
        'imageUpload', '', 5, 'admin', '2025-09-15 22:31:34', '', '2025-09-15 22:35:18'),
       (12, 3, 'id', '分类ID', 'bigint unsigned', 'String', 'id', '1', '1', '0', '0', NULL, NULL, NULL, 'EQ', NULL, '',
        1, 'admin', '2025-09-15 22:50:17', '', '2025-09-15 22:53:47'),
       (13, 3, 'name', '分类名称', 'varchar(255)', 'String', 'name', '0', '0', '1', '1', '1', '1', '1', 'LIKE', 'input',
        '', 2, 'admin', '2025-09-15 22:50:17', '', '2025-09-15 22:53:47'),
       (14, 3, 'status', '分类状态', 'tinyint(1)', 'Integer', 'status', '0', '0', '1', '1', '1', '1', '1', 'EQ',
        'select', 'blog_classify_status', 3, 'admin', '2025-09-15 22:50:17', '', '2025-09-15 22:53:47'),
       (15, 3, 'introduce', '分类介绍', 'text', 'String', 'introduce', '0', '0', '0', '1', '1', '1', '0', 'EQ',
        'textarea', '', 4, 'admin', '2025-09-15 22:50:17', '', '2025-09-15 22:53:47'),
       (16, 3, 'img', '分类封面图片', 'varchar(500)', 'String', 'img', '0', '0', '0', '1', '1', '1', '0', 'EQ',
        'imageUpload', '', 5, 'admin', '2025-09-15 22:50:17', '', '2025-09-15 22:53:47'),
       (17, 3, 'color', '分类标题颜色', 'varchar(7)', 'String', 'color', '0', '0', '0', '1', '1', '1', '0', 'EQ',
        'input', '', 6, 'admin', '2025-09-15 22:50:17', '', '2025-09-15 22:53:47'),
       (18, 4, 'id', '随笔ID', 'bigint unsigned', 'String', 'id', '1', '1', '0', '0', NULL, NULL, NULL, 'EQ', NULL, '',
        1, 'admin', '2025-09-15 23:11:02', '', '2025-09-15 23:16:06'),
       (19, 4, 'title', '随笔标题', 'varchar(255)', 'String', 'title', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input',
        '', 2, 'admin', '2025-09-15 23:11:02', '', '2025-09-15 23:16:06'),
       (20, 4, 'status', '随笔状态', 'tinyint(1)', 'Integer', 'status', '0', '0', '1', '1', '1', '1', '1', 'EQ',
        'select', 'blog_essay_status', 3, 'admin', '2025-09-15 23:11:02', '', '2025-09-15 23:16:06'),
       (21, 4, 'content', '随笔主体内容', 'text', 'String', 'content', '0', '0', '1', '1', '1', '1', '1', 'EQ',
        'editor', '', 4, 'admin', '2025-09-15 23:11:02', '', '2025-09-15 23:16:06'),
       (22, 4, 'color', '随笔标题颜色', 'varchar(7)', 'String', 'color', '0', '0', '0', '1', '1', '1', '1', 'EQ',
        'input', '', 5, 'admin', '2025-09-15 23:11:02', '', '2025-09-15 23:16:06'),
       (23, 4, 'createtime', '创建时间', 'timestamp', 'Date', 'createtime', '0', '0', '0', '1', '1', '1', '1', 'EQ',
        'datetime', '', 6, 'admin', '2025-09-15 23:11:02', '', '2025-09-15 23:16:06'),
       (24, 4, 'updatetime', '更新时间', 'timestamp', 'Date', 'updatetime', '0', '0', '0', '1', '1', '1', '1', 'EQ',
        'datetime', '', 7, 'admin', '2025-09-15 23:11:02', '', '2025-09-15 23:16:06'),
       (25, 5, 'id', '友链ID', 'bigint unsigned', 'String', 'id', '1', '1', '0', '0', NULL, NULL, NULL, 'EQ', NULL, '',
        1, 'admin', '2025-09-16 14:26:27', '', '2025-09-16 14:30:36'),
       (26, 5, 'name', '友链名称', 'varchar(255)', 'String', 'name', '0', '0', '1', '1', '1', '1', '1', 'LIKE', 'input',
        '', 2, 'admin', '2025-09-16 14:26:27', '', '2025-09-16 14:30:36'),
       (27, 5, 'sentence', '友链个性签名', 'text', 'String', 'sentence', '0', '0', '0', '1', '1', '1', '1', 'EQ',
        'textarea', '', 3, 'admin', '2025-09-16 14:26:27', '', '2025-09-16 14:30:36'),
       (28, 5, 'status', '友链状态', 'tinyint(1)', 'Integer', 'status', '0', '0', '1', '1', '1', '1', '1', 'EQ',
        'select', 'blog_friend_links_status', 4, 'admin', '2025-09-16 14:26:27', '', '2025-09-16 14:30:36'),
       (29, 5, 'color', '友链主色调', 'varchar(255)', 'String', 'color', '0', '0', '1', '1', '1', '1', '1', 'EQ',
        'input', '', 5, 'admin', '2025-09-16 14:26:27', '', '2025-09-16 14:30:36'),
       (30, 5, 'address', '友链地址', 'varchar(500)', 'String', 'address', '0', '0', '1', '1', '1', '1', '1', 'EQ',
        'input', '', 6, 'admin', '2025-09-16 14:26:27', '', '2025-09-16 14:30:36'),
       (31, 5, 'img', '友链图片', 'varchar(500)', 'String', 'img', '0', '0', '0', '1', '1', '1', '1', 'EQ',
        'imageUpload', '', 7, 'admin', '2025-09-16 14:26:27', '', '2025-09-16 14:30:36'),
       (90, 9, 'id', '文章唯一标识符，主键自增', 'bigint', 'Long', 'id', '1', '1', '0', '0', NULL, NULL, NULL, 'EQ',
        'input', '', 1, 'admin', '2025-09-26 17:01:38', '', '2025-09-26 17:04:35'),
       (91, 9, 'title', '文章标题', 'varchar(255)', 'String', 'title', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input',
        '', 2, 'admin', '2025-09-26 17:01:38', '', '2025-09-26 17:04:35'),
       (92, 9, 'subtitle', '文章副标题，可选', 'varchar(255)', 'String', 'subtitle', '0', '0', '0', '1', '1', '1', '1',
        'EQ', 'input', '', 3, 'admin', '2025-09-26 17:01:38', '', '2025-09-26 17:04:35'),
       (93, 9, 'introduce', '文章简介，支持长文本', 'text', 'String', 'introduce', '0', '0', '0', '1', '1', '1', '1',
        'EQ', 'textarea', '', 4, 'admin', '2025-09-26 17:01:38', '', '2025-09-26 17:04:35'),
       (94, 9, 'img_type', '封面图类型: 0-上传文件, 1-外部链接', 'tinyint unsigned', 'String', 'imgType', '0', '0', '0',
        '1', '1', '1', '1', 'EQ', 'select', 'blog_article_img_type', 5, 'admin', '2025-09-26 17:01:38', '',
        '2025-09-26 17:04:35'),
       (95, 9, 'img', '本地上传的封面图片路径', 'varchar(500)', 'String', 'img', '0', '0', '0', '1', '1', '1', '1',
        'EQ', 'imageUpload', '', 6, 'admin', '2025-09-26 17:01:39', '', '2025-09-26 17:04:35'),
       (96, 9, 'img_link', '封面图外部链接', 'varchar(500)', 'String', 'imgLink', '0', '0', '0', '1', '1', '1', '1',
        'EQ', 'input', '', 7, 'admin', '2025-09-26 17:01:39', '', '2025-09-26 17:04:35'),
       (97, 9, 'content', '文章正文内容（HTML格式）', 'text', 'String', 'content', '0', '0', '0', '1', '1', '1', '1',
        'EQ', 'editor', '', 8, 'admin', '2025-09-26 17:01:39', '', '2025-09-26 17:04:35'),
       (98, 9, 'content_markdown', '文章正文内容（Markdown格式）', 'text', 'String', 'contentMarkdown', '0', '0', '0',
        '1', '1', '1', '1', 'EQ', 'textarea', '', 9, 'admin', '2025-09-26 17:01:39', '', '2025-09-26 17:04:35'),
       (99, 9, 'views', '文章阅读量', 'int unsigned', 'String', 'views', '0', '0', '0', '1', '1', '1', '1', 'EQ', NULL,
        '', 10, 'admin', '2025-09-26 17:01:39', '', '2025-09-26 17:04:35'),
       (100, 9, 'words', '文章字数统计（自动计算）', 'int unsigned', 'String', 'words', '0', '0', '0', '1', '1', '1', '1',
        'EQ', NULL, '', 11, 'admin', '2025-09-26 17:01:39', '', '2025-09-26 17:04:35'),
       (101, 9, 'type', '文章类型: 0-原创, 1-转载', 'tinyint unsigned', 'String', 'type', '0', '0', '0', '1', '1', '1',
        '1', 'EQ', 'select', 'blog_article_status', 12, 'admin', '2025-09-26 17:01:39', '', '2025-09-26 17:04:35'),
       (102, 9, 'source', '转载源地址（当type=1时有效）', 'varchar(500)', 'String', 'source', '0', '0', '0', '1', '1',
        '1', '1', 'EQ', 'input', '', 13, 'admin', '2025-09-26 17:01:39', '', '2025-09-26 17:04:35'),
       (103, 9, 'editor', '使用的编辑器名称（Markdown/富文本）', 'varchar(255)', 'String', 'editor', '0', '0', '0', '1',
        '1', '1', '1', 'EQ', 'select', 'blog_article_editor_type', 14, 'admin', '2025-09-26 17:01:39', '',
        '2025-09-26 17:04:35'),
       (104, 9, 'status', '文章状态: 0-已发布, 1-未发布', 'tinyint unsigned', 'String', 'status', '0', '0', '0', '1',
        '1', '1', '1', 'EQ', 'select', 'blog_article_status', 15, 'admin', '2025-09-26 17:01:39', '',
        '2025-09-26 17:04:35'),
       (105, 9, 'tags', '文章关联标签（逗号分隔）', 'varchar(255)', 'String', 'tags', '0', '0', '0', '1', '1', '1', '1',
        'EQ', 'checkbox', '', 16, 'admin', '2025-09-26 17:01:39', '', '2025-09-26 17:04:35'),
       (106, 9, 'columns_list', '关联专栏（逗号分隔column_id列表）', 'varchar(255)', 'String', 'columnsList', '0', '0',
        '0', '1', '1', '1', '1', 'EQ', 'select', '', 17, 'admin', '2025-09-26 17:01:39', '', '2025-09-26 17:04:35'),
       (107, 9, 'classify', '文章关联分类', 'varchar(255)', 'String', 'classify', '0', '0', '0', '1', '1', '1', '1',
        'EQ', 'select', '', 18, 'admin', '2025-09-26 17:01:39', '', '2025-09-26 17:04:35'),
       (108, 9, 'is_top', '是否推荐: 0-否, 1-是', 'tinyint unsigned', 'String', 'isTop', '0', '0', '0', '1', '1', '1',
        '1', 'EQ', 'select', 'blog_article_recommend_status', 19, 'admin', '2025-09-26 17:01:39', '',
        '2025-09-26 17:04:35'),
       (109, 9, 'createtime', '创建时间', 'timestamp', 'Date', 'createtime', '0', '0', '0', '1', '1', '1', '1', 'EQ',
        'datetime', '', 20, 'admin', '2025-09-26 17:01:39', '', '2025-09-26 17:04:35'),
       (110, 9, 'updatetime', '更新时间', 'timestamp', 'Date', 'updatetime', '0', '0', '0', '1', '1', '1', '1', 'EQ',
        'datetime', '', 21, 'admin', '2025-09-26 17:01:39', '', '2025-09-26 17:04:35'),
       (111, 10, 'id', '公告ID', 'bigint', 'Long', 'id', '1', '1', '0', '0', NULL, NULL, NULL, 'EQ', 'input', '', 1,
        'admin', '2025-10-02 12:42:13', '', '2025-10-02 12:48:40'),
       (112, 10, 'title', '标题', 'varchar(255)', 'String', 'title', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input',
        '', 2, 'admin', '2025-10-02 12:42:13', '', '2025-10-02 12:48:40'),
       (113, 10, 'content', '正文内容', 'text', 'String', 'content', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'editor',
        '', 3, 'admin', '2025-10-02 12:42:13', '', '2025-10-02 12:48:40'),
       (114, 10, 'status', '发布状态：0-已发布，1-未发布', 'tinyint unsigned', 'String', 'status', '0', '0', '0', '1',
        '1', '1', '1', 'EQ', 'select', 'blog_announcement_status', 4, 'admin', '2025-10-02 12:42:13', '',
        '2025-10-02 12:48:40'),
       (115, 10, 'priority', '优先级：0-低，1-中，2-高；用于排序展示', 'tinyint unsigned', 'String', 'priority', '0', '0',
        '0', '1', '1', '1', '1', 'EQ', 'select', 'blog_announcement_priority', 5, 'admin', '2025-10-02 12:42:13', '',
        '2025-10-02 12:48:40'),
       (116, 10, 'public_time', '发布时间', 'timestamp', 'Date', 'publicTime', '0', '0', '0', '1', '1', '1', '1', 'EQ',
        'datetime', '', 6, 'admin', '2025-10-02 12:42:13', '', '2025-10-02 12:48:40'),
       (117, 10, 'updatetime', '最后更新时间', 'timestamp', 'Date', 'updatetime', '0', '0', '0', '1', '1', '1', '1',
        'EQ', 'datetime', '', 7, 'admin', '2025-10-02 12:42:13', '', '2025-10-02 12:48:40'),
       (118, 11, 'id', '相册唯一ID', 'bigint', 'Long', 'id', '1', '1', '0', '0', NULL, NULL, NULL, 'EQ', 'input', '', 1,
        'admin', '2025-10-02 13:44:41', '', '2025-10-02 13:53:42'),
       (119, 11, 'title', '相册标题', 'varchar(255)', 'String', 'title', '0', '0', '1', '1', '1', '1', '1', 'EQ',
        'input', '', 2, 'admin', '2025-10-02 13:44:41', '', '2025-10-02 13:53:42'),
       (120, 11, 'status', '状态', 'tinyint unsigned', 'String', 'status', '0', '0', '1', '1', '1', '1', '1', 'EQ',
        'select', 'blog_gallery_album_status', 3, 'admin', '2025-10-02 13:44:41', '', '2025-10-02 13:53:42'),
       (123, 12, 'id', '图片唯一ID', 'bigint', 'Long', 'id', '1', '1', '0', '0', NULL, NULL, NULL, 'EQ', 'input', '', 1,
        'admin', '2025-10-02 14:04:16', '', '2025-10-02 14:06:50'),
       (124, 12, 'title', '图片标题', 'varchar(255)', 'String', 'title', '0', '0', '1', '1', '1', '1', '1', 'EQ',
        'input', '', 2, 'admin', '2025-10-02 14:04:16', '', '2025-10-02 14:06:50'),
       (125, 12, 'status', '状态: 0-已发布, 1-未发布', 'tinyint unsigned', 'String', 'status', '0', '0', '1', '1', '1',
        '1', '1', 'EQ', 'select', 'blog_gallery_img_status', 3, 'admin', '2025-10-02 14:04:16', '',
        '2025-10-02 14:06:50'),
       (126, 12, 'pid', '所属相册ID（关联blog_album.id）', 'bigint', 'Long', 'pid', '0', '0', '1', '1', '1', '1', '1',
        'EQ', 'input', '', 4, 'admin', '2025-10-02 14:04:16', '', '2025-10-02 14:06:50'),
       (127, 12, 'img_path', '图片存储路径（必须字段）', 'varchar(500)', 'String', 'imgPath', '0', '0', '1', '1', '1',
        '1', '1', 'EQ', 'imageUpload', '', 5, 'admin', '2025-10-02 14:04:16', '', '2025-10-02 14:06:50'),
       (128, 13, 'id', '配置ID', 'bigint', 'Long', 'id', '1', '1', '0', '0', NULL, NULL, NULL, 'EQ', 'input', '', 1,
        'admin', '2025-10-02 17:55:26', '', '2025-10-03 18:16:49'),
       (129, 13, 'avatar', '头像路径', 'varchar(500)', 'String', 'avatar', '0', '0', '0', '1', '1', '1', '1', 'EQ',
        'imageUpload', '', 2, 'admin', '2025-10-02 17:55:26', '', '2025-10-03 18:16:49'),
       (130, 13, 'motto', '个人格言', 'varchar(255)', 'String', 'motto', '0', '0', '0', '1', '1', '1', '1', 'EQ',
        'input', '', 3, 'admin', '2025-10-02 17:55:26', '', '2025-10-03 18:16:49'),
       (131, 13, 'site_name', '网站名称', 'varchar(255)', 'String', 'siteName', '0', '0', '0', '1', '1', '1', '1',
        'LIKE', 'input', '', 4, 'admin', '2025-10-02 17:55:26', '', '2025-10-03 18:16:49'),
       (132, 13, 'blogger_name', '博主姓名', 'varchar(255)', 'String', 'bloggerName', '0', '0', '0', '1', '1', '1', '1',
        'LIKE', 'input', '', 5, 'admin', '2025-10-02 17:55:26', '', '2025-10-03 18:16:49'),
       (133, 13, 'comment_enabled', '是否开启留言板（0-关闭，1-开启）', 'tinyint unsigned', 'String', 'commentEnabled',
        '0', '0', '0', '1', '1', '1', '1', 'EQ', NULL, '', 6, 'admin', '2025-10-02 17:55:26', '',
        '2025-10-03 18:16:49'),
       (134, 13, 'note_enabled', '是否开启随笔（0-关闭，1-开启）', 'tinyint unsigned', 'String', 'noteEnabled', '0', '0',
        '0', '1', '1', '1', '1', 'EQ', NULL, '', 7, 'admin', '2025-10-02 17:55:26', '', '2025-10-03 18:16:49'),
       (135, 13, 'friend_link_enabled', '是否开启友链（0-关闭，1-开启）', 'tinyint unsigned', 'String',
        'friendLinkEnabled', '0', '0', '0', '1', '1', '1', '1', 'EQ', NULL, '', 8, 'admin', '2025-10-02 17:55:26', '',
        '2025-10-03 18:16:49'),
       (136, 13, 'album_enabled', '是否开启图库（0-关闭，1-开启）', 'tinyint unsigned', 'String', 'albumEnabled', '0', '0',
        '0', '1', '1', '1', '1', 'EQ', NULL, '', 9, 'admin', '2025-10-02 17:55:26', '', '2025-10-03 18:16:49'),
       (138, 13, 'intro_bg_img', '个人简介背景', 'varchar(255)', 'String', 'introBgImg', '0', '0', '0', '1', '1', '1',
        '1', 'EQ', 'input', '', 10, '', '2025-10-02 20:01:28', '', '2025-10-03 18:16:49'),
       (139, 14, 'id', '留言ID', 'bigint', 'Long', 'id', '1', '1', '0', '0', NULL, NULL, NULL, 'EQ', 'input', '', 1,
        'admin', '2025-10-02 21:15:03', '', '2025-10-02 21:30:00'),
       (140, 14, 'content', '留言内容', 'text', 'String', 'content', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'editor',
        '', 2, 'admin', '2025-10-02 21:15:03', '', '2025-10-02 21:30:00'),
       (141, 14, 'nickname', '昵称', 'varchar(50)', 'String', 'nickname', '0', '0', '1', '1', '1', '1', '1', 'LIKE',
        'input', '', 3, 'admin', '2025-10-02 21:15:03', '', '2025-10-02 21:30:00'),
       (142, 14, 'email', '邮箱（可选）', 'varchar(100)', 'String', 'email', '0', '0', '0', '1', '1', '1', '1', 'EQ',
        'input', '', 4, 'admin', '2025-10-02 21:15:03', '', '2025-10-02 21:30:00'),
       (143, 14, 'parent_id', '父留言ID（0=根留言）', 'bigint', 'Long', 'parentId', '0', '0', '0', '1', '1', '1', '1',
        'EQ', 'input', '', 5, 'admin', '2025-10-02 21:15:03', '', '2025-10-02 21:30:00'),
       (144, 14, 'status', '状态：0-已审核，1-已删除，2-待审核', 'tinyint unsigned', 'String', 'status', '0', '0', '0',
        '1', '1', '1', '1', 'EQ', 'select', 'blog_guestbook_status', 6, 'admin', '2025-10-02 21:15:03', '',
        '2025-10-02 21:30:00'),
       (145, 14, 'uid', '用户id', 'varchar(45)', 'String', 'uid', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '',
        7, 'admin', '2025-10-02 21:15:03', '', '2025-10-02 21:30:00'),
       (146, 14, 'public_time', '发布时间', 'datetime', 'Date', 'publicTime', '0', '0', '1', '1', '1', '1', '1', 'EQ',
        'datetime', '', 8, '', '2025-10-02 21:29:50', '', '2025-10-02 21:30:00'),
       (147, 15, 'email', NULL, 'varchar(150)', 'String', 'email', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '',
        1, 'admin', '2025-10-02 22:17:30', '', '2025-10-02 22:18:38'),
       (148, 15, 'code', NULL, 'varchar(5)', 'String', 'code', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 2,
        'admin', '2025-10-02 22:17:30', '', '2025-10-02 22:18:38'),
       (149, 15, 'create_time', NULL, 'datetime', 'Date', 'createTime', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ',
        'datetime', '', 3, 'admin', '2025-10-02 22:17:30', '', '2025-10-02 22:18:38'),
       (150, 15, 'status', NULL, 'tinyint(1)', 'Integer', 'status', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'radio',
        '', 4, 'admin', '2025-10-02 22:17:30', '', '2025-10-02 22:18:38'),
       (151, 13, 'personal_site', '个人站点', 'varchar(255)', 'String', 'personalSite', '0', '0', '0', '1', '1', '1',
        '1', 'EQ', 'input', '', 11, '', '2025-10-03 18:16:35', '', '2025-10-03 18:16:49'),
       (152, 13, 'filing_information', '备案信息', 'varchar(255)', 'String', 'filingInformation', '0', '0', '0', '1',
        '1', '1', '1', 'EQ', 'input', '', 12, '', '2025-10-03 18:16:35', '', '2025-10-03 18:16:49');
/*!40000 ALTER TABLE `gen_table_column` ENABLE KEYS */;
UNLOCK
TABLES;

--
-- Table structure for table `qrtz_blob_triggers`
--

DROP TABLE IF EXISTS `qrtz_blob_triggers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `qrtz_blob_triggers`
(
    `sched_name`    varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度名称',
    `trigger_name`  varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
    `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
    `blob_data`     blob COMMENT '存放持久化Trigger对象',
    PRIMARY KEY (`sched_name`, `trigger_name`, `trigger_group`) USING BTREE,
    CONSTRAINT `qrtz_blob_triggers_ibfk_1` FOREIGN KEY (`sched_name`, `trigger_name`, `trigger_group`) REFERENCES `qrtz_triggers` (`sched_name`, `trigger_name`, `trigger_group`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='Blob类型的触发器表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `qrtz_blob_triggers`
--

LOCK
TABLES `qrtz_blob_triggers` WRITE;
/*!40000 ALTER TABLE `qrtz_blob_triggers` DISABLE KEYS */;
/*!40000 ALTER TABLE `qrtz_blob_triggers` ENABLE KEYS */;
UNLOCK
TABLES;

--
-- Table structure for table `qrtz_calendars`
--

DROP TABLE IF EXISTS `qrtz_calendars`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `qrtz_calendars`
(
    `sched_name`    varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度名称',
    `calendar_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '日历名称',
    `calendar`      blob                                                          NOT NULL COMMENT '存放持久化calendar对象',
    PRIMARY KEY (`sched_name`, `calendar_name`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='日历信息表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `qrtz_calendars`
--

LOCK
TABLES `qrtz_calendars` WRITE;
/*!40000 ALTER TABLE `qrtz_calendars` DISABLE KEYS */;
/*!40000 ALTER TABLE `qrtz_calendars` ENABLE KEYS */;
UNLOCK
TABLES;

--
-- Table structure for table `qrtz_cron_triggers`
--

DROP TABLE IF EXISTS `qrtz_cron_triggers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `qrtz_cron_triggers`
(
    `sched_name`      varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度名称',
    `trigger_name`    varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
    `trigger_group`   varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
    `cron_expression` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'cron表达式',
    `time_zone_id`    varchar(80) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '时区',
    PRIMARY KEY (`sched_name`, `trigger_name`, `trigger_group`) USING BTREE,
    CONSTRAINT `qrtz_cron_triggers_ibfk_1` FOREIGN KEY (`sched_name`, `trigger_name`, `trigger_group`) REFERENCES `qrtz_triggers` (`sched_name`, `trigger_name`, `trigger_group`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='Cron类型的触发器表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `qrtz_cron_triggers`
--

LOCK
TABLES `qrtz_cron_triggers` WRITE;
/*!40000 ALTER TABLE `qrtz_cron_triggers` DISABLE KEYS */;
/*!40000 ALTER TABLE `qrtz_cron_triggers` ENABLE KEYS */;
UNLOCK
TABLES;

--
-- Table structure for table `qrtz_fired_triggers`
--

DROP TABLE IF EXISTS `qrtz_fired_triggers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `qrtz_fired_triggers`
(
    `sched_name`        varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度名称',
    `entry_id`          varchar(95) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci  NOT NULL COMMENT '调度器实例id',
    `trigger_name`      varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
    `trigger_group`     varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
    `instance_name`     varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度器实例名',
    `fired_time`        bigint                                                        NOT NULL COMMENT '触发的时间',
    `sched_time`        bigint                                                        NOT NULL COMMENT '定时器制定的时间',
    `priority`          int                                                           NOT NULL COMMENT '优先级',
    `state`             varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci  NOT NULL COMMENT '状态',
    `job_name`          varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '任务名称',
    `job_group`         varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '任务组名',
    `is_nonconcurrent`  varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci   DEFAULT NULL COMMENT '是否并发',
    `requests_recovery` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci   DEFAULT NULL COMMENT '是否接受恢复执行',
    PRIMARY KEY (`sched_name`, `entry_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='已触发的触发器表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `qrtz_fired_triggers`
--

LOCK
TABLES `qrtz_fired_triggers` WRITE;
/*!40000 ALTER TABLE `qrtz_fired_triggers` DISABLE KEYS */;
/*!40000 ALTER TABLE `qrtz_fired_triggers` ENABLE KEYS */;
UNLOCK
TABLES;

--
-- Table structure for table `qrtz_job_details`
--

DROP TABLE IF EXISTS `qrtz_job_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `qrtz_job_details`
(
    `sched_name`        varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度名称',
    `job_name`          varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '任务名称',
    `job_group`         varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '任务组名',
    `description`       varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '相关介绍',
    `job_class_name`    varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '执行任务类名称',
    `is_durable`        varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci   NOT NULL COMMENT '是否持久化',
    `is_nonconcurrent`  varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci   NOT NULL COMMENT '是否并发',
    `is_update_data`    varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci   NOT NULL COMMENT '是否更新数据',
    `requests_recovery` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci   NOT NULL COMMENT '是否接受恢复执行',
    `job_data`          blob COMMENT '存放持久化job对象',
    PRIMARY KEY (`sched_name`, `job_name`, `job_group`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='任务详细信息表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `qrtz_job_details`
--

LOCK
TABLES `qrtz_job_details` WRITE;
/*!40000 ALTER TABLE `qrtz_job_details` DISABLE KEYS */;
/*!40000 ALTER TABLE `qrtz_job_details` ENABLE KEYS */;
UNLOCK
TABLES;

--
-- Table structure for table `qrtz_locks`
--

DROP TABLE IF EXISTS `qrtz_locks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `qrtz_locks`
(
    `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度名称',
    `lock_name`  varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci  NOT NULL COMMENT '悲观锁名称',
    PRIMARY KEY (`sched_name`, `lock_name`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='存储的悲观锁信息表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `qrtz_locks`
--

LOCK
TABLES `qrtz_locks` WRITE;
/*!40000 ALTER TABLE `qrtz_locks` DISABLE KEYS */;
/*!40000 ALTER TABLE `qrtz_locks` ENABLE KEYS */;
UNLOCK
TABLES;

--
-- Table structure for table `qrtz_paused_trigger_grps`
--

DROP TABLE IF EXISTS `qrtz_paused_trigger_grps`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `qrtz_paused_trigger_grps`
(
    `sched_name`    varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度名称',
    `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
    PRIMARY KEY (`sched_name`, `trigger_group`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='暂停的触发器表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `qrtz_paused_trigger_grps`
--

LOCK
TABLES `qrtz_paused_trigger_grps` WRITE;
/*!40000 ALTER TABLE `qrtz_paused_trigger_grps` DISABLE KEYS */;
/*!40000 ALTER TABLE `qrtz_paused_trigger_grps` ENABLE KEYS */;
UNLOCK
TABLES;

--
-- Table structure for table `qrtz_scheduler_state`
--

DROP TABLE IF EXISTS `qrtz_scheduler_state`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `qrtz_scheduler_state`
(
    `sched_name`        varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度名称',
    `instance_name`     varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '实例名称',
    `last_checkin_time` bigint                                                        NOT NULL COMMENT '上次检查时间',
    `checkin_interval`  bigint                                                        NOT NULL COMMENT '检查间隔时间',
    PRIMARY KEY (`sched_name`, `instance_name`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='调度器状态表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `qrtz_scheduler_state`
--

LOCK
TABLES `qrtz_scheduler_state` WRITE;
/*!40000 ALTER TABLE `qrtz_scheduler_state` DISABLE KEYS */;
/*!40000 ALTER TABLE `qrtz_scheduler_state` ENABLE KEYS */;
UNLOCK
TABLES;

--
-- Table structure for table `qrtz_simple_triggers`
--

DROP TABLE IF EXISTS `qrtz_simple_triggers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `qrtz_simple_triggers`
(
    `sched_name`      varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度名称',
    `trigger_name`    varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
    `trigger_group`   varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
    `repeat_count`    bigint                                                        NOT NULL COMMENT '重复的次数统计',
    `repeat_interval` bigint                                                        NOT NULL COMMENT '重复的间隔时间',
    `times_triggered` bigint                                                        NOT NULL COMMENT '已经触发的次数',
    PRIMARY KEY (`sched_name`, `trigger_name`, `trigger_group`) USING BTREE,
    CONSTRAINT `qrtz_simple_triggers_ibfk_1` FOREIGN KEY (`sched_name`, `trigger_name`, `trigger_group`) REFERENCES `qrtz_triggers` (`sched_name`, `trigger_name`, `trigger_group`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='简单触发器的信息表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `qrtz_simple_triggers`
--

LOCK
TABLES `qrtz_simple_triggers` WRITE;
/*!40000 ALTER TABLE `qrtz_simple_triggers` DISABLE KEYS */;
/*!40000 ALTER TABLE `qrtz_simple_triggers` ENABLE KEYS */;
UNLOCK
TABLES;

--
-- Table structure for table `qrtz_simprop_triggers`
--

DROP TABLE IF EXISTS `qrtz_simprop_triggers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `qrtz_simprop_triggers`
(
    `sched_name`    varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度名称',
    `trigger_name`  varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
    `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
    `str_prop_1`    varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT 'String类型的trigger的第一个参数',
    `str_prop_2`    varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT 'String类型的trigger的第二个参数',
    `str_prop_3`    varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT 'String类型的trigger的第三个参数',
    `int_prop_1`    int                                                           DEFAULT NULL COMMENT 'int类型的trigger的第一个参数',
    `int_prop_2`    int                                                           DEFAULT NULL COMMENT 'int类型的trigger的第二个参数',
    `long_prop_1`   bigint                                                        DEFAULT NULL COMMENT 'long类型的trigger的第一个参数',
    `long_prop_2`   bigint                                                        DEFAULT NULL COMMENT 'long类型的trigger的第二个参数',
    `dec_prop_1`    decimal(13, 4)                                                DEFAULT NULL COMMENT 'decimal类型的trigger的第一个参数',
    `dec_prop_2`    decimal(13, 4)                                                DEFAULT NULL COMMENT 'decimal类型的trigger的第二个参数',
    `bool_prop_1`   varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci   DEFAULT NULL COMMENT 'Boolean类型的trigger的第一个参数',
    `bool_prop_2`   varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci   DEFAULT NULL COMMENT 'Boolean类型的trigger的第二个参数',
    PRIMARY KEY (`sched_name`, `trigger_name`, `trigger_group`) USING BTREE,
    CONSTRAINT `qrtz_simprop_triggers_ibfk_1` FOREIGN KEY (`sched_name`, `trigger_name`, `trigger_group`) REFERENCES `qrtz_triggers` (`sched_name`, `trigger_name`, `trigger_group`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='同步机制的行锁表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `qrtz_simprop_triggers`
--

LOCK
TABLES `qrtz_simprop_triggers` WRITE;
/*!40000 ALTER TABLE `qrtz_simprop_triggers` DISABLE KEYS */;
/*!40000 ALTER TABLE `qrtz_simprop_triggers` ENABLE KEYS */;
UNLOCK
TABLES;

--
-- Table structure for table `qrtz_triggers`
--

DROP TABLE IF EXISTS `qrtz_triggers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `qrtz_triggers`
(
    `sched_name`     varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度名称',
    `trigger_name`   varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '触发器的名字',
    `trigger_group`  varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '触发器所属组的名字',
    `job_name`       varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_job_details表job_name的外键',
    `job_group`      varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_job_details表job_group的外键',
    `description`    varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '相关介绍',
    `next_fire_time` bigint                                                        DEFAULT NULL COMMENT '上一次触发时间（毫秒）',
    `prev_fire_time` bigint                                                        DEFAULT NULL COMMENT '下一次触发时间（默认为-1表示不触发）',
    `priority`       int                                                           DEFAULT NULL COMMENT '优先级',
    `trigger_state`  varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci  NOT NULL COMMENT '触发器状态',
    `trigger_type`   varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci   NOT NULL COMMENT '触发器的类型',
    `start_time`     bigint                                                        NOT NULL COMMENT '开始时间',
    `end_time`       bigint                                                        DEFAULT NULL COMMENT '结束时间',
    `calendar_name`  varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '日程表名称',
    `misfire_instr`  smallint                                                      DEFAULT NULL COMMENT '补偿执行的策略',
    `job_data`       blob COMMENT '存放持久化job对象',
    PRIMARY KEY (`sched_name`, `trigger_name`, `trigger_group`) USING BTREE,
    KEY              `sched_name` (`sched_name`,`job_name`,`job_group`) USING BTREE,
    CONSTRAINT `qrtz_triggers_ibfk_1` FOREIGN KEY (`sched_name`, `job_name`, `job_group`) REFERENCES `qrtz_job_details` (`sched_name`, `job_name`, `job_group`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='触发器详细信息表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `qrtz_triggers`
--

LOCK
TABLES `qrtz_triggers` WRITE;
/*!40000 ALTER TABLE `qrtz_triggers` DISABLE KEYS */;
/*!40000 ALTER TABLE `qrtz_triggers` ENABLE KEYS */;
UNLOCK
TABLES;

--
-- Table structure for table `sys_config`
--

DROP TABLE IF EXISTS `sys_config`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_config`
(
    `config_id`    int NOT NULL AUTO_INCREMENT COMMENT '参数主键',
    `config_name`  varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '参数名称',
    `config_key`   varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '参数键名',
    `config_value` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '参数键值',
    `config_type`  char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci      DEFAULT 'N' COMMENT '系统内置（Y是 N否）',
    `create_by`    varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci  DEFAULT '' COMMENT '创建者',
    `create_time`  datetime                                                      DEFAULT NULL COMMENT '创建时间',
    `update_by`    varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci  DEFAULT '' COMMENT '更新者',
    `update_time`  datetime                                                      DEFAULT NULL COMMENT '更新时间',
    `remark`       varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '备注',
    PRIMARY KEY (`config_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=100 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='参数配置表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_config`
--

LOCK
TABLES `sys_config` WRITE;
/*!40000 ALTER TABLE `sys_config` DISABLE KEYS */;
INSERT INTO `sys_config` (`config_id`, `config_name`, `config_key`, `config_value`, `config_type`, `create_by`,
                          `create_time`, `update_by`, `update_time`, `remark`)
VALUES (1, '主框架页-默认皮肤样式名称', 'sys.index.skinName', 'skin-blue', 'Y', 'admin', '2025-09-15 21:29:30', '',
        NULL, '蓝色 skin-blue、绿色 skin-green、紫色 skin-purple、红色 skin-red、黄色 skin-yellow'),
       (2, '用户管理-账号初始密码', 'sys.user.initPassword', '123456', 'Y', 'admin', '2025-09-15 21:29:30', '', NULL,
        '初始化密码 123456'),
       (3, '主框架页-侧边栏主题', 'sys.index.sideTheme', 'theme-dark', 'Y', 'admin', '2025-09-15 21:29:30', '', NULL,
        '深色主题theme-dark，浅色主题theme-light'),
       (4, '账号自助-验证码开关', 'sys.account.captchaEnabled', 'true', 'Y', 'admin', '2025-09-15 21:29:30', '', NULL,
        '是否开启验证码功能（true开启，false关闭）'),
       (5, '账号自助-是否开启用户注册功能', 'sys.account.registerUser', 'true', 'Y', 'admin', '2025-09-15 21:29:30', '',
        NULL, '是否开启注册用户功能（true开启，false关闭）'),
       (6, '用户登录-黑名单列表', 'sys.login.blackIPList', 'true', 'Y', 'admin', '2025-09-15 21:29:30', '', NULL,
        '设置登录IP黑名单限制，多个匹配项以;分隔，支持匹配（*通配、网段）');
/*!40000 ALTER TABLE `sys_config` ENABLE KEYS */;
UNLOCK
TABLES;

--
-- Table structure for table `sys_dept`
--

DROP TABLE IF EXISTS `sys_dept`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_dept`
(
    `dept_id`     bigint NOT NULL AUTO_INCREMENT COMMENT '部门id',
    `parent_id`   bigint                                                       DEFAULT '0' COMMENT '父部门id',
    `ancestors`   varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '祖级列表',
    `dept_name`   varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '部门名称',
    `order_num`   int                                                          DEFAULT '0' COMMENT '显示顺序',
    `leader`      varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '负责人',
    `phone`       varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '联系电话',
    `email`       varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '邮箱',
    `status`      char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci     DEFAULT '0' COMMENT '部门状态（0正常 1停用）',
    `del_flag`    char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci     DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
    `create_by`   varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
    `create_time` datetime                                                     DEFAULT NULL COMMENT '创建时间',
    `update_by`   varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
    `update_time` datetime                                                     DEFAULT NULL COMMENT '更新时间',
    PRIMARY KEY (`dept_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=200 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='部门表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_dept`
--

LOCK
TABLES `sys_dept` WRITE;
/*!40000 ALTER TABLE `sys_dept` DISABLE KEYS */;
INSERT INTO `sys_dept` (`dept_id`, `parent_id`, `ancestors`, `dept_name`, `order_num`, `leader`, `phone`, `email`,
                        `status`, `del_flag`, `create_by`, `create_time`, `update_by`, `update_time`)
VALUES (100, 0, '0', '若依科技', 0, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2025-09-15 21:29:29', '',
        NULL),
       (101, 100, '0,100', '深圳总公司', 1, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin',
        '2025-09-15 21:29:29', '', NULL),
       (102, 100, '0,100', '长沙分公司', 2, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin',
        '2025-09-15 21:29:29', '', NULL),
       (103, 101, '0,100,101', '研发部门', 1, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin',
        '2025-09-15 21:29:29', '', NULL),
       (104, 101, '0,100,101', '市场部门', 2, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin',
        '2025-09-15 21:29:29', '', NULL),
       (105, 101, '0,100,101', '测试部门', 3, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin',
        '2025-09-15 21:29:29', '', NULL),
       (106, 101, '0,100,101', '财务部门', 4, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin',
        '2025-09-15 21:29:29', '', NULL),
       (107, 101, '0,100,101', '运维部门', 5, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin',
        '2025-09-15 21:29:29', '', NULL),
       (108, 102, '0,100,102', '市场部门', 1, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin',
        '2025-09-15 21:29:29', '', NULL),
       (109, 102, '0,100,102', '财务部门', 2, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin',
        '2025-09-15 21:29:29', '', NULL);
/*!40000 ALTER TABLE `sys_dept` ENABLE KEYS */;
UNLOCK
TABLES;

--
-- Table structure for table `sys_dict_data`
--

DROP TABLE IF EXISTS `sys_dict_data`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_dict_data`
(
    `dict_code`   bigint NOT NULL AUTO_INCREMENT COMMENT '字典编码',
    `dict_sort`   int                                                           DEFAULT '0' COMMENT '字典排序',
    `dict_label`  varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '字典标签',
    `dict_value`  varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '字典键值',
    `dict_type`   varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '字典类型',
    `css_class`   varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '样式属性（其他样式扩展）',
    `list_class`  varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '表格回显样式',
    `is_default`  char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci      DEFAULT 'N' COMMENT '是否默认（Y是 N否）',
    `status`      char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci      DEFAULT '0' COMMENT '状态（0正常 1停用）',
    `create_by`   varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci  DEFAULT '' COMMENT '创建者',
    `create_time` datetime                                                      DEFAULT NULL COMMENT '创建时间',
    `update_by`   varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci  DEFAULT '' COMMENT '更新者',
    `update_time` datetime                                                      DEFAULT NULL COMMENT '更新时间',
    `remark`      varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '备注',
    PRIMARY KEY (`dict_code`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=132 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='字典数据表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_dict_data`
--

LOCK
TABLES `sys_dict_data` WRITE;
/*!40000 ALTER TABLE `sys_dict_data` DISABLE KEYS */;
INSERT INTO `sys_dict_data` (`dict_code`, `dict_sort`, `dict_label`, `dict_value`, `dict_type`, `css_class`,
                             `list_class`, `is_default`, `status`, `create_by`, `create_time`, `update_by`,
                             `update_time`, `remark`)
VALUES (1, 1, '男', '0', 'sys_user_sex', '', '', 'Y', '0', 'admin', '2025-09-15 21:29:30', '', NULL, '性别男'),
       (2, 2, '女', '1', 'sys_user_sex', '', '', 'N', '0', 'admin', '2025-09-15 21:29:30', '', NULL, '性别女'),
       (3, 3, '未知', '2', 'sys_user_sex', '', '', 'N', '0', 'admin', '2025-09-15 21:29:30', '', NULL, '性别未知'),
       (4, 1, '显示', '0', 'sys_show_hide', '', 'primary', 'Y', '0', 'admin', '2025-09-15 21:29:30', '', NULL,
        '显示菜单'),
       (5, 2, '隐藏', '1', 'sys_show_hide', '', 'danger', 'N', '0', 'admin', '2025-09-15 21:29:30', '', NULL,
        '隐藏菜单'),
       (6, 1, '正常', '0', 'sys_normal_disable', '', 'primary', 'Y', '0', 'admin', '2025-09-15 21:29:30', '', NULL,
        '正常状态'),
       (7, 2, '停用', '1', 'sys_normal_disable', '', 'danger', 'N', '0', 'admin', '2025-09-15 21:29:30', '', NULL,
        '停用状态'),
       (8, 1, '正常', '0', 'sys_job_status', '', 'primary', 'Y', '0', 'admin', '2025-09-15 21:29:30', '', NULL,
        '正常状态'),
       (9, 2, '暂停', '1', 'sys_job_status', '', 'danger', 'N', '0', 'admin', '2025-09-15 21:29:30', '', NULL,
        '停用状态'),
       (10, 1, '默认', 'DEFAULT', 'sys_job_group', '', '', 'Y', '0', 'admin', '2025-09-15 21:29:30', '', NULL,
        '默认分组'),
       (11, 2, '系统', 'SYSTEM', 'sys_job_group', '', '', 'N', '0', 'admin', '2025-09-15 21:29:30', '', NULL,
        '系统分组'),
       (12, 1, '是', 'Y', 'sys_yes_no', '', 'primary', 'Y', '0', 'admin', '2025-09-15 21:29:30', '', NULL,
        '系统默认是'),
       (13, 2, '否', 'N', 'sys_yes_no', '', 'danger', 'N', '0', 'admin', '2025-09-15 21:29:30', '', NULL, '系统默认否'),
       (14, 1, '通知', '1', 'sys_notice_type', '', 'warning', 'Y', '0', 'admin', '2025-09-15 21:29:30', '', NULL,
        '通知'),
       (15, 2, '公告', '2', 'sys_notice_type', '', 'success', 'N', '0', 'admin', '2025-09-15 21:29:30', '', NULL,
        '公告'),
       (16, 1, '正常', '0', 'sys_notice_status', '', 'primary', 'Y', '0', 'admin', '2025-09-15 21:29:30', '', NULL,
        '正常状态'),
       (17, 2, '关闭', '1', 'sys_notice_status', '', 'danger', 'N', '0', 'admin', '2025-09-15 21:29:30', '', NULL,
        '关闭状态'),
       (18, 99, '其他', '0', 'sys_oper_type', '', 'info', 'N', '0', 'admin', '2025-09-15 21:29:30', '', NULL,
        '其他操作'),
       (19, 1, '新增', '1', 'sys_oper_type', '', 'info', 'N', '0', 'admin', '2025-09-15 21:29:30', '', NULL,
        '新增操作'),
       (20, 2, '修改', '2', 'sys_oper_type', '', 'info', 'N', '0', 'admin', '2025-09-15 21:29:30', '', NULL,
        '修改操作'),
       (21, 3, '删除', '3', 'sys_oper_type', '', 'danger', 'N', '0', 'admin', '2025-09-15 21:29:30', '', NULL,
        '删除操作'),
       (22, 4, '授权', '4', 'sys_oper_type', '', 'primary', 'N', '0', 'admin', '2025-09-15 21:29:30', '', NULL,
        '授权操作'),
       (23, 5, '导出', '5', 'sys_oper_type', '', 'warning', 'N', '0', 'admin', '2025-09-15 21:29:30', '', NULL,
        '导出操作'),
       (24, 6, '导入', '6', 'sys_oper_type', '', 'warning', 'N', '0', 'admin', '2025-09-15 21:29:30', '', NULL,
        '导入操作'),
       (25, 7, '强退', '7', 'sys_oper_type', '', 'danger', 'N', '0', 'admin', '2025-09-15 21:29:30', '', NULL,
        '强退操作'),
       (26, 8, '生成代码', '8', 'sys_oper_type', '', 'warning', 'N', '0', 'admin', '2025-09-15 21:29:30', '', NULL,
        '生成操作'),
       (27, 9, '清空数据', '9', 'sys_oper_type', '', 'danger', 'N', '0', 'admin', '2025-09-15 21:29:30', '', NULL,
        '清空操作'),
       (28, 1, '成功', '0', 'sys_common_status', '', 'primary', 'N', '0', 'admin', '2025-09-15 21:29:30', '', NULL,
        '正常状态'),
       (29, 2, '失败', '1', 'sys_common_status', '', 'danger', 'N', '0', 'admin', '2025-09-15 21:29:30', '', NULL,
        '停用状态'),
       (100, 0, '启用', '0', 'blog_tags_status', NULL, 'success', 'N', '0', 'admin', '2025-09-15 21:38:58', '', NULL,
        '启用'),
       (101, 0, '弃用', '1', 'blog_tags_status', NULL, 'warning', 'N', '0', 'admin', '2025-09-15 21:39:13', '', NULL,
        '弃用'),
       (102, 0, '启用', '0', 'blog_column_status', NULL, 'success', 'N', '0', 'admin', '2025-09-15 22:33:30', '', NULL,
        '启用'),
       (103, 1, '弃用', '1', 'blog_column_status', NULL, 'warning', 'N', '0', 'admin', '2025-09-15 22:33:46', '', NULL,
        '弃用'),
       (104, 0, '启用', '0', 'blog_classify_status', NULL, 'success', 'N', '0', 'admin', '2025-09-15 22:52:33', '',
        NULL, '启用'),
       (105, 1, '弃用', '1', 'blog_classify_status', NULL, 'warning', 'N', '0', 'admin', '2025-09-15 22:52:45', '',
        NULL, '弃用'),
       (106, 0, '已发布', '0', 'blog_essay_status', NULL, 'success', 'N', '0', 'admin', '2025-09-15 23:12:03', '', NULL,
        '已发布'),
       (107, 1, '未发布', '1', 'blog_essay_status', NULL, 'warning', 'N', '0', 'admin', '2025-09-15 23:12:19', '', NULL,
        '未发布'),
       (108, 0, '已公布', '0', 'blog_friend_links_status', NULL, 'success', 'N', '0', 'admin', '2025-09-16 14:28:40',
        '', NULL, '已公布'),
       (109, 1, '未公布', '1', 'blog_friend_links_status', NULL, 'warning', 'N', '0', 'admin', '2025-09-16 14:28:56',
        '', NULL, '未公布'),
       (110, 0, '原创', '0', 'blog_article_type', NULL, 'primary', 'N', '0', 'admin', '2025-09-16 14:55:17', '', NULL,
        '原创'),
       (111, 1, '转载', '1', 'blog_article_type', NULL, 'info', 'N', '0', 'admin', '2025-09-16 14:55:40', '', NULL,
        '转载'),
       (112, 0, '富文本', '0', 'blog_article_editor_type', NULL, 'default', 'N', '0', 'admin', '2025-09-16 14:57:40',
        '', NULL, '富文本'),
       (113, 1, 'Markdown', '1', 'blog_article_editor_type', NULL, 'default', 'N', '0', 'admin', '2025-09-16 14:58:02',
        '', NULL, 'Markdown'),
       (114, 0, '已发布', '0', 'blog_article_status', NULL, 'success', 'N', '0', 'admin', '2025-09-16 14:58:56', '',
        NULL, '已发布'),
       (115, 1, '未发布', '1', 'blog_article_status', NULL, 'warning', 'N', '0', 'admin', '2025-09-16 14:59:07',
        'admin', '2025-09-16 14:59:13', '未发布'),
       (116, 0, '推荐中', '0', 'blog_article_recommend_status', NULL, 'success', 'N', '0', 'admin',
        '2025-09-17 14:34:21', '', NULL, '推荐中'),
       (117, 1, '未推荐', '1', 'blog_article_recommend_status', NULL, 'warning', 'N', '0', 'admin',
        '2025-09-17 14:34:36', '', NULL, '未推荐'),
       (118, 0, '本地上传', '0', 'blog_article_img_type', NULL, 'default', 'N', '0', 'admin', '2025-09-17 14:37:15', '',
        NULL, '本地上传'),
       (119, 1, '地址链接', '1', 'blog_article_img_type', NULL, 'default', 'N', '0', 'admin', '2025-09-17 14:37:35', '',
        NULL, '地址链接'),
       (120, 0, '已发布', '0', 'blog_announcement_status', NULL, 'success', 'N', '0', 'admin', '2025-10-02 12:44:23',
        '', NULL, '已发布'),
       (121, 1, '未发布', '1', 'blog_announcement_status', NULL, 'info', 'N', '0', 'admin', '2025-10-02 12:44:47', '',
        NULL, '未发布'),
       (122, 0, '低', '0', 'blog_announcement_priority', NULL, 'success', 'N', '0', 'admin', '2025-10-02 12:45:50', '',
        NULL, '低'),
       (123, 1, '中', '1', 'blog_announcement_priority', NULL, 'warning', 'N', '0', 'admin', '2025-10-02 12:46:03', '',
        NULL, '中'),
       (124, 2, '高', '2', 'blog_announcement_priority', NULL, 'danger', 'N', '0', 'admin', '2025-10-02 12:46:15',
        'admin', '2025-10-02 12:46:20', '高'),
       (125, 0, '启用', '0', 'blog_gallery_album_status', NULL, 'success', 'N', '0', 'admin', '2025-10-02 13:48:21', '',
        NULL, '启用'),
       (126, 1, '弃用', '1', 'blog_gallery_album_status', NULL, 'info', 'N', '0', 'admin', '2025-10-02 13:48:36', '',
        NULL, '弃用'),
       (127, 0, '已发布', '0', 'blog_gallery_img_status', NULL, 'success', 'N', '0', 'admin', '2025-10-02 14:04:50', '',
        NULL, '已发布'),
       (128, 1, '未发布', '1', 'blog_gallery_img_status', NULL, 'info', 'N', '0', 'admin', '2025-10-02 14:05:02', '',
        NULL, '未发布'),
       (129, 0, '通过', '0', 'blog_guestbook_status', NULL, 'success', 'N', '0', 'admin', '2025-10-02 21:17:09',
        'admin', '2025-10-03 14:54:51', '已审核'),
       (130, 1, '驳回', '1', 'blog_guestbook_status', NULL, 'danger', 'N', '0', 'admin', '2025-10-02 21:17:28', 'admin',
        '2025-10-03 14:54:57', '已删除'),
       (131, 2, '待审核', '2', 'blog_guestbook_status', NULL, 'warning', 'N', '0', 'admin', '2025-10-02 21:17:44', '',
        NULL, '待审核');
/*!40000 ALTER TABLE `sys_dict_data` ENABLE KEYS */;
UNLOCK
TABLES;

--
-- Table structure for table `sys_dict_type`
--

DROP TABLE IF EXISTS `sys_dict_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_dict_type`
(
    `dict_id`     bigint NOT NULL AUTO_INCREMENT COMMENT '字典主键',
    `dict_name`   varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '字典名称',
    `dict_type`   varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '字典类型',
    `status`      char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci      DEFAULT '0' COMMENT '状态（0正常 1停用）',
    `create_by`   varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci  DEFAULT '' COMMENT '创建者',
    `create_time` datetime                                                      DEFAULT NULL COMMENT '创建时间',
    `update_by`   varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci  DEFAULT '' COMMENT '更新者',
    `update_time` datetime                                                      DEFAULT NULL COMMENT '更新时间',
    `remark`      varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '备注',
    PRIMARY KEY (`dict_id`) USING BTREE,
    UNIQUE KEY `dict_type` (`dict_type`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=115 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='字典类型表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_dict_type`
--

LOCK
TABLES `sys_dict_type` WRITE;
/*!40000 ALTER TABLE `sys_dict_type` DISABLE KEYS */;
INSERT INTO `sys_dict_type` (`dict_id`, `dict_name`, `dict_type`, `status`, `create_by`, `create_time`, `update_by`,
                             `update_time`, `remark`)
VALUES (1, '用户性别', 'sys_user_sex', '0', 'admin', '2025-09-15 21:29:30', '', NULL, '用户性别列表'),
       (2, '菜单状态', 'sys_show_hide', '0', 'admin', '2025-09-15 21:29:30', '', NULL, '菜单状态列表'),
       (3, '系统开关', 'sys_normal_disable', '0', 'admin', '2025-09-15 21:29:30', '', NULL, '系统开关列表'),
       (4, '任务状态', 'sys_job_status', '0', 'admin', '2025-09-15 21:29:30', '', NULL, '任务状态列表'),
       (5, '任务分组', 'sys_job_group', '0', 'admin', '2025-09-15 21:29:30', '', NULL, '任务分组列表'),
       (6, '系统是否', 'sys_yes_no', '0', 'admin', '2025-09-15 21:29:30', '', NULL, '系统是否列表'),
       (7, '通知类型', 'sys_notice_type', '0', 'admin', '2025-09-15 21:29:30', '', NULL, '通知类型列表'),
       (8, '通知状态', 'sys_notice_status', '0', 'admin', '2025-09-15 21:29:30', '', NULL, '通知状态列表'),
       (9, '操作类型', 'sys_oper_type', '0', 'admin', '2025-09-15 21:29:30', '', NULL, '操作类型列表'),
       (10, '系统状态', 'sys_common_status', '0', 'admin', '2025-09-15 21:29:30', '', NULL, '登录状态列表'),
       (100, '博客标签状态', 'blog_tags_status', '0', 'admin', '2025-09-15 21:38:39', '', NULL, '博客标签状态'),
       (101, '博客专栏状态', 'blog_column_status', '0', 'admin', '2025-09-15 22:33:15', '', NULL, '博客专栏状态'),
       (102, '博客分类状态', 'blog_classify_status', '0', 'admin', '2025-09-15 22:52:15', '', NULL, '博客分类状态'),
       (103, '博客随笔状态', 'blog_essay_status', '0', 'admin', '2025-09-15 23:11:47', '', NULL, '博客随笔状态'),
       (104, '博客友链状态', 'blog_friend_links_status', '0', 'admin', '2025-09-16 14:28:23', '', NULL, '博客友链状态'),
       (105, '博客文章类型', 'blog_article_type', '0', 'admin', '2025-09-16 14:54:41', '', NULL, '博客文章类型'),
       (106, '博客文章编辑器类型', 'blog_article_editor_type', '0', 'admin', '2025-09-16 14:57:22', '', NULL,
        '博客文章编辑器类型'),
       (107, '博客文章状态', 'blog_article_status', '0', 'admin', '2025-09-16 14:58:41', '', NULL, '博客文章状态'),
       (108, '博客文章推荐状态', 'blog_article_recommend_status', '0', 'admin', '2025-09-17 14:33:55', '', NULL,
        '博客文章推荐状态'),
       (109, '博客文章首页图片类型', 'blog_article_img_type', '0', 'admin', '2025-09-17 14:36:55', '', NULL,
        '博客文章首页图片类型'),
       (110, '博客公告状态', 'blog_announcement_status', '0', 'admin', '2025-10-02 12:44:00', '', NULL, '博客公告状态'),
       (111, '博客公告优先级', 'blog_announcement_priority', '0', 'admin', '2025-10-02 12:45:25', '', NULL,
        '博客公告优先级'),
       (112, '博客图库相册状态', 'blog_gallery_album_status', '0', 'admin', '2025-10-02 13:47:35', '', NULL,
        '博客图库相册状态'),
       (113, '博客图库图片状态', 'blog_gallery_img_status', '0', 'admin', '2025-10-02 13:48:03', '', NULL,
        '博客图库图片状态'),
       (114, '博客留言板留言状态', 'blog_guestbook_status', '0', 'admin', '2025-10-02 21:16:16', '', NULL,
        '博客留言板留言状态');
/*!40000 ALTER TABLE `sys_dict_type` ENABLE KEYS */;
UNLOCK
TABLES;

--
-- Table structure for table `sys_job`
--

DROP TABLE IF EXISTS `sys_job`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_job`
(
    `job_id`          bigint                                                        NOT NULL AUTO_INCREMENT COMMENT '任务ID',
    `job_name`        varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci  NOT NULL DEFAULT '' COMMENT '任务名称',
    `job_group`       varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci  NOT NULL DEFAULT 'DEFAULT' COMMENT '任务组名',
    `invoke_target`   varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调用目标字符串',
    `cron_expression` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci          DEFAULT '' COMMENT 'cron执行表达式',
    `misfire_policy`  varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci           DEFAULT '3' COMMENT '计划执行错误策略（1立即执行 2执行一次 3放弃执行）',
    `concurrent`      char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci               DEFAULT '1' COMMENT '是否并发执行（0允许 1禁止）',
    `status`          char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci               DEFAULT '0' COMMENT '状态（0正常 1暂停）',
    `create_by`       varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci           DEFAULT '' COMMENT '创建者',
    `create_time`     datetime                                                               DEFAULT NULL COMMENT '创建时间',
    `update_by`       varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci           DEFAULT '' COMMENT '更新者',
    `update_time`     datetime                                                               DEFAULT NULL COMMENT '更新时间',
    `remark`          varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci          DEFAULT '' COMMENT '备注信息',
    PRIMARY KEY (`job_id`, `job_name`, `job_group`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=100 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='定时任务调度表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_job`
--

LOCK
TABLES `sys_job` WRITE;
/*!40000 ALTER TABLE `sys_job` DISABLE KEYS */;
INSERT INTO `sys_job` (`job_id`, `job_name`, `job_group`, `invoke_target`, `cron_expression`, `misfire_policy`,
                       `concurrent`, `status`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`)
VALUES (1, '系统默认（无参）', 'DEFAULT', 'ryTask.ryNoParams', '0/10 * * * * ?', '3', '1', '1', 'admin',
        '2025-09-15 21:29:30', '', NULL, ''),
       (2, '系统默认（有参）', 'DEFAULT', 'ryTask.ryParams(\'ry\')', '0/15 * * * * ?', '3', '1', '1', 'admin',
        '2025-09-15 21:29:30', '', NULL, ''),
       (3, '系统默认（多参）', 'DEFAULT', 'ryTask.ryMultipleParams(\'ry\', true, 2000L, 316.50D, 100)', '0/20 * * * * ?',
        '3', '1', '1', 'admin', '2025-09-15 21:29:30', '', NULL, '');
/*!40000 ALTER TABLE `sys_job` ENABLE KEYS */;
UNLOCK
TABLES;

--
-- Table structure for table `sys_job_log`
--

DROP TABLE IF EXISTS `sys_job_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_job_log`
(
    `job_log_id`     bigint                                                        NOT NULL AUTO_INCREMENT COMMENT '任务日志ID',
    `job_name`       varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci  NOT NULL COMMENT '任务名称',
    `job_group`      varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci  NOT NULL COMMENT '任务组名',
    `invoke_target`  varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调用目标字符串',
    `job_message`    varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci  DEFAULT NULL COMMENT '日志信息',
    `status`         char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci       DEFAULT '0' COMMENT '执行状态（0正常 1失败）',
    `exception_info` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '异常信息',
    `create_time`    datetime                                                       DEFAULT NULL COMMENT '创建时间',
    PRIMARY KEY (`job_log_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='定时任务调度日志表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_job_log`
--

LOCK
TABLES `sys_job_log` WRITE;
/*!40000 ALTER TABLE `sys_job_log` DISABLE KEYS */;
/*!40000 ALTER TABLE `sys_job_log` ENABLE KEYS */;
UNLOCK
TABLES;

--
-- Table structure for table `sys_logininfor`
--

DROP TABLE IF EXISTS `sys_logininfor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_logininfor`
(
    `info_id`        bigint NOT NULL AUTO_INCREMENT COMMENT '访问ID',
    `user_name`      varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci  DEFAULT '' COMMENT '用户账号',
    `ipaddr`         varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '登录IP地址',
    `login_location` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '登录地点',
    `browser`        varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci  DEFAULT '' COMMENT '浏览器类型',
    `os`             varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci  DEFAULT '' COMMENT '操作系统',
    `status`         char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci      DEFAULT '0' COMMENT '登录状态（0成功 1失败）',
    `msg`            varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '提示消息',
    `login_time`     datetime                                                      DEFAULT NULL COMMENT '访问时间',
    PRIMARY KEY (`info_id`) USING BTREE,
    KEY              `idx_sys_logininfor_s` (`status`) USING BTREE,
    KEY              `idx_sys_logininfor_lt` (`login_time`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=217 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='系统访问记录';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_logininfor`
--

LOCK
TABLES `sys_logininfor` WRITE;
/*!40000 ALTER TABLE `sys_logininfor` DISABLE KEYS */;
INSERT INTO `sys_logininfor` (`info_id`, `user_name`, `ipaddr`, `login_location`, `browser`, `os`, `status`, `msg`,
                              `login_time`)
VALUES (100, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '1', '验证码错误', '2025-09-15 21:37:14'),
       (101, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-09-15 21:37:16'),
       (102, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-09-16 14:10:37'),
       (103, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '退出成功', '2025-09-16 14:18:09'),
       (104, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-09-16 14:18:40'),
       (105, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-09-17 10:03:38'),
       (106, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-09-17 11:15:22'),
       (107, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-09-17 14:06:15'),
       (108, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-09-18 16:08:03'),
       (109, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-09-18 21:33:33'),
       (110, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-09-18 21:44:42'),
       (111, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-09-18 22:44:48'),
       (112, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-09-18 23:29:06'),
       (113, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '1', '验证码错误', '2025-09-19 10:47:00'),
       (114, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-09-19 10:47:04'),
       (115, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-09-19 14:33:31'),
       (116, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '1', '验证码错误', '2025-09-20 20:12:11'),
       (117, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-09-20 20:12:14'),
       (118, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-09-20 20:32:52'),
       (119, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-09-20 20:34:44'),
       (120, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-09-20 20:34:52'),
       (121, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '1', '验证码错误', '2025-09-20 20:50:04'),
       (122, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-09-20 20:50:07'),
       (123, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-09-20 21:00:27'),
       (124, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-09-20 22:09:32'),
       (125, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-09-25 14:33:12'),
       (126, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '1', '验证码错误', '2025-09-25 14:47:53'),
       (127, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-09-25 14:47:57'),
       (128, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-09-26 09:55:40'),
       (129, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-09-26 09:58:06'),
       (130, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-09-26 10:16:01'),
       (131, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-09-26 10:16:58'),
       (132, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '1', '验证码错误', '2025-09-26 14:50:05'),
       (133, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-09-26 14:50:09'),
       (134, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-09-26 15:15:47'),
       (135, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-09-26 15:25:12'),
       (136, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-09-26 15:30:14'),
       (137, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-09-26 17:27:39'),
       (138, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '1', '验证码错误', '2025-09-26 18:07:51'),
       (139, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-09-26 18:07:55'),
       (140, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-09-26 20:19:29'),
       (141, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-09-26 21:09:02'),
       (142, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-09-26 22:27:34'),
       (143, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-09-29 14:12:56'),
       (144, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-09-29 15:21:24'),
       (145, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '退出成功', '2025-09-29 15:51:05'),
       (146, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-09-29 15:51:09'),
       (147, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-09-29 20:29:09'),
       (148, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-09-29 20:59:08'),
       (149, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-09-30 09:54:01'),
       (150, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '退出成功', '2025-09-30 09:54:57'),
       (151, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-09-30 15:53:22'),
       (152, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-09-30 16:29:56'),
       (153, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '退出成功', '2025-09-30 16:30:49'),
       (154, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-09-30 16:34:22'),
       (155, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-09-30 21:26:59'),
       (156, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-10-02 12:24:03'),
       (157, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '退出成功', '2025-10-02 12:35:34'),
       (158, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-10-02 12:35:39'),
       (159, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-10-02 17:06:17'),
       (160, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-10-02 19:59:10'),
       (161, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '退出成功', '2025-10-02 21:45:25'),
       (162, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-10-02 21:46:06'),
       (163, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-10-03 09:55:08'),
       (164, 'ry', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-10-03 09:57:30'),
       (165, 'ry', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '退出成功', '2025-10-03 10:08:35'),
       (166, '', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '注册成功', '2025-10-03 10:08:55'),
       (167, '', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-10-03 10:09:08'),
       (168, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-10-03 10:41:34'),
       (169, '', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '退出成功', '2025-10-03 10:42:19'),
       (170, '', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '1', '用户不存在/密码错误', '2025-10-03 10:42:25'),
       (171, '', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '1', '验证码错误', '2025-10-03 10:42:33'),
       (172, '', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-10-03 10:42:37'),
       (173, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '退出成功', '2025-10-03 10:44:22'),
       (174, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-10-03 10:44:26'),
       (175, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-10-03 13:55:59'),
       (176, '', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-10-03 15:46:28'),
       (177, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '退出成功', '2025-10-03 15:58:01'),
       (178, '', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-10-03 15:58:19'),
       (179, '', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '退出成功', '2025-10-03 16:12:55'),
       (180, '', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '退出成功', '2025-10-03 16:13:42'),
       (181, 'admin', '127.0.0.1', '内网IP', 'Firefox 14', 'Windows 10', '0', '登录成功', '2025-10-03 16:14:01'),
       (182, '', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-10-03 16:14:12'),
       (183, 'admin', '127.0.0.1', '内网IP', 'Firefox 14', 'Windows 10', '0', '登录成功', '2025-10-03 16:51:26'),
       (184, 'admin', '127.0.0.1', '内网IP', 'Firefox 14', 'Windows 10', '0', '登录成功', '2025-10-03 17:26:22'),
       (185, '', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-10-03 17:26:32'),
       (186, '', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-10-03 18:00:05'),
       (187, 'admin', '127.0.0.1', '内网IP', 'Firefox 14', 'Windows 10', '0', '登录成功', '2025-10-03 18:00:21'),
       (188, '', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-10-03 18:19:33'),
       (189, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-10-03 18:22:42'),
       (190, '111', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '注册成功', '2025-10-03 21:37:07'),
       (191, '111', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '注册成功', '2025-10-03 21:40:01'),
       (192, '111', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '注册成功', '2025-10-03 21:40:58'),
       (193, '111', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '注册成功', '2025-10-03 21:44:05'),
       (194, 'ceshi', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '注册成功', '2025-10-03 21:59:59'),
       (195, 'ceshi', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-10-03 22:01:40'),
       (196, 'ceshi', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '退出成功', '2025-10-03 22:07:18'),
       (197, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-10-03 22:07:33'),
       (198, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '退出成功', '2025-10-03 22:08:21'),
       (199, 'ceshi', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-10-03 22:08:47'),
       (200, 'ceshi', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '退出成功', '2025-10-03 22:09:05'),
       (201, 'ceshi', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '1', '用户不存在/密码错误',
        '2025-10-03 22:09:10'),
       (202, 'ceshi', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '1', '验证码错误', '2025-10-03 22:09:15'),
       (203, 'ceshi', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-10-03 22:09:17'),
       (204, 'ceshi', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '退出成功', '2025-10-03 22:23:11'),
       (205, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-10-03 23:25:05'),
       (206, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '退出成功', '2025-10-03 23:29:47'),
       (207, 'ry', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-10-03 23:30:07'),
       (208, 'ry', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '退出成功', '2025-10-03 23:31:14'),
       (209, 'ceshi', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-10-03 23:31:23'),
       (210, 'ceshi', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '退出成功', '2025-10-04 00:27:38'),
       (211, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-10-04 00:33:30'),
       (212, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-10-04 09:56:08'),
       (213, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-10-04 12:53:58'),
       (214, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-10-04 13:04:28'),
       (215, 'admin', '127.0.0.1', '内网IP', 'Chrome 15', 'Windows 10', '1', '用户不存在/密码错误',
        '2026-07-17 12:20:30'),
       (216, 'admin', '127.0.0.1', '内网IP', 'Chrome 15', 'Windows 10', '0', '登录成功', '2026-07-17 18:33:32');
/*!40000 ALTER TABLE `sys_logininfor` ENABLE KEYS */;
UNLOCK
TABLES;

--
-- Table structure for table `sys_menu`
--

DROP TABLE IF EXISTS `sys_menu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_menu`
(
    `menu_id`     bigint                                                       NOT NULL AUTO_INCREMENT COMMENT '菜单ID',
    `menu_name`   varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '菜单名称',
    `parent_id`   bigint                                                        DEFAULT '0' COMMENT '父菜单ID',
    `order_num`   int                                                           DEFAULT '0' COMMENT '显示顺序',
    `path`        varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '路由地址',
    `component`   varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '组件路径',
    `query`       varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '路由参数',
    `route_name`  varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci  DEFAULT '' COMMENT '路由名称',
    `is_frame`    int                                                           DEFAULT '1' COMMENT '是否为外链（0是 1否）',
    `is_cache`    int                                                           DEFAULT '0' COMMENT '是否缓存（0缓存 1不缓存）',
    `menu_type`   char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci      DEFAULT '' COMMENT '菜单类型（M目录 C菜单 F按钮）',
    `visible`     char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci      DEFAULT '0' COMMENT '菜单状态（0显示 1隐藏）',
    `status`      char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci      DEFAULT '0' COMMENT '菜单状态（0正常 1停用）',
    `perms`       varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '权限标识',
    `icon`        varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '#' COMMENT '菜单图标',
    `create_by`   varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci  DEFAULT '' COMMENT '创建者',
    `create_time` datetime                                                      DEFAULT NULL COMMENT '创建时间',
    `update_by`   varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci  DEFAULT '' COMMENT '更新者',
    `update_time` datetime                                                      DEFAULT NULL COMMENT '更新时间',
    `remark`      varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
    PRIMARY KEY (`menu_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=2086 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='菜单权限表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_menu`
--

LOCK
TABLES `sys_menu` WRITE;
/*!40000 ALTER TABLE `sys_menu` DISABLE KEYS */;
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`,
                        `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`,
                        `create_time`, `update_by`, `update_time`, `remark`)
VALUES (1, '系统管理', 0, 100, 'system', NULL, '', '', 1, 0, 'M', '0', '0', '', 'system', 'admin',
        '2025-09-15 21:29:30', 'admin', '2025-10-03 18:15:50', '系统管理目录'),
       (2, '系统监控', 0, 102, 'monitor', NULL, '', '', 1, 0, 'M', '0', '0', '', 'monitor', 'admin',
        '2025-09-15 21:29:30', 'admin', '2025-10-03 18:16:02', '系统监控目录'),
       (3, '系统工具', 0, 101, 'tool', NULL, '', '', 1, 0, 'M', '0', '0', '', 'tool', 'admin', '2025-09-15 21:29:30',
        'admin', '2025-10-03 18:15:55', '系统工具目录'),
       (4, '博客前台', 0, 5, '/cms/index', NULL, '', '', 0, 0, 'M', '0', '0', '', 'guide', 'admin',
        '2025-09-15 21:29:30', '', NULL, '若依官网地址'),
       (100, '用户管理', 1, 1, 'user', 'system/user/index', '', '', 1, 0, 'C', '0', '0', 'system:user:list', 'user',
        'admin', '2025-09-15 21:29:30', '', NULL, '用户管理菜单'),
       (101, '角色管理', 1, 2, 'role', 'system/role/index', '', '', 1, 0, 'C', '0', '0', 'system:role:list', 'peoples',
        'admin', '2025-09-15 21:29:30', '', NULL, '角色管理菜单'),
       (102, '菜单管理', 1, 3, 'menu', 'system/menu/index', '', '', 1, 0, 'C', '0', '0', 'system:menu:list',
        'tree-table', 'admin', '2025-09-15 21:29:30', '', NULL, '菜单管理菜单'),
       (103, '部门管理', 1, 4, 'dept', 'system/dept/index', '', '', 1, 0, 'C', '0', '0', 'system:dept:list', 'tree',
        'admin', '2025-09-15 21:29:30', '', NULL, '部门管理菜单'),
       (104, '岗位管理', 1, 5, 'post', 'system/post/index', '', '', 1, 0, 'C', '0', '0', 'system:post:list', 'post',
        'admin', '2025-09-15 21:29:30', '', NULL, '岗位管理菜单'),
       (105, '字典管理', 1, 6, 'dict', 'system/dict/index', '', '', 1, 0, 'C', '0', '0', 'system:dict:list', 'dict',
        'admin', '2025-09-15 21:29:30', '', NULL, '字典管理菜单'),
       (106, '参数设置', 1, 7, 'config', 'system/config/index', '', '', 1, 0, 'C', '0', '0', 'system:config:list',
        'edit', 'admin', '2025-09-15 21:29:30', '', NULL, '参数设置菜单'),
       (107, '通知公告', 1, 8, 'notice', 'system/notice/index', '', '', 1, 0, 'C', '0', '0', 'system:notice:list',
        'message', 'admin', '2025-09-15 21:29:30', '', NULL, '通知公告菜单'),
       (108, '日志管理', 1, 9, 'log', '', '', '', 1, 0, 'M', '0', '0', '', 'log', 'admin', '2025-09-15 21:29:30', '',
        NULL, '日志管理菜单'),
       (109, '在线用户', 2, 1, 'online', 'monitor/online/index', '', '', 1, 0, 'C', '0', '0', 'monitor:online:list',
        'online', 'admin', '2025-09-15 21:29:30', '', NULL, '在线用户菜单'),
       (110, '定时任务', 2, 2, 'job', 'monitor/job/index', '', '', 1, 0, 'C', '0', '0', 'monitor:job:list', 'job',
        'admin', '2025-09-15 21:29:30', '', NULL, '定时任务菜单'),
       (111, '数据监控', 2, 3, 'druid', 'monitor/druid/index', '', '', 1, 0, 'C', '0', '0', 'monitor:druid:list',
        'druid', 'admin', '2025-09-15 21:29:30', '', NULL, '数据监控菜单'),
       (112, '服务监控', 2, 4, 'server', 'monitor/server/index', '', '', 1, 0, 'C', '0', '0', 'monitor:server:list',
        'server', 'admin', '2025-09-15 21:29:30', '', NULL, '服务监控菜单'),
       (113, '缓存监控', 2, 5, 'cache', 'monitor/cache/index', '', '', 1, 0, 'C', '0', '0', 'monitor:cache:list',
        'redis', 'admin', '2025-09-15 21:29:30', '', NULL, '缓存监控菜单'),
       (114, '缓存列表', 2, 6, 'cacheList', 'monitor/cache/list', '', '', 1, 0, 'C', '0', '0', 'monitor:cache:list',
        'redis-list', 'admin', '2025-09-15 21:29:30', '', NULL, '缓存列表菜单'),
       (115, '表单构建', 3, 1, 'build', 'tool/build/index', '', '', 1, 0, 'C', '0', '0', 'tool:build:list', 'build',
        'admin', '2025-09-15 21:29:30', '', NULL, '表单构建菜单'),
       (116, '代码生成', 3, 2, 'gen', 'tool/gen/index', '', '', 1, 0, 'C', '0', '0', 'tool:gen:list', 'code', 'admin',
        '2025-09-15 21:29:30', '', NULL, '代码生成菜单'),
       (117, '系统接口', 3, 3, 'swagger', 'tool/swagger/index', '', '', 1, 0, 'C', '0', '0', 'tool:swagger:list',
        'swagger', 'admin', '2025-09-15 21:29:30', '', NULL, '系统接口菜单'),
       (500, '操作日志', 108, 1, 'operlog', 'monitor/operlog/index', '', '', 1, 0, 'C', '0', '0',
        'monitor:operlog:list', 'form', 'admin', '2025-09-15 21:29:30', '', NULL, '操作日志菜单'),
       (501, '登录日志', 108, 2, 'logininfor', 'monitor/logininfor/index', '', '', 1, 0, 'C', '0', '0',
        'monitor:logininfor:list', 'logininfor', 'admin', '2025-09-15 21:29:30', '', NULL, '登录日志菜单'),
       (1000, '用户查询', 100, 1, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:query', '#', 'admin',
        '2025-09-15 21:29:30', '', NULL, ''),
       (1001, '用户新增', 100, 2, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:add', '#', 'admin',
        '2025-09-15 21:29:30', '', NULL, ''),
       (1002, '用户修改', 100, 3, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:edit', '#', 'admin',
        '2025-09-15 21:29:30', '', NULL, ''),
       (1003, '用户删除', 100, 4, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:remove', '#', 'admin',
        '2025-09-15 21:29:30', '', NULL, ''),
       (1004, '用户导出', 100, 5, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:export', '#', 'admin',
        '2025-09-15 21:29:30', '', NULL, ''),
       (1005, '用户导入', 100, 6, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:import', '#', 'admin',
        '2025-09-15 21:29:30', '', NULL, ''),
       (1006, '重置密码', 100, 7, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:resetPwd', '#', 'admin',
        '2025-09-15 21:29:30', '', NULL, ''),
       (1007, '角色查询', 101, 1, '', '', '', '', 1, 0, 'F', '0', '0', 'system:role:query', '#', 'admin',
        '2025-09-15 21:29:30', '', NULL, ''),
       (1008, '角色新增', 101, 2, '', '', '', '', 1, 0, 'F', '0', '0', 'system:role:add', '#', 'admin',
        '2025-09-15 21:29:30', '', NULL, ''),
       (1009, '角色修改', 101, 3, '', '', '', '', 1, 0, 'F', '0', '0', 'system:role:edit', '#', 'admin',
        '2025-09-15 21:29:30', '', NULL, ''),
       (1010, '角色删除', 101, 4, '', '', '', '', 1, 0, 'F', '0', '0', 'system:role:remove', '#', 'admin',
        '2025-09-15 21:29:30', '', NULL, ''),
       (1011, '角色导出', 101, 5, '', '', '', '', 1, 0, 'F', '0', '0', 'system:role:export', '#', 'admin',
        '2025-09-15 21:29:30', '', NULL, ''),
       (1012, '菜单查询', 102, 1, '', '', '', '', 1, 0, 'F', '0', '0', 'system:menu:query', '#', 'admin',
        '2025-09-15 21:29:30', '', NULL, ''),
       (1013, '菜单新增', 102, 2, '', '', '', '', 1, 0, 'F', '0', '0', 'system:menu:add', '#', 'admin',
        '2025-09-15 21:29:30', '', NULL, ''),
       (1014, '菜单修改', 102, 3, '', '', '', '', 1, 0, 'F', '0', '0', 'system:menu:edit', '#', 'admin',
        '2025-09-15 21:29:30', '', NULL, ''),
       (1015, '菜单删除', 102, 4, '', '', '', '', 1, 0, 'F', '0', '0', 'system:menu:remove', '#', 'admin',
        '2025-09-15 21:29:30', '', NULL, ''),
       (1016, '部门查询', 103, 1, '', '', '', '', 1, 0, 'F', '0', '0', 'system:dept:query', '#', 'admin',
        '2025-09-15 21:29:30', '', NULL, ''),
       (1017, '部门新增', 103, 2, '', '', '', '', 1, 0, 'F', '0', '0', 'system:dept:add', '#', 'admin',
        '2025-09-15 21:29:30', '', NULL, ''),
       (1018, '部门修改', 103, 3, '', '', '', '', 1, 0, 'F', '0', '0', 'system:dept:edit', '#', 'admin',
        '2025-09-15 21:29:30', '', NULL, ''),
       (1019, '部门删除', 103, 4, '', '', '', '', 1, 0, 'F', '0', '0', 'system:dept:remove', '#', 'admin',
        '2025-09-15 21:29:30', '', NULL, ''),
       (1020, '岗位查询', 104, 1, '', '', '', '', 1, 0, 'F', '0', '0', 'system:post:query', '#', 'admin',
        '2025-09-15 21:29:30', '', NULL, ''),
       (1021, '岗位新增', 104, 2, '', '', '', '', 1, 0, 'F', '0', '0', 'system:post:add', '#', 'admin',
        '2025-09-15 21:29:30', '', NULL, ''),
       (1022, '岗位修改', 104, 3, '', '', '', '', 1, 0, 'F', '0', '0', 'system:post:edit', '#', 'admin',
        '2025-09-15 21:29:30', '', NULL, ''),
       (1023, '岗位删除', 104, 4, '', '', '', '', 1, 0, 'F', '0', '0', 'system:post:remove', '#', 'admin',
        '2025-09-15 21:29:30', '', NULL, ''),
       (1024, '岗位导出', 104, 5, '', '', '', '', 1, 0, 'F', '0', '0', 'system:post:export', '#', 'admin',
        '2025-09-15 21:29:30', '', NULL, ''),
       (1025, '字典查询', 105, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:dict:query', '#', 'admin',
        '2025-09-15 21:29:30', '', NULL, ''),
       (1026, '字典新增', 105, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:dict:add', '#', 'admin',
        '2025-09-15 21:29:30', '', NULL, ''),
       (1027, '字典修改', 105, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:dict:edit', '#', 'admin',
        '2025-09-15 21:29:30', '', NULL, ''),
       (1028, '字典删除', 105, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:dict:remove', '#', 'admin',
        '2025-09-15 21:29:30', '', NULL, ''),
       (1029, '字典导出', 105, 5, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:dict:export', '#', 'admin',
        '2025-09-15 21:29:30', '', NULL, ''),
       (1030, '参数查询', 106, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:config:query', '#', 'admin',
        '2025-09-15 21:29:30', '', NULL, ''),
       (1031, '参数新增', 106, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:config:add', '#', 'admin',
        '2025-09-15 21:29:30', '', NULL, ''),
       (1032, '参数修改', 106, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:config:edit', '#', 'admin',
        '2025-09-15 21:29:30', '', NULL, ''),
       (1033, '参数删除', 106, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:config:remove', '#', 'admin',
        '2025-09-15 21:29:30', '', NULL, ''),
       (1034, '参数导出', 106, 5, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:config:export', '#', 'admin',
        '2025-09-15 21:29:30', '', NULL, ''),
       (1035, '公告查询', 107, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:notice:query', '#', 'admin',
        '2025-09-15 21:29:30', '', NULL, ''),
       (1036, '公告新增', 107, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:notice:add', '#', 'admin',
        '2025-09-15 21:29:30', '', NULL, ''),
       (1037, '公告修改', 107, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:notice:edit', '#', 'admin',
        '2025-09-15 21:29:30', '', NULL, ''),
       (1038, '公告删除', 107, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:notice:remove', '#', 'admin',
        '2025-09-15 21:29:30', '', NULL, ''),
       (1039, '操作查询', 500, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:operlog:query', '#', 'admin',
        '2025-09-15 21:29:30', '', NULL, ''),
       (1040, '操作删除', 500, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:operlog:remove', '#', 'admin',
        '2025-09-15 21:29:30', '', NULL, ''),
       (1041, '日志导出', 500, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:operlog:export', '#', 'admin',
        '2025-09-15 21:29:30', '', NULL, ''),
       (1042, '登录查询', 501, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:logininfor:query', '#', 'admin',
        '2025-09-15 21:29:30', '', NULL, ''),
       (1043, '登录删除', 501, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:logininfor:remove', '#', 'admin',
        '2025-09-15 21:29:30', '', NULL, ''),
       (1044, '日志导出', 501, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:logininfor:export', '#', 'admin',
        '2025-09-15 21:29:30', '', NULL, ''),
       (1045, '账户解锁', 501, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:logininfor:unlock', '#', 'admin',
        '2025-09-15 21:29:30', '', NULL, ''),
       (1046, '在线查询', 109, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:online:query', '#', 'admin',
        '2025-09-15 21:29:30', '', NULL, ''),
       (1047, '批量强退', 109, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:online:batchLogout', '#', 'admin',
        '2025-09-15 21:29:30', '', NULL, ''),
       (1048, '单条强退', 109, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:online:forceLogout', '#', 'admin',
        '2025-09-15 21:29:30', '', NULL, ''),
       (1049, '任务查询', 110, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:query', '#', 'admin',
        '2025-09-15 21:29:30', '', NULL, ''),
       (1050, '任务新增', 110, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:add', '#', 'admin',
        '2025-09-15 21:29:30', '', NULL, ''),
       (1051, '任务修改', 110, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:edit', '#', 'admin',
        '2025-09-15 21:29:30', '', NULL, ''),
       (1052, '任务删除', 110, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:remove', '#', 'admin',
        '2025-09-15 21:29:30', '', NULL, ''),
       (1053, '状态修改', 110, 5, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:changeStatus', '#', 'admin',
        '2025-09-15 21:29:30', '', NULL, ''),
       (1054, '任务导出', 110, 6, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:export', '#', 'admin',
        '2025-09-15 21:29:30', '', NULL, ''),
       (1055, '生成查询', 116, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:query', '#', 'admin',
        '2025-09-15 21:29:30', '', NULL, ''),
       (1056, '生成修改', 116, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:edit', '#', 'admin',
        '2025-09-15 21:29:30', '', NULL, ''),
       (1057, '生成删除', 116, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:remove', '#', 'admin',
        '2025-09-15 21:29:30', '', NULL, ''),
       (1058, '导入代码', 116, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:import', '#', 'admin',
        '2025-09-15 21:29:30', '', NULL, ''),
       (1059, '预览代码', 116, 5, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:preview', '#', 'admin',
        '2025-09-15 21:29:30', '', NULL, ''),
       (1060, '生成代码', 116, 6, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:code', '#', 'admin',
        '2025-09-15 21:29:30', '', NULL, ''),
       (2000, '内容管理', 0, 0, '/cms', NULL, NULL, '', 1, 0, 'M', '0', '0', '', 'documentation', 'admin',
        '2025-09-15 21:38:01', 'admin', '2025-09-15 22:27:55', ''),
       (2007, '标签管理', 2000, 1, 'blogTags', 'cms/blogTags/index', NULL, '', 1, 0, 'C', '0', '0', 'cms:blogTags:list',
        'button', 'admin', '2025-09-15 21:53:19', 'admin', '2025-09-15 22:26:07', '标签管理菜单'),
       (2008, '标签管理查询', 2007, 1, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'cms:blogTags:query', '#', 'admin',
        '2025-09-15 21:53:19', '', NULL, ''),
       (2009, '标签管理新增', 2007, 2, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'cms:blogTags:add', '#', 'admin',
        '2025-09-15 21:53:19', '', NULL, ''),
       (2010, '标签管理修改', 2007, 3, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'cms:blogTags:edit', '#', 'admin',
        '2025-09-15 21:53:19', '', NULL, ''),
       (2011, '标签管理删除', 2007, 4, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'cms:blogTags:remove', '#', 'admin',
        '2025-09-15 21:53:19', '', NULL, ''),
       (2012, '标签管理导出', 2007, 5, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'cms:blogTags:export', '#', 'admin',
        '2025-09-15 21:53:19', '', NULL, ''),
       (2013, '专栏管理', 2000, 1, 'blogColumn', 'cms/blogColumn/index', NULL, '', 1, 0, 'C', '0', '0',
        'cms:blogColumn:list', 'cascader', 'admin', '2025-09-15 22:36:14', 'admin', '2025-09-15 22:39:00',
        '专栏管理菜单'),
       (2014, '专栏管理查询', 2013, 1, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'cms:blogColumn:query', '#', 'admin',
        '2025-09-15 22:36:14', '', NULL, ''),
       (2015, '专栏管理新增', 2013, 2, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'cms:blogColumn:add', '#', 'admin',
        '2025-09-15 22:36:14', '', NULL, ''),
       (2016, '专栏管理修改', 2013, 3, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'cms:blogColumn:edit', '#', 'admin',
        '2025-09-15 22:36:14', '', NULL, ''),
       (2017, '专栏管理删除', 2013, 4, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'cms:blogColumn:remove', '#', 'admin',
        '2025-09-15 22:36:14', '', NULL, ''),
       (2018, '专栏管理导出', 2013, 5, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'cms:blogColumn:export', '#', 'admin',
        '2025-09-15 22:36:14', '', NULL, ''),
       (2019, '分类管理', 2000, 1, 'blogClassify', 'cms/blogClassify/index', NULL, '', 1, 0, 'C', '0', '0',
        'cms:blogClassify:list', 'date', 'admin', '2025-09-15 22:57:53', 'admin', '2025-09-15 22:58:23',
        '分类管理菜单'),
       (2020, '分类管理查询', 2019, 1, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'cms:blogClassify:query', '#', 'admin',
        '2025-09-15 22:57:53', '', NULL, ''),
       (2021, '分类管理新增', 2019, 2, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'cms:blogClassify:add', '#', 'admin',
        '2025-09-15 22:57:53', '', NULL, ''),
       (2022, '分类管理修改', 2019, 3, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'cms:blogClassify:edit', '#', 'admin',
        '2025-09-15 22:57:53', '', NULL, ''),
       (2023, '分类管理删除', 2019, 4, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'cms:blogClassify:remove', '#', 'admin',
        '2025-09-15 22:57:53', '', NULL, ''),
       (2024, '分类管理导出', 2019, 5, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'cms:blogClassify:export', '#', 'admin',
        '2025-09-15 22:57:53', '', NULL, ''),
       (2025, '随笔管理', 2000, 1, 'blogEssay', 'cms/blogEssay/index', NULL, '', 1, 0, 'C', '0', '0',
        'cms:blogEssay:list', 'edit', 'admin', '2025-09-15 23:24:10', 'admin', '2025-09-15 23:24:46', '随笔管理菜单'),
       (2026, '随笔管理查询', 2025, 1, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'cms:blogEssay:query', '#', 'admin',
        '2025-09-15 23:24:10', '', NULL, ''),
       (2027, '随笔管理新增', 2025, 2, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'cms:blogEssay:add', '#', 'admin',
        '2025-09-15 23:24:10', '', NULL, ''),
       (2028, '随笔管理修改', 2025, 3, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'cms:blogEssay:edit', '#', 'admin',
        '2025-09-15 23:24:10', '', NULL, ''),
       (2029, '随笔管理删除', 2025, 4, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'cms:blogEssay:remove', '#', 'admin',
        '2025-09-15 23:24:10', '', NULL, ''),
       (2030, '随笔管理导出', 2025, 5, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'cms:blogEssay:export', '#', 'admin',
        '2025-09-15 23:24:10', '', NULL, ''),
       (2031, '友链管理', 2000, 1, 'blogFriendLinks', 'cms/blogFriendLinks/index', NULL, '', 1, 0, 'C', '0', '0',
        'cms:blogFriendLinks:list', 'user', 'admin', '2025-09-16 14:33:34', 'admin', '2025-09-16 14:34:10',
        '友链管理菜单'),
       (2032, '友链管理查询', 2031, 1, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'cms:blogFriendLinks:query', '#',
        'admin', '2025-09-16 14:33:34', '', NULL, ''),
       (2033, '友链管理新增', 2031, 2, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'cms:blogFriendLinks:add', '#', 'admin',
        '2025-09-16 14:33:34', '', NULL, ''),
       (2034, '友链管理修改', 2031, 3, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'cms:blogFriendLinks:edit', '#', 'admin',
        '2025-09-16 14:33:34', '', NULL, ''),
       (2035, '友链管理删除', 2031, 4, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'cms:blogFriendLinks:remove', '#',
        'admin', '2025-09-16 14:33:34', '', NULL, ''),
       (2036, '友链管理导出', 2031, 5, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'cms:blogFriendLinks:export', '#',
        'admin', '2025-09-16 14:33:34', '', NULL, ''),
       (2049, '文章管理', 2000, 1, 'blogArticle', 'cms/blogArticle/index', NULL, '', 1, 0, 'C', '0', '0',
        'cms:blogArticle:list', 'date', 'admin', '2025-09-26 17:05:35', 'admin', '2025-09-26 17:08:36', '文章管理菜单'),
       (2050, '文章管理查询', 2049, 1, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'cms:blogArticle:query', '#', 'admin',
        '2025-09-26 17:05:35', '', NULL, ''),
       (2051, '文章管理新增', 2049, 2, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'cms:blogArticle:add', '#', 'admin',
        '2025-09-26 17:05:35', '', NULL, ''),
       (2052, '文章管理修改', 2049, 3, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'cms:blogArticle:edit', '#', 'admin',
        '2025-09-26 17:05:35', '', NULL, ''),
       (2053, '文章管理删除', 2049, 4, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'cms:blogArticle:remove', '#', 'admin',
        '2025-09-26 17:05:35', '', NULL, ''),
       (2054, '文章管理导出', 2049, 5, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'cms:blogArticle:export', '#', 'admin',
        '2025-09-26 17:05:35', '', NULL, ''),
       (2055, '公告管理', 2000, 1, 'blogAnnouncement', 'cms/blogAnnouncement/index', NULL, '', 1, 0, 'C', '0', '0',
        'cms:blogAnnouncement:list', 'component', 'admin', '2025-10-02 12:52:42', 'admin', '2025-10-02 12:54:40',
        '公告管理菜单'),
       (2056, '公告管理查询', 2055, 1, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'cms:blogAnnouncement:query', '#',
        'admin', '2025-10-02 12:52:42', '', NULL, ''),
       (2057, '公告管理新增', 2055, 2, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'cms:blogAnnouncement:add', '#', 'admin',
        '2025-10-02 12:52:42', '', NULL, ''),
       (2058, '公告管理修改', 2055, 3, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'cms:blogAnnouncement:edit', '#',
        'admin', '2025-10-02 12:52:42', '', NULL, ''),
       (2059, '公告管理删除', 2055, 4, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'cms:blogAnnouncement:remove', '#',
        'admin', '2025-10-02 12:52:42', '', NULL, ''),
       (2060, '公告管理导出', 2055, 5, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'cms:blogAnnouncement:export', '#',
        'admin', '2025-10-02 12:52:42', '', NULL, ''),
       (2061, '图库管理', 0, 1, '/images', NULL, NULL, '', 1, 0, 'M', '0', '0', NULL, 'edit', 'admin',
        '2025-10-02 13:03:54', '', NULL, ''),
       (2062, '相册管理', 2061, 1, 'blogGalleryAlbum', 'gallery/blogGalleryAlbum/index', NULL, '', 1, 0, 'C', '0', '0',
        'gallery:blogGalleryAlbum:list', 'component', 'admin', '2025-10-02 13:57:59', 'admin', '2025-10-02 14:03:51',
        '博客相册菜单'),
       (2063, '博客相册查询', 2062, 1, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'gallery:blogGalleryAlbum:query', '#',
        'admin', '2025-10-02 13:57:59', '', NULL, ''),
       (2064, '博客相册新增', 2062, 2, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'gallery:blogGalleryAlbum:add', '#',
        'admin', '2025-10-02 13:57:59', '', NULL, ''),
       (2065, '博客相册修改', 2062, 3, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'gallery:blogGalleryAlbum:edit', '#',
        'admin', '2025-10-02 13:57:59', '', NULL, ''),
       (2066, '博客相册删除', 2062, 4, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'gallery:blogGalleryAlbum:remove', '#',
        'admin', '2025-10-02 13:57:59', '', NULL, ''),
       (2067, '博客相册导出', 2062, 5, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'gallery:blogGalleryAlbum:export', '#',
        'admin', '2025-10-02 13:57:59', '', NULL, ''),
       (2068, '图片管理', 2061, 1, 'blogGalleryImages', 'gallery/blogGalleryImages/index', NULL, '', 1, 0, 'C', '0',
        '0', 'gallery:blogGalleryImages:list', 'code', 'admin', '2025-10-02 14:10:22', 'admin', '2025-10-02 14:10:56',
        '图片管理菜单'),
       (2069, '图片管理查询', 2068, 1, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'gallery:blogGalleryImages:query', '#',
        'admin', '2025-10-02 14:10:22', '', NULL, ''),
       (2070, '图片管理新增', 2068, 2, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'gallery:blogGalleryImages:add', '#',
        'admin', '2025-10-02 14:10:22', '', NULL, ''),
       (2071, '图片管理修改', 2068, 3, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'gallery:blogGalleryImages:edit', '#',
        'admin', '2025-10-02 14:10:22', '', NULL, ''),
       (2072, '图片管理删除', 2068, 4, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'gallery:blogGalleryImages:remove', '#',
        'admin', '2025-10-02 14:10:22', '', NULL, ''),
       (2073, '图片管理导出', 2068, 5, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'gallery:blogGalleryImages:export', '#',
        'admin', '2025-10-02 14:10:22', '', NULL, ''),
       (2074, '全局配置', 0, 2, 'blogConfig', 'config/blogConfig/index', NULL, '', 1, 0, 'C', '0', '0',
        'config:blogConfig:list', 'drag', 'admin', '2025-10-02 18:08:07', 'admin', '2025-10-03 17:29:52',
        '全局配置菜单'),
       (2075, '全局配置查询', 2074, 1, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'config:blogConfig:query', '#', 'admin',
        '2025-10-02 18:08:07', '', NULL, ''),
       (2076, '全局配置新增', 2074, 2, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'config:blogConfig:add', '#', 'admin',
        '2025-10-02 18:08:07', '', NULL, ''),
       (2077, '全局配置修改', 2074, 3, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'config:blogConfig:edit', '#', 'admin',
        '2025-10-02 18:08:07', '', NULL, ''),
       (2078, '全局配置删除', 2074, 4, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'config:blogConfig:remove', '#', 'admin',
        '2025-10-02 18:08:07', '', NULL, ''),
       (2079, '全局配置导出', 2074, 5, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'config:blogConfig:export', '#', 'admin',
        '2025-10-02 18:08:07', '', NULL, ''),
       (2080, '留言管理', 0, 3, 'blogGuestbook', 'guestbook/blogGuestbook/index', NULL, '', 1, 0, 'C', '0', '0',
        'guestbook:blogGuestbook:list', 'date', 'admin', '2025-10-02 21:26:13', 'admin', '2025-10-03 17:30:47',
        '留言管理菜单'),
       (2081, '留言管理查询', 2080, 1, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'guestbook:blogGuestbook:query', '#',
        'admin', '2025-10-02 21:26:13', '', NULL, ''),
       (2082, '留言管理新增', 2080, 2, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'guestbook:blogGuestbook:add', '#',
        'admin', '2025-10-02 21:26:13', '', NULL, ''),
       (2083, '留言管理修改', 2080, 3, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'guestbook:blogGuestbook:edit', '#',
        'admin', '2025-10-02 21:26:13', '', NULL, ''),
       (2084, '留言管理删除', 2080, 4, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'guestbook:blogGuestbook:remove', '#',
        'admin', '2025-10-02 21:26:13', '', NULL, ''),
       (2085, '留言管理导出', 2080, 5, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'guestbook:blogGuestbook:export', '#',
        'admin', '2025-10-02 21:26:13', '', NULL, '');
/*!40000 ALTER TABLE `sys_menu` ENABLE KEYS */;
UNLOCK
TABLES;

--
-- Table structure for table `sys_notice`
--

DROP TABLE IF EXISTS `sys_notice`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_notice`
(
    `notice_id`      int                                                          NOT NULL AUTO_INCREMENT COMMENT '公告ID',
    `notice_title`   varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '公告标题',
    `notice_type`    char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci     NOT NULL COMMENT '公告类型（1通知 2公告）',
    `notice_content` longblob COMMENT '公告内容',
    `status`         char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci      DEFAULT '0' COMMENT '公告状态（0正常 1关闭）',
    `create_by`      varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci  DEFAULT '' COMMENT '创建者',
    `create_time`    datetime                                                      DEFAULT NULL COMMENT '创建时间',
    `update_by`      varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci  DEFAULT '' COMMENT '更新者',
    `update_time`    datetime                                                      DEFAULT NULL COMMENT '更新时间',
    `remark`         varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '备注',
    PRIMARY KEY (`notice_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='通知公告表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_notice`
--

LOCK
TABLES `sys_notice` WRITE;
/*!40000 ALTER TABLE `sys_notice` DISABLE KEYS */;
INSERT INTO `sys_notice` (`notice_id`, `notice_title`, `notice_type`, `notice_content`, `status`, `create_by`,
                          `create_time`, `update_by`, `update_time`, `remark`)
VALUES (1, '温馨提醒：2018-07-01 若依新版本发布啦', '2', _binary '新版本内容', '0', 'admin', '2025-09-15 21:29:30', '',
        NULL, '管理员'),
       (2, '维护通知：2018-07-01 若依系统凌晨维护', '1', _binary '维护内容', '0', 'admin', '2025-09-15 21:29:30', '',
        NULL, '管理员');
/*!40000 ALTER TABLE `sys_notice` ENABLE KEYS */;
UNLOCK
TABLES;

--
-- Table structure for table `sys_oper_log`
--

DROP TABLE IF EXISTS `sys_oper_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_oper_log`
(
    `oper_id`        bigint NOT NULL AUTO_INCREMENT COMMENT '日志主键',
    `title`          varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci   DEFAULT '' COMMENT '模块标题',
    `business_type`  int                                                            DEFAULT '0' COMMENT '业务类型（0其它 1新增 2修改 3删除）',
    `method`         varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci  DEFAULT '' COMMENT '方法名称',
    `request_method` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci   DEFAULT '' COMMENT '请求方式',
    `operator_type`  int                                                            DEFAULT '0' COMMENT '操作类别（0其它 1后台用户 2手机端用户）',
    `oper_name`      varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci   DEFAULT '' COMMENT '操作人员',
    `dept_name`      varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci   DEFAULT '' COMMENT '部门名称',
    `oper_url`       varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci  DEFAULT '' COMMENT '请求URL',
    `oper_ip`        varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci  DEFAULT '' COMMENT '主机地址',
    `oper_location`  varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci  DEFAULT '' COMMENT '操作地点',
    `oper_param`     varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '请求参数',
    `json_result`    varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '返回参数',
    `status`         int                                                            DEFAULT '0' COMMENT '操作状态（0正常 1异常）',
    `error_msg`      varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '错误消息',
    `oper_time`      datetime                                                       DEFAULT NULL COMMENT '操作时间',
    `cost_time`      bigint                                                         DEFAULT '0' COMMENT '消耗时间',
    PRIMARY KEY (`oper_id`) USING BTREE,
    KEY              `idx_sys_oper_log_bt` (`business_type`) USING BTREE,
    KEY              `idx_sys_oper_log_s` (`status`) USING BTREE,
    KEY              `idx_sys_oper_log_ot` (`oper_time`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=620 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='操作日志记录';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_oper_log`
--

LOCK
TABLES `sys_oper_log` WRITE;
/*!40000 ALTER TABLE `sys_oper_log` DISABLE KEYS */;
INSERT INTO `sys_oper_log` (`oper_id`, `title`, `business_type`, `method`, `request_method`, `operator_type`,
                            `oper_name`, `dept_name`, `oper_url`, `oper_ip`, `oper_location`, `oper_param`,
                            `json_result`, `status`, `error_msg`, `oper_time`, `cost_time`)
VALUES (100, '菜单管理', 1, 'com.wisteria.web.controller.system.SysMenuController.add()', 'POST', 1, 'admin',
        '研发部门', '/system/menu', '127.0.0.1', '内网IP',
        '{\"children\":[],\"createBy\":\"admin\",\"icon\":\"documentation\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuName\":\"内容管理\",\"menuType\":\"M\",\"orderNum\":0,\"params\":{},\"parentId\":0,\"path\":\"/admin\",\"status\":\"0\",\"visible\":\"0\"}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-15 21:38:01', 15),
       (101, '字典类型', 1, 'com.wisteria.web.controller.system.SysDictTypeController.add()', 'POST', 1, 'admin',
        '研发部门', '/system/dict/type', '127.0.0.1', '内网IP',
        '{\"createBy\":\"admin\",\"dictName\":\"博客标签状态\",\"dictType\":\"blog_tags_status\",\"params\":{},\"remark\":\"博客标签状态\",\"status\":\"0\"}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-15 21:38:39', 10),
       (102, '字典数据', 1, 'com.wisteria.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin',
        '研发部门', '/system/dict/data', '127.0.0.1', '内网IP',
        '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"启用\",\"dictSort\":0,\"dictType\":\"blog_tags_status\",\"dictValue\":\"0\",\"listClass\":\"success\",\"params\":{},\"remark\":\"启用\",\"status\":\"0\"}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-15 21:38:58', 8),
       (103, '字典数据', 1, 'com.wisteria.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin',
        '研发部门', '/system/dict/data', '127.0.0.1', '内网IP',
        '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"弃用\",\"dictSort\":0,\"dictType\":\"blog_tags_status\",\"dictValue\":\"1\",\"listClass\":\"warning\",\"params\":{},\"remark\":\"弃用\",\"status\":\"0\"}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-15 21:39:13', 7),
       (104, '代码生成', 6, 'com.wisteria.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin',
        '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"blog_tag\"}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-15 21:39:23', 37),
       (105, '代码生成', 2, 'com.wisteria.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门',
        '/tool/gen', '127.0.0.1', '内网IP',
        '{\"businessName\":\"blogTags\",\"className\":\"BlogTag\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"标签id\",\"columnId\":1,\"columnName\":\"id\",\"columnType\":\"bigint unsigned\",\"createBy\":\"admin\",\"createTime\":\"2025-09-15 21:39:23\",\"dictType\":\"\",\"edit\":false,\"increment\":true,\"insert\":false,\"isIncrement\":\"1\",\"isInsert\":\"0\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"String\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Name\",\"columnComment\":\"标签名称\",\"columnId\":2,\"columnName\":\"name\",\"columnType\":\"varchar(255)\",\"createBy\":\"admin\",\"createTime\":\"2025-09-15 21:39:23\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"name\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"LIKE\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Status\",\"columnComment\":\"标签状态\",\"columnId\":3,\"columnName\":\"status\",\"columnType\":\"tinyint(1)\",\"createBy\":\"admin\",\"createTime\":\"2025-09-15 21:39:23\",\"dictType\":\"blog_tags_status\",\"edit\":true,\"htmlType\":\"select\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"status\",\"javaType\":\"Integer\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Color\",\"columnComment\":\"标签颜色\",\"columnId\":4,\"columnName\":\"color\",\"columnType\":\"varchar(255)\",\"createBy\":\"admin\",\"createTime\":\"2025-09-15 21:39:23\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"color\",\"javaT',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-15 21:40:17', 20),
       (106, '代码生成', 8, 'com.wisteria.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin',
        '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"blog_tag\"}', NULL, 0, NULL,
        '2025-09-15 21:40:19', 103),
       (107, '菜单管理', 2, 'com.wisteria.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin',
        '研发部门', '/system/menu', '127.0.0.1', '内网IP',
        '{\"children\":[],\"component\":\"blog/blogTags/index\",\"createTime\":\"2025-09-15 21:40:51\",\"icon\":\"#\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2001,\"menuName\":\"标签管理\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":0,\"path\":\"blogTags\",\"perms\":\"blog:blogTags:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-15 21:43:38', 8),
       (108, '菜单管理', 2, 'com.wisteria.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin',
        '研发部门', '/system/menu', '127.0.0.1', '内网IP',
        '{\"children\":[],\"component\":\"blog/blogTags/index\",\"createTime\":\"2025-09-15 21:40:51\",\"icon\":\"#\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2001,\"menuName\":\"标签管理\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":0,\"path\":\"blogTags\",\"perms\":\"\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-15 21:44:25', 9),
       (109, '菜单管理', 2, 'com.wisteria.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin',
        '研发部门', '/system/menu', '127.0.0.1', '内网IP',
        '{\"children\":[],\"component\":\"blog/blogTags/index\",\"createTime\":\"2025-09-15 21:40:51\",\"icon\":\"#\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2001,\"menuName\":\"标签管理\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":0,\"path\":\"blogTags\",\"perms\":\"blog:blogTags:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-15 21:46:42', 37),
       (110, '菜单管理', 3, 'com.wisteria.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin',
        '研发部门', '/system/menu/2002', '127.0.0.1', '内网IP', '2002', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL,
        '2025-09-15 21:50:53', 17),
       (111, '菜单管理', 3, 'com.wisteria.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin',
        '研发部门', '/system/menu/2003', '127.0.0.1', '内网IP', '2003', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL,
        '2025-09-15 21:50:55', 11),
       (112, '菜单管理', 3, 'com.wisteria.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin',
        '研发部门', '/system/menu/2004', '127.0.0.1', '内网IP', '2004', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL,
        '2025-09-15 21:50:58', 9),
       (113, '菜单管理', 3, 'com.wisteria.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin',
        '研发部门', '/system/menu/2005', '127.0.0.1', '内网IP', '2005', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL,
        '2025-09-15 21:51:00', 20),
       (114, '菜单管理', 3, 'com.wisteria.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin',
        '研发部门', '/system/menu/2006', '127.0.0.1', '内网IP', '2006', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL,
        '2025-09-15 21:51:03', 8),
       (115, '菜单管理', 3, 'com.wisteria.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin',
        '研发部门', '/system/menu/2001', '127.0.0.1', '内网IP', '2001', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL,
        '2025-09-15 21:51:05', 8),
       (116, '代码生成', 2, 'com.wisteria.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门',
        '/tool/gen', '127.0.0.1', '内网IP',
        '{\"businessName\":\"blogTags\",\"className\":\"BlogTag\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"标签id\",\"columnId\":1,\"columnName\":\"id\",\"columnType\":\"bigint unsigned\",\"createBy\":\"admin\",\"createTime\":\"2025-09-15 21:39:23\",\"dictType\":\"\",\"edit\":false,\"increment\":true,\"insert\":false,\"isIncrement\":\"1\",\"isInsert\":\"0\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"String\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2025-09-15 21:40:17\",\"usableColumn\":false},{\"capJavaField\":\"Name\",\"columnComment\":\"标签名称\",\"columnId\":2,\"columnName\":\"name\",\"columnType\":\"varchar(255)\",\"createBy\":\"admin\",\"createTime\":\"2025-09-15 21:39:23\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"name\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"LIKE\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2025-09-15 21:40:17\",\"usableColumn\":false},{\"capJavaField\":\"Status\",\"columnComment\":\"标签状态\",\"columnId\":3,\"columnName\":\"status\",\"columnType\":\"tinyint(1)\",\"createBy\":\"admin\",\"createTime\":\"2025-09-15 21:39:23\",\"dictType\":\"blog_tags_status\",\"edit\":true,\"htmlType\":\"select\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"status\",\"javaType\":\"Integer\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2025-09-15 21:40:17\",\"usableColumn\":false},{\"capJavaField\":\"Color\",\"columnComment\":\"标签颜色\",\"columnId\":4,\"columnName\":\"color\",\"columnType\":\"varchar(255)\",\"createBy\":\"admin\",\"createTime\":\"2025-09-15 21:39:23\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrem',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-15 21:51:35', 64),
       (117, '代码生成', 2, 'com.wisteria.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门',
        '/tool/gen', '127.0.0.1', '内网IP',
        '{\"businessName\":\"blogTags\",\"className\":\"BlogTag\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"标签id\",\"columnId\":1,\"columnName\":\"id\",\"columnType\":\"bigint unsigned\",\"createBy\":\"admin\",\"createTime\":\"2025-09-15 21:39:23\",\"dictType\":\"\",\"edit\":false,\"increment\":true,\"insert\":false,\"isIncrement\":\"1\",\"isInsert\":\"0\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"String\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2025-09-15 21:51:35\",\"usableColumn\":false},{\"capJavaField\":\"Name\",\"columnComment\":\"标签名称\",\"columnId\":2,\"columnName\":\"name\",\"columnType\":\"varchar(255)\",\"createBy\":\"admin\",\"createTime\":\"2025-09-15 21:39:23\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"name\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"LIKE\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2025-09-15 21:51:35\",\"usableColumn\":false},{\"capJavaField\":\"Status\",\"columnComment\":\"标签状态\",\"columnId\":3,\"columnName\":\"status\",\"columnType\":\"tinyint(1)\",\"createBy\":\"admin\",\"createTime\":\"2025-09-15 21:39:23\",\"dictType\":\"blog_tags_status\",\"edit\":true,\"htmlType\":\"select\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"status\",\"javaType\":\"Integer\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2025-09-15 21:51:35\",\"usableColumn\":false},{\"capJavaField\":\"Color\",\"columnComment\":\"标签颜色\",\"columnId\":4,\"columnName\":\"color\",\"columnType\":\"varchar(255)\",\"createBy\":\"admin\",\"createTime\":\"2025-09-15 21:39:23\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrem',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-15 21:52:45', 45),
       (118, '代码生成', 8, 'com.wisteria.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin',
        '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"blog_tag\"}', NULL, 0, NULL,
        '2025-09-15 21:52:48', 187),
       (119, '标签管理', 1, 'com.wisteria.cms.controller.BlogTagController.add()', 'POST', 1, 'admin', '研发部门',
        '/cms/blogTags', '127.0.0.1', '内网IP',
        '{\"color\":\"rgba(102, 204, 255, 1)\",\"name\":\"洛天依\",\"params\":{},\"status\":0}', NULL, 1,
        'nested exception is org.apache.ibatis.reflection.ReflectionException: There is no getter for property named \'createtime\' in \'class com.wisteria.cms.domain.BlogTag\'',
        '2025-09-15 22:05:44', 6),
       (120, '标签管理', 1, 'com.wisteria.cms.controller.BlogTagController.add()', 'POST', 1, 'admin', '研发部门',
        '/cms/blogTags', '127.0.0.1', '内网IP',
        '{\"color\":\"rgba(102, 204, 255, 1)\",\"name\":\"洛天依\",\"params\":{},\"status\":0}', NULL, 1,
        'nested exception is org.apache.ibatis.reflection.ReflectionException: There is no getter for property named \'createtime\' in \'class com.wisteria.cms.domain.BlogTag\'',
        '2025-09-15 22:06:54', 1),
       (121, '标签管理', 1, 'com.wisteria.cms.controller.BlogTagController.add()', 'POST', 1, 'admin', '研发部门',
        '/cms/blogTags', '127.0.0.1', '内网IP',
        '{\"color\":\"rgba(102, 204, 255, 1)\",\"name\":\"洛天依\",\"params\":{},\"status\":0}', NULL, 1,
        'nested exception is org.apache.ibatis.reflection.ReflectionException: There is no getter for property named \'createtime\' in \'class com.wisteria.cms.domain.BlogTag\'',
        '2025-09-15 22:07:14', 12),
       (122, '标签管理', 1, 'com.wisteria.cms.controller.BlogTagController.add()', 'POST', 1, 'admin', '研发部门',
        '/cms/blogTags', '127.0.0.1', '内网IP',
        '{\"color\":\"rgba(102, 204, 255, 1)\",\"name\":\"洛天依\",\"params\":{},\"status\":0}', NULL, 1,
        'nested exception is org.apache.ibatis.reflection.ReflectionException: There is no getter for property named \'createtime\' in \'class com.wisteria.cms.domain.BlogTag\'',
        '2025-09-15 22:07:33', 2),
       (123, '标签管理', 1, 'com.wisteria.cms.controller.BlogTagController.add()', 'POST', 1, 'admin', '研发部门',
        '/cms/blogTags', '127.0.0.1', '内网IP',
        '{\"color\":\"rgba(102, 204, 255, 1)\",\"name\":\"洛天依\",\"params\":{},\"status\":0}', NULL, 1,
        'nested exception is org.apache.ibatis.reflection.ReflectionException: There is no getter for property named \'createtime\' in \'class com.wisteria.cms.domain.BlogTag\'',
        '2025-09-15 22:08:05', 6),
       (124, '标签管理', 1, 'com.wisteria.cms.controller.BlogTagController.add()', 'POST', 1, 'admin', '研发部门',
        '/cms/blogTags', '127.0.0.1', '内网IP',
        '{\"color\":\"rgba(102, 204, 255, 1)\",\"id\":\"1\",\"name\":\"洛天依\",\"params\":{},\"status\":0}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-15 22:08:23', 13),
       (125, '标签管理', 1, 'com.wisteria.cms.controller.BlogTagController.add()', 'POST', 1, 'admin', '研发部门',
        '/cms/blogTags', '127.0.0.1', '内网IP',
        '{\"color\":\"rgba(255, 0, 0, 1)\",\"id\":\"2\",\"name\":\"乐正绫\",\"params\":{},\"status\":1}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-15 22:12:41', 11),
       (126, '菜单管理', 2, 'com.wisteria.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin',
        '研发部门', '/system/menu', '127.0.0.1', '内网IP',
        '{\"children\":[],\"component\":\"cms/blogTags/index\",\"createTime\":\"2025-09-15 21:53:19\",\"icon\":\"button\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2007,\"menuName\":\"标签管理\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":2000,\"path\":\"blogTags\",\"perms\":\"cms:blogTags:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-15 22:26:07', 12),
       (127, '菜单管理', 2, 'com.wisteria.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin',
        '研发部门', '/system/menu', '127.0.0.1', '内网IP',
        '{\"children\":[],\"createTime\":\"2025-09-15 21:38:01\",\"icon\":\"documentation\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2000,\"menuName\":\"内容管理\",\"menuType\":\"M\",\"orderNum\":0,\"params\":{},\"parentId\":0,\"path\":\"/cms\",\"perms\":\"\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-15 22:27:55', 16),
       (128, '代码生成', 6, 'com.wisteria.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin',
        '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"blog_column\"}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-15 22:31:35', 175),
       (129, '代码生成', 2, 'com.wisteria.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门',
        '/tool/gen', '127.0.0.1', '内网IP',
        '{\"businessName\":\"column\",\"className\":\"BlogColumn\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"专栏ID\",\"columnId\":7,\"columnName\":\"id\",\"columnType\":\"bigint unsigned\",\"createBy\":\"admin\",\"createTime\":\"2025-09-15 22:31:34\",\"dictType\":\"\",\"edit\":false,\"increment\":true,\"insert\":false,\"isIncrement\":\"1\",\"isInsert\":\"0\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"String\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":2,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Name\",\"columnComment\":\"专栏名称\",\"columnId\":8,\"columnName\":\"name\",\"columnType\":\"varchar(255)\",\"createBy\":\"admin\",\"createTime\":\"2025-09-15 22:31:34\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"name\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"LIKE\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":2,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Status\",\"columnComment\":\"专栏状态\",\"columnId\":9,\"columnName\":\"status\",\"columnType\":\"tinyint(1)\",\"createBy\":\"admin\",\"createTime\":\"2025-09-15 22:31:34\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"select\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"status\",\"javaType\":\"Integer\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":2,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Introduce\",\"columnComment\":\"专栏介绍\",\"columnId\":10,\"columnName\":\"introduce\",\"columnType\":\"text\",\"createBy\":\"admin\",\"createTime\":\"2025-09-15 22:31:34\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"textarea\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"0\",\"isRequired\":\"0\",\"javaField\":\"introduce\",\"javaType\":\"S',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-15 22:32:34', 87),
       (130, '字典类型', 1, 'com.wisteria.web.controller.system.SysDictTypeController.add()', 'POST', 1, 'admin',
        '研发部门', '/system/dict/type', '127.0.0.1', '内网IP',
        '{\"createBy\":\"admin\",\"dictName\":\"博客专栏状态\",\"dictType\":\"blog_column_status\",\"params\":{},\"remark\":\"博客专栏状态\",\"status\":\"0\"}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-15 22:33:15', 51),
       (131, '字典数据', 1, 'com.wisteria.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin',
        '研发部门', '/system/dict/data', '127.0.0.1', '内网IP',
        '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"启用\",\"dictSort\":0,\"dictType\":\"blog_column_status\",\"dictValue\":\"0\",\"listClass\":\"success\",\"params\":{},\"remark\":\"启用\",\"status\":\"0\"}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-15 22:33:31', 27),
       (132, '字典数据', 1, 'com.wisteria.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin',
        '研发部门', '/system/dict/data', '127.0.0.1', '内网IP',
        '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"弃用\",\"dictSort\":1,\"dictType\":\"blog_column_status\",\"dictValue\":\"1\",\"listClass\":\"warning\",\"params\":{},\"remark\":\"弃用\",\"status\":\"0\"}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-15 22:33:46', 18),
       (133, '代码生成', 2, 'com.wisteria.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门',
        '/tool/gen', '127.0.0.1', '内网IP',
        '{\"businessName\":\"BlogColumn\",\"className\":\"BlogColumn\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"专栏ID\",\"columnId\":7,\"columnName\":\"id\",\"columnType\":\"bigint unsigned\",\"createBy\":\"admin\",\"createTime\":\"2025-09-15 22:31:34\",\"dictType\":\"\",\"edit\":false,\"increment\":true,\"insert\":false,\"isIncrement\":\"1\",\"isInsert\":\"0\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"String\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":2,\"updateBy\":\"\",\"updateTime\":\"2025-09-15 22:32:34\",\"usableColumn\":false},{\"capJavaField\":\"Name\",\"columnComment\":\"专栏名称\",\"columnId\":8,\"columnName\":\"name\",\"columnType\":\"varchar(255)\",\"createBy\":\"admin\",\"createTime\":\"2025-09-15 22:31:34\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"name\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"LIKE\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":2,\"updateBy\":\"\",\"updateTime\":\"2025-09-15 22:32:34\",\"usableColumn\":false},{\"capJavaField\":\"Status\",\"columnComment\":\"专栏状态\",\"columnId\":9,\"columnName\":\"status\",\"columnType\":\"tinyint(1)\",\"createBy\":\"admin\",\"createTime\":\"2025-09-15 22:31:34\",\"dictType\":\"blog_column_status\",\"edit\":true,\"htmlType\":\"select\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"status\",\"javaType\":\"Integer\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":2,\"updateBy\":\"\",\"updateTime\":\"2025-09-15 22:32:34\",\"usableColumn\":false},{\"capJavaField\":\"Introduce\",\"columnComment\":\"专栏介绍\",\"columnId\":10,\"columnName\":\"introduce\",\"columnType\":\"text\",\"createBy\":\"admin\",\"createTime\":\"2025-09-15 22:31:34\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"textarea\",\"increment\":false,\"insert\":true,\"isEdit\":\"1',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-15 22:34:52', 93),
       (134, '代码生成', 2, 'com.wisteria.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门',
        '/tool/gen', '127.0.0.1', '内网IP',
        '{\"businessName\":\"blogColumn\",\"className\":\"BlogColumn\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"专栏ID\",\"columnId\":7,\"columnName\":\"id\",\"columnType\":\"bigint unsigned\",\"createBy\":\"admin\",\"createTime\":\"2025-09-15 22:31:34\",\"dictType\":\"\",\"edit\":false,\"increment\":true,\"insert\":false,\"isIncrement\":\"1\",\"isInsert\":\"0\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"String\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":2,\"updateBy\":\"\",\"updateTime\":\"2025-09-15 22:34:51\",\"usableColumn\":false},{\"capJavaField\":\"Name\",\"columnComment\":\"专栏名称\",\"columnId\":8,\"columnName\":\"name\",\"columnType\":\"varchar(255)\",\"createBy\":\"admin\",\"createTime\":\"2025-09-15 22:31:34\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"name\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"LIKE\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":2,\"updateBy\":\"\",\"updateTime\":\"2025-09-15 22:34:51\",\"usableColumn\":false},{\"capJavaField\":\"Status\",\"columnComment\":\"专栏状态\",\"columnId\":9,\"columnName\":\"status\",\"columnType\":\"tinyint(1)\",\"createBy\":\"admin\",\"createTime\":\"2025-09-15 22:31:34\",\"dictType\":\"blog_column_status\",\"edit\":true,\"htmlType\":\"select\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"status\",\"javaType\":\"Integer\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":2,\"updateBy\":\"\",\"updateTime\":\"2025-09-15 22:34:51\",\"usableColumn\":false},{\"capJavaField\":\"Introduce\",\"columnComment\":\"专栏介绍\",\"columnId\":10,\"columnName\":\"introduce\",\"columnType\":\"text\",\"createBy\":\"admin\",\"createTime\":\"2025-09-15 22:31:34\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"textarea\",\"increment\":false,\"insert\":true,\"isEdit\":\"1',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-15 22:35:18', 70),
       (135, '代码生成', 8, 'com.wisteria.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin',
        '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"blog_column\"}', NULL, 0, NULL,
        '2025-09-15 22:35:23', 509),
       (136, '菜单管理', 2, 'com.wisteria.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin',
        '研发部门', '/system/menu', '127.0.0.1', '内网IP',
        '{\"children\":[],\"component\":\"cms/blogColumn/index\",\"createTime\":\"2025-09-15 22:36:14\",\"icon\":\"cascader\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2013,\"menuName\":\"专栏管理\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":2000,\"path\":\"blogColumn\",\"perms\":\"cms:blogColumn:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-15 22:39:00', 40),
       (137, '专栏管理', 1, 'com.wisteria.cms.controller.BlogColumnController.add()', 'POST', 1, 'admin', '研发部门',
        '/cms/blogColumn', '127.0.0.1', '内网IP',
        '{\"id\":\"1\",\"introduce\":\"这个专栏用于介绍与虚拟歌姬相关的内容\",\"name\":\"Vsinger\",\"params\":{},\"status\":0}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-15 22:42:28', 54),
       (138, '专栏管理', 1, 'com.wisteria.cms.controller.BlogColumnController.add()', 'POST', 1, 'admin', '研发部门',
        '/cms/blogColumn', '127.0.0.1', '内网IP',
        '{\"id\":\"2\",\"introduce\":\"这个专栏用于收录站长的游记\",\"name\":\"游记\",\"params\":{},\"status\":1}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-15 22:44:04', 24),
       (139, '专栏管理', 2, 'com.wisteria.cms.controller.BlogColumnController.edit()', 'PUT', 1, 'admin', '研发部门',
        '/cms/blogColumn', '127.0.0.1', '内网IP',
        '{\"id\":\"1\",\"img\":\"/profile/upload/2025/09/15/Vsinger全员11_20250915224434A001.png\",\"introduce\":\"这个专栏用于介绍与虚拟歌姬相关的内容\",\"name\":\"Vsinger\",\"params\":{},\"status\":0}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-15 22:44:35', 10),
       (140, '代码生成', 6, 'com.wisteria.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin',
        '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"blog_classify\"}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-15 22:50:17', 119),
       (141, '代码生成', 2, 'com.wisteria.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门',
        '/tool/gen', '127.0.0.1', '内网IP',
        '{\"businessName\":\"classify\",\"className\":\"BlogClassify\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"分类ID\",\"columnId\":12,\"columnName\":\"id\",\"columnType\":\"bigint unsigned\",\"createBy\":\"admin\",\"createTime\":\"2025-09-15 22:50:17\",\"dictType\":\"\",\"edit\":false,\"increment\":true,\"insert\":false,\"isIncrement\":\"1\",\"isInsert\":\"0\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"String\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":3,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Name\",\"columnComment\":\"分类名称\",\"columnId\":13,\"columnName\":\"name\",\"columnType\":\"varchar(255)\",\"createBy\":\"admin\",\"createTime\":\"2025-09-15 22:50:17\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"name\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"LIKE\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":3,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Status\",\"columnComment\":\"分类状态\",\"columnId\":14,\"columnName\":\"status\",\"columnType\":\"tinyint(1)\",\"createBy\":\"admin\",\"createTime\":\"2025-09-15 22:50:17\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"radio\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"status\",\"javaType\":\"Integer\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":3,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Introduce\",\"columnComment\":\"分类介绍\",\"columnId\":15,\"columnName\":\"introduce\",\"columnType\":\"text\",\"createBy\":\"admin\",\"createTime\":\"2025-09-15 22:50:17\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"textarea\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"0\",\"isRequired\":\"0\",\"javaField\":\"introduce\",\"javaTy',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-15 22:51:41', 79),
       (142, '字典类型', 1, 'com.wisteria.web.controller.system.SysDictTypeController.add()', 'POST', 1, 'admin',
        '研发部门', '/system/dict/type', '127.0.0.1', '内网IP',
        '{\"createBy\":\"admin\",\"dictName\":\"博客分类状态\",\"dictType\":\"blog_classify_status\",\"params\":{},\"remark\":\"博客分类状态\",\"status\":\"0\"}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-15 22:52:15', 24),
       (143, '字典数据', 1, 'com.wisteria.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin',
        '研发部门', '/system/dict/data', '127.0.0.1', '内网IP',
        '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"启用\",\"dictSort\":0,\"dictType\":\"blog_classify_status\",\"dictValue\":\"0\",\"listClass\":\"success\",\"params\":{},\"remark\":\"启用\",\"status\":\"0\"}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-15 22:52:33', 20),
       (144, '字典数据', 1, 'com.wisteria.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin',
        '研发部门', '/system/dict/data', '127.0.0.1', '内网IP',
        '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"弃用\",\"dictSort\":1,\"dictType\":\"blog_classify_status\",\"dictValue\":\"1\",\"listClass\":\"warning\",\"params\":{},\"remark\":\"弃用\",\"status\":\"0\"}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-15 22:52:45', 42),
       (145, '代码生成', 2, 'com.wisteria.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门',
        '/tool/gen', '127.0.0.1', '内网IP',
        '{\"businessName\":\"blogClassify\",\"className\":\"BlogClassify\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"分类ID\",\"columnId\":12,\"columnName\":\"id\",\"columnType\":\"bigint unsigned\",\"createBy\":\"admin\",\"createTime\":\"2025-09-15 22:50:17\",\"dictType\":\"\",\"edit\":false,\"increment\":true,\"insert\":false,\"isIncrement\":\"1\",\"isInsert\":\"0\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"String\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":3,\"updateBy\":\"\",\"updateTime\":\"2025-09-15 22:51:40\",\"usableColumn\":false},{\"capJavaField\":\"Name\",\"columnComment\":\"分类名称\",\"columnId\":13,\"columnName\":\"name\",\"columnType\":\"varchar(255)\",\"createBy\":\"admin\",\"createTime\":\"2025-09-15 22:50:17\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"name\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"LIKE\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":3,\"updateBy\":\"\",\"updateTime\":\"2025-09-15 22:51:40\",\"usableColumn\":false},{\"capJavaField\":\"Status\",\"columnComment\":\"分类状态\",\"columnId\":14,\"columnName\":\"status\",\"columnType\":\"tinyint(1)\",\"createBy\":\"admin\",\"createTime\":\"2025-09-15 22:50:17\",\"dictType\":\"blog_classify_status\",\"edit\":true,\"htmlType\":\"select\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"status\",\"javaType\":\"Integer\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":3,\"updateBy\":\"\",\"updateTime\":\"2025-09-15 22:51:40\",\"usableColumn\":false},{\"capJavaField\":\"Introduce\",\"columnComment\":\"分类介绍\",\"columnId\":15,\"columnName\":\"introduce\",\"columnType\":\"text\",\"createBy\":\"admin\",\"createTime\":\"2025-09-15 22:50:17\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"textarea\",\"increment\":false,\"insert\":true,\"i',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-15 22:53:47', 74),
       (146, '代码生成', 8, 'com.wisteria.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin',
        '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"blog_classify\"}', NULL, 0, NULL,
        '2025-09-15 22:53:54', 91),
       (147, '菜单管理', 2, 'com.wisteria.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin',
        '研发部门', '/system/menu', '127.0.0.1', '内网IP',
        '{\"children\":[],\"component\":\"cms/blogClassify/index\",\"createTime\":\"2025-09-15 22:57:53\",\"icon\":\"date\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2019,\"menuName\":\"分类管理\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":2000,\"path\":\"blogClassify\",\"perms\":\"cms:blogClassify:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-15 22:58:23', 38),
       (148, '分类管理', 1, 'com.wisteria.cms.controller.BlogClassifyController.add()', 'POST', 1, 'admin', '研发部门',
        '/cms/blogClassify', '127.0.0.1', '内网IP',
        '{\"color\":\"rgba(102, 204, 255, 1)\",\"img\":\"/profile/upload/2025/09/15/9E74DA649C561B348DFFE62F58964A28_20250915230118A001.jpg\",\"introduce\":\"与Java相关的文章\",\"name\":\"Java\",\"params\":{},\"status\":0}',
        NULL, 1,
        '\r\n### Error updating database.  Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'color\' at row 1\r\n### The error may exist in file [E:\\WBLOG\\WBLOG-Server\\wblog-cms\\target\\classes\\mapper\\cms\\BlogClassifyMapper.xml]\r\n### The error may involve com.wisteria.cms.mapper.BlogClassifyMapper.insertBlogClassify-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into blog_classify          ( name,             status,             introduce,             img,             color )           values ( ?,             ?,             ?,             ?,             ? )\r\n### Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'color\' at row 1\n; Data truncation: Data too long for column \'color\' at row 1; nested exception is com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'color\' at row 1',
        '2025-09-15 23:01:31', 20),
       (149, '分类管理', 1, 'com.wisteria.cms.controller.BlogClassifyController.add()', 'POST', 1, 'admin', '研发部门',
        '/cms/blogClassify', '127.0.0.1', '内网IP',
        '{\"color\":\"rgba(102, 204, 255, 1)\",\"id\":\"1\",\"img\":\"/profile/upload/2025/09/15/9E74DA649C561B348DFFE62F58964A28_20250915230118A001.jpg\",\"introduce\":\"与Java相关的文章\",\"name\":\"Java\",\"params\":{},\"status\":0}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-15 23:02:14', 10),
       (150, '分类管理', 1, 'com.wisteria.cms.controller.BlogClassifyController.add()', 'POST', 1, 'admin', '研发部门',
        '/cms/blogClassify', '127.0.0.1', '内网IP',
        '{\"color\":\"rgba(144, 238, 144, 1)\",\"id\":\"2\",\"img\":\"/profile/upload/2025/09/15/{e84fb869-5751-a948-9ed0-5106137a7e06}_20250915230411A002.jpg\",\"introduce\":\"收录与二刺螈相关的文章\",\"name\":\"二次元\",\"params\":{},\"status\":1}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-15 23:04:20', 11),
       (151, '代码生成', 6, 'com.wisteria.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin',
        '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"blog_essay\"}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-15 23:11:02', 105),
       (152, '字典类型', 1, 'com.wisteria.web.controller.system.SysDictTypeController.add()', 'POST', 1, 'admin',
        '研发部门', '/system/dict/type', '127.0.0.1', '内网IP',
        '{\"createBy\":\"admin\",\"dictName\":\"博客随笔状态\",\"dictType\":\"blog_essay_status\",\"params\":{},\"remark\":\"博客随笔状态\",\"status\":\"0\"}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-15 23:11:47', 49),
       (153, '字典数据', 1, 'com.wisteria.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin',
        '研发部门', '/system/dict/data', '127.0.0.1', '内网IP',
        '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"已发布\",\"dictSort\":0,\"dictType\":\"blog_essay_status\",\"dictValue\":\"0\",\"listClass\":\"success\",\"params\":{},\"remark\":\"已发布\",\"status\":\"0\"}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-15 23:12:03', 43),
       (154, '字典数据', 1, 'com.wisteria.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin',
        '研发部门', '/system/dict/data', '127.0.0.1', '内网IP',
        '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"未发布\",\"dictSort\":1,\"dictType\":\"blog_essay_status\",\"dictValue\":\"1\",\"listClass\":\"warning\",\"params\":{},\"remark\":\"未发布\",\"status\":\"0\"}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-15 23:12:19', 43),
       (155, '代码生成', 2, 'com.wisteria.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门',
        '/tool/gen', '127.0.0.1', '内网IP',
        '{\"businessName\":\"blogEssay\",\"className\":\"BlogEssay\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"随笔ID\",\"columnId\":18,\"columnName\":\"id\",\"columnType\":\"bigint unsigned\",\"createBy\":\"admin\",\"createTime\":\"2025-09-15 23:11:02\",\"dictType\":\"\",\"edit\":false,\"increment\":true,\"insert\":false,\"isIncrement\":\"1\",\"isInsert\":\"0\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"String\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":4,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Title\",\"columnComment\":\"随笔标题\",\"columnId\":19,\"columnName\":\"title\",\"columnType\":\"varchar(255)\",\"createBy\":\"admin\",\"createTime\":\"2025-09-15 23:11:02\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"title\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":4,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Status\",\"columnComment\":\"随笔状态\",\"columnId\":20,\"columnName\":\"status\",\"columnType\":\"tinyint(1)\",\"createBy\":\"admin\",\"createTime\":\"2025-09-15 23:11:02\",\"dictType\":\"blog_essay_status\",\"edit\":true,\"htmlType\":\"select\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"status\",\"javaType\":\"Integer\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":4,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Content\",\"columnComment\":\"随笔主体内容\",\"columnId\":21,\"columnName\":\"content\",\"columnType\":\"text\",\"createBy\":\"admin\",\"createTime\":\"2025-09-15 23:11:02\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"editor\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"conte',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-15 23:16:06', 97),
       (156, '代码生成', 8, 'com.wisteria.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin',
        '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"blog_essay\"}', NULL, 0, NULL,
        '2025-09-15 23:16:15', 142),
       (157, '菜单管理', 2, 'com.wisteria.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin',
        '研发部门', '/system/menu', '127.0.0.1', '内网IP',
        '{\"children\":[],\"component\":\"cms/blogEssay/index\",\"createTime\":\"2025-09-15 23:24:10\",\"icon\":\"edit\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2025,\"menuName\":\"随笔管理\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":2000,\"path\":\"blogEssay\",\"perms\":\"cms:blogEssay:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-15 23:24:47', 78),
       (158, '随笔管理', 1, 'com.wisteria.cms.controller.BlogEssayController.add()', 'POST', 1, 'admin', '研发部门',
        '/cms/blogEssay', '127.0.0.1', '内网IP',
        '{\"color\":\"rgba(255, 0, 0, 1)\",\"content\":\"<p>demo</p>\",\"params\":{},\"status\":0,\"title\":\"我的鬼点子\"}',
        NULL, 1,
        '\r\n### Error updating database.  Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'color\' at row 1\r\n### The error may exist in file [E:\\WBLOG\\WBLOG-Server\\wblog-cms\\target\\classes\\mapper\\cms\\BlogEssayMapper.xml]\r\n### The error may involve com.wisteria.cms.mapper.BlogEssayMapper.insertBlogEssay-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into blog_essay          ( title,             status,             content,             color )           values ( ?,             ?,             ?,             ? )\r\n### Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'color\' at row 1\n; Data truncation: Data too long for column \'color\' at row 1; nested exception is com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'color\' at row 1',
        '2025-09-15 23:27:47', 150),
       (159, '随笔管理', 1, 'com.wisteria.cms.controller.BlogEssayController.add()', 'POST', 1, 'admin', '研发部门',
        '/cms/blogEssay', '127.0.0.1', '内网IP',
        '{\"color\":\"rgba(255, 0, 0, 1)\",\"content\":\"<p>demo</p>\",\"id\":\"1\",\"params\":{},\"status\":0,\"title\":\"我的鬼点子\"}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-15 23:28:13', 49),
       (160, '随笔管理', 1, 'com.wisteria.cms.controller.BlogEssayController.add()', 'POST', 1, 'admin', '研发部门',
        '/cms/blogEssay', '127.0.0.1', '内网IP',
        '{\"color\":\"rgba(0, 255, 21, 1)\",\"content\":\"<p>嗨嗨嗨<img src=\\\"/dev-api/profile/upload/2025/09/15/4F47BDA4C1C14641789CB612D442AF9B_20250915232846A001.jpg\\\"></p>\",\"id\":\"2\",\"params\":{},\"status\":1,\"title\":\"整蛊大法\"}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-15 23:28:47', 41),
       (161, '随笔管理', 2, 'com.wisteria.cms.controller.BlogEssayController.edit()', 'PUT', 1, 'admin', '研发部门',
        '/cms/blogEssay', '127.0.0.1', '内网IP',
        '{\"color\":\"rgba(255, 0, 0, 1)\",\"content\":\"<p>demo</p>\",\"createtime\":\"2025-09-15 23:28:13\",\"id\":\"1\",\"params\":{},\"status\":0,\"title\":\"我的鬼点子\",\"updatetime\":\"2025-09-15 23:28:13\"}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-15 23:30:29', 7),
       (162, '代码生成', 6, 'com.wisteria.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin',
        '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"blog_friend_links\"}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-16 14:26:27', 51),
       (163, '代码生成', 2, 'com.wisteria.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门',
        '/tool/gen', '127.0.0.1', '内网IP',
        '{\"businessName\":\"links\",\"className\":\"BlogFriendLinks\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"友链ID\",\"columnId\":25,\"columnName\":\"id\",\"columnType\":\"bigint unsigned\",\"createBy\":\"admin\",\"createTime\":\"2025-09-16 14:26:27\",\"dictType\":\"\",\"edit\":false,\"increment\":true,\"insert\":false,\"isIncrement\":\"1\",\"isInsert\":\"0\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"String\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":5,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Name\",\"columnComment\":\"友链名称\",\"columnId\":26,\"columnName\":\"name\",\"columnType\":\"varchar(255)\",\"createBy\":\"admin\",\"createTime\":\"2025-09-16 14:26:27\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"name\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"LIKE\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":5,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Sentence\",\"columnComment\":\"友链个性签名\",\"columnId\":27,\"columnName\":\"sentence\",\"columnType\":\"text\",\"createBy\":\"admin\",\"createTime\":\"2025-09-16 14:26:27\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"textarea\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"sentence\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":5,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Status\",\"columnComment\":\"友链状态\",\"columnId\":28,\"columnName\":\"status\",\"columnType\":\"tinyint(1)\",\"createBy\":\"admin\",\"createTime\":\"2025-09-16 14:26:27\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"select\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"status\",\"javaTy',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-16 14:27:40', 29),
       (164, '字典类型', 1, 'com.wisteria.web.controller.system.SysDictTypeController.add()', 'POST', 1, 'admin',
        '研发部门', '/system/dict/type', '127.0.0.1', '内网IP',
        '{\"createBy\":\"admin\",\"dictName\":\"博客友链状态\",\"dictType\":\"blog_friend_links_status\",\"params\":{},\"remark\":\"博客友链状态\",\"status\":\"0\"}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-16 14:28:23', 7),
       (165, '字典数据', 1, 'com.wisteria.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin',
        '研发部门', '/system/dict/data', '127.0.0.1', '内网IP',
        '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"已公布\",\"dictSort\":0,\"dictType\":\"blog_friend_links_status\",\"dictValue\":\"0\",\"listClass\":\"success\",\"params\":{},\"remark\":\"已公布\",\"status\":\"0\"}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-16 14:28:40', 7),
       (166, '字典数据', 1, 'com.wisteria.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin',
        '研发部门', '/system/dict/data', '127.0.0.1', '内网IP',
        '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"未公布\",\"dictSort\":1,\"dictType\":\"blog_friend_links_status\",\"dictValue\":\"1\",\"listClass\":\"warning\",\"params\":{},\"remark\":\"未公布\",\"status\":\"0\"}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-16 14:28:56', 6),
       (167, '代码生成', 2, 'com.wisteria.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门',
        '/tool/gen', '127.0.0.1', '内网IP',
        '{\"businessName\":\"blogFriendLinks\",\"className\":\"BlogFriendLinks\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"友链ID\",\"columnId\":25,\"columnName\":\"id\",\"columnType\":\"bigint unsigned\",\"createBy\":\"admin\",\"createTime\":\"2025-09-16 14:26:27\",\"dictType\":\"\",\"edit\":false,\"increment\":true,\"insert\":false,\"isIncrement\":\"1\",\"isInsert\":\"0\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"String\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":5,\"updateBy\":\"\",\"updateTime\":\"2025-09-16 14:27:40\",\"usableColumn\":false},{\"capJavaField\":\"Name\",\"columnComment\":\"友链名称\",\"columnId\":26,\"columnName\":\"name\",\"columnType\":\"varchar(255)\",\"createBy\":\"admin\",\"createTime\":\"2025-09-16 14:26:27\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"name\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"LIKE\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":5,\"updateBy\":\"\",\"updateTime\":\"2025-09-16 14:27:40\",\"usableColumn\":false},{\"capJavaField\":\"Sentence\",\"columnComment\":\"友链个性签名\",\"columnId\":27,\"columnName\":\"sentence\",\"columnType\":\"text\",\"createBy\":\"admin\",\"createTime\":\"2025-09-16 14:26:27\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"textarea\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"sentence\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":5,\"updateBy\":\"\",\"updateTime\":\"2025-09-16 14:27:40\",\"usableColumn\":false},{\"capJavaField\":\"Status\",\"columnComment\":\"友链状态\",\"columnId\":28,\"columnName\":\"status\",\"columnType\":\"tinyint(1)\",\"createBy\":\"admin\",\"createTime\":\"2025-09-16 14:26:27\",\"dictType\":\"blog_friend_links_status\",\"edit\":true,\"htmlType\":\"select\",\"increment\":false,\"ins',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-16 14:30:36', 15),
       (168, '代码生成', 8, 'com.wisteria.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin',
        '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"blog_friend_links\"}', NULL, 0,
        NULL, '2025-09-16 14:30:39', 114),
       (169, '菜单管理', 2, 'com.wisteria.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin',
        '研发部门', '/system/menu', '127.0.0.1', '内网IP',
        '{\"children\":[],\"component\":\"cms/blogFriendLinks/index\",\"createTime\":\"2025-09-16 14:33:34\",\"icon\":\"user\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2031,\"menuName\":\"友链管理\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":2000,\"path\":\"blogFriendLinks\",\"perms\":\"cms:blogFriendLinks:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-16 14:34:10', 19),
       (170, '友链管理', 1, 'com.wisteria.cms.controller.BlogFriendLinksController.add()', 'POST', 1, 'admin',
        '研发部门', '/cms/blogFriendLinks', '127.0.0.1', '内网IP',
        '{\"address\":\"\",\"color\":\"rgba(255, 0, 0, 1)\",\"id\":\"1\",\"img\":\"/profile/upload/2025/09/16/{e84fb869-5751-a948-9ed0-5106137a7e06}_20250916143715A001.jpg\",\"name\":\"\",\"params\":{},\"sentence\":\"嘉年华永不落幕\",\"status\":0}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-16 14:37:18', 9),
       (171, '友链管理', 1, 'com.wisteria.cms.controller.BlogFriendLinksController.add()', 'POST', 1, 'admin',
        '研发部门', '/cms/blogFriendLinks', '127.0.0.1', '内网IP',
        '{\"address\":\"\",\"color\":\"rgba(255, 120, 0, 1)\",\"id\":\"2\",\"img\":\"/profile/upload/2025/09/16/8cc3bbb8473f1870cd0ccafd2c9a1986331850542_20250916144010A002.png\",\"name\":\"\",\"params\":{},\"sentence\":\"测试\",\"status\":1}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-16 14:40:11', 5),
       (172, '代码生成', 6, 'com.wisteria.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin',
        '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"blog_article\"}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-16 14:53:07', 34),
       (173, '字典类型', 1, 'com.wisteria.web.controller.system.SysDictTypeController.add()', 'POST', 1, 'admin',
        '研发部门', '/system/dict/type', '127.0.0.1', '内网IP',
        '{\"createBy\":\"admin\",\"dictName\":\"博客文章类型\",\"dictType\":\"blog_article_type\",\"params\":{},\"remark\":\"博客文章类型\",\"status\":\"0\"}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-16 14:54:41', 8),
       (174, '字典数据', 1, 'com.wisteria.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin',
        '研发部门', '/system/dict/data', '127.0.0.1', '内网IP',
        '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"原创\",\"dictSort\":0,\"dictType\":\"blog_article_type\",\"dictValue\":\"0\",\"listClass\":\"primary\",\"params\":{},\"remark\":\"原创\",\"status\":\"0\"}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-16 14:55:17', 5),
       (175, '字典数据', 1, 'com.wisteria.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin',
        '研发部门', '/system/dict/data', '127.0.0.1', '内网IP',
        '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"转载\",\"dictSort\":1,\"dictType\":\"blog_article_type\",\"dictValue\":\"1\",\"listClass\":\"info\",\"params\":{},\"remark\":\"转载\",\"status\":\"0\"}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-16 14:55:40', 7),
       (176, '字典类型', 1, 'com.wisteria.web.controller.system.SysDictTypeController.add()', 'POST', 1, 'admin',
        '研发部门', '/system/dict/type', '127.0.0.1', '内网IP',
        '{\"createBy\":\"admin\",\"dictName\":\"博客文章编辑器类型\",\"dictType\":\"blog_article_editor_type\",\"params\":{},\"remark\":\"博客文章编辑器类型\",\"status\":\"0\"}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-16 14:57:22', 8),
       (177, '字典数据', 1, 'com.wisteria.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin',
        '研发部门', '/system/dict/data', '127.0.0.1', '内网IP',
        '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"富文本\",\"dictSort\":0,\"dictType\":\"blog_article_editor_type\",\"dictValue\":\"0\",\"listClass\":\"default\",\"params\":{},\"remark\":\"富文本\",\"status\":\"0\"}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-16 14:57:40', 6),
       (178, '字典数据', 1, 'com.wisteria.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin',
        '研发部门', '/system/dict/data', '127.0.0.1', '内网IP',
        '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"Markdown\",\"dictSort\":1,\"dictType\":\"blog_article_editor_type\",\"dictValue\":\"1\",\"listClass\":\"default\",\"params\":{},\"remark\":\"Markdown\",\"status\":\"0\"}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-16 14:58:02', 6),
       (179, '字典类型', 1, 'com.wisteria.web.controller.system.SysDictTypeController.add()', 'POST', 1, 'admin',
        '研发部门', '/system/dict/type', '127.0.0.1', '内网IP',
        '{\"createBy\":\"admin\",\"dictName\":\"博客文章状态\",\"dictType\":\"blog_article_status\",\"params\":{},\"remark\":\"博客文章状态\",\"status\":\"0\"}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-16 14:58:41', 5),
       (180, '字典数据', 1, 'com.wisteria.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin',
        '研发部门', '/system/dict/data', '127.0.0.1', '内网IP',
        '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"已发布\",\"dictSort\":0,\"dictType\":\"blog_article_status\",\"dictValue\":\"0\",\"listClass\":\"success\",\"params\":{},\"remark\":\"已发布\",\"status\":\"0\"}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-16 14:58:56', 5),
       (181, '字典数据', 1, 'com.wisteria.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin',
        '研发部门', '/system/dict/data', '127.0.0.1', '内网IP',
        '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"未发布\",\"dictSort\":1,\"dictType\":\"blog_article_status\",\"dictValue\":\"1\",\"listClass\":\"default\",\"params\":{},\"remark\":\"未发布\",\"status\":\"0\"}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-16 14:59:07', 6),
       (182, '字典数据', 2, 'com.wisteria.web.controller.system.SysDictDataController.edit()', 'PUT', 1, 'admin',
        '研发部门', '/system/dict/data', '127.0.0.1', '内网IP',
        '{\"createBy\":\"admin\",\"createTime\":\"2025-09-16 14:59:07\",\"default\":false,\"dictCode\":115,\"dictLabel\":\"未发布\",\"dictSort\":1,\"dictType\":\"blog_article_status\",\"dictValue\":\"1\",\"isDefault\":\"N\",\"listClass\":\"warning\",\"params\":{},\"remark\":\"未发布\",\"status\":\"0\",\"updateBy\":\"admin\"}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-16 14:59:13', 7),
       (183, '代码生成', 2, 'com.wisteria.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门',
        '/tool/gen', '127.0.0.1', '内网IP',
        '{\"businessName\":\"blogArticle\",\"className\":\"BlogArticle\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"文章ID\",\"columnId\":32,\"columnName\":\"id\",\"columnType\":\"bigint unsigned\",\"createBy\":\"admin\",\"createTime\":\"2025-09-16 14:53:07\",\"dictType\":\"\",\"edit\":false,\"increment\":true,\"insert\":false,\"isIncrement\":\"1\",\"isInsert\":\"0\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"String\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":6,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Title\",\"columnComment\":\"文章标题\",\"columnId\":33,\"columnName\":\"title\",\"columnType\":\"varchar(255)\",\"createBy\":\"admin\",\"createTime\":\"2025-09-16 14:53:07\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"title\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":6,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Subtitle\",\"columnComment\":\"文章副标题\",\"columnId\":34,\"columnName\":\"subtitle\",\"columnType\":\"varchar(255)\",\"createBy\":\"admin\",\"createTime\":\"2025-09-16 14:53:07\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"subtitle\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":6,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Introduce\",\"columnComment\":\"文章简介\",\"columnId\":35,\"columnName\":\"introduce\",\"columnType\":\"text\",\"createBy\":\"admin\",\"createTime\":\"2025-09-16 14:53:07\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"textarea\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"introd',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-16 15:04:47', 29),
       (184, '代码生成', 8, 'com.wisteria.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin',
        '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"blog_article\"}', NULL, 0, NULL,
        '2025-09-16 15:04:51', 41),
       (185, '菜单管理', 2, 'com.wisteria.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin',
        '研发部门', '/system/menu', '127.0.0.1', '内网IP',
        '{\"children\":[],\"component\":\"cms/blogArticle/index\",\"createTime\":\"2025-09-16 15:15:09\",\"icon\":\"component\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2037,\"menuName\":\"文章管理\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":2000,\"path\":\"blogArticle\",\"perms\":\"cms:blogArticle:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-16 15:16:24', 15),
       (186, '文章管理', 1, 'com.wisteria.cms.controller.BlogArticleController.add()', 'POST', 1, 'admin', '研发部门',
        '/cms/blogArticle', '127.0.0.1', '内网IP',
        '{\"content\":\"<p>三山杉</p>\",\"createtime\":\"2025/9/16 15:42:00\",\"editor\":\"0\",\"id\":\"1\",\"img\":\"/profile/upload/2025/09/16/8cc3bbb8473f1870cd0ccafd2c9a1986331850542_20250916154154A001.png\",\"introduce\":\"demo\",\"params\":{},\"source\":\"\",\"status\":0,\"subtitle\":\"demo\",\"tags\":\"\",\"title\":\"demo\",\"type\":0,\"updatetime\":\"2025/9/16 15:42:00\",\"views\":\"0\"}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-16 15:42:00', 13),
       (187, '随笔管理', 2, 'com.wisteria.cms.controller.BlogEssayController.edit()', 'PUT', 1, 'admin', '研发部门',
        '/cms/blogEssay', '127.0.0.1', '内网IP',
        '{\"color\":\"rgba(255, 0, 0, 1)\",\"content\":\"<p>demo  好好好</p>\",\"createtime\":\"2025-09-15 23:28:13\",\"id\":\"1\",\"params\":{},\"status\":0,\"title\":\"我的鬼点子\",\"updatetime\":\"2025-09-15 23:28:13\"}',
        '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-09-16 15:42:21', 6),
       (188, '代码生成', 8, 'com.wisteria.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin',
        '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"blog_article\"}', NULL, 0, NULL,
        '2025-09-17 10:04:01', 324),
       (189, '文章管理', 1, 'com.wisteria.cms.controller.BlogArticleController.add()', 'POST', 1, 'admin', '研发部门',
        '/cms/blogArticle', '127.0.0.1', '内网IP',
        '{\"editor\":\"1\",\"img\":\"/profile/upload/2025/09/17/4DF0CBE089611AD19959AA4ABDC88E2D_20250917104802A001.jpg\",\"introduce\":\"Markdown测试文章\",\"params\":{},\"status\":1,\"subtitle\":\"Markdown测试文章\",\"tags\":\"\",\"title\":\"Markdown测试\",\"type\":0}',
        NULL, 1,
        '\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'content\' doesn\'t have a default value\r\n### The error may exist in file [E:\\WBLOG\\WBLOG-Server\\wblog-cms\\target\\classes\\mapper\\cms\\BlogArticleMapper.xml]\r\n### The error may involve com.wisteria.cms.mapper.BlogArticleMapper.insertBlogArticle-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into blog_article          ( title,             subtitle,             introduce,             img,                                                    type,                          editor,             status,             tags )           values ( ?,             ?,             ?,             ?,                                                    ?,                          ?,             ?,             ? )\r\n### Cause: java.sql.SQLException: Field \'content\' doesn\'t have a default value\n; Field \'content\' doesn\'t have a default value;
nested
exception is java.sql.SQLException: Field
\'content\' doesn
\'t have a default value','2025-09-17 10:48:04',104),(190,'文章管理',1,'com.wisteria.cms.controller.BlogArticleController.add()','POST',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"editor\":\"1\",\"img\":\"/profile/upload/2025/09/17/4DF0CBE089611AD19959AA4ABDC88E2D_20250917105051A002.jpg\",\"introduce\":\"Markdown文章发布测试\",\"params\":{},\"status\":0,\"subtitle\":\"Markdown文章发布测试\",\"tags\":\"\",\"title\":\"Markdown文章发布测试\",\"type\":0}',NULL,1,'\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'content
\' doesn\'t have a default value
\r
\n### The error may exist in file [E:
\\WBLOG
\\WBLOG-Server
\\wblog-cms
\\target
\\classes
\\mapper
\\cms
\\BlogArticleMapper.xml]
\r
\n### The error may involve com.wisteria.cms.mapper.BlogArticleMapper.insertBlogArticle-Inline
\r
\n### The error occurred while setting parameters
\r
\n### SQL: insert into blog_article          ( title,             subtitle,             introduce,             img,                                                    type,                          editor,             status,             tags )           values ( ?,             ?,             ?,             ?,                                                    ?,                          ?,             ?,             ? )
\r
\n### Cause: java.sql.SQLException: Field
\'content\' doesn
\'t have a default value\n; Field \'content
\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field
\'content\' doesn
\'t have a default value','2025-09-17 10:51:04',8),(191,'菜单管理',3,'com.wisteria.web.controller.system.SysMenuController.remove()','DELETE',1,'admin','研发部门','/system/menu/2038','127.0.0.1','内网IP','2038','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-17 14:21:50',83),(192,'菜单管理',3,'com.wisteria.web.controller.system.SysMenuController.remove()','DELETE',1,'admin','研发部门','/system/menu/2039','127.0.0.1','内网IP','2039','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-17 14:21:53',16),(193,'菜单管理',3,'com.wisteria.web.controller.system.SysMenuController.remove()','DELETE',1,'admin','研发部门','/system/menu/2040','127.0.0.1','内网IP','2040','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-17 14:21:57',11),(194,'菜单管理',3,'com.wisteria.web.controller.system.SysMenuController.remove()','DELETE',1,'admin','研发部门','/system/menu/2041','127.0.0.1','内网IP','2041','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-17 14:22:00',25),(195,'菜单管理',3,'com.wisteria.web.controller.system.SysMenuController.remove()','DELETE',1,'admin','研发部门','/system/menu/2042','127.0.0.1','内网IP','2042','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-17 14:22:02',25),(196,'菜单管理',3,'com.wisteria.web.controller.system.SysMenuController.remove()','DELETE',1,'admin','研发部门','/system/menu/2037','127.0.0.1','内网IP','2037','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-17 14:22:04',26),(197,'代码生成',3,'com.wisteria.generator.controller.GenController.remove()','DELETE',1,'admin','研发部门','/tool/gen/6','127.0.0.1','内网IP','[6]','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-17 14:27:38',28),(198,'代码生成',6,'com.wisteria.generator.controller.GenController.importTableSave()','POST',1,'admin','研发部门','/tool/gen/importTable','127.0.0.1','内网IP','{\"tables\":\"blog_article\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-17 14:27:45',128),(199,'代码生成',3,'com.wisteria.generator.controller.GenController.remove()','DELETE',1,'admin','研发部门','/tool/gen/7','127.0.0.1','内网IP','[7]','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-17 14:28:50',11),(200,'代码生成',6,'com.wisteria.generator.controller.GenController.importTableSave()','POST',1,'admin','研发部门','/tool/gen/importTable','127.0.0.1','内网IP','{\"tables\":\"blog_article\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-17 14:31:16',78),(201,'代码生成',2,'com.wisteria.generator.controller.GenController.editSave()','PUT',1,'admin','研发部门','/tool/gen','127.0.0.1','内网IP','{\"businessName\":\"article\",\"className\":\"BlogArticle\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"文章唯一标识符，主键，自增\",\"columnId\":69,\"columnName\":\"id\",\"columnType\":\"bigint unsigned\",\"createBy\":\"admin\",\"createTime\":\"2025-09-17 14:31:16\",\"dictType\":\"\",\"edit\":false,\"increment\":true,\"insert\":false,\"isIncrement\":\"1\",\"isInsert\":\"0\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"String\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":8,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Title\",\"columnComment\":\"文章标题，最大长度255字符\",\"columnId\":70,\"columnName\":\"title\",\"columnType\":\"varchar(255)\",\"createBy\":\"admin\",\"createTime\":\"2025-09-17 14:31:16\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"title\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":8,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Subtitle\",\"columnComment\":\"文章副标题，最大长度255字符，可选\",\"columnId\":71,\"columnName\":\"subtitle\",\"columnType\":\"varchar(255)\",\"createBy\":\"admin\",\"createTime\":\"2025-09-17 14:31:16\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"subtitle\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":8,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Introduce\",\"columnComment\":\"文章简介，支持长文本内容\",\"columnId\":72,\"columnName\":\"introduce\",\"columnType\":\"text\",\"createBy\":\"admin\",\"createTime\":\"2025-09-17 14:31:16\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"textarea\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-17 14:33:10',88),(202,'字典类型',1,'com.wisteria.web.controller.system.SysDictTypeController.add()','POST',1,'admin','研发部门','/system/dict/type','127.0.0.1','内网IP','{\"createBy\":\"admin\",\"dictName\":\"博客文章推荐状态\",\"dictType\":\"blog_article_recommend_status\",\"params\":{},\"remark\":\"博客文章推荐状态\",\"status\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-17 14:33:55',12),(203,'字典数据',1,'com.wisteria.web.controller.system.SysDictDataController.add()','POST',1,'admin','研发部门','/system/dict/data','127.0.0.1','内网IP','{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"推荐中\",\"dictSort\":0,\"dictType\":\"blog_article_recommend_status\",\"dictValue\":\"0\",\"listClass\":\"success\",\"params\":{},\"remark\":\"推荐中\",\"status\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-17 14:34:21',12),(204,'字典数据',1,'com.wisteria.web.controller.system.SysDictDataController.add()','POST',1,'admin','研发部门','/system/dict/data','127.0.0.1','内网IP','{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"未推荐\",\"dictSort\":1,\"dictType\":\"blog_article_recommend_status\",\"dictValue\":\"1\",\"listClass\":\"warning\",\"params\":{},\"remark\":\"未推荐\",\"status\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-17 14:34:36',10),(205,'代码生成',2,'com.wisteria.generator.controller.GenController.editSave()','PUT',1,'admin','研发部门','/tool/gen','127.0.0.1','内网IP','{\"businessName\":\"article\",\"className\":\"BlogArticle\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"文章唯一标识符，主键，自增\",\"columnId\":69,\"columnName\":\"id\",\"columnType\":\"bigint unsigned\",\"createBy\":\"admin\",\"createTime\":\"2025-09-17 14:31:16\",\"dictType\":\"\",\"edit\":false,\"increment\":true,\"insert\":false,\"isIncrement\":\"1\",\"isInsert\":\"0\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"String\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":8,\"updateBy\":\"\",\"updateTime\":\"2025-09-17 14:33:10\",\"usableColumn\":false},{\"capJavaField\":\"Title\",\"columnComment\":\"文章标题，最大长度255字符\",\"columnId\":70,\"columnName\":\"title\",\"columnType\":\"varchar(255)\",\"createBy\":\"admin\",\"createTime\":\"2025-09-17 14:31:16\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"title\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":8,\"updateBy\":\"\",\"updateTime\":\"2025-09-17 14:33:10\",\"usableColumn\":false},{\"capJavaField\":\"Subtitle\",\"columnComment\":\"文章副标题，最大长度255字符，可选\",\"columnId\":71,\"columnName\":\"subtitle\",\"columnType\":\"varchar(255)\",\"createBy\":\"admin\",\"createTime\":\"2025-09-17 14:31:16\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"subtitle\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":8,\"updateBy\":\"\",\"updateTime\":\"2025-09-17 14:33:10\",\"usableColumn\":false},{\"capJavaField\":\"Introduce\",\"columnComment\":\"文章简介，支持长文本内容\",\"columnId\":72,\"columnName\":\"introduce\",\"columnType\":\"text\",\"createBy\":\"admin\",\"createTime\":\"2025-09-17 14:31:16\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"textarea\",\"increment\"','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-17 14:36:14',60),(206,'字典类型',1,'com.wisteria.web.controller.system.SysDictTypeController.add()','POST',1,'admin','研发部门','/system/dict/type','127.0.0.1','内网IP','{\"createBy\":\"admin\",\"dictName\":\"博客文章首页图片类型\",\"dictType\":\"blog_article_img_type\",\"params\":{},\"remark\":\"博客文章首页图片类型\",\"status\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-17 14:36:55',10),(207,'字典数据',1,'com.wisteria.web.controller.system.SysDictDataController.add()','POST',1,'admin','研发部门','/system/dict/data','127.0.0.1','内网IP','{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"本地上传\",\"dictSort\":0,\"dictType\":\"blog_article_img_type\",\"dictValue\":\"0\",\"listClass\":\"default\",\"params\":{},\"remark\":\"本地上传\",\"status\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-17 14:37:15',9),(208,'字典数据',1,'com.wisteria.web.controller.system.SysDictDataController.add()','POST',1,'admin','研发部门','/system/dict/data','127.0.0.1','内网IP','{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"地址链接\",\"dictSort\":1,\"dictType\":\"blog_article_img_type\",\"dictValue\":\"1\",\"listClass\":\"default\",\"params\":{},\"remark\":\"地址链接\",\"status\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-17 14:37:35',11),(209,'代码生成',2,'com.wisteria.generator.controller.GenController.editSave()','PUT',1,'admin','研发部门','/tool/gen','127.0.0.1','内网IP','{\"businessName\":\"blogArticle\",\"className\":\"BlogArticle\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"文章唯一标识符，主键，自增\",\"columnId\":69,\"columnName\":\"id\",\"columnType\":\"bigint unsigned\",\"createBy\":\"admin\",\"createTime\":\"2025-09-17 14:31:16\",\"dictType\":\"\",\"edit\":false,\"increment\":true,\"insert\":false,\"isIncrement\":\"1\",\"isInsert\":\"0\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"String\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":8,\"updateBy\":\"\",\"updateTime\":\"2025-09-17 14:36:14\",\"usableColumn\":false},{\"capJavaField\":\"Title\",\"columnComment\":\"文章标题，最大长度255字符\",\"columnId\":70,\"columnName\":\"title\",\"columnType\":\"varchar(255)\",\"createBy\":\"admin\",\"createTime\":\"2025-09-17 14:31:16\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"title\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":8,\"updateBy\":\"\",\"updateTime\":\"2025-09-17 14:36:14\",\"usableColumn\":false},{\"capJavaField\":\"Subtitle\",\"columnComment\":\"文章副标题，最大长度255字符，可选\",\"columnId\":71,\"columnName\":\"subtitle\",\"columnType\":\"varchar(255)\",\"createBy\":\"admin\",\"createTime\":\"2025-09-17 14:31:16\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"subtitle\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":8,\"updateBy\":\"\",\"updateTime\":\"2025-09-17 14:36:14\",\"usableColumn\":false},{\"capJavaField\":\"Introduce\",\"columnComment\":\"文章简介，支持长文本内容\",\"columnId\":72,\"columnName\":\"introduce\",\"columnType\":\"text\",\"createBy\":\"admin\",\"createTime\":\"2025-09-17 14:31:16\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"textarea\",\"increm','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-17 14:38:37',65),(210,'代码生成',8,'com.wisteria.generator.controller.GenController.batchGenCode()','GET',1,'admin','研发部门','/tool/gen/batchGenCode','127.0.0.1','内网IP','{\"tables\":\"blog_article\"}',NULL,0,NULL,'2025-09-17 14:38:40',268),(211,'菜单管理',2,'com.wisteria.web.controller.system.SysMenuController.edit()','PUT',1,'admin','研发部门','/system/menu','127.0.0.1','内网IP','{\"children\":[],\"component\":\"cms/blogArticle/index\",\"createTime\":\"2025-09-17 14:42:21\",\"icon\":\"clipboard\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2043,\"menuName\":\"文章管理\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":2000,\"path\":\"blogArticle\",\"perms\":\"cms:blogArticle:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-17 15:19:16',46),(212,'文章管理',1,'com.wisteria.cms.controller.BlogArticleController.add()','POST',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"classify\":\"1\",\"columns\":\"1\",\"content\":\"<p>富文本测试</p>\",\"createtime\":\"2025-09-17 15:38:28\",\"editor\":\"0\",\"id\":\"1\",\"img\":\"/profile/upload/2025/09/17/4DF0CBE089611AD19959AA4ABDC88E2D_20250917153851A002.jpg\",\"imgType\":0,\"introduce\":\"富文本测试\",\"isTop\":1,\"params\":{},\"status\":0,\"subtitle\":\"富文本测试\",\"tags\":\"1\",\"title\":\"富文本测试\",\"type\":0,\"updatetime\":\"2025-09-17 15:38:28\",\"views\":\"0\",\"words\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-17 15:39:01',66),(213,'文章管理',1,'com.wisteria.cms.controller.BlogArticleController.add()','POST',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"classify\":\"2\",\"columns\":\"2\",\"content\":\"<p><br></p>\",\"createtime\":\"2025-09-17 15:39:06\",\"editor\":\"1\",\"id\":\"2\",\"imgLink\":\"https://images.sj33.cn/uploads/202009/7-20092H12GA16.jpg\",\"imgType\":1,\"introduce\":\"Markdown测试\",\"isTop\":1,\"params\":{},\"status\":1,\"subtitle\":\"Markdown测试\",\"tags\":\"2,1\",\"title\":\"Markdown测试\",\"type\":0,\"updatetime\":\"2025-09-17 15:39:06\",\"views\":\"0\",\"words\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-17 15:40:12',6),(214,'文章管理',3,'com.wisteria.cms.controller.BlogArticleController.remove()','DELETE',1,'admin','研发部门','/cms/blogArticle/1','127.0.0.1','内网IP','[\"1\"]','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-17 15:53:22',14),(215,'文章管理',3,'com.wisteria.cms.controller.BlogArticleController.remove()','DELETE',1,'admin','研发部门','/cms/blogArticle/2','127.0.0.1','内网IP','[\"2\"]','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-17 15:53:24',5),(216,'文章管理',1,'com.wisteria.cms.controller.BlogArticleController.add()','POST',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"classify\":\"1\",\"columns\":\"1\",\"createtime\":\"2025-09-17 15:54:01\",\"editor\":\"1\",\"img\":\"/profile/upload/2025/09/17/4F47BDA4C1C14641789CB612D442AF9B_20250917155422A004.jpg\",\"imgType\":0,\"introduce\":\"Markdown测试\",\"isTop\":1,\"params\":{},\"status\":0,\"subtitle\":\"Markdown测试\",\"tags\":\"2,1\",\"title\":\"Markdown测试\",\"type\":0,\"updatetime\":\"2025-09-17 15:54:01\",\"views\":\"0\",\"words\":\"0\"}',NULL,1,'\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'content
\' doesn\'t have a default value
\r
\n### The error may exist in file [E:
\\WBLOG
\\WBLOG-Server
\\wblog-cms
\\target
\\classes
\\mapper
\\cms
\\BlogArticleMapper.xml]
\r
\n### The error may involve com.wisteria.cms.mapper.BlogArticleMapper.insertBlogArticle-Inline
\r
\n### The error occurred while setting parameters
\r
\n### SQL: insert into blog_article          ( title,             subtitle,             introduce,             img_type,             img,                                                    views,             words,             type,                          editor,             status,             tags,             columns,             classify,             is_top,             createtime,             updatetime )           values ( ?,             ?,             ?,             ?,             ?,                                                    ?,             ?,             ?,                          ?,             ?,             ?,             ?,             ?,             ?,             ?,             ? )
\r
\n### Cause: java.sql.SQLException: Field
\'content\' doesn
\'t have a default value\n; Field \'content
\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field
\'content\' doesn
\'t have a default value','2025-09-17 15:54:35',116),(217,'文章管理',1,'com.wisteria.cms.controller.BlogArticleController.add()','POST',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"createtime\":\"2025-09-17 15:55:54\",\"editor\":\"1\",\"imgType\":0,\"introduce\":\"demo\",\"isTop\":0,\"params\":{},\"status\":0,\"subtitle\":\"demo\",\"tags\":\"1,2\",\"title\":\"demo\",\"type\":0,\"updatetime\":\"2025-09-17 15:55:54\",\"views\":\"0\",\"words\":\"0\"}',NULL,1,'\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'content
\' doesn\'t have a default value
\r
\n### The error may exist in file [E:
\\WBLOG
\\WBLOG-Server
\\wblog-cms
\\target
\\classes
\\mapper
\\cms
\\BlogArticleMapper.xml]
\r
\n### The error may involve com.wisteria.cms.mapper.BlogArticleMapper.insertBlogArticle-Inline
\r
\n### The error occurred while setting parameters
\r
\n### SQL: insert into blog_article          ( title,             subtitle,             introduce,             img_type,                                                                 views,             words,             type,                          editor,             status,             tags,                                       is_top,             createtime,             updatetime )           values ( ?,             ?,             ?,             ?,                                                                 ?,             ?,             ?,                          ?,             ?,             ?,                                       ?,             ?,             ? )
\r
\n### Cause: java.sql.SQLException: Field
\'content\' doesn
\'t have a default value\n; Field \'content
\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field
\'content\' doesn
\'t have a default value','2025-09-17 15:56:31',4),(218,'文章管理',1,'com.wisteria.cms.controller.BlogArticleController.add()','POST',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"createtime\":\"2025-09-17 15:57:34\",\"editor\":\"1\",\"id\":\"3\",\"imgType\":0,\"introduce\":\"demo\",\"isTop\":1,\"params\":{},\"status\":0,\"subtitle\":\"demo\",\"tags\":\"\",\"title\":\"demo\",\"type\":0,\"updatetime\":\"2025-09-17 15:57:34\",\"views\":\"0\",\"words\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-17 15:57:48',6),(219,'文章管理',1,'com.wisteria.cms.controller.BlogArticleController.add()','POST',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"createtime\":\"2025-09-17 15:58:29\",\"editor\":\"1\",\"id\":\"4\",\"imgType\":0,\"introduce\":\"demo2\",\"isTop\":0,\"params\":{},\"status\":1,\"subtitle\":\"demo2\",\"tags\":\"1,2\",\"title\":\"demo2\",\"type\":0,\"updatetime\":\"2025-09-17 15:58:29\",\"views\":\"0\",\"words\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-17 15:58:50',5),(220,'文章管理',3,'com.wisteria.cms.controller.BlogArticleController.remove()','DELETE',1,'admin','研发部门','/cms/blogArticle/3','127.0.0.1','内网IP','[\"3\"]','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-18 16:08:14',11),(221,'文章管理',3,'com.wisteria.cms.controller.BlogArticleController.remove()','DELETE',1,'admin','研发部门','/cms/blogArticle/4','127.0.0.1','内网IP','[\"4\"]','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-18 16:08:16',9),(222,'文章管理',1,'com.wisteria.cms.controller.BlogArticleController.add()','POST',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"createtime\":\"2025-09-18 16:08:18\",\"editor\":\"1\",\"id\":\"5\",\"imgType\":0,\"isTop\":0,\"params\":{},\"status\":0,\"tags\":\"\",\"title\":\"Markdown\",\"type\":0,\"updatetime\":\"2025-09-18 16:08:18\",\"views\":\"0\",\"words\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-18 16:08:42',19),(223,'文章管理',1,'com.wisteria.cms.controller.BlogArticleController.add()','POST',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"content\":\"<p>富文本</p>\",\"createtime\":\"2025-09-18 16:09:10\",\"editor\":\"0\",\"id\":\"6\",\"imgType\":0,\"isTop\":0,\"params\":{},\"status\":1,\"tags\":\"\",\"title\":\"富文本\",\"type\":0,\"updatetime\":\"2025-09-18 16:09:10\",\"views\":\"0\",\"words\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-18 16:09:28',7),(224,'文章管理',3,'com.wisteria.cms.controller.BlogArticleController.remove()','DELETE',1,'admin','研发部门','/cms/blogArticle/5','127.0.0.1','内网IP','[\"5\"]','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-18 21:45:18',14),(225,'文章管理',3,'com.wisteria.cms.controller.BlogArticleController.remove()','DELETE',1,'admin','研发部门','/cms/blogArticle/6','127.0.0.1','内网IP','[\"6\"]','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-18 21:45:20',6),(226,'文章管理',1,'com.wisteria.cms.controller.BlogArticleController.add()','POST',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"createtime\":\"2025-09-18 21:45:22\",\"editor\":\"1\",\"id\":\"7\",\"imgType\":0,\"isTop\":0,\"params\":{},\"status\":1,\"tags\":\"\",\"title\":\"Markdown\",\"type\":0,\"updatetime\":\"2025-09-18 21:45:22\",\"views\":\"0\",\"words\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-18 21:46:29',14),(227,'文章管理',1,'com.wisteria.cms.controller.BlogArticleController.add()','POST',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"isTop\":0,\"params\":{},\"tags\":\"\",\"views\":\"0\",\"words\":\"0\"}',NULL,1,'\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'title
\' doesn\'t have a default value
\r
\n### The error may exist in file [E:
\\WBLOG
\\WBLOG-Server
\\wblog-cms
\\target
\\classes
\\mapper
\\cms
\\BlogArticleMapper.xml]
\r
\n### The error may involve com.wisteria.cms.mapper.BlogArticleMapper.insertBlogArticle-Inline
\r
\n### The error occurred while setting parameters
\r
\n### SQL: insert into blog_article          ( views,             words,                                                                 tags,                                       is_top )           values ( ?,             ?,                                                                 ?,                                       ? )
\r
\n### Cause: java.sql.SQLException: Field
\'title\' doesn
\'t have a default value\n; Field \'title
\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field
\'title\' doesn
\'t have a default value','2025-09-18 21:58:51',44),(228,'文章管理',1,'com.wisteria.cms.controller.BlogArticleController.add()','POST',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"isTop\":0,\"params\":{},\"tags\":\"\",\"views\":\"0\",\"words\":\"0\"}',NULL,1,'\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'title
\' doesn\'t have a default value
\r
\n### The error may exist in file [E:
\\WBLOG
\\WBLOG-Server
\\wblog-cms
\\target
\\classes
\\mapper
\\cms
\\BlogArticleMapper.xml]
\r
\n### The error may involve com.wisteria.cms.mapper.BlogArticleMapper.insertBlogArticle-Inline
\r
\n### The error occurred while setting parameters
\r
\n### SQL: insert into blog_article          ( views,             words,                                                                 tags,                                       is_top )           values ( ?,             ?,                                                                 ?,                                       ? )
\r
\n### Cause: java.sql.SQLException: Field
\'title\' doesn
\'t have a default value\n; Field \'title
\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field
\'title\' doesn
\'t have a default value','2025-09-18 21:59:03',3),(229,'文章管理',3,'com.wisteria.cms.controller.BlogArticleController.remove()','DELETE',1,'admin','研发部门','/cms/blogArticle/7','127.0.0.1','内网IP','[\"7\"]','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-18 22:12:20',7),(230,'文章管理',1,'com.wisteria.cms.controller.BlogArticleController.add()','POST',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"classify\":\"2\",\"columns\":\"1\",\"content\":\"<p>富文本</p><p><img src=\\\"/dev-api/profile/upload/2025/09/18/8cc3bbb8473f1870cd0ccafd2c9a1986331850542_20250918221249A002.png\\\"></p>\",\"createtime\":\"2025-09-18 22:12:21\",\"editor\":\"0\",\"id\":\"8\",\"img\":\"/profile/upload/2025/09/18/4DF0CBE089611AD19959AA4ABDC88E2D_20250918221237A001.jpg\",\"imgType\":0,\"introduce\":\"富文本\",\"isTop\":0,\"params\":{},\"status\":0,\"subtitle\":\"富文本\",\"tags\":\"1,2\",\"title\":\"富文本\",\"type\":0,\"updatetime\":\"2025-09-18 22:12:21\",\"views\":\"0\",\"words\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-18 22:12:58',8),(231,'文章管理',1,'com.wisteria.cms.controller.BlogArticleController.add()','POST',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"contentMarkdown\":\"\",\"createtime\":\"2025-09-18 22:13:44\",\"editor\":\"1\",\"id\":\"9\",\"imgType\":0,\"isTop\":0,\"params\":{},\"status\":0,\"tags\":\"\",\"title\":\"ee\",\"type\":0,\"updatetime\":\"2025-09-18 22:13:44\",\"views\":\"0\",\"words\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-18 22:14:04',6),(232,'文章管理',3,'com.wisteria.cms.controller.BlogArticleController.remove()','DELETE',1,'admin','研发部门','/cms/blogArticle/8','127.0.0.1','内网IP','[\"8\"]','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-18 22:23:14',6),(233,'文章管理',3,'com.wisteria.cms.controller.BlogArticleController.remove()','DELETE',1,'admin','研发部门','/cms/blogArticle/9','127.0.0.1','内网IP','[\"9\"]','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-18 22:23:16',6),(234,'文章管理',1,'com.wisteria.cms.controller.BlogArticleController.add()','POST',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"classify\":\"1\",\"columns\":\"2\",\"contentMarkdown\":\"\",\"createtime\":\"2025-09-18 22:26:46\",\"editor\":\"1\",\"id\":\"10\",\"img\":\"/profile/upload/2025/09/18/4DF0CBE089611AD19959AA4ABDC88E2D_20250918222656A004.jpg\",\"imgType\":0,\"introduce\":\"Markdown\",\"isTop\":0,\"params\":{},\"status\":0,\"subtitle\":\"Markdown\",\"tags\":\"1,2\",\"title\":\"Markdown\",\"type\":0,\"updatetime\":\"2025-09-18 22:26:46\",\"views\":\"0\",\"words\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-18 22:27:11',5),(235,'文章管理',2,'com.wisteria.cms.controller.BlogArticleController.edit()','PUT',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"classify\":\"1\",\"columns\":\"2\",\"contentMarkdown\":\"\",\"createtime\":\"2025-09-18 22:26:46\",\"editor\":\"1\",\"id\":\"10\",\"img\":\"/profile/upload/2025/09/18/4DF0CBE089611AD19959AA4ABDC88E2D_20250918222656A004.jpg\",\"imgType\":0,\"introduce\":\"Markdown\",\"isTop\":0,\"params\":{},\"status\":0,\"subtitle\":\"Markdown\",\"tags\":\"1,2\",\"title\":\"Markdown\",\"type\":0,\"updatetime\":\"2025-09-18 22:26:46\",\"views\":\"0\",\"words\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-18 22:27:22',3),(236,'文章管理',1,'com.wisteria.cms.controller.BlogArticleController.add()','POST',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"contentMarkdown\":\"\",\"createtime\":\"2025-09-18 22:45:03\",\"editor\":\"1\",\"id\":\"11\",\"imgType\":0,\"isTop\":0,\"params\":{},\"status\":0,\"tags\":\"\",\"title\":\"Markdown\",\"type\":0,\"updatetime\":\"2025-09-18 22:45:03\",\"views\":\"0\",\"words\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-18 22:46:47',39),(237,'文章管理',1,'com.wisteria.cms.controller.BlogArticleController.add()','POST',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"contentMarkdown\":\"\",\"createtime\":\"2025-09-18 22:52:54\",\"editor\":\"1\",\"id\":\"12\",\"imgType\":0,\"isTop\":1,\"params\":{},\"status\":0,\"tags\":\"\",\"title\":\"Markdown\",\"type\":0,\"updatetime\":\"2025-09-18 22:52:54\",\"views\":\"0\",\"words\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-18 22:53:13',10),(238,'文章管理',3,'com.wisteria.cms.controller.BlogArticleController.remove()','DELETE',1,'admin','研发部门','/cms/blogArticle/10','127.0.0.1','内网IP','[\"10\"]','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-18 23:00:57',12),(239,'文章管理',3,'com.wisteria.cms.controller.BlogArticleController.remove()','DELETE',1,'admin','研发部门','/cms/blogArticle/11','127.0.0.1','内网IP','[\"11\"]','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-18 23:00:59',9),(240,'文章管理',3,'com.wisteria.cms.controller.BlogArticleController.remove()','DELETE',1,'admin','研发部门','/cms/blogArticle/12','127.0.0.1','内网IP','[\"12\"]','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-18 23:01:01',13),(241,'文章管理',1,'com.wisteria.cms.controller.BlogArticleController.add()','POST',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"content\":\"<p>富文本</p>\",\"createtime\":\"2025-09-18 23:01:39\",\"editor\":\"0\",\"id\":\"13\",\"imgType\":0,\"isTop\":0,\"params\":{},\"status\":0,\"tags\":\"\",\"title\":\"富文本\",\"type\":0,\"updatetime\":\"2025-09-18 23:01:39\",\"views\":\"0\",\"words\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-18 23:01:58',12),(242,'文章管理',1,'com.wisteria.cms.controller.BlogArticleController.add()','POST',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"contentMarkdown\":\"\",\"createtime\":\"2025-09-18 23:02:00\",\"editor\":\"1\",\"id\":\"14\",\"imgType\":0,\"isTop\":0,\"params\":{},\"status\":1,\"tags\":\"\",\"title\":\"Markdown\",\"type\":0,\"updatetime\":\"2025-09-18 23:02:00\",\"views\":\"0\",\"words\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-18 23:02:16',37),(243,'文章管理',1,'com.wisteria.cms.controller.BlogArticleController.add()','POST',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"content\":\"<h3 data-lines=\\\"1\\\" data-sign=\\\"9dc7a0a7c013261d1717415437ed085d\\\" id=\\\"%E4%B8%89%E7%BA%A7%E6%A0%87%E9%A2%98\\\"><a href=\\\"#%E4%B8%89%E7%BA%A7%E6%A0%87%E9%A2%98\\\" class=\\\"anchor\\\"></a>三级标题</h3><p data-lines=\\\"1\\\" data-type=\\\"p\\\" data-sign=\\\"8b1a9953c4611296a827abf8c47804d71\\\">Hello</p>\\n\",\"contentMarkdown\":\"### 三级标题\\nHello\",\"createtime\":\"2025-09-18 23:31:42\",\"editor\":\"1\",\"id\":\"15\",\"imgType\":0,\"isTop\":1,\"params\":{},\"status\":0,\"tags\":\"\",\"title\":\"Markdown\",\"type\":0,\"updatetime\":\"2025-09-18 23:31:42\",\"views\":\"0\",\"words\":\"14\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-18 23:32:06',56),(244,'文章管理',3,'com.wisteria.cms.controller.BlogArticleController.remove()','DELETE',1,'admin','研发部门','/cms/blogArticle/13','127.0.0.1','内网IP','[\"13\"]','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-18 23:32:21',24),(245,'文章管理',3,'com.wisteria.cms.controller.BlogArticleController.remove()','DELETE',1,'admin','研发部门','/cms/blogArticle/14','127.0.0.1','内网IP','[\"14\"]','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-18 23:32:23',34),(246,'文章管理',3,'com.wisteria.cms.controller.BlogArticleController.remove()','DELETE',1,'admin','研发部门','/cms/blogArticle/15','127.0.0.1','内网IP','[\"15\"]','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-18 23:32:33',45),(247,'文章管理',1,'com.wisteria.cms.controller.BlogArticleController.add()','POST',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"classify\":\"2\",\"columns\":\"1\",\"content\":\"<h1 data-lines=\\\"1\\\" data-sign=\\\"97e7b71d69dc1069530f9c86f3af0d90\\\" id=\\\"demo\\\"><a href=\\\"#demo\\\" class=\\\"anchor\\\"></a>demo</h1><h2 data-lines=\\\"1\\\" data-sign=\\\"ca5f73db04e90e05443d93eb900edc8a\\\" id=\\\"%E7%9A%84%E7%82%B9%E7%82%B9%E6%BB%B4%E6%BB%B4\\\"><a href=\\\"#%E7%9A%84%E7%82%B9%E7%82%B9%E6%BB%B4%E6%BB%B4\\\" class=\\\"anchor\\\"></a>的点点滴滴</h2><p data-lines=\\\"1\\\" data-type=\\\"p\\\" data-sign=\\\"527a319139bdc4cd979c2695ef8033df1\\\">你若三冬来</p>\\n\",\"contentMarkdown\":\"# demo\\n## 的点点滴滴\\n你若三冬来\",\"createtime\":\"2025-09-18 23:33:02\",\"editor\":\"1\",\"id\":\"16\",\"img\":\"/profile/upload/2025/09/18/4F47BDA4C1C14641789CB612D442AF9B_20250918233322A001.jpg\",\"imgType\":0,\"introduce\":\"关于谷歌\",\"isTop\":0,\"params\":{},\"status\":0,\"subtitle\":\"一共有\",\"tags\":\"1,2\",\"title\":\"Cherry没看到\",\"type\":0,\"updatetime\":\"2025-09-18 23:33:02\",\"views\":\"0\",\"words\":\"21\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-18 23:33:47',12),(248,'文章管理',1,'com.wisteria.cms.controller.BlogArticleController.add()','POST',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"classify\":\"1\",\"columns\":\"2\",\"content\":\"<p>傻比腾讯</p>\",\"contentMarkdown\":\"\",\"createtime\":\"2025-09-18 23:34:06\",\"editor\":\"0\",\"id\":\"17\",\"img\":\"/profile/upload/2025/09/18/8cc3bbb8473f1870cd0ccafd2c9a1986331850542_20250918233418A002.png\",\"imgType\":0,\"introduce\":\"关于关于谷歌\",\"isTop\":1,\"params\":{},\"status\":1,\"subtitle\":\"姑姑\",\"tags\":\"2,1\",\"title\":\"v更好v更好v合格\",\"type\":0,\"updatetime\":\"2025-09-18 23:34:06\",\"views\":\"0\",\"words\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-18 23:34:38',43),(249,'文章管理',2,'com.wisteria.cms.controller.BlogArticleController.edit()','PUT',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"classify\":\"2\",\"columns\":\"1\",\"content\":\"<h1 data-lines=\\\"1\\\" data-sign=\\\"97e7b71d69dc1069530f9c86f3af0d90\\\" id=\\\"demo\\\"><a href=\\\"#demo\\\" class=\\\"anchor\\\"></a>demo</h1><h2 data-lines=\\\"1\\\" data-sign=\\\"92c32859f9b51cc00c109f1a608d0cd3\\\" id=\\\"%E7%9A%84%E7%82%B9%E7%82%B9\\\"><a href=\\\"#%E7%9A%84%E7%82%B9%E7%82%B9\\\" class=\\\"anchor\\\"></a>的点点</h2><p data-lines=\\\"1\\\" data-type=\\\"p\\\" data-sign=\\\"61a05ce63d7804dc4b0c23469837b7551\\\">你若三冬来,还我一场雪白！</p>\\n\",\"contentMarkdown\":\"# demo\\n## 的点点\\n你若三冬来,还我一场雪白！\",\"createtime\":\"2025-09-18 23:33:02\",\"editor\":\"1\",\"id\":\"16\",\"img\":\"/profile/upload/2025/09/18/4F47BDA4C1C14641789CB612D442AF9B_20250918233322A001.jpg\",\"imgType\":0,\"introduce\":\"关于谷歌\",\"isTop\":0,\"params\":{},\"status\":0,\"subtitle\":\"一共有\",\"tags\":\"1,2\",\"title\":\"Cherry没看到\",\"type\":0,\"updatetime\":\"2025-09-18 23:33:02\",\"views\":\"0\",\"words\":\"27\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-19 10:47:34',20),(250,'文章管理',2,'com.wisteria.cms.controller.BlogArticleController.edit()','PUT',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"classify\":\"2\",\"columns\":\"1\",\"content\":\"<p data-lines=\\\"2\\\" data-type=\\\"p\\\" data-sign=\\\"bf163ebc62e61d36f502236f4fbf9bb92\\\">FlowChart<br>左右结构</p><figure data-sign=\\\"cd8a62fb2bb3072b92f703534591123a\\\" data-type=\\\"mermaid\\\" data-lines=\\\"7\\\"><svg xmlns:xlink=\\\"http://www.w3.org/1999/xlink\\\" xmlns=\\\"http://www.w3.org/2000/svg\\\" viewBox=\\\"0 0 587.8666381835938 160\\\" aria-labelledby=\\\"chart-title-mermaid-cd8a62fb2bb3072b92f703534591123a-1758250070507 chart-desc-mermaid-cd8a62fb2bb3072b92f703534591123a-1758250070507\\\" role=\\\"img\\\" width=\\\"587.8666381835938\\\" id=\\\"mermaid-cd8a62fb2bb3072b92f703534591123a-1758250070507\\\" style=\\\"max-width: 100%; height: auto; font-family: sans-serif;\\\"><title id=\\\"chart-title-mermaid-cd8a62fb2bb3072b92f703534591123a-1758250070507\\\"/><desc id=\\\"chart-desc-mermaid-cd8a62fb2bb3072b92f703534591123a-1758250070507\\\"/><style>#mermaid-cd8a62fb2bb3072b92f703534591123a-1758250070507 {font-family:sans-serif;font-size:16px;fill:#333;}#mermaid-cd8a62fb2bb3072b92f703534591123a-1758250070507 .error-icon{fill:#552222;}#mermaid-cd8a62fb2bb3072b92f703534591123a-1758250070507 .error-text{fill:#552222;stroke:#552222;}#mermaid-cd8a62fb2bb3072b92f703534591123a-1758250070507 .edge-thickness-normal{stroke-width:2px;}#mermaid-cd8a62fb2bb3072b92f703534591123a-1758250070507 .edge-thickness-thick{stroke-width:3.5px;}#mermaid-cd8a62fb2bb3072b92f703534591123a-1758250070507 .edge-pattern-solid{stroke-dasharray:0;}#mermaid-cd8a62fb2bb3072b92f703534591123a-1758250070507 .edge-pattern-dashed{stroke-dasharray:3;}#mermaid-cd8a62fb2bb3072b92f703534591123a-1758250070507 .edge-pattern-dotted{stroke-dasharray:2;}#mermaid-cd8a62fb2bb3072b92f703534591123a-1758250070507 .marker{fill:#333333;stroke:#333333;}#mermaid-cd8a62fb2bb3072b92f703534591123a-1758250070507 .marker.cross{stroke:#333333;}#mermaid-cd8a62fb2bb3072b92f703534591123a-1758250070507 svg{font-family:sans-serif;font-size:16px;}#mermaid-cd8a62fb2bb3072b92f703534591123a-1758250070507 .label{font-family:sans-serif;color:#333','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-19 10:47:54',16),(251,'文章管理',1,'com.wisteria.cms.controller.BlogArticleController.add()','POST',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"content\":\"<p data-lines=\\\"1\\\" data-type=\\\"p\\\" data-sign=\\\"71973d8eae5bcff5983c484701468fbd1\\\">省赛</p>\\n\",\"contentMarkdown\":\"省赛\",\"createtime\":\"2025-09-19 14:46:04\",\"editor\":\"1\",\"id\":\"18\",\"imgType\":0,\"isTop\":0,\"params\":{},\"source\":\"https://element-plus.org/zh-CN/component/table.html#table-%E8%A1%A8%E6%A0%BC\",\"status\":0,\"tags\":\"\",\"title\":\"测试\",\"type\":1,\"updatetime\":\"2025-09-19 14:46:04\",\"views\":\"0\",\"words\":\"2\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-19 14:46:26',16),(252,'文章管理',2,'com.wisteria.cms.controller.BlogArticleController.edit()','PUT',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"classify\":\"1\",\"columns\":\"2\",\"content\":\"<p>傻比腾讯省赛</p>\",\"contentMarkdown\":\"\",\"createtime\":\"2025-09-18 23:34:06\",\"editor\":\"0\",\"id\":\"17\",\"img\":\"/profile/upload/2025/09/18/8cc3bbb8473f1870cd0ccafd2c9a1986331850542_20250918233418A002.png\",\"imgType\":0,\"introduce\":\"关于关于谷歌\",\"isTop\":1,\"params\":{},\"status\":1,\"subtitle\":\"姑姑\",\"tags\":\"2,1\",\"title\":\"v更好v更好v合格\",\"type\":0,\"updatetime\":\"2025-09-18 23:34:06\",\"views\":\"0\",\"words\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-19 14:48:26',5),(253,'文章管理',2,'com.wisteria.cms.controller.BlogArticleController.edit()','PUT',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"content\":\"<p data-lines=\\\"1\\\" data-type=\\\"p\\\" data-sign=\\\"71973d8eae5bcff5983c484701468fbd1\\\"><br></p><p>\\n</p>\",\"contentMarkdown\":\"省赛\",\"createtime\":\"2025-09-19 14:46:04\",\"editor\":\"0\",\"id\":\"18\",\"imgType\":0,\"isTop\":0,\"params\":{},\"source\":\"https://element-plus.org/zh-CN/component/table.html#table-%E8%A1%A8%E6%A0%BC\",\"status\":0,\"tags\":\"\",\"title\":\"测试\",\"type\":0,\"updatetime\":\"2025-09-19 14:46:04\",\"views\":\"0\",\"words\":\"2\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-19 14:52:43',6),(254,'文章管理',3,'com.wisteria.cms.controller.BlogArticleController.remove()','DELETE',1,'admin','研发部门','/cms/blogArticle/16','127.0.0.1','内网IP','[\"16\"]','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-19 15:01:52',10),(255,'文章管理',3,'com.wisteria.cms.controller.BlogArticleController.remove()','DELETE',1,'admin','研发部门','/cms/blogArticle/17','127.0.0.1','内网IP','[\"17\"]','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-19 15:01:54',5),(256,'文章管理',3,'com.wisteria.cms.controller.BlogArticleController.remove()','DELETE',1,'admin','研发部门','/cms/blogArticle/18','127.0.0.1','内网IP','[\"18\"]','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-19 15:01:55',2),(257,'文章管理',1,'com.wisteria.cms.controller.BlogArticleController.add()','POST',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"classify\":\"1\",\"columns\":\"1\",\"content\":\"<h1 data-lines=\\\"1\\\" data-sign=\\\"ae948bf66919c32e363c1c6befff40e3\\\" id=\\\"%E8%BF%99%E6%98%AF%E4%B8%80%E7%89%87markdown%E6%96%87%E7%AB%A0\\\"><a href=\\\"#%E8%BF%99%E6%98%AF%E4%B8%80%E7%89%87markdown%E6%96%87%E7%AB%A0\\\" class=\\\"anchor\\\"></a>这是一片Markdown文章</h1>\\n\",\"contentMarkdown\":\"# 这是一片Markdown文章\",\"createtime\":\"2025-09-19 15:01:57\",\"editor\":\"1\",\"id\":\"19\",\"img\":\"/profile/upload/2025/09/19/8cc3bbb8473f1870cd0ccafd2c9a1986331850542_20250919150311A001.png\",\"imgType\":0,\"introduce\":\"Markdown文章发布测试\",\"isTop\":0,\"params\":{},\"status\":0,\"subtitle\":\"Markdown\",\"tags\":\"1,2\",\"title\":\"Markdown文章发布测试\",\"type\":0,\"updatetime\":\"2025-09-19 15:01:57\",\"views\":\"0\",\"words\":\"16\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-19 15:03:36',6),(258,'文章管理',2,'com.wisteria.cms.controller.BlogArticleController.edit()','PUT',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"classify\":\"1\",\"columns\":\"1\",\"content\":\"<h1 data-lines=\\\"1\\\" data-sign=\\\"e591b1ebbcd46f306efaf1b8868995af\\\" id=\\\"%E8%BF%99%E6%98%AF%E4%B8%80%E7%AF%87%E4%BC%98%E7%A7%80%E7%9A%84markdown%E6%96%87%E7%AB%A0\\\"><a href=\\\"#%E8%BF%99%E6%98%AF%E4%B8%80%E7%AF%87%E4%BC%98%E7%A7%80%E7%9A%84markdown%E6%96%87%E7%AB%A0\\\" class=\\\"anchor\\\"></a>这是一篇优秀的Markdown文章</h1>\\n\",\"contentMarkdown\":\"# 这是一篇优秀的Markdown文章\",\"createtime\":\"2025-09-19 15:01:57\",\"editor\":\"1\",\"id\":\"19\",\"img\":\"/profile/upload/2025/09/19/8cc3bbb8473f1870cd0ccafd2c9a1986331850542_20250919150311A001.png\",\"imgType\":0,\"introduce\":\"Markdown文章发布测试\",\"isTop\":0,\"params\":{},\"status\":0,\"subtitle\":\"Markdown\",\"tags\":\"1,2\",\"title\":\"Markdown文章发布测试\",\"type\":0,\"updatetime\":\"2025-09-19 15:03:58\",\"views\":\"0\",\"words\":\"19\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-19 15:03:58',5),(259,'文章管理',2,'com.wisteria.cms.controller.BlogArticleController.edit()','PUT',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"classify\":\"1\",\"columns\":\"1\",\"content\":\"<h1 data-lines=\\\"1\\\" data-sign=\\\"6916b108c3276dbb22c528fd0595d9e7\\\" id=\\\"%E8%BF%99%E6%98%AF%E4%B8%80%E7%AF%87markdown%E6%96%87%E7%AB%A0\\\"><a href=\\\"#%E8%BF%99%E6%98%AF%E4%B8%80%E7%AF%87markdown%E6%96%87%E7%AB%A0\\\" class=\\\"anchor\\\"></a>这是一篇Markdown文章</h1>\\n\",\"contentMarkdown\":\"# 这是一篇Markdown文章\",\"createtime\":\"2025-09-19 15:01:57\",\"editor\":\"1\",\"id\":\"19\",\"img\":\"/profile/upload/2025/09/19/8cc3bbb8473f1870cd0ccafd2c9a1986331850542_20250919150311A001.png\",\"imgType\":0,\"introduce\":\"Markdown文章发布测试\",\"isTop\":0,\"params\":{},\"status\":0,\"subtitle\":\"Markdown\",\"tags\":\"1,2\",\"title\":\"Markdown文章发布测试\",\"type\":0,\"updatetime\":\"2025-09-19 15:04:05\",\"views\":\"0\",\"words\":\"16\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-19 15:04:05',4),(260,'文章管理',1,'com.wisteria.cms.controller.BlogArticleController.add()','POST',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"classify\":\"2\",\"columns\":\"2\",\"content\":\"<p>这是一篇富文本</p>\",\"contentMarkdown\":\"\",\"createtime\":\"2025-09-19 15:04:12\",\"editor\":\"0\",\"id\":\"20\",\"imgLink\":\"https://www.keaitupian.cn/cjpic/frombd/2/253/1659552792/3869332496.jpg\",\"imgType\":1,\"introduce\":\"富文本文章发布测试\",\"isTop\":0,\"params\":{},\"status\":1,\"subtitle\":\"富文本\",\"tags\":\"1,2\",\"title\":\"富文本文章发布测试\",\"type\":0,\"updatetime\":\"2025-09-19 15:04:12\",\"views\":\"0\",\"words\":\"7\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-19 15:05:16',6),(261,'文章管理',2,'com.wisteria.cms.controller.BlogArticleController.edit()','PUT',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"classify\":\"2\",\"columns\":\"2\",\"content\":\"<p>这是一篇富文本，合伙协议</p>\",\"contentMarkdown\":\"\",\"createtime\":\"2025-09-19 15:04:12\",\"editor\":\"0\",\"id\":\"20\",\"imgLink\":\"https://www.keaitupian.cn/cjpic/frombd/2/253/1659552792/3869332496.jpg\",\"imgType\":1,\"introduce\":\"富文本文章发布测试\",\"isTop\":0,\"params\":{},\"status\":1,\"subtitle\":\"富文本\",\"tags\":\"1,2\",\"title\":\"富文本文章发布测试\",\"type\":0,\"updatetime\":\"2025-09-19 15:05:26\",\"views\":\"0\",\"words\":\"12\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-19 15:05:26',5),(262,'文章管理',1,'com.wisteria.cms.controller.BlogArticleController.add()','POST',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"classify\":\"2\",\"columns\":\"1\",\"content\":\"\",\"contentMarkdown\":\"\",\"createtime\":\"2025-09-19 15:06:50\",\"editor\":\"1\",\"id\":\"21\",\"imgType\":0,\"introduce\":\"转载文章测试\",\"isTop\":0,\"params\":{},\"source\":\"https://www.msn.cn/zh-cn/%E5%9F%8E%E5%B8%82%E5%9F%BA%E7%A1%80%E8%AE%BE%E6%96%BD/%E9%80%9A%E7%94%A8/%E5%AD%A6%E6%9C%AF%E6%96%87%E7%AB%A0%E5%88%97%E5%87%BA138%E5%BA%A7%E6%94%B6%E7%BC%A9%E5%9E%8B%E5%9F%8E%E5%B8%82%E5%BC%95%E5%85%B3%E6%B3%A8-%E6%9C%89%E8%A2%AB%E7%82%B9%E5%90%8D%E5%9F%8E%E5%B8%82%E5%BC%BA%E8%B0%83%E5%90%8D%E5%8D%95%E5%B9%B6%E9%9D%9E%E5%AE%98%E6%96%B9%E5%8F%91%E5%B8%83/ar-AA1MIYgD?ocid=BingNewsSerp\",\"status\":1,\"subtitle\":\"转载文章\",\"tags\":\"1,2\",\"title\":\"转载文章测试\",\"type\":1,\"updatetime\":\"2025-09-19 15:06:50\",\"views\":\"0\",\"words\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-19 15:07:47',6),(263,'文章管理',3,'com.wisteria.cms.controller.BlogArticleController.remove()','DELETE',1,'admin','研发部门','/cms/blogArticle/19','127.0.0.1','内网IP','[\"19\"]','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-19 15:34:09',5),(264,'文章管理',3,'com.wisteria.cms.controller.BlogArticleController.remove()','DELETE',1,'admin','研发部门','/cms/blogArticle/20','127.0.0.1','内网IP','[\"20\"]','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-19 15:34:10',4),(265,'文章管理',3,'com.wisteria.cms.controller.BlogArticleController.remove()','DELETE',1,'admin','研发部门','/cms/blogArticle/21','127.0.0.1','内网IP','[\"21\"]','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-19 15:34:12',3),(266,'标签管理',2,'com.wisteria.cms.controller.BlogTagController.edit()','PUT',1,'admin','研发部门','/cms/blogTags','127.0.0.1','内网IP','{\"color\":\"rgba(255, 0, 0, 1)\",\"id\":\"2\",\"name\":\"乐正绫\",\"params\":{},\"status\":0}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-19 15:34:18',7),(267,'文章管理',1,'com.wisteria.cms.controller.BlogArticleController.add()','POST',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"classify\":\"2\",\"columns\":\"1\",\"content\":\"<h1 data-lines=\\\"1\\\" data-sign=\\\"3258d42511cf15cb85a67b1fdd7c8644\\\" id=\\\"markdown%E6%B5%8B%E8%AF%95\\\"><a href=\\\"#markdown%E6%B5%8B%E8%AF%95\\\" class=\\\"anchor\\\"></a>Markdown测试</h1>\\n\",\"contentMarkdown\":\"# Markdown测试\",\"createtime\":\"2025-09-19 15:34:48\",\"editor\":\"1\",\"id\":\"22\",\"img\":\"/profile/upload/2025/09/19/4DF0CBE089611AD19959AA4ABDC88E2D_20250919153513A002.jpg\",\"imgType\":0,\"introduce\":\"Markdown测试\",\"isTop\":0,\"params\":{},\"status\":0,\"subtitle\":\"Markdown\",\"tags\":\"1,2\",\"title\":\"Markdown测试\",\"type\":0,\"updatetime\":\"2025-09-19 15:34:48\",\"views\":\"0\",\"words\":\"12\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-19 15:35:26',4),(268,'文章管理',2,'com.wisteria.cms.controller.BlogArticleController.edit()','PUT',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"classify\":\"2\",\"columns\":\"1\",\"content\":\"<h1 data-lines=\\\"1\\\" data-sign=\\\"3258d42511cf15cb85a67b1fdd7c8644\\\" id=\\\"markdown%E6%B5%8B%E8%AF%95\\\"><a href=\\\"#markdown%E6%B5%8B%E8%AF%95\\\" class=\\\"anchor\\\"></a>Markdown测试</h1>\\n\",\"contentMarkdown\":\"# Markdown测试\",\"createtime\":\"2025-09-19 15:34:48\",\"editor\":\"1\",\"id\":\"22\",\"img\":\"/profile/upload/2025/09/19/4DF0CBE089611AD19959AA4ABDC88E2D_20250919153513A002.jpg\",\"imgType\":0,\"introduce\":\"Markdown测试\",\"isTop\":0,\"params\":{},\"status\":0,\"subtitle\":\"Markdown\",\"tags\":\"1\",\"title\":\"Markdown测试\",\"type\":0,\"updatetime\":\"2025-09-19 15:41:17\",\"views\":\"0\",\"words\":\"12\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-19 15:41:17',5),(269,'文章管理',1,'com.wisteria.cms.controller.BlogArticleController.add()','POST',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"content\":\"<p data-lines=\\\"1\\\" data-type=\\\"p\\\" data-sign=\\\"1aabac6d068eef6a7bad3fdf50a05cc81\\\">dd</p>\\n\",\"contentMarkdown\":\"dd\",\"createtime\":\"2025-09-19 15:49:20\",\"editor\":\"1\",\"id\":\"23\",\"imgType\":0,\"isTop\":0,\"params\":{},\"status\":0,\"tags\":\"2\",\"title\":\"demo\",\"type\":0,\"updatetime\":\"2025-09-19 15:49:20\",\"views\":\"0\",\"words\":\"2\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-19 15:49:33',5),(270,'文章管理',2,'com.wisteria.cms.controller.BlogArticleController.edit()','PUT',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"classify\":\"2\",\"columns\":\"1\",\"content\":\"<h1 data-lines=\\\"1\\\" data-sign=\\\"3258d42511cf15cb85a67b1fdd7c8644\\\" id=\\\"markdown%E6%B5%8B%E8%AF%95\\\"><a href=\\\"#markdown%E6%B5%8B%E8%AF%95\\\" class=\\\"anchor\\\"></a>Markdown测试</h1>\\n\",\"contentMarkdown\":\"# Markdown测试\",\"createtime\":\"2025-09-19 15:34:48\",\"editor\":\"1\",\"id\":\"22\",\"img\":\"/profile/upload/2025/09/19/4DF0CBE089611AD19959AA4ABDC88E2D_20250919153513A002.jpg\",\"imgType\":0,\"introduce\":\"Markdown测试\",\"isTop\":0,\"params\":{},\"status\":0,\"subtitle\":\"Markdown\",\"tags\":\"2,1\",\"title\":\"Markdown测试\",\"type\":0,\"updatetime\":\"2025-09-19 16:04:37\",\"views\":\"0\",\"words\":\"12\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-19 16:04:37',6),(271,'文章管理',2,'com.wisteria.cms.controller.BlogArticleController.edit()','PUT',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"classify\":\"2\",\"columns\":\"1\",\"content\":\"<h1 data-lines=\\\"1\\\" data-sign=\\\"3258d42511cf15cb85a67b1fdd7c8644\\\" id=\\\"markdown%E6%B5%8B%E8%AF%95\\\"><a href=\\\"#markdown%E6%B5%8B%E8%AF%95\\\" class=\\\"anchor\\\"></a>Markdown测试</h1>\\n\",\"contentMarkdown\":\"# Markdown测试\",\"createtime\":\"2025-09-19 15:34:48\",\"editor\":\"1\",\"id\":\"22\",\"img\":\"/profile/upload/2025/09/19/4DF0CBE089611AD19959AA4ABDC88E2D_20250919153513A002.jpg\",\"imgType\":0,\"introduce\":\"Markdown测试\",\"isTop\":0,\"params\":{},\"status\":0,\"subtitle\":\"Markdown\",\"tags\":\"2,1\",\"title\":\"Markdown测试\",\"type\":0,\"updatetime\":\"2025-09-19 16:27:30\",\"views\":\"0\",\"words\":\"12\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-19 16:27:30',4),(272,'文章管理',2,'com.wisteria.cms.controller.BlogArticleController.edit()','PUT',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"classify\":\"2\",\"columns\":\"1\",\"content\":\"<h1 data-lines=\\\"1\\\" data-sign=\\\"3258d42511cf15cb85a67b1fdd7c8644\\\" id=\\\"markdown%E6%B5%8B%E8%AF%95\\\"><a href=\\\"#markdown%E6%B5%8B%E8%AF%95\\\" class=\\\"anchor\\\"></a>Markdown测试</h1>\\n\",\"contentMarkdown\":\"# Markdown测试\",\"createtime\":\"2025-09-19 15:34:48\",\"editor\":\"1\",\"id\":\"22\",\"img\":\"/profile/upload/2025/09/19/4DF0CBE089611AD19959AA4ABDC88E2D_20250919153513A002.jpg\",\"imgType\":0,\"introduce\":\"Markdown测试\",\"isTop\":0,\"params\":{},\"status\":0,\"subtitle\":\"Markdown\",\"tags\":\"2,1\",\"title\":\"Markdown测试\",\"type\":0,\"updatetime\":\"2025-09-19 16:27:42\",\"views\":\"0\",\"words\":\"12\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-19 16:27:42',5),(273,'文章管理',2,'com.wisteria.cms.controller.BlogArticleController.edit()','PUT',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"classify\":\"2\",\"columns\":\"1\",\"content\":\"<h1 data-lines=\\\"1\\\" data-sign=\\\"70a03308b97a747d74978d72e483addf\\\" id=\\\"markdown%E6%B5%8B%E8%AF%95eeeee\\\"><a href=\\\"#markdown%E6%B5%8B%E8%AF%95eeeee\\\" class=\\\"anchor\\\"></a>Markdown测试eeeee</h1>\\n\",\"contentMarkdown\":\"# Markdown测试eeeee\",\"createtime\":\"2025-09-19 15:34:48\",\"editor\":\"1\",\"id\":\"22\",\"img\":\"/profile/upload/2025/09/19/4DF0CBE089611AD19959AA4ABDC88E2D_20250919153513A002.jpg\",\"imgType\":0,\"introduce\":\"Markdown测试\",\"isTop\":0,\"params\":{},\"status\":0,\"subtitle\":\"Markdown\",\"tags\":\"2,1\",\"title\":\"Markdown测试\",\"type\":0,\"updatetime\":\"2025-09-19 16:29:02\",\"views\":\"0\",\"words\":\"17\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-19 16:29:02',10),(274,'文章管理',2,'com.wisteria.cms.controller.BlogArticleController.edit()','PUT',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"classify\":\"2\",\"columns\":\"1\",\"content\":\"<h1 data-lines=\\\"1\\\" data-sign=\\\"70a03308b97a747d74978d72e483addf\\\" id=\\\"markdown%E6%B5%8B%E8%AF%95eeeee\\\"><a href=\\\"#markdown%E6%B5%8B%E8%AF%95eeeee\\\" class=\\\"anchor\\\"></a>Markdown测试eeeee</h1>\\n\",\"contentMarkdown\":\"# Markdown测试eeeee\",\"createtime\":\"2025-09-19 15:34:48\",\"editor\":\"1\",\"id\":\"22\",\"img\":\"/profile/upload/2025/09/19/4DF0CBE089611AD19959AA4ABDC88E2D_20250919153513A002.jpg\",\"imgType\":0,\"introduce\":\"Markdown测试\",\"isTop\":0,\"params\":{},\"status\":0,\"subtitle\":\"Markdown\",\"tags\":\"2,1\",\"title\":\"Markdown测试\",\"type\":0,\"updatetime\":\"2025-09-19 16:31:07\",\"views\":\"0\",\"words\":\"17\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-19 16:31:07',4),(275,'文章管理',2,'com.wisteria.cms.controller.BlogArticleController.edit()','PUT',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"classify\":\"2\",\"columns\":\"1\",\"content\":\"<h1 data-lines=\\\"1\\\" data-sign=\\\"70a03308b97a747d74978d72e483addf\\\" id=\\\"markdown%E6%B5%8B%E8%AF%95eeeee\\\"><a href=\\\"#markdown%E6%B5%8B%E8%AF%95eeeee\\\" class=\\\"anchor\\\"></a>Markdown测试eeeee</h1>\\n\",\"contentMarkdown\":\"# Markdown测试eeeee\",\"createtime\":\"2025-09-19 15:34:48\",\"editor\":\"1\",\"id\":\"22\",\"img\":\"/profile/upload/2025/09/19/4DF0CBE089611AD19959AA4ABDC88E2D_20250919153513A002.jpg\",\"imgType\":0,\"introduce\":\"Markdown测试\",\"isTop\":0,\"params\":{},\"status\":0,\"subtitle\":\"Markdown\",\"tags\":\"2,1\",\"title\":\"Markdown测试\",\"type\":0,\"updatetime\":\"2025-09-19 16:31:40\",\"views\":\"0\",\"words\":\"17\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-19 16:31:40',5),(276,'文章管理',2,'com.wisteria.cms.controller.BlogArticleController.edit()','PUT',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"classify\":\"2\",\"columns\":\"1\",\"content\":\"<h1 data-lines=\\\"1\\\" data-sign=\\\"70a03308b97a747d74978d72e483addf\\\" id=\\\"markdown%E6%B5%8B%E8%AF%95eeeee\\\"><a href=\\\"#markdown%E6%B5%8B%E8%AF%95eeeee\\\" class=\\\"anchor\\\"></a>Markdown测试eeeee</h1>\\n\",\"contentMarkdown\":\"# Markdown测试eeeee\",\"createtime\":\"2025-09-19 15:34:48\",\"editor\":\"1\",\"id\":\"22\",\"img\":\"/profile/upload/2025/09/19/4DF0CBE089611AD19959AA4ABDC88E2D_20250919153513A002.jpg\",\"imgType\":0,\"introduce\":\"Markdown测试\",\"isTop\":0,\"params\":{},\"status\":0,\"subtitle\":\"Markdown\",\"tags\":\"\",\"title\":\"Markdown测试\",\"type\":0,\"updatetime\":\"2025-09-19 16:38:05\",\"views\":\"0\",\"words\":\"17\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-19 16:38:05',5),(277,'文章管理',2,'com.wisteria.cms.controller.BlogArticleController.edit()','PUT',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"content\":\"<p data-lines=\\\"1\\\" data-type=\\\"p\\\" data-sign=\\\"1aabac6d068eef6a7bad3fdf50a05cc81\\\">dd</p>\\n\",\"contentMarkdown\":\"dd\",\"createtime\":\"2025-09-19 15:49:20\",\"editor\":\"1\",\"id\":\"23\",\"imgType\":0,\"isTop\":0,\"params\":{},\"status\":0,\"tags\":\"\",\"title\":\"demo\",\"type\":0,\"updatetime\":\"2025-09-19 16:38:33\",\"views\":\"0\",\"words\":\"2\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-19 16:38:33',5),(278,'文章管理',1,'com.wisteria.cms.controller.BlogArticleController.add()','POST',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"content\":\"\",\"contentMarkdown\":\"\",\"createtime\":\"2025-09-19 16:39:15\",\"editor\":\"1\",\"imgType\":0,\"isTop\":0,\"params\":{},\"source\":\"https://element-plus.run/#eyJBcHAudnVlIjoiPHRlbXBsYXRlPlxuICA8ZWwtY2hlY2tib3gtZ3JvdXAgdi1tb2RlbD1cImNoZWNrTGlzdFwiPlxuICAgIDxlbC1jaGVja2JveCBsYWJlbD1cIk9wdGlvbiBBXCIgdmFsdWU9XCJWYWx1ZSBBXCIgLz5cbiAgICA8ZWwtY2hlY2tib3ggbGFiZWw9XCJPcHRpb24gQlwiIHZhbHVlPVwiVmFsdWUgQlwiIC8+XG4gICAgPGVsLWNoZWNrYm94IGxhYmVsPVwiT3B0aW9uIENcIiB2YWx1ZT1cIlZhbHVlIENcIiAvPlxuICAgIDxlbC1jaGVja2JveCBsYWJlbD1cImRpc2FibGVkXCIgdmFsdWU9XCJWYWx1ZSBkaXNhYmxlZFwiIGRpc2FibGVkIC8+XG4gICAgPGVsLWNoZWNrYm94XG4gICAgICBsYWJlbD1cInNlbGVjdGVkIGFuZCBkaXNhYmxlZFwiXG4gICAgICB2YWx1ZT1cIlZhbHVlIHNlbGVjdGVkIGFuZCBkaXNhYmxlZFwiXG4gICAgICBkaXNhYmxlZFxuICAgIC8+XG4gIDwvZWwtY2hlY2tib3gtZ3JvdXA+XG48L3RlbXBsYXRlPlxuXG48c2NyaXB0IGxhbmc9XCJ0c1wiIHNldHVwPlxuaW1wb3J0IHsgcmVmIH0gZnJvbSAndnVlJ1xuXG5jb25zdCBjaGVja0xpc3QgPSByZWYoWyAnVmFsdWUgQSddKVxuPC9zY3JpcHQ+XG4iLCJlbGVtZW50LXBsdXMuanMiOiJpbXBvcnQgRWxlbWVudFBsdXMgZnJvbSAnZWxlbWVudC1wbHVzJ1xuaW1wb3J0IHsgZ2V0Q3VycmVudEluc3RhbmNlIH0gZnJvbSAndnVlJ1xuXG5sZXQgaW5zdGFsbGVkID0gZmFsc2VcbmF3YWl0IGxvYWRTdHlsZSgpXG5cbmV4cG9ydCBmdW5jdGlvbiBzZXR1cEVsZW1lbnRQbHVzKCkge1xuICBpZiAoaW5zdGFsbGVkKSByZXR1cm5cbiAgY29uc3QgaW5zdGFuY2UgPSBnZXRDdXJyZW50SW5zdGFuY2UoKVxuICBpbnN0YW5jZS5hcHBDb250ZXh0LmFwcC51c2UoRWxlbWVudFBsdXMpXG4gIGluc3RhbGxlZCA9IHRydWVcbn1cblxuZXhwb3J0IGZ1bmN0aW9uIGxvYWRTdHlsZSgpIHtcbiAgY29uc3Qgc3R5bGVzID0gWydodHRwczovL2Nkbi5qc2RlbGl2ci5uZXQvbnBtL2VsZW1lbnQtcGx1c0BsYXRlc3QvZGlzdC9pbmRleC5jc3MnLCAnaHR0cHM6Ly9jZG4uanNkZWxpdnIubmV0L25wbS9lbGVtZW50LXBsdXNAbGF0ZXN0L3RoZW1lLWNoYWxrL2RhcmsvY3NzLXZhcnMuY3NzJ10ubWFwKChzdHlsZSkgPT4ge1xuICAgIHJldHVybiBuZXcgUHJvbWlzZSgocmVzb2x2ZSwgcmVqZWN0KSA9PiB7XG4gICAgICBjb25zdCBsaW5rID0gZG9jdW1lbnQuY3JlYXRlRWxlbWVudCgnbGluaycpXG4gICAgICBsaW5rLnJlbCA9ICdzdHlsZXNoZWV0J1xuICAgICAgbGluay5ocmVmID0gc3R5bGVcbiAgICAgIGxpbmsuYWRkRXZlbnRMaXN0ZW5lcignbG9hZCcsIHJlc29sdmUpXG4gICAgICBsaW5rLmFkZEV2ZW50TGlzdGVuZXIoJ2Vycm9yJywgcmVqZWN0KVxuICAgICAgZG9jdW1lbnQ',NULL,1,'\r\n### Error updating database.  Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'source
\' at row 1\r\n### The error may exist in file [E:\\WBLOG\\WBLOG-Server\\wblog-cms\\target\\classes\\mapper\\cms\\BlogArticleMapper.xml]\r\n### The error may involve com.wisteria.cms.mapper.BlogArticleMapper.insertBlogArticle-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into blog_article          ( title,                                       img_type,                                                    content_markdown,             views,             words,             type,             source,             editor,             status,             tags,                                       is_top,             createtime,             updatetime )           values ( ?,                                       ?,                                                    ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,                                       ?,             ?,             ? )\r\n### Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'source
\' at row 1\n; Data truncation: Data too long for column \'source
\' at row 1; nested exception is com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'source
\' at row 1','2025-09-19 16:39:33',136),(279,'文章管理',1,'com.wisteria.cms.controller.BlogArticleController.add()','POST',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"content\":\"\",\"contentMarkdown\":\"\",\"createtime\":\"2025-09-19 16:39:15\",\"editor\":\"1\",\"imgType\":0,\"isTop\":0,\"params\":{},\"source\":\"https://element-plus.run/#eyJBcHAudnVlIjoiPHRlbXBsYXRlPlxuICA8ZWwtY2hlY2tib3gtZ3JvdXAgdi1tb2RlbD1cImNoZWNrTGlzdFwiPlxuICAgIDxlbC1jaGVja2JveCBsYWJlbD1cIk9wdGlvbiBBXCIgdmFsdWU9XCJWYWx1ZSBBXCIgLz5cbiAgICA8ZWwtY2hlY2tib3ggbGFiZWw9XCJPcHRpb24gQlwiIHZhbHVlPVwiVmFsdWUgQlwiIC8+XG4gICAgPGVsLWNoZWNrYm94IGxhYmVsPVwiT3B0aW9uIENcIiB2YWx1ZT1cIlZhbHVlIENcIiAvPlxuICAgIDxlbC1jaGVja2JveCBsYWJlbD1cImRpc2FibGVkXCIgdmFsdWU9XCJWYWx1ZSBkaXNhYmxlZFwiIGRpc2FibGVkIC8+XG4gICAgPGVsLWNoZWNrYm94XG4gICAgICBsYWJlbD1cInNlbGVjdGVkIGFuZCBkaXNhYmxlZFwiXG4gICAgICB2YWx1ZT1cIlZhbHVlIHNlbGVjdGVkIGFuZCBkaXNhYmxlZFwiXG4gICAgICBkaXNhYmxlZFxuICAgIC8+XG4gIDwvZWwtY2hlY2tib3gtZ3JvdXA+XG48L3RlbXBsYXRlPlxuXG48c2NyaXB0IGxhbmc9XCJ0c1wiIHNldHVwPlxuaW1wb3J0IHsgcmVmIH0gZnJvbSAndnVlJ1xuXG5jb25zdCBjaGVja0xpc3QgPSByZWYoWyAnVmFsdWUgQSddKVxuPC9zY3JpcHQ+XG4iLCJlbGVtZW50LXBsdXMuanMiOiJpbXBvcnQgRWxlbWVudFBsdXMgZnJvbSAnZWxlbWVudC1wbHVzJ1xuaW1wb3J0IHsgZ2V0Q3VycmVudEluc3RhbmNlIH0gZnJvbSAndnVlJ1xuXG5sZXQgaW5zdGFsbGVkID0gZmFsc2VcbmF3YWl0IGxvYWRTdHlsZSgpXG5cbmV4cG9ydCBmdW5jdGlvbiBzZXR1cEVsZW1lbnRQbHVzKCkge1xuICBpZiAoaW5zdGFsbGVkKSByZXR1cm5cbiAgY29uc3QgaW5zdGFuY2UgPSBnZXRDdXJyZW50SW5zdGFuY2UoKVxuICBpbnN0YW5jZS5hcHBDb250ZXh0LmFwcC51c2UoRWxlbWVudFBsdXMpXG4gIGluc3RhbGxlZCA9IHRydWVcbn1cblxuZXhwb3J0IGZ1bmN0aW9uIGxvYWRTdHlsZSgpIHtcbiAgY29uc3Qgc3R5bGVzID0gWydodHRwczovL2Nkbi5qc2RlbGl2ci5uZXQvbnBtL2VsZW1lbnQtcGx1c0BsYXRlc3QvZGlzdC9pbmRleC5jc3MnLCAnaHR0cHM6Ly9jZG4uanNkZWxpdnIubmV0L25wbS9lbGVtZW50LXBsdXNAbGF0ZXN0L3RoZW1lLWNoYWxrL2RhcmsvY3NzLXZhcnMuY3NzJ10ubWFwKChzdHlsZSkgPT4ge1xuICAgIHJldHVybiBuZXcgUHJvbWlzZSgocmVzb2x2ZSwgcmVqZWN0KSA9PiB7XG4gICAgICBjb25zdCBsaW5rID0gZG9jdW1lbnQuY3JlYXRlRWxlbWVudCgnbGluaycpXG4gICAgICBsaW5rLnJlbCA9ICdzdHlsZXNoZWV0J1xuICAgICAgbGluay5ocmVmID0gc3R5bGVcbiAgICAgIGxpbmsuYWRkRXZlbnRMaXN0ZW5lcignbG9hZCcsIHJlc29sdmUpXG4gICAgICBsaW5rLmFkZEV2ZW50TGlzdGVuZXIoJ2Vycm9yJywgcmVqZWN0KVxuICAgICAgZG9jdW1lbnQ',NULL,1,'\r\n### Error updating database.  Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'source
\' at row 1\r\n### The error may exist in file [E:\\WBLOG\\WBLOG-Server\\wblog-cms\\target\\classes\\mapper\\cms\\BlogArticleMapper.xml]\r\n### The error may involve com.wisteria.cms.mapper.BlogArticleMapper.insertBlogArticle-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into blog_article          ( title,                                       img_type,                                                    content_markdown,             views,             words,             type,             source,             editor,             status,             tags,                                       is_top,             createtime,             updatetime )           values ( ?,                                       ?,                                                    ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,                                       ?,             ?,             ? )\r\n### Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'source
\' at row 1\n; Data truncation: Data too long for column \'source
\' at row 1; nested exception is com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'source
\' at row 1','2025-09-19 16:39:50',3),(280,'文章管理',1,'com.wisteria.cms.controller.BlogArticleController.add()','POST',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"content\":\"\",\"contentMarkdown\":\"\",\"createtime\":\"2025-09-19 16:39:15\",\"editor\":\"1\",\"id\":\"24\",\"imgType\":0,\"isTop\":0,\"params\":{},\"source\":\"https://element-plus.ru\",\"status\":1,\"tags\":\"\",\"title\":\"deo\",\"type\":1,\"updatetime\":\"2025-09-19 16:39:15\",\"views\":\"0\",\"words\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-19 16:40:20',5),(281,'文章管理',2,'com.wisteria.cms.controller.BlogArticleController.edit()','PUT',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"classify\":\"2\",\"columns\":\"1\",\"content\":\"<h1 data-lines=\\\"1\\\" data-sign=\\\"70a03308b97a747d74978d72e483addf\\\" id=\\\"markdown%E6%B5%8B%E8%AF%95eeeee\\\"><a href=\\\"#markdown%E6%B5%8B%E8%AF%95eeeee\\\" class=\\\"anchor\\\"></a>Markdown测试eeeee</h1>\\n\",\"contentMarkdown\":\"# Markdown测试eeeee\",\"createtime\":\"2025-09-19 15:34:48\",\"editor\":\"1\",\"id\":\"22\",\"img\":\"/profile/upload/2025/09/19/4DF0CBE089611AD19959AA4ABDC88E2D_20250919153513A002.jpg\",\"imgType\":0,\"introduce\":\"Markdown测试\",\"isTop\":0,\"params\":{},\"status\":0,\"subtitle\":\"Markdown\",\"tags\":\"1\",\"title\":\"Markdown测试\",\"type\":0,\"updatetime\":\"2025-09-19 16:42:41\",\"views\":\"0\",\"words\":\"17\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-19 16:42:41',6),(282,'文章管理',2,'com.wisteria.cms.controller.BlogArticleController.edit()','PUT',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"classify\":\"2\",\"columns\":\"1\",\"content\":\"<h1 data-lines=\\\"1\\\" data-sign=\\\"70a03308b97a747d74978d72e483addf\\\" id=\\\"markdown%E6%B5%8B%E8%AF%95eeeee\\\"><a href=\\\"#markdown%E6%B5%8B%E8%AF%95eeeee\\\" class=\\\"anchor\\\"></a>Markdown测试eeeee</h1>\\n\",\"contentMarkdown\":\"# Markdown测试eeeee\",\"createtime\":\"2025-09-19 15:34:48\",\"editor\":\"1\",\"id\":\"22\",\"img\":\"/profile/upload/2025/09/19/4DF0CBE089611AD19959AA4ABDC88E2D_20250919153513A002.jpg\",\"imgType\":0,\"introduce\":\"Markdown测试\",\"isTop\":0,\"params\":{},\"status\":0,\"subtitle\":\"Markdown\",\"tags\":\"1,2\",\"title\":\"Markdown测试\",\"type\":0,\"updatetime\":\"2025-09-19 16:42:45\",\"views\":\"0\",\"words\":\"17\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-19 16:42:45',5),(283,'文章管理',2,'com.wisteria.cms.controller.BlogArticleController.edit()','PUT',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"content\":\"<p data-lines=\\\"1\\\" data-type=\\\"p\\\" data-sign=\\\"1aabac6d068eef6a7bad3fdf50a05cc81\\\">dd</p>\\n\",\"contentMarkdown\":\"dd\",\"createtime\":\"2025-09-19 15:49:20\",\"editor\":\"1\",\"id\":\"23\",\"imgType\":0,\"isTop\":0,\"params\":{},\"status\":0,\"tags\":\"1,2\",\"title\":\"demo\",\"type\":0,\"updatetime\":\"2025-09-19 16:42:50\",\"views\":\"0\",\"words\":\"2\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-19 16:42:50',5),(284,'文章管理',2,'com.wisteria.cms.controller.BlogArticleController.edit()','PUT',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"content\":\"<p data-lines=\\\"1\\\" data-type=\\\"p\\\" data-sign=\\\"1aabac6d068eef6a7bad3fdf50a05cc81\\\">dd</p>\\n\",\"contentMarkdown\":\"dd\",\"createtime\":\"2025-09-19 15:49:20\",\"editor\":\"1\",\"id\":\"23\",\"imgType\":0,\"isTop\":0,\"params\":{},\"status\":0,\"tags\":\"1,2\",\"title\":\"demo\",\"type\":0,\"updatetime\":\"2025-09-19 16:42:54\",\"views\":\"0\",\"words\":\"2\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-19 16:42:54',4),(285,'文章管理',2,'com.wisteria.cms.controller.BlogArticleController.edit()','PUT',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"classify\":\"2\",\"columns\":\"1\",\"content\":\"<h1 data-lines=\\\"1\\\" data-sign=\\\"70a03308b97a747d74978d72e483addf\\\" id=\\\"markdown%E6%B5%8B%E8%AF%95eeeee\\\"><a href=\\\"#markdown%E6%B5%8B%E8%AF%95eeeee\\\" class=\\\"anchor\\\"></a>Markdown测试eeeee</h1>\\n\",\"contentMarkdown\":\"# Markdown测试eeeee\",\"createtime\":\"2025-09-19 15:34:48\",\"editor\":\"1\",\"id\":\"22\",\"img\":\"/profile/upload/2025/09/19/4DF0CBE089611AD19959AA4ABDC88E2D_20250919153513A002.jpg\",\"imgType\":0,\"introduce\":\"Markdown测试\",\"isTop\":0,\"params\":{},\"status\":0,\"subtitle\":\"Markdown\",\"tags\":\"1,2\",\"title\":\"Markdown测试\",\"type\":0,\"updatetime\":\"2025-09-19 16:48:45\",\"views\":\"0\",\"words\":\"17\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-19 16:48:46',5),(286,'文章管理',2,'com.wisteria.cms.controller.BlogArticleController.edit()','PUT',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"classify\":\"2\",\"columns\":\"1\",\"content\":\"<h1 data-lines=\\\"1\\\" data-sign=\\\"70a03308b97a747d74978d72e483addf\\\" id=\\\"markdown%E6%B5%8B%E8%AF%95eeeee\\\"><a href=\\\"#markdown%E6%B5%8B%E8%AF%95eeeee\\\" class=\\\"anchor\\\"></a>Markdown测试eeeee</h1>\\n\",\"contentMarkdown\":\"# Markdown测试eeeee\",\"createtime\":\"2025-09-19 15:34:48\",\"editor\":\"1\",\"id\":\"22\",\"img\":\"/profile/upload/2025/09/19/4DF0CBE089611AD19959AA4ABDC88E2D_20250919153513A002.jpg\",\"imgType\":0,\"introduce\":\"Markdown测试\",\"isTop\":0,\"params\":{},\"status\":0,\"subtitle\":\"Markdown\",\"tags\":\"2,1\",\"title\":\"Markdown测试\",\"type\":0,\"updatetime\":\"2025-09-19 17:00:31\",\"views\":\"0\",\"words\":\"17\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-19 17:00:31',5),(287,'文章管理',2,'com.wisteria.cms.controller.BlogArticleController.edit()','PUT',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"classify\":\"2\",\"columns\":\"1\",\"content\":\"<h1 data-lines=\\\"1\\\" data-sign=\\\"70a03308b97a747d74978d72e483addf\\\" id=\\\"markdown%E6%B5%8B%E8%AF%95eeeee\\\"><a href=\\\"#markdown%E6%B5%8B%E8%AF%95eeeee\\\" class=\\\"anchor\\\"></a>Markdown测试eeeee</h1>\\n\",\"contentMarkdown\":\"# Markdown测试eeeee\",\"createtime\":\"2025-09-19 15:34:48\",\"editor\":\"1\",\"id\":\"22\",\"img\":\"/profile/upload/2025/09/19/4DF0CBE089611AD19959AA4ABDC88E2D_20250919153513A002.jpg\",\"imgType\":0,\"introduce\":\"Markdown测试\",\"isTop\":0,\"params\":{},\"status\":0,\"subtitle\":\"Markdown\",\"tags\":\"1,2\",\"title\":\"Markdown测试\",\"type\":0,\"updatetime\":\"2025-09-19 17:05:10\",\"views\":\"0\",\"words\":\"17\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-19 17:05:10',4),(288,'文章管理',2,'com.wisteria.cms.controller.BlogArticleController.edit()','PUT',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"classify\":\"2\",\"columns\":\"1\",\"content\":\"<h1 data-lines=\\\"1\\\" data-sign=\\\"70a03308b97a747d74978d72e483addf\\\" id=\\\"markdown%E6%B5%8B%E8%AF%95eeeee\\\"><a href=\\\"#markdown%E6%B5%8B%E8%AF%95eeeee\\\" class=\\\"anchor\\\"></a>Markdown测试eeeee</h1>\\n\",\"contentMarkdown\":\"# Markdown测试eeeee\",\"createtime\":\"2025-09-19 15:34:48\",\"editor\":\"1\",\"id\":\"22\",\"img\":\"/profile/upload/2025/09/19/4DF0CBE089611AD19959AA4ABDC88E2D_20250919153513A002.jpg\",\"imgType\":0,\"introduce\":\"Markdown测试\",\"isTop\":0,\"params\":{},\"status\":0,\"subtitle\":\"Markdown\",\"tags\":\"2,1\",\"title\":\"Markdown测试\",\"type\":0,\"updatetime\":\"2025-09-19 17:11:11\",\"views\":\"0\",\"words\":\"17\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-19 17:11:11',4),(289,'文章管理',2,'com.wisteria.cms.controller.BlogArticleController.edit()','PUT',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"classify\":\"2\",\"columns\":\"1\",\"content\":\"<h1 data-lines=\\\"1\\\" data-sign=\\\"70a03308b97a747d74978d72e483addf\\\" id=\\\"markdown%E6%B5%8B%E8%AF%95eeeee\\\"><a href=\\\"#markdown%E6%B5%8B%E8%AF%95eeeee\\\" class=\\\"anchor\\\"></a>Markdown测试eeeee</h1>\\n\",\"contentMarkdown\":\"# Markdown测试eeeee\",\"createtime\":\"2025-09-19 15:34:48\",\"editor\":\"1\",\"id\":\"22\",\"img\":\"/profile/upload/2025/09/19/4DF0CBE089611AD19959AA4ABDC88E2D_20250919153513A002.jpg\",\"imgType\":0,\"introduce\":\"Markdown测试\",\"isTop\":0,\"params\":{},\"status\":0,\"subtitle\":\"Markdown\",\"tags\":\"2,1\",\"title\":\"Markdown测试\",\"type\":0,\"updatetime\":\"2025-09-19 17:26:55\",\"views\":\"0\",\"words\":\"17\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-19 17:26:55',5),(290,'文章管理',3,'com.wisteria.cms.controller.BlogArticleController.remove()','DELETE',1,'admin','研发部门','/cms/blogArticle/22','127.0.0.1','内网IP','[\"22\"]','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-20 20:12:24',14),(291,'文章管理',3,'com.wisteria.cms.controller.BlogArticleController.remove()','DELETE',1,'admin','研发部门','/cms/blogArticle/23','127.0.0.1','内网IP','[\"23\"]','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-20 20:12:26',7),(292,'文章管理',3,'com.wisteria.cms.controller.BlogArticleController.remove()','DELETE',1,'admin','研发部门','/cms/blogArticle/24','127.0.0.1','内网IP','[\"24\"]','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-20 20:12:28',6),(293,'文章管理',1,'com.wisteria.cms.controller.BlogArticleController.add()','POST',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"classify\":\"1\",\"columns\":\"1\",\"content\":\"<h1 data-lines=\\\"1\\\" data-sign=\\\"97e7b71d69dc1069530f9c86f3af0d90\\\" id=\\\"demo\\\"><a href=\\\"#demo\\\" class=\\\"anchor\\\"></a>demo</h1>\\n\",\"contentMarkdown\":\"#demo\",\"createtime\":\"2025-09-20 20:12:29\",\"editor\":\"1\",\"id\":\"25\",\"imgType\":0,\"isTop\":0,\"params\":{},\"status\":0,\"tags\":\"1,2\",\"title\":\"Markdown测试\",\"type\":0,\"updatetime\":\"2025-09-20 20:12:29\",\"views\":\"0\",\"words\":\"5\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-20 20:12:47',20),(294,'文章管理',3,'com.wisteria.cms.controller.BlogArticleController.remove()','DELETE',1,'admin','研发部门','/cms/blogArticle/25','127.0.0.1','内网IP','[\"25\"]','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-20 20:50:31',6),(295,'文章管理',1,'com.wisteria.cms.controller.BlogArticleController.add()','POST',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"classify\":\"1\",\"columns\":\"1\",\"contentMarkdown\":\"#111\",\"createtime\":\"2025-09-20 20:50:32\",\"editor\":\"1\",\"id\":\"26\",\"img\":\"/profile/upload/2025/09/20/4F47BDA4C1C14641789CB612D442AF9B_20250920205045A001.jpg\",\"imgType\":0,\"introduce\":\"222\",\"isTop\":0,\"params\":{},\"status\":0,\"subtitle\":\"111\",\"tags\":\"1,2\",\"title\":\"测试\",\"type\":0,\"updatetime\":\"2025-09-20 20:50:32\",\"views\":\"0\",\"words\":\"4\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-20 20:50:57',6),(296,'文章管理',3,'com.wisteria.cms.controller.BlogArticleController.remove()','DELETE',1,'admin','研发部门','/cms/blogArticle/26','127.0.0.1','内网IP','[\"26\"]','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-20 21:03:19',4),(297,'文章管理',1,'com.wisteria.cms.controller.BlogArticleController.add()','POST',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"classify\":\"1\",\"columns\":\"1\",\"content\":\"<h1 data-lines=\\\"1\\\" data-sign=\\\"3258d42511cf15cb85a67b1fdd7c8644\\\" id=\\\"markdown%E6%B5%8B%E8%AF%95\\\"><a href=\\\"#markdown%E6%B5%8B%E8%AF%95\\\" class=\\\"anchor\\\"></a>Markdown测试</h1>\\n\",\"contentMarkdown\":\"#Markdown测试\",\"createtime\":\"2025-09-20 21:03:23\",\"editor\":\"1\",\"id\":\"27\",\"imgType\":0,\"isTop\":0,\"params\":{},\"status\":0,\"tags\":\"1,2\",\"title\":\"Markdown测试\",\"type\":0,\"updatetime\":\"2025-09-20 21:03:23\",\"views\":\"0\",\"words\":\"11\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-20 21:03:52',7),(298,'文章管理',3,'com.wisteria.cms.controller.BlogArticleController.remove()','DELETE',1,'admin','研发部门','/cms/blogArticle/27','127.0.0.1','内网IP','[\"27\"]','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-20 21:10:21',5),(299,'文章管理',1,'com.wisteria.cms.controller.BlogArticleController.add()','POST',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"classify\":\"1\",\"columns\":\"1\",\"content\":\"<h1 data-lines=\\\"1\\\" data-sign=\\\"d258326af1c895aec870f178dc3c6aba\\\" id=\\\"markdown%E6%B5%8B%E8%AF%95%E6%96%87%E7%AB%A0\\\"><a href=\\\"#markdown%E6%B5%8B%E8%AF%95%E6%96%87%E7%AB%A0\\\" class=\\\"anchor\\\"></a>Markdown测试文章</h1>\\n\",\"createtime\":\"2025-09-20 21:10:22\",\"editor\":\"1\",\"id\":\"28\",\"img\":\"/profile/upload/2025/09/20/4F47BDA4C1C14641789CB612D442AF9B_20250920211043A002.jpg\",\"imgType\":0,\"introduce\":\"这是Markdown测试文章\",\"isTop\":0,\"params\":{},\"status\":0,\"subtitle\":\"Markdown测试文章\",\"tags\":\"1,2\",\"title\":\"Markdown测试\",\"type\":0,\"updatetime\":\"2025-09-20 21:10:22\",\"views\":\"0\",\"words\":\"13\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-20 21:10:55',4),(300,'文章管理',1,'com.wisteria.cms.controller.BlogArticleController.add()','POST',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"classify\":\"1\",\"columns\":\"1\",\"content\":\"<p>富文本测试</p>\",\"createtime\":\"2025-09-20 21:11:35\",\"editor\":\"0\",\"id\":\"29\",\"img\":\"/profile/upload/2025/09/20/8cc3bbb8473f1870cd0ccafd2c9a1986331850542_20250920211156A003.png\",\"imgType\":0,\"introduce\":\"这是一篇富文本测试文章\",\"isTop\":1,\"params\":{},\"status\":1,\"subtitle\":\"富文本测试文章\",\"tags\":\"2\",\"title\":\"富文本测试\",\"type\":0,\"updatetime\":\"2025-09-20 21:11:35\",\"views\":\"0\",\"words\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-20 21:12:09',6),(301,'文章管理',2,'com.wisteria.cms.controller.BlogArticleController.edit()','PUT',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"classify\":\"1\",\"columns\":\"1\",\"content\":\"<h1 data-lines=\\\"1\\\" data-sign=\\\"d258326af1c895aec870f178dc3c6aba\\\" id=\\\"markdown%E6%B5%8B%E8%AF%95%E6%96%87%E7%AB%A0\\\"><a href=\\\"#markdown%E6%B5%8B%E8%AF%95%E6%96%87%E7%AB%A0\\\" class=\\\"anchor\\\"></a>Markdown测试文章</h1>\\n\",\"createtime\":\"2025-09-20 21:10:22\",\"editor\":\"1\",\"id\":\"28\",\"img\":\"/profile/upload/2025/09/20/4F47BDA4C1C14641789CB612D442AF9B_20250920211043A002.jpg\",\"imgType\":0,\"introduce\":\"这是Markdown测试文章\",\"isTop\":0,\"params\":{},\"status\":0,\"subtitle\":\"Markdown测试文章\",\"tags\":\"1\",\"title\":\"Markdown测试\",\"type\":0,\"updatetime\":\"2025-09-20 21:10:22\",\"views\":\"0\",\"words\":\"13\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-20 21:13:53',5),(302,'文章管理',2,'com.wisteria.cms.controller.BlogArticleController.edit()','PUT',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"classify\":\"1\",\"columns\":\"1\",\"content\":\"<p>富文本测试</p>\",\"createtime\":\"2025-09-20 21:11:35\",\"editor\":\"0\",\"id\":\"29\",\"img\":\"/profile/upload/2025/09/20/8cc3bbb8473f1870cd0ccafd2c9a1986331850542_20250920211156A003.png\",\"imgType\":0,\"introduce\":\"这是一篇富文本测试文章\",\"isTop\":1,\"params\":{},\"status\":1,\"subtitle\":\"富文本测试文章\",\"tags\":\"\",\"title\":\"富文本测试\",\"type\":0,\"updatetime\":\"2025-09-20 21:11:35\",\"views\":\"0\",\"words\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-20 21:20:28',6),(303,'文章管理',1,'com.wisteria.cms.controller.BlogArticleController.add()','POST',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"classify\":\"1\",\"columns\":\"1\",\"content\":\"<p data-lines=\\\"1\\\" data-type=\\\"p\\\" data-sign=\\\"71973d8eae5bcff5983c484701468fbd1\\\">省赛</p>\\n\",\"createtime\":\"2025-09-20 21:23:13\",\"editor\":\"1\",\"id\":\"30\",\"img\":\"/profile/upload/2025/09/20/{e84fb869-5751-a948-9ed0-5106137a7e06}_20250920212325A004.jpg\",\"imgType\":0,\"introduce\":\"丹东\",\"isTop\":0,\"params\":{},\"status\":0,\"subtitle\":\"丹东\",\"tags\":\"1,2\",\"title\":\"丹东\",\"type\":0,\"updatetime\":\"2025-09-20 21:23:13\",\"views\":\"0\",\"words\":\"2\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-20 21:23:35',5),(304,'文章管理',2,'com.wisteria.cms.controller.BlogArticleController.edit()','PUT',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"classify\":\"1\",\"columns\":\"1\",\"content\":\"<p>富文本测试</p>\",\"createtime\":\"2025-09-20 21:11:35\",\"editor\":\"0\",\"id\":\"29\",\"img\":\"/profile/upload/2025/09/20/8cc3bbb8473f1870cd0ccafd2c9a1986331850542_20250920211156A003.png\",\"imgType\":0,\"introduce\":\"这是一篇富文本测试文章\",\"isTop\":1,\"params\":{},\"status\":1,\"subtitle\":\"富文本测试文章\",\"tags\":\"\",\"title\":\"富文本测试\",\"type\":0,\"updatetime\":\"2025-09-20 21:11:35\",\"views\":\"0\",\"words\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-20 21:39:24',2),(305,'文章管理',2,'com.wisteria.cms.controller.BlogArticleController.edit()','PUT',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"classify\":\"1\",\"columns\":\"1\",\"content\":\"<p data-lines=\\\"1\\\" data-type=\\\"p\\\" data-sign=\\\"71973d8eae5bcff5983c484701468fbd1\\\">省赛</p>\\n\",\"createtime\":\"2025-09-20 21:23:13\",\"editor\":\"1\",\"id\":\"30\",\"img\":\"/profile/upload/2025/09/20/{e84fb869-5751-a948-9ed0-5106137a7e06}_20250920212325A004.jpg\",\"imgType\":0,\"introduce\":\"丹东\",\"isTop\":0,\"params\":{},\"status\":0,\"subtitle\":\"丹东\",\"tags\":\"1,2\",\"title\":\"丹东\",\"type\":0,\"updatetime\":\"2025-09-20 21:23:13\",\"views\":\"0\",\"words\":\"2\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-20 21:46:09',4),(306,'文章管理',1,'com.wisteria.cms.controller.BlogArticleController.add()','POST',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"classify\":\"1\",\"columns\":\"1\",\"createtime\":\"2025-09-20 21:52:37\",\"editor\":\"1\",\"id\":\"31\",\"img\":\"/profile/upload/2025/09/20/15359500093244100_a700x398_20250920215307A006.jpg\",\"imgType\":0,\"introduce\":\"这是一篇转载测试文章\",\"isTop\":1,\"params\":{},\"source\":\"https://rad.huice.com/zh-CN/\",\"status\":1,\"subtitle\":\"转载测试文章\",\"tags\":\"2\",\"title\":\"转载测试\",\"type\":1,\"updatetime\":\"2025-09-20 21:52:37\",\"views\":\"0\",\"words\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-20 21:53:26',5),(307,'文章管理',1,'com.wisteria.cms.controller.BlogArticleController.add()','POST',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"classify\":\"1\",\"columns\":\"1\",\"content\":\"<h1 data-lines=\\\"1\\\" data-sign=\\\"39f9c773efc36184df3e2f9711ad8a89\\\" id=\\\"%E7%9C%81%E8%B5%9B\\\"><a href=\\\"#%E7%9C%81%E8%B5%9B\\\" class=\\\"anchor\\\"></a>省赛</h1>\\n\",\"createtime\":\"2025-09-20 22:15:41\",\"editor\":\"1\",\"id\":\"32\",\"img\":\"/profile/upload/2025/09/20/三体_20250920221554A007.jpg\",\"imgType\":0,\"introduce\":\"省赛\",\"isTop\":1,\"params\":{},\"status\":0,\"subtitle\":\"省赛\",\"tags\":\"1,2\",\"title\":\"省赛\",\"type\":0,\"updatetime\":\"2025-09-20 22:15:41\",\"views\":\"0\",\"words\":\"3\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-20 22:16:10',4),(308,'文章管理',1,'com.wisteria.cms.controller.BlogArticleController.add()','POST',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"classify\":\"1\",\"columns\":\"1\",\"content\":\"<h1 data-lines=\\\"1\\\" data-sign=\\\"ebd9670d43f19fee74c9c7cde35df735\\\" id=\\\"%E5%8D%8E%E9%A3%8E%E5%A4%8F%E9%9F%B5\\\"><a href=\\\"#%E5%8D%8E%E9%A3%8E%E5%A4%8F%E9%9F%B5\\\" class=\\\"anchor\\\"></a>华风夏韵</h1>\\n<ul class=\\\"cherry-list__default\\\" data-sign=\\\"cfa83b1b713b95c1e593b934aaf1ac42\\\" data-lines=\\\"3\\\"><li><p>Item 1</p><ul class=\\\"cherry-list__default\\\"><li><p>Item 1.1</p></li></ul></li><li><p>Item 2</p></li></ul><p data-lines=\\\"2\\\" data-type=\\\"br\\\" data-sign=\\\"br2\\\">&nbsp;</p><p data-lines=\\\"1\\\" data-type=\\\"p\\\" data-sign=\\\"9abcb60bcf6bf5c265928acf8bfc64581\\\">PieChart</p><figure data-sign=\\\"34986c124f891c26e1d145a1df418c77\\\" data-type=\\\"mermaid\\\" data-lines=\\\"8\\\"><svg xmlns:xlink=\\\"http://www.w3.org/1999/xlink\\\" xmlns=\\\"http://www.w3.org/2000/svg\\\" viewBox=\\\"0 0 1024 450\\\" aria-labelledby=\\\"chart-title-mermaid-34986c124f891c26e1d145a1df418c77-1758378126804 chart-desc-mermaid-34986c124f891c26e1d145a1df418c77-1758378126804\\\" role=\\\"img\\\" style=\\\"max-width: 100%; height: auto; font-family: sans-serif;\\\" width=\\\"1024\\\" id=\\\"mermaid-34986c124f891c26e1d145a1df418c77-1758378126804\\\"><title id=\\\"chart-title-mermaid-34986c124f891c26e1d145a1df418c77-1758378126804\\\">饼图</title><desc id=\\\"chart-desc-mermaid-34986c124f891c26e1d145a1df418c77-1758378126804\\\"/><style>#mermaid-34986c124f891c26e1d145a1df418c77-1758378126804 {font-family:sans-serif;font-size:16px;fill:#333;}#mermaid-34986c124f891c26e1d145a1df418c77-1758378126804 .error-icon{fill:#552222;}#mermaid-34986c124f891c26e1d145a1df418c77-1758378126804 .error-text{fill:#552222;stroke:#552222;}#mermaid-34986c124f891c26e1d145a1df418c77-1758378126804 .edge-thickness-normal{stroke-width:2px;}#mermaid-34986c124f891c26e1d145a1df418c77-1758378126804 .edge-thickness-thick{stroke-width:3.5px;}#mermaid-34986c124f891c26e1d145a1df418c77-1758378126804 .edge-pattern-solid{stroke-dasharray:0;}#mermaid-34986c124f891c26e1d145a1df418c77-1758378126804 .edge-pattern-dashed{stroke-dasharray:3;}#mermaid-34986c124f891c26e','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-20 22:22:27',7),(309,'文章管理',1,'com.wisteria.cms.controller.BlogArticleController.add()','POST',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"classify\":\"1\",\"columns\":\"1\",\"content\":\"<h1 data-lines=\\\"1\\\" data-sign=\\\"93afce9bb8d4aa4e3dc0f06af0f74d17\\\" id=\\\"%E5%8D%8E%E9%A3%8E%E5%A4%8F%E9%9F%B5%EF%BC%8C%E6%B4%9B%E6%B0%B4%E5%A4%A9%E4%BE%9D%EF%BC%81\\\"><a href=\\\"#%E5%8D%8E%E9%A3%8E%E5%A4%8F%E9%9F%B5%EF%BC%8C%E6%B4%9B%E6%B0%B4%E5%A4%A9%E4%BE%9D%EF%BC%81\\\" class=\\\"anchor\\\"></a>华风夏韵，洛水天依！</h1><h2 data-lines=\\\"1\\\" data-sign=\\\"3f9ab8c5caa838b195b91cca8d1f94ba\\\" id=\\\"%E8%98%B8%E4%BB%A5%E6%B8%85%E5%A2%A8%EF%BC%8C%E4%B9%A6%E6%88%91%E5%BC%A6%E6%AD%8C\\\"><a href=\\\"#%E8%98%B8%E4%BB%A5%E6%B8%85%E5%A2%A8%EF%BC%8C%E4%B9%A6%E6%88%91%E5%BC%A6%E6%AD%8C\\\" class=\\\"anchor\\\"></a>蘸以清墨，书我弦歌</h2><p data-lines=\\\"1\\\" data-type=\\\"p\\\" data-sign=\\\"6659c282b35ed3f272744bdecc02df3c1\\\">废物范围非生物</p>\\n\",\"createtime\":\"2025-09-20 22:28:12\",\"editor\":\"1\",\"id\":\"34\",\"img\":\"/profile/upload/2025/09/20/肥城市实验中学logo_20250920222851A010.png\",\"imgType\":0,\"introduce\":\"我得问问\",\"isTop\":0,\"params\":{},\"status\":0,\"subtitle\":\"我的得到\",\"tags\":\"1,2\",\"title\":\"我都完成_(:з」∠)_我得去\",\"type\":0,\"updatetime\":\"2025-09-20 22:28:12\",\"views\":\"0\",\"words\":\"29\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-20 22:28:59',5),(310,'文章管理',3,'com.wisteria.cms.controller.BlogArticleController.remove()','DELETE',1,'admin','研发部门','/cms/blogArticle/34,33,32,31,30,28','127.0.0.1','内网IP','[\"34\",\"33\",\"32\",\"31\",\"30\",\"28\"]','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-20 22:33:42',5),(311,'文章管理',1,'com.wisteria.cms.controller.BlogArticleController.add()','POST',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"classify\":\"1\",\"columns\":\"1\",\"content\":\"<h1 data-lines=\\\"1\\\" data-sign=\\\"1d574cfb06a207293faa22a48b70be3e\\\" id=\\\"%E6%B5%8B%E8%AF%95\\\"><a href=\\\"#%E6%B5%8B%E8%AF%95\\\" class=\\\"anchor\\\"></a>测试</h1><h2 data-lines=\\\"1\\\" data-sign=\\\"cabff00885f9b8f833678b67cfe64047\\\" id=\\\"%E6%B5%8B%E8%AF%95-3\\\"><a href=\\\"#%E6%B5%8B%E8%AF%95-3\\\" class=\\\"anchor\\\"></a>测试</h2><p data-lines=\\\"1\\\" data-type=\\\"p\\\" data-sign=\\\"27733f280d6e7e6caaa7740baf660b161\\\"><a href=\\\"/dev-api/profile/upload/2025/09/20/%E8%82%A5%E5%9F%8E%E5%B8%82%E5%AE%9E%E9%AA%8C%E4%B8%AD%E5%AD%A6logo_20250920223910A012.png\\\">undefined</a></p>\\n\",\"createtime\":\"2025-09-20 22:38:48\",\"editor\":\"1\",\"id\":\"35\",\"img\":\"/profile/upload/2025/09/20/三体_20250920223858A011.jpg\",\"imgType\":0,\"introduce\":\"测试\",\"isTop\":0,\"params\":{},\"status\":0,\"subtitle\":\"测试\",\"tags\":\"2\",\"title\":\"测试\",\"type\":0,\"updatetime\":\"2025-09-20 22:38:48\",\"views\":\"0\",\"words\":\"6\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-20 22:39:23',4),(312,'文章管理',2,'com.wisteria.cms.controller.BlogArticleController.edit()','PUT',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"classify\":\"1\",\"columns\":\"1\",\"content\":\"<blockquote data-lines=\\\"3\\\" data-sign=\\\"2a8ae26a0ecdd61b2983c3ca126870a4_3\\\"><h1 id=\\\"%E6%B5%8B%E8%AF%95\\\" data-sign=\\\"1d574cfb06a207293faa22a48b70be3e\\\" data-lines=\\\"1\\\"><a class=\\\"anchor\\\" href=\\\"#%E6%B5%8B%E8%AF%95\\\"></a>测试</h1><h2 id=\\\"%E6%B5%8B%E8%AF%95-3\\\" data-sign=\\\"cabff00885f9b8f833678b67cfe64047\\\" data-lines=\\\"1\\\"><a class=\\\"anchor\\\" href=\\\"#%E6%B5%8B%E8%AF%95-3\\\"></a>测试</h2><br><a href=\\\"/dev-api/profile/upload/2025/09/20/76_370983200509017412_42_20250920224635A013.pdf\\\">undefined</a><br><a href=\\\"http://url.com\\\">超链接</a> <br><span style=\\\"font-size:32px;line-height:1em;\\\">字号</span></blockquote>\\n\",\"createtime\":\"2025-09-20 22:38:48\",\"editor\":\"1\",\"id\":\"35\",\"img\":\"/profile/upload/2025/09/20/三体_20250920223858A011.jpg\",\"imgType\":0,\"introduce\":\"测试\",\"isTop\":0,\"params\":{},\"status\":0,\"subtitle\":\"测试\",\"tags\":\"2\",\"title\":\"测试\",\"type\":0,\"updatetime\":\"2025-09-20 22:38:48\",\"views\":\"0\",\"words\":\"291\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-20 22:47:12',8),(313,'文章管理',3,'com.wisteria.cms.controller.BlogArticleController.remove()','DELETE',1,'admin','研发部门','/cms/blogArticle/35','127.0.0.1','内网IP','[\"35\"]','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-20 22:48:35',4),(314,'文章管理',1,'com.wisteria.cms.controller.BlogArticleController.add()','POST',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"classify\":\"1\",\"columns\":\"1\",\"content\":\"<h1 data-lines=\\\"1\\\" data-sign=\\\"cdab48d3895a7c8ed6c5888c73c8cbbd\\\" id=\\\"%E4%B8%B9%E4%B8%9C\\\"><a href=\\\"#%E4%B8%B9%E4%B8%9C\\\" class=\\\"anchor\\\"></a>丹东</h1>\\n\",\"createtime\":\"2025-09-20 22:48:46\",\"editor\":\"1\",\"id\":\"36\",\"img\":\"/profile/upload/2025/09/20/49EABBA2EC35D7E0E53DF0A513603D34_20250920224901A014.jpg\",\"imgType\":0,\"introduce\":\"丹东\",\"isTop\":0,\"params\":{},\"status\":0,\"subtitle\":\"丹东\",\"tags\":\"1\",\"title\":\"丹东\",\"type\":0,\"updatetime\":\"2025-09-20 22:48:46\",\"views\":\"0\",\"words\":\"3\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-20 22:49:13',5),(315,'文章管理',3,'com.wisteria.cms.controller.BlogArticleController.remove()','DELETE',1,'admin','研发部门','/cms/blogArticle/36','127.0.0.1','内网IP','[\"36\"]','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-20 23:34:45',13),(316,'文章管理',1,'com.wisteria.cms.controller.BlogArticleController.add()','POST',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"content\":\"<h1 data-lines=\\\"1\\\" data-sign=\\\"d9b092ef5cf01dde4ddb88b51998fc16\\\" id=\\\"%E6%B5%8B%E8%AF%95%E6%97%B6\\\"><a href=\\\"#%E6%B5%8B%E8%AF%95%E6%97%B6\\\" class=\\\"anchor\\\"></a>测试时</h1>\\n\",\"createtime\":\"2025-09-20 23:34:46\",\"editor\":\"1\",\"id\":\"37\",\"imgType\":0,\"params\":{},\"status\":0,\"tags\":\"\",\"title\":\"测试\",\"type\":0,\"updatetime\":\"2025-09-20 23:34:46\",\"views\":\"0\",\"words\":\"4\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-20 23:35:03',18),(317,'文章管理',2,'com.wisteria.cms.controller.BlogArticleController.edit()','PUT',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"classify\":\"1\",\"content\":\"<h1 data-lines=\\\"1\\\" data-sign=\\\"d9b092ef5cf01dde4ddb88b51998fc16\\\" id=\\\"%E6%B5%8B%E8%AF%95%E6%97%B6\\\"><a href=\\\"#%E6%B5%8B%E8%AF%95%E6%97%B6\\\" class=\\\"anchor\\\"></a>测试时</h1>\\n\",\"createtime\":\"2025-09-20 23:34:46\",\"editor\":\"1\",\"id\":\"37\",\"imgType\":0,\"isTop\":0,\"params\":{},\"status\":0,\"tags\":\"\",\"title\":\"测试\",\"type\":0,\"updatetime\":\"2025-09-20 23:34:46\",\"views\":\"0\",\"words\":\"4\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-20 23:35:17',21),(318,'文章管理',2,'com.wisteria.cms.controller.BlogArticleController.edit()','PUT',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"classify\":\"1\",\"columns\":\"1\",\"content\":\"<h1 data-lines=\\\"1\\\" data-sign=\\\"d9b092ef5cf01dde4ddb88b51998fc16\\\" id=\\\"%E6%B5%8B%E8%AF%95%E6%97%B6\\\"><a href=\\\"#%E6%B5%8B%E8%AF%95%E6%97%B6\\\" class=\\\"anchor\\\"></a>测试时</h1>\\n\",\"createtime\":\"2025-09-20 23:34:46\",\"editor\":\"1\",\"id\":\"37\",\"imgType\":0,\"isTop\":0,\"params\":{},\"status\":0,\"tags\":\"\",\"title\":\"测试\",\"type\":0,\"updatetime\":\"2025-09-20 23:34:46\",\"views\":\"0\",\"words\":\"4\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-20 23:35:23',42),(319,'文章管理',3,'com.wisteria.cms.controller.BlogArticleController.remove()','DELETE',1,'admin','研发部门','/cms/blogArticle/37','127.0.0.1','内网IP','[\"37\"]','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-20 23:42:37',9),(320,'文章管理',1,'com.wisteria.cms.controller.BlogArticleController.add()','POST',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"classify\":\"1\",\"columns\":\"1\",\"content\":\"###测\\n### 测试\",\"createtime\":\"2025-09-20 23:43:16\",\"editor\":\"1\",\"id\":\"38\",\"img\":\"/profile/upload/2025/09/20/屏幕截图 2025-02-07 150803_20250920234330A016.png\",\"imgType\":0,\"introduce\":\"测试\",\"isTop\":0,\"params\":{},\"status\":0,\"subtitle\":\"测试\",\"tags\":\"1,2\",\"title\":\"测试\",\"type\":0,\"updatetime\":\"2025-09-20 23:43:16\",\"views\":\"0\",\"words\":\"7\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-20 23:44:07',36),(321,'文章管理',3,'com.wisteria.cms.controller.BlogArticleController.remove()','DELETE',1,'admin','研发部门','/cms/blogArticle/38','127.0.0.1','内网IP','[\"38\"]','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-20 23:51:28',38),(322,'文章管理',1,'com.wisteria.cms.controller.BlogArticleController.add()','POST',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"classify\":\"1\",\"columns\":\"1\",\"content\":\"<p>#ce </p>\",\"createtime\":\"2025-09-20 23:51:29\",\"editor\":\"1\",\"id\":\"39\",\"img\":\"/profile/upload/2025/09/20/屏幕截图 2025-02-07 150803_20250920235148A017.png\",\"imgType\":0,\"introduce\":\"markdown测试\",\"isTop\":0,\"params\":{},\"status\":0,\"subtitle\":\"markdown测试\",\"tags\":\"1,2\",\"title\":\"markdown测试\",\"type\":0,\"updatetime\":\"2025-09-20 23:51:29\",\"views\":\"0\",\"words\":\"3\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-20 23:52:15',37),(323,'文章管理',3,'com.wisteria.cms.controller.BlogArticleController.remove()','DELETE',1,'admin','研发部门','/cms/blogArticle/39','127.0.0.1','内网IP','[\"39\"]','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-20 23:57:16',39),(324,'文章管理',1,'com.wisteria.cms.controller.BlogArticleController.add()','POST',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"classify\":\"1\",\"columns\":\"1\",\"content\":\"<h1 data-lines=\\\"1\\\" data-sign=\\\"0d50d386b6a5925068700b6ffb3c11bf\\\" id=\\\"123\\\"><a href=\\\"#123\\\" class=\\\"anchor\\\"></a>123</h1>\\n\\n<h2 data-lines=\\\"1\\\" data-sign=\\\"a5a8860789dafc10ed1589a03127d1a8\\\" id=\\\"456\\\"><a href=\\\"#456\\\" class=\\\"anchor\\\"></a>456</h2>\\n\\n<h4 data-lines=\\\"1\\\" data-sign=\\\"f73f85b0f03efbbb5aab1db17875991f\\\" id=\\\"789\\\"><a href=\\\"#789\\\" class=\\\"anchor\\\"></a>789</h4>\\n\",\"createtime\":\"2025-09-20 23:57:22\",\"editor\":\"1\",\"id\":\"40\",\"img\":\"/profile/upload/2025/09/20/屏幕截图 2025-02-11 172750_20250920235736A018.png\",\"imgType\":0,\"introduce\":\"789\",\"isTop\":0,\"params\":{},\"status\":0,\"subtitle\":\"456\",\"tags\":\"1,2\",\"title\":\"123\",\"type\":0,\"updatetime\":\"2025-09-20 23:57:22\",\"views\":\"0\",\"words\":\"11\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-20 23:58:03',16),(325,'文章管理',3,'com.wisteria.cms.controller.BlogArticleController.remove()','DELETE',1,'admin','研发部门','/cms/blogArticle/40','127.0.0.1','内网IP','[\"40\"]','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-21 00:05:12',33),(326,'文章管理',1,'com.wisteria.cms.controller.BlogArticleController.add()','POST',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"classify\":\"1\",\"columns\":\"1\",\"content\":\"<h1 data-lines=\\\"1\\\" data-sign=\\\"74962047c8aa197120e31bee98aa0136\\\" id=\\\"444\\\"><a href=\\\"#444\\\" class=\\\"anchor\\\"></a>444</h1>\\n\\n<h2 data-lines=\\\"1\\\" data-sign=\\\"0654938cd30aa6727b4beb0ab8267d93\\\" id=\\\"555\\\"><a href=\\\"#555\\\" class=\\\"anchor\\\"></a>555</h2>\\n\\n<h3 data-lines=\\\"1\\\" data-sign=\\\"d65301b04701c5612f9d8ec233eba2a6\\\" id=\\\"666\\\"><a href=\\\"#666\\\" class=\\\"anchor\\\"></a>666</h3>\\n\",\"createtime\":\"2025-09-21 00:06:06\",\"editor\":\"1\",\"id\":\"41\",\"img\":\"/profile/upload/2025/09/21/屏幕截图 2024-01-29 154603_20250921000616A020.png\",\"imgType\":0,\"introduce\":\"333\",\"isTop\":0,\"params\":{},\"status\":0,\"subtitle\":\"222\",\"tags\":\"1,2\",\"title\":\"111\",\"type\":0,\"updatetime\":\"2025-09-21 00:06:06\",\"views\":\"0\",\"words\":\"11\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-21 00:06:47',40),(327,'文章管理',3,'com.wisteria.cms.controller.BlogArticleController.remove()','DELETE',1,'admin','研发部门','/cms/blogArticle/41','127.0.0.1','内网IP','[\"41\"]','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-21 00:15:40',37),(328,'文章管理',1,'com.wisteria.cms.controller.BlogArticleController.add()','POST',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"classify\":\"1\",\"columns\":\"1\",\"content\":\"<div></div>\",\"createtime\":\"2025-09-21 00:15:41\",\"editor\":\"1\",\"id\":\"42\",\"img\":\"/profile/upload/2025/09/21/屏幕截图 2025-02-11 172750_20250921001552A021.png\",\"imgType\":0,\"introduce\":\"333\",\"isTop\":0,\"params\":{},\"status\":0,\"subtitle\":\"222\",\"tags\":\"1,2\",\"title\":\"111\",\"type\":0,\"updatetime\":\"2025-09-21 00:15:41\",\"views\":\"0\",\"words\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-21 00:16:31',11),(329,'文章管理',1,'com.wisteria.cms.controller.BlogArticleController.add()','POST',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"content\":\"<div></div>\",\"createtime\":\"2025-09-25 14:33:19\",\"editor\":\"1\",\"id\":\"43\",\"imgType\":0,\"params\":{},\"tags\":\"\",\"title\":\"Markdown\",\"type\":0,\"updatetime\":\"2025-09-25 14:33:19\",\"views\":\"0\",\"words\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-25 14:33:35',19),(330,'文章管理',1,'com.wisteria.cms.controller.BlogArticleController.add()','POST',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"classify\":\"1\",\"columns\":\"1\",\"content\":\"<h1 data-lines=\\\"1\\\" data-sign=\\\"3258d42511cf15cb85a67b1fdd7c8644\\\" id=\\\"markdown%E6%B5%8B%E8%AF%95\\\"><a href=\\\"#markdown%E6%B5%8B%E8%AF%95\\\" class=\\\"anchor\\\"></a>Markdown测试</h1>\\n\\n<h2 data-lines=\\\"1\\\" data-sign=\\\"8fc882afa2e028c483be48cee9228121\\\" id=\\\"markdown%E6%B5%8B%E8%AF%95-3\\\"><a href=\\\"#markdown%E6%B5%8B%E8%AF%95-3\\\" class=\\\"anchor\\\"></a>Markdown测试</h2>\\n\",\"createtime\":\"2025-09-25 14:48:33\",\"editor\":\"1\",\"id\":\"44\",\"img\":\"/profile/upload/2025/09/25/4F47BDA4C1C14641789CB612D442AF9B_20250925144840A002.jpg\",\"imgType\":0,\"introduce\":\"Markdown测试\",\"isTop\":1,\"params\":{},\"status\":0,\"subtitle\":\"Markdown测试\",\"tags\":\"1,2\",\"title\":\"Markdown测试\",\"type\":0,\"updatetime\":\"2025-09-25 14:48:33\",\"views\":\"0\",\"words\":\"21\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-25 14:48:55',6),(331,'文章管理',3,'com.wisteria.cms.controller.BlogArticleController.remove()','DELETE',1,'admin','研发部门','/cms/blogArticle/44','127.0.0.1','内网IP','[\"44\"]','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-25 14:59:42',8),(332,'文章管理',1,'com.wisteria.cms.controller.BlogArticleController.add()','POST',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"classify\":\"1\",\"columns\":\"1\",\"content\":\"<h1 data-lines=\\\"1\\\" data-sign=\\\"3258d42511cf15cb85a67b1fdd7c8644\\\" id=\\\"markdown%E6%B5%8B%E8%AF%95\\\"><a href=\\\"#markdown%E6%B5%8B%E8%AF%95\\\" class=\\\"anchor\\\"></a>Markdown测试</h1>\\n\\n<h2 data-lines=\\\"1\\\" data-sign=\\\"8fc882afa2e028c483be48cee9228121\\\" id=\\\"markdown%E6%B5%8B%E8%AF%95-3\\\"><a href=\\\"#markdown%E6%B5%8B%E8%AF%95-3\\\" class=\\\"anchor\\\"></a>Markdown测试</h2>\\n\",\"createtime\":\"2025-09-25 14:59:43\",\"editor\":\"1\",\"id\":\"45\",\"img\":\"/profile/upload/2025/09/25/8cc3bbb8473f1870cd0ccafd2c9a1986331850542_20250925145955A003.png\",\"imgType\":0,\"introduce\":\"Markdown测试\",\"isTop\":0,\"params\":{},\"status\":0,\"subtitle\":\"Markdown测试\",\"tags\":\"2\",\"title\":\"Markdown测试\",\"type\":0,\"updatetime\":\"2025-09-25 14:59:43\",\"views\":\"0\",\"words\":\"21\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-25 15:00:08',5),(333,'文章管理',3,'com.wisteria.cms.controller.BlogArticleController.remove()','DELETE',1,'admin','研发部门','/cms/blogArticle/45','127.0.0.1','内网IP','[\"45\"]','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-25 15:11:14',12),(334,'文章管理',3,'com.wisteria.cms.controller.BlogArticleController.remove()','DELETE',1,'admin','研发部门','/cms/blogArticle/43','127.0.0.1','内网IP','[\"43\"]','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-25 15:11:16',5),(335,'文章管理',3,'com.wisteria.cms.controller.BlogArticleController.remove()','DELETE',1,'admin','研发部门','/cms/blogArticle/42','127.0.0.1','内网IP','[\"42\"]','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-25 15:11:18',4),(336,'文章管理',1,'com.wisteria.cms.controller.BlogArticleController.add()','POST',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"classify\":\"1\",\"columns\":\"1\",\"content\":\"<h1 data-lines=\\\"1\\\" data-sign=\\\"3258d42511cf15cb85a67b1fdd7c8644\\\" id=\\\"markdown%E6%B5%8B%E8%AF%95\\\"><a href=\\\"#markdown%E6%B5%8B%E8%AF%95\\\" class=\\\"anchor\\\"></a>Markdown测试</h1>\\n\\n<h2 data-lines=\\\"1\\\" data-sign=\\\"8fc882afa2e028c483be48cee9228121\\\" id=\\\"markdown%E6%B5%8B%E8%AF%95-3\\\"><a href=\\\"#markdown%E6%B5%8B%E8%AF%95-3\\\" class=\\\"anchor\\\"></a>Markdown测试</h2>\\n\",\"createtime\":\"2025-09-25 15:11:20\",\"editor\":\"1\",\"id\":\"46\",\"img\":\"/profile/upload/2025/09/25/4F47BDA4C1C14641789CB612D442AF9B_20250925151136A001.jpg\",\"imgType\":0,\"introduce\":\"Markdown测试\",\"isTop\":0,\"params\":{},\"status\":0,\"subtitle\":\"Markdown测试\",\"tags\":\"2\",\"title\":\"Markdown测试\",\"type\":0,\"updatetime\":\"2025-09-25 15:11:20\",\"views\":\"0\",\"words\":\"21\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-25 15:11:50',27),(337,'文章管理',3,'com.wisteria.cms.controller.BlogArticleController.remove()','DELETE',1,'admin','研发部门','/cms/blogArticle/46','127.0.0.1','内网IP','[\"46\"]','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-25 15:20:55',4),(338,'文章管理',1,'com.wisteria.cms.controller.BlogArticleController.add()','POST',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"classify\":\"1\",\"columns\":\"1\",\"content\":\"<div data-inline-code-theme=\\\"red\\\" data-code-block-theme=\\\"tomorrow-night\\\"><h1 data-lines=\\\"1\\\" data-sign=\\\"3258d42511cf15cb85a67b1fdd7c8644\\\" id=\\\"markdown%E6%B5%8B%E8%AF%95\\\" class=\\\"\\\"><a href=\\\"#markdown%E6%B5%8B%E8%AF%95\\\" class=\\\"anchor\\\"></a>Markdown测试</h1><h2 data-lines=\\\"1\\\" data-sign=\\\"8fc882afa2e028c483be48cee9228121\\\" id=\\\"markdown%E6%B5%8B%E8%AF%95-3\\\" class=\\\"\\\"><a href=\\\"#markdown%E6%B5%8B%E8%AF%95-3\\\" class=\\\"anchor\\\"></a>Markdown测试</h2><h3 data-lines=\\\"1\\\" data-sign=\\\"f6c5e83e11085d6ad3b629b28d8b1999\\\" id=\\\"markdown%E6%B5%8B%E8%AF%95-4\\\" class=\\\"\\\"><a href=\\\"#markdown%E6%B5%8B%E8%AF%95-4\\\" class=\\\"anchor\\\"></a>Markdown测试</h3><h4 data-lines=\\\"1\\\" data-sign=\\\"0d0dccef68c3f2137e94d6027b07d97e\\\" id=\\\"markdown%E6%B5%8B%E8%AF%95-5\\\" class=\\\"\\\"><a href=\\\"#markdown%E6%B5%8B%E8%AF%95-5\\\" class=\\\"anchor\\\"></a>Markdown测试</h4><h5 data-lines=\\\"1\\\" data-sign=\\\"1570a6b64fe14f4eb8fb926ccc6e4e0f\\\" id=\\\"markdown%E6%B5%8B%E8%AF%95-6\\\" class=\\\"cherry-highlight-line\\\"><a href=\\\"#markdown%E6%B5%8B%E8%AF%95-6\\\" class=\\\"anchor\\\"></a>Markdown测试</h5></div>\",\"createtime\":\"2025-09-25 15:20:56\",\"editor\":\"1\",\"id\":\"47\",\"img\":\"/profile/upload/2025/09/25/8cc3bbb8473f1870cd0ccafd2c9a1986331850542_20250925152103A002.png\",\"imgType\":0,\"introduce\":\"Markdown测试\",\"isTop\":0,\"params\":{},\"status\":0,\"subtitle\":\"Markdown测试\",\"tags\":\"1,2\",\"title\":\"Markdown测试\",\"type\":0,\"updatetime\":\"2025-09-25 15:20:56\",\"views\":\"0\",\"words\":\"54\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-25 15:21:44',5),(339,'文章管理',2,'com.wisteria.cms.controller.BlogArticleController.edit()','PUT',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"classify\":\"1\",\"columns\":\"1\",\"content\":\"<div data-inline-code-theme=\\\"red\\\" data-code-block-theme=\\\"tomorrow-night\\\"></div>\",\"createtime\":\"2025-09-25 15:20:56\",\"editor\":\"1\",\"id\":\"47\",\"img\":\"/profile/upload/2025/09/25/8cc3bbb8473f1870cd0ccafd2c9a1986331850542_20250925152103A002.png\",\"imgType\":0,\"introduce\":\"Markdown测试\",\"isTop\":0,\"params\":{},\"status\":0,\"subtitle\":\"Markdown测试\",\"tags\":\"1,2\",\"title\":\"Markdown测试\",\"type\":0,\"updatetime\":\"2025-09-25 15:20:56\",\"views\":\"0\",\"words\":\"54\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-25 15:28:48',6),(340,'文章管理',3,'com.wisteria.cms.controller.BlogArticleController.remove()','DELETE',1,'admin','研发部门','/cms/blogArticle/47','127.0.0.1','内网IP','[\"47\"]','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-25 15:28:52',4),(341,'文章管理',1,'com.wisteria.cms.controller.BlogArticleController.add()','POST',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"classify\":\"1\",\"columns\":\"1\",\"content\":\"<h1 data-lines=\\\"1\\\" data-sign=\\\"acd52e48d17d09accd12565bc2795395\\\" id=\\\"markdown-%E6%B5%8B%E8%AF%95\\\"><a href=\\\"#markdown-%E6%B5%8B%E8%AF%95\\\" class=\\\"anchor\\\"></a>Markdown 测试</h1>\\n\\n<h2 data-lines=\\\"1\\\" data-sign=\\\"28fad0b6d125ead4f4607ad2c8fdd425\\\" id=\\\"markdown-%E6%B5%8B%E8%AF%95-3\\\"><a href=\\\"#markdown-%E6%B5%8B%E8%AF%95-3\\\" class=\\\"anchor\\\"></a>Markdown 测试</h2>\\n\",\"createtime\":\"2025-09-25 15:28:53\",\"editor\":\"1\",\"id\":\"48\",\"img\":\"/profile/upload/2025/09/25/{e84fb869-5751-a948-9ed0-5106137a7e06}_20250925152912A003.jpg\",\"imgType\":0,\"introduce\":\"Markdown 测试\",\"isTop\":0,\"params\":{},\"status\":0,\"subtitle\":\"Markdown 测试\",\"tags\":\"1,2\",\"title\":\"Markdown 测试\",\"type\":0,\"updatetime\":\"2025-09-25 15:28:53\",\"views\":\"0\",\"words\":\"23\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-25 15:29:28',11),(342,'文章管理',1,'com.wisteria.cms.controller.BlogArticleController.add()','POST',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"content\":\"<h1 data-lines=\\\"1\\\" data-sign=\\\"1e64db030876c5ac42a5aae188cc05f4\\\" id=\\\"dd\\\"><a href=\\\"#dd\\\" class=\\\"anchor\\\"></a>dd</h1>\\n\",\"createtime\":\"2025-09-25 15:30:31\",\"editor\":\"1\",\"id\":\"49\",\"imgType\":0,\"introduce\":\"dd\",\"params\":{},\"subtitle\":\"dd\",\"tags\":\"\",\"title\":\"dd\",\"type\":0,\"updatetime\":\"2025-09-25 15:30:31\",\"views\":\"0\",\"words\":\"2\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-25 15:30:40',8),(343,'文章管理',3,'com.wisteria.cms.controller.BlogArticleController.remove()','DELETE',1,'admin','研发部门','/cms/blogArticle/49','127.0.0.1','内网IP','[\"49\"]','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-25 15:35:07',3),(344,'文章管理',3,'com.wisteria.cms.controller.BlogArticleController.remove()','DELETE',1,'admin','研发部门','/cms/blogArticle/48','127.0.0.1','内网IP','[\"48\"]','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-25 15:35:09',4),(345,'文章管理',3,'com.wisteria.cms.controller.BlogArticleController.remove()','DELETE',1,'admin','研发部门','/cms/blogArticle/29','127.0.0.1','内网IP','[\"29\"]','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-25 15:35:11',4),(346,'文章管理',1,'com.wisteria.cms.controller.BlogArticleController.add()','POST',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"classify\":\"1\",\"columns\":\"1\",\"content\":\"<h1 data-lines=\\\"1\\\" data-sign=\\\"3258d42511cf15cb85a67b1fdd7c8644\\\" id=\\\"markdown%E6%B5%8B%E8%AF%95\\\"><a href=\\\"#markdown%E6%B5%8B%E8%AF%95\\\" class=\\\"anchor\\\"></a>Markdown测试</h1>\\n\",\"createtime\":\"2025-09-25 15:35:12\",\"editor\":\"1\",\"id\":\"50\",\"img\":\"/profile/upload/2025/09/25/4F47BDA4C1C14641789CB612D442AF9B_20250925153528A004.jpg\",\"imgType\":0,\"introduce\":\"Markdown测试\",\"isTop\":1,\"params\":{},\"status\":0,\"subtitle\":\"Markdown测试\",\"tags\":\"1\",\"title\":\"Markdown测试\",\"type\":0,\"updatetime\":\"2025-09-25 15:35:12\",\"views\":\"0\",\"words\":\"10\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-25 15:35:40',4),(347,'文章管理',1,'com.wisteria.cms.controller.BlogArticleController.add()','POST',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"classify\":\"1\",\"columns\":\"1\",\"contentMarkdown\":\"\",\"createtime\":\"2025-09-26 09:55:51\",\"editor\":\"1\",\"id\":\"51\",\"img\":\"/profile/upload/2025/09/26/{e84fb869-5751-a948-9ed0-5106137a7e06}_20250926095603A001.jpg\",\"imgType\":0,\"introduce\":\"11\",\"isTop\":0,\"params\":{},\"status\":0,\"subtitle\":\"11\",\"tags\":\"1,2\",\"title\":\"测试\",\"type\":0,\"updatetime\":\"2025-09-26 09:55:51\",\"views\":\"0\",\"words\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-26 09:56:15',22),(348,'菜单管理',2,'com.wisteria.web.controller.system.SysMenuController.edit()','PUT',1,'admin','研发部门','/system/menu','127.0.0.1','内网IP','{\"children\":[],\"component\":\"\",\"createTime\":\"2025-09-17 14:42:21\",\"icon\":\"#\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2044,\"menuName\":\"文章管理查询\",\"menuType\":\"F\",\"orderNum\":1,\"params\":{},\"parentId\":2043,\"path\":\"#\",\"perms\":\"cms:blogArticle:query\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-26 15:30:34',17),(349,'菜单管理',2,'com.wisteria.web.controller.system.SysMenuController.edit()','PUT',1,'admin','研发部门','/system/menu','127.0.0.1','内网IP','{\"children\":[],\"component\":\"\",\"createTime\":\"2025-09-17 14:42:21\",\"icon\":\"#\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2044,\"menuName\":\"文章管理查询\",\"menuType\":\"F\",\"orderNum\":1,\"params\":{},\"parentId\":2043,\"path\":\"#\",\"perms\":\"cms:blogArticle:query\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-26 15:30:38',10),(350,'菜单管理',3,'com.wisteria.web.controller.system.SysMenuController.remove()','DELETE',1,'admin','研发部门','/system/menu/2044','127.0.0.1','内网IP','2044','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-26 15:30:40',30),(351,'菜单管理',3,'com.wisteria.web.controller.system.SysMenuController.remove()','DELETE',1,'admin','研发部门','/system/menu/2045','127.0.0.1','内网IP','2045','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-26 15:30:43',7),(352,'菜单管理',3,'com.wisteria.web.controller.system.SysMenuController.remove()','DELETE',1,'admin','研发部门','/system/menu/2046','127.0.0.1','内网IP','2046','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-26 15:30:45',6),(353,'菜单管理',3,'com.wisteria.web.controller.system.SysMenuController.remove()','DELETE',1,'admin','研发部门','/system/menu/2047','127.0.0.1','内网IP','2047','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-26 15:30:47',6),(354,'菜单管理',3,'com.wisteria.web.controller.system.SysMenuController.remove()','DELETE',1,'admin','研发部门','/system/menu/2048','127.0.0.1','内网IP','2048','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-26 15:30:49',8),(355,'菜单管理',3,'com.wisteria.web.controller.system.SysMenuController.remove()','DELETE',1,'admin','研发部门','/system/menu/2043','127.0.0.1','内网IP','2043','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-26 15:30:52',7),(356,'随笔管理',1,'com.wisteria.cms.controller.BlogEssayController.add()','POST',1,'admin','研发部门','/cms/blogEssay','127.0.0.1','内网IP','{\"color\":\"rgba(168, 25, 25, 1)\",\"content\":\"<p>得到的</p>\",\"id\":\"3\",\"params\":{},\"status\":0,\"title\":\"丹东\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-26 15:58:19',18),(357,'代码生成',3,'com.wisteria.generator.controller.GenController.remove()','DELETE',1,'admin','研发部门','/tool/gen/8','127.0.0.1','内网IP','[8]','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-26 17:01:30',72),(358,'代码生成',6,'com.wisteria.generator.controller.GenController.importTableSave()','POST',1,'admin','研发部门','/tool/gen/importTable','127.0.0.1','内网IP','{\"tables\":\"blog_article\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-26 17:01:39',81),(359,'代码生成',2,'com.wisteria.generator.controller.GenController.editSave()','PUT',1,'admin','研发部门','/tool/gen','127.0.0.1','内网IP','{\"businessName\":\"blogArticle\",\"className\":\"BlogArticle\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"文章唯一标识符，主键自增\",\"columnId\":90,\"columnName\":\"id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2025-09-26 17:01:38\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":false,\"isIncrement\":\"1\",\"isInsert\":\"0\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":9,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Title\",\"columnComment\":\"文章标题\",\"columnId\":91,\"columnName\":\"title\",\"columnType\":\"varchar(255)\",\"createBy\":\"admin\",\"createTime\":\"2025-09-26 17:01:38\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"title\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":9,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Subtitle\",\"columnComment\":\"文章副标题，可选\",\"columnId\":92,\"columnName\":\"subtitle\",\"columnType\":\"varchar(255)\",\"createBy\":\"admin\",\"createTime\":\"2025-09-26 17:01:38\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"subtitle\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":9,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Introduce\",\"columnComment\":\"文章简介，支持长文本\",\"columnId\":93,\"columnName\":\"introduce\",\"columnType\":\"text\",\"createBy\":\"admin\",\"createTime\":\"2025-09-26 17:01:38\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"textarea\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-26 17:04:35',67),(360,'代码生成',8,'com.wisteria.generator.controller.GenController.batchGenCode()','GET',1,'admin','研发部门','/tool/gen/batchGenCode','127.0.0.1','内网IP','{\"tables\":\"blog_article\"}',NULL,0,NULL,'2025-09-26 17:04:38',251),(361,'菜单管理',2,'com.wisteria.web.controller.system.SysMenuController.edit()','PUT',1,'admin','研发部门','/system/menu','127.0.0.1','内网IP','{\"children\":[],\"component\":\"cms/blogArticle/index\",\"createTime\":\"2025-09-26 17:05:35\",\"icon\":\"date\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2049,\"menuName\":\"文章管理\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":2000,\"path\":\"blogArticle\",\"perms\":\"cms:blogArticle:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-26 17:08:36',28),(362,'文章管理',1,'com.wisteria.cms.controller.BlogArticleController.add()','POST',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"classify\":\"1\",\"columnsList\":\"1\",\"content\":\"<p>111</p>\",\"editor\":\"0\",\"id\":1,\"img\":\"/profile/upload/2025/09/26/{e84fb869-5751-a948-9ed0-5106137a7e06}_20250926175128A001.jpg\",\"imgType\":\"0\",\"introduce\":\"222\",\"isTop\":\"0\",\"params\":{},\"status\":\"0\",\"subtitle\":\"111\",\"tags\":\"洛天依,乐正绫\",\"title\":\"富文本测试\",\"type\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-26 17:51:41',17),(363,'文章管理',2,'com.wisteria.cms.controller.BlogArticleController.edit()','PUT',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"classify\":\"1\",\"columnsList\":\"1\",\"content\":\"<p>111</p>\",\"createtime\":\"2025-09-26 17:51:41\",\"editor\":\"0\",\"id\":1,\"img\":\"/profile/upload/2025/09/26/{e84fb869-5751-a948-9ed0-5106137a7e06}_20250926175128A001.jpg\",\"imgType\":\"0\",\"introduce\":\"222\",\"isTop\":\"0\",\"params\":{},\"status\":\"0\",\"subtitle\":\"111\",\"tags\":\"洛天依,乐正绫\",\"title\":\"富文本测试\",\"type\":\"0\",\"updatetime\":\"2025-09-26 17:51:41\",\"views\":\"0\",\"words\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-26 17:51:54',4),(364,'文章管理',1,'com.wisteria.cms.controller.BlogArticleController.add()','POST',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"classify\":\"1\",\"columnsList\":\"1\",\"content\":\"<div data-inline-code-theme=\\\"red\\\" data-code-block-theme=\\\"tomorrow-night\\\"><h1 data-lines=\\\"1\\\" data-sign=\\\"f485ccc036ec55d214df3a1288fc4b37\\\" id=\\\"%E4%BD%A0%E8%8B%A5%E4%B8%89%E5%86%AC\\\" class=\\\"\\\"><a href=\\\"#%E4%BD%A0%E8%8B%A5%E4%B8%89%E5%86%AC\\\" class=\\\"anchor\\\"></a>你若三冬</h1><h2 data-lines=\\\"1\\\" data-sign=\\\"9ccf69293f9d52698af4a57bf07a4974\\\" id=\\\"demo\\\" class=\\\"\\\"><a href=\\\"#demo\\\" class=\\\"anchor\\\"></a>demo<img data-alt=\\\"4F47BDA4C1C14641789CB612D442AF9B.jpg\\\" alt=\\\"4F47BDA4C1C14641789CB612D442AF9B.jpg\\\" src=\\\"%21%5B/profile/upload/2025/09/26/4F47BDA4C1C14641789CB612D442AF9B_20250926181300A002.jpg%5D%28/dev-api/profile/upload/2025/09/26/4F47BDA4C1C14641789CB612D442AF9B_20250926181300A002.jpg\\\">)</h2></div>\",\"contentMarkdown\":\"# 你若三冬\\n## demo![4F47BDA4C1C14641789CB612D442AF9B.jpg](![/profile/upload/2025/09/26/4F47BDA4C1C14641789CB612D442AF9B_20250926181300A002.jpg](/dev-api/profile/upload/2025/09/26/4F47BDA4C1C14641789CB612D442AF9B_20250926181300A002.jpg))\\n\",\"editor\":\"1\",\"id\":2,\"img\":\"/profile/upload/2025/09/26/{e84fb869-5751-a948-9ed0-5106137a7e06}_20250926181325A003.jpg\",\"imgType\":\"0\",\"introduce\":\"222\",\"isTop\":\"1\",\"params\":{},\"status\":\"0\",\"subtitle\":\"111\",\"tags\":\"乐正绫,洛天依\",\"title\":\"Markdown测试\",\"type\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-26 18:13:34',6),(365,'文章管理',2,'com.wisteria.cms.controller.BlogArticleController.edit()','PUT',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"classify\":\"1\",\"columnsList\":\"1\",\"content\":\"<p>111</p>\",\"createtime\":\"2025-09-26 17:51:41\",\"editor\":\"0\",\"id\":1,\"img\":\"/profile/upload/2025/09/26/{e84fb869-5751-a948-9ed0-5106137a7e06}_20250926175128A001.jpg\",\"imgType\":\"0\",\"introduce\":\"222\",\"isTop\":\"0\",\"params\":{},\"status\":\"0\",\"subtitle\":\"111\",\"tags\":\"洛天依,乐正绫\",\"title\":\"富文本测试\",\"type\":\"0\",\"updatetime\":\"2025-09-26 17:51:41\",\"views\":\"0\",\"words\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-26 20:27:10',17),(366,'文章管理',2,'com.wisteria.cms.controller.BlogArticleController.edit()','PUT',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"classify\":\"1\",\"columnsList\":\"1\",\"content\":\"<div data-inline-code-theme=\\\"red\\\" data-code-block-theme=\\\"tomorrow-night\\\"><p data-lines=\\\"2\\\" data-type=\\\"p\\\" data-sign=\\\"bf163ebc62e61d36f502236f4fbf9bb92\\\" class=\\\"\\\">FlowChart<br>左右结构</p><figure data-sign=\\\"cd8a62fb2bb3072b92f703534591123a\\\" data-type=\\\"mermaid\\\" data-lines=\\\"7\\\"><svg xmlns:xlink=\\\"http://www.w3.org/1999/xlink\\\" xmlns=\\\"http://www.w3.org/2000/svg\\\" viewBox=\\\"0 0 587.8666381835938 160\\\" aria-labelledby=\\\"chart-title-mermaid-cd8a62fb2bb3072b92f703534591123a-1758890176711 chart-desc-mermaid-cd8a62fb2bb3072b92f703534591123a-1758890176711\\\" role=\\\"img\\\" width=\\\"587.8666381835938\\\" id=\\\"mermaid-cd8a62fb2bb3072b92f703534591123a-1758890176711\\\" style=\\\"max-width: 100%; height: auto; font-family: sans-serif;\\\"><title id=\\\"chart-title-mermaid-cd8a62fb2bb3072b92f703534591123a-1758890176711\\\"></title><desc id=\\\"chart-desc-mermaid-cd8a62fb2bb3072b92f703534591123a-1758890176711\\\"></desc><style>#mermaid-cd8a62fb2bb3072b92f703534591123a-1758890176711 {font-family:sans-serif;font-size:16px;fill:#333;}#mermaid-cd8a62fb2bb3072b92f703534591123a-1758890176711 .error-icon{fill:#552222;}#mermaid-cd8a62fb2bb3072b92f703534591123a-1758890176711 .error-text{fill:#552222;stroke:#552222;}#mermaid-cd8a62fb2bb3072b92f703534591123a-1758890176711 .edge-thickness-normal{stroke-width:2px;}#mermaid-cd8a62fb2bb3072b92f703534591123a-1758890176711 .edge-thickness-thick{stroke-width:3.5px;}#mermaid-cd8a62fb2bb3072b92f703534591123a-1758890176711 .edge-pattern-solid{stroke-dasharray:0;}#mermaid-cd8a62fb2bb3072b92f703534591123a-1758890176711 .edge-pattern-dashed{stroke-dasharray:3;}#mermaid-cd8a62fb2bb3072b92f703534591123a-1758890176711 .edge-pattern-dotted{stroke-dasharray:2;}#mermaid-cd8a62fb2bb3072b92f703534591123a-1758890176711 .marker{fill:#333333;stroke:#333333;}#mermaid-cd8a62fb2bb3072b92f703534591123a-1758890176711 .marker.cross{stroke:#333333;}#mermaid-cd8a62fb2bb3072b92f703534591123a-1758890176711 svg{font-family:sans-serif;font-si','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-26 20:36:18',18),(367,'文章管理',1,'com.wisteria.cms.controller.BlogArticleController.add()','POST',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"classify\":\"1\",\"columnsList\":\"1\",\"id\":3,\"imgLink\":\"https://kfwimg.kafan.cn/upload/image/20250307/20250307144819_82844.png\",\"imgType\":\"1\",\"introduce\":\"3 月 7 日消息，科技媒体 Android Police 今天(3 月 7 日)发布博文，报道称谷歌为安卓系统发布了原生 Linux Terminal 终端应用，支持在虚拟机中运行 Debian 系统。\",\"isTop\":\"0\",\"params\":{},\"source\":\"https://www.kafan.cn/news/25001.html\",\"status\":\"1\",\"tags\":\"洛天依,乐正绫\",\"title\":\"谷歌安卓原生 Linux Terminal 终端应用上线\",\"type\":\"1\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-26 20:46:34',9),(368,'文章管理',3,'com.wisteria.cms.controller.BlogArticleController.remove()','DELETE',1,'admin','研发部门','/cms/blogArticle/2','127.0.0.1','内网IP','[2]','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-26 21:34:12',12),(369,'文章管理',3,'com.wisteria.cms.controller.BlogArticleController.remove()','DELETE',1,'admin','研发部门','/cms/blogArticle/1','127.0.0.1','内网IP','[1]','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-26 21:34:13',4),(370,'文章管理',1,'com.wisteria.cms.controller.BlogArticleController.add()','POST',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"content\":\"<div data-inline-code-theme=\\\"red\\\" data-code-block-theme=\\\"tomorrow-night\\\"><h1 data-lines=\\\"1\\\" data-sign=\\\"355ef2400b9271c89a0cf5ca4c9e81b7\\\" id=\\\"c%E8%AF%AD%E8%A8%80-%E7%B1%BB%E5%9E%8B%E8%BD%AC%E6%8D%A2%E9%97%AE%E9%A2%98\\\" class=\\\"\\\"><a href=\\\"#c%E8%AF%AD%E8%A8%80-%E7%B1%BB%E5%9E%8B%E8%BD%AC%E6%8D%A2%E9%97%AE%E9%A2%98\\\" class=\\\"anchor\\\"></a>C语言-类型转换问题</h1><h3 data-lines=\\\"1\\\" data-sign=\\\"ec126321a81ee64fc162216ad45b92f6\\\" id=\\\"%E5%85%B3%E9%94%AE%E8%AF%8D\\\" class=\\\"\\\"><a href=\\\"#%E5%85%B3%E9%94%AE%E8%AF%8D\\\" class=\\\"anchor\\\"></a>关键词</h3><ul class=\\\"cherry-list__default\\\" data-sign=\\\"3d83990612248603aa2b55ffbceefb59\\\" data-lines=\\\"2\\\"><li><p>浮点数的数据储存方式</p></li><li><p>变量的自动转化</p></li></ul><h2 data-lines=\\\"1\\\" data-sign=\\\"ac9c1a41756496c3f855bf3ca6a73eff\\\" id=\\\"%E5%89%8D%E8%A8%80\\\" class=\\\"\\\"><a href=\\\"#%E5%89%8D%E8%A8%80\\\" class=\\\"anchor\\\"></a>前言</h2><p data-lines=\\\"1\\\" data-type=\\\"p\\\" data-sign=\\\"9d5aba8c294734c375d342ee2e1780b21\\\">为了探究变量自动转换的问题，我们首先需要知道为什么程序中需要有变量类型的存在？</p><p data-lines=\\\"2\\\" data-type=\\\"p\\\" data-sign=\\\"88a1381182777fe1beae78530fe090b72\\\">我们知道，人类发明的目的是为了更好得改善生活体验，其创造出的每个东西都有其存在的目的和价值。发明文字，是为了更好去进行个体交流；发明纸笔，是为了更好去传承经验和文明；而对于编程，其诞生的目的就是描述现实中的问题并丢给计算机快速解决。比如说，小明想要尽快搭车去学校，对于这个问题，由于选取的路线、车辆不同，转场时机不同，最后的结果可能有多种。对于人而言，一个个去模拟计算这个过程耗时极大的。而编程就是用计算机语言去描述这个问题，再利用计算机高效的处理效率快速解决问题。</p><p data-lines=\\\"2\\\" data-type=\\\"p\\\" data-sign=\\\"d649c1cf4c0d35e0bcd99502b08769742\\\">为了描述这个问题，我们需要先创建问题的主体（小明）以及主体作用的对象（学校）和行为（搭校车）。这里的主体和作用对象就是程序中需要声明的变量，而行为就是程序另外一个重要组成部分——函数。</p><p data-lines=\\\"2\\\" data-type=\\\"p\\\" data-sign=\\\"9c3e992a8712992743ec7d06818ac5542\\\" class=\\\"\\\">由于现实中对象的特征不同，因此转化为计算机变量对应的类型也不一样，常见的种类大致可以划分为：整型变量类型、字符串变量类型、浮点变量类型。本文主要围绕的，即是整型变量和浮点变量间的关系</p><h3 data-lines=\\\"1\\\" data-sign=\\\"65330317858b993c12952081c90c2020\\\" id=\\\"%E5%8F%98%E9%87%8F%E7%9A%84%E5%82%A8%E5%AD%98%E6%96%B9%E5%BC%8F\\\" class=\\\"\\\"><a href=\\\"#%E5%8F%98%E9%87%8F%E7%9A%84%E5%82%A8%E5%AD%98%E6%96%B9%E5%BC%8F\\\" class=\\\"anchor\\\"></a>变量的储存方式</h3><p data-lines=\\\"1\\\" data-type=\\\"p\\\" data-sign=','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-26 21:49:58',9),(371,'文章管理',2,'com.wisteria.cms.controller.BlogArticleController.edit()','PUT',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"content\":\"<div data-inline-code-theme=\\\"red\\\" data-code-block-theme=\\\"tomorrow-night\\\"><h3 data-lines=\\\"1\\\" data-sign=\\\"ec126321a81ee64fc162216ad45b92f6\\\" id=\\\"%E5%85%B3%E9%94%AE%E8%AF%8D\\\"><a href=\\\"#%E5%85%B3%E9%94%AE%E8%AF%8D\\\" class=\\\"anchor\\\"></a>关键词</h3>\\n<ul class=\\\"cherry-list__default\\\" data-sign=\\\"3d83990612248603aa2b55ffbceefb59\\\" data-lines=\\\"2\\\"><li><p>浮点数的数据储存方式</p></li><li><p>变量的自动转化</p></li></ul><h2 data-lines=\\\"1\\\" data-sign=\\\"ac9c1a41756496c3f855bf3ca6a73eff\\\" id=\\\"%E5%89%8D%E8%A8%80\\\"><a href=\\\"#%E5%89%8D%E8%A8%80\\\" class=\\\"anchor\\\"></a>前言</h2><p data-lines=\\\"1\\\" data-type=\\\"p\\\" data-sign=\\\"9d5aba8c294734c375d342ee2e1780b21\\\">为了探究变量自动转换的问题，我们首先需要知道为什么程序中需要有变量类型的存在？</p><p data-lines=\\\"2\\\" data-type=\\\"p\\\" data-sign=\\\"88a1381182777fe1beae78530fe090b72\\\">我们知道，人类发明的目的是为了更好得改善生活体验，其创造出的每个东西都有其存在的目的和价值。发明文字，是为了更好去进行个体交流；发明纸笔，是为了更好去传承经验和文明；而对于编程，其诞生的目的就是描述现实中的问题并丢给计算机快速解决。比如说，小明想要尽快搭车去学校，对于这个问题，由于选取的路线、车辆不同，转场时机不同，最后的结果可能有多种。对于人而言，一个个去模拟计算这个过程耗时极大的。而编程就是用计算机语言去描述这个问题，再利用计算机高效的处理效率快速解决问题。</p><p data-lines=\\\"2\\\" data-type=\\\"p\\\" data-sign=\\\"d649c1cf4c0d35e0bcd99502b08769742\\\">为了描述这个问题，我们需要先创建问题的主体（小明）以及主体作用的对象（学校）和行为（搭校车）。这里的主体和作用对象就是程序中需要声明的变量，而行为就是程序另外一个重要组成部分——函数。</p><p data-lines=\\\"2\\\" data-type=\\\"p\\\" data-sign=\\\"9c3e992a8712992743ec7d06818ac5542\\\">由于现实中对象的特征不同，因此转化为计算机变量对应的类型也不一样，常见的种类大致可以划分为：整型变量类型、字符串变量类型、浮点变量类型。本文主要围绕的，即是整型变量和浮点变量间的关系</p><h3 data-lines=\\\"1\\\" data-sign=\\\"65330317858b993c12952081c90c2020\\\" id=\\\"%E5%8F%98%E9%87%8F%E7%9A%84%E5%82%A8%E5%AD%98%E6%96%B9%E5%BC%8F\\\"><a href=\\\"#%E5%8F%98%E9%87%8F%E7%9A%84%E5%82%A8%E5%AD%98%E6%96%B9%E5%BC%8F\\\" class=\\\"anchor\\\"></a>变量的储存方式</h3><p data-lines=\\\"1\\\" data-type=\\\"p\\\" data-sign=\\\"882577c91528f74f753e19ac1cf318ca1\\\">我们都知道，计算机处理器的核心组件为二极管，本质上只能表示和处理二进制数据。而我们现在接触的编程语言之所以能够表示更加复杂的内容，是因为经过了计算机操作系统等软硬件的层层封装，把底层的二进制实现给隐藏起来。知道变量的二进制储存形式，将会对我们的代码理解、算法设计带来巨大的好处。</p><p data-lines=\\\"2\\\" data-type=\\\"p\\\" data-sign=\\\"36bd28600cd1767be3d51f2da4569cfd2\\\">计算机上的所有文件本质都是一串01二进制码，变量也不例外。</p><p data-lines=\\\"2\\\" data-type','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-26 21:50:39',15),(372,'标签管理',1,'com.wisteria.cms.controller.BlogTagController.add()','POST',1,'admin','研发部门','/cms/blogTags','127.0.0.1','内网IP','{\"color\":\"rgba(26, 255, 0, 1)\",\"id\":\"3\",\"name\":\"言和\",\"params\":{},\"status\":1}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-26 22:28:38',14),(373,'标签管理',2,'com.wisteria.cms.controller.BlogTagController.edit()','PUT',1,'admin','研发部门','/cms/blogTags','127.0.0.1','内网IP','{\"color\":\"rgba(26, 255, 0, 1)\",\"id\":\"3\",\"name\":\"言和\",\"params\":{},\"status\":0}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-26 22:28:55',4),(374,'专栏管理',1,'com.wisteria.cms.controller.BlogColumnController.add()','POST',1,'admin','研发部门','/cms/blogColumn','127.0.0.1','内网IP','{\"id\":\"3\",\"img\":\"/profile/upload/2025/09/26/a8ec8a13632762d0f703154e2fb41ffa513d279768b3_20250926222959A001.jpg\",\"introduce\":\"本专栏收集一些与极限竞速:地平线有关的文章\",\"name\":\"极限竞速:地平线\",\"params\":{},\"status\":0}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-26 22:30:00',6),(375,'分类管理',1,'com.wisteria.cms.controller.BlogClassifyController.add()','POST',1,'admin','研发部门','/cms/blogClassify','127.0.0.1','内网IP','{\"color\":\"rgba(30, 255, 0, 1)\",\"id\":\"3\",\"img\":\"/profile/upload/2025/09/26/preview2_20250926223042A002.jpg\",\"introduce\":\"本分类收集一些与Vue相关的文章\",\"name\":\"Vue\",\"params\":{},\"status\":1}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-26 22:30:48',7),(376,'分类管理',2,'com.wisteria.cms.controller.BlogClassifyController.edit()','PUT',1,'admin','研发部门','/cms/blogClassify','127.0.0.1','内网IP','{\"color\":\"rgba(30, 255, 0, 1)\",\"id\":\"3\",\"img\":\"/profile/upload/2025/09/26/preview2_20250926223042A002.jpg\",\"introduce\":\"本分类收集一些与Vue相关的文章\",\"name\":\"Vue\",\"params\":{},\"status\":0}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-26 22:30:54',5),(377,'随笔管理',1,'com.wisteria.cms.controller.BlogEssayController.add()','POST',1,'admin','研发部门','/cms/blogEssay','127.0.0.1','内网IP','{\"color\":\"rgba(30, 255, 0, 1)\",\"content\":\"<p>今天是我第一次发博客</p>\",\"id\":\"4\",\"params\":{},\"status\":0,\"title\":\"Hello World\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-26 22:31:21',7),(378,'随笔管理',3,'com.wisteria.cms.controller.BlogEssayController.remove()','DELETE',1,'admin','研发部门','/cms/blogEssay/4','127.0.0.1','内网IP','[\"4\"]','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-26 22:31:34',8),(379,'友链管理',2,'com.wisteria.cms.controller.BlogFriendLinksController.edit()','PUT',1,'admin','研发部门','/cms/blogFriendLinks','127.0.0.1','内网IP','{\"address\":\"https://www.bilibili.com\",\"color\":\"rgba(255, 0, 0, 1)\",\"id\":\"1\",\"img\":\"/profile/upload/2025/09/16/{e84fb869-5751-a948-9ed0-5106137a7e06}_20250916143715A001.jpg\",\"name\":\"\",\"params\":{},\"sentence\":\"嘉年华永不落幕\",\"status\":0}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-26 22:31:54',8),(380,'标签管理',1,'com.wisteria.cms.controller.BlogTagController.add()','POST',1,'admin','研发部门','/cms/blogTags','127.0.0.1','内网IP','{\"color\":\"rgba(255, 0, 0, 1)\",\"id\":\"4\",\"name\":\"ceshi\",\"params\":{},\"status\":1}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-26 22:35:46',4),(381,'标签管理',2,'com.wisteria.cms.controller.BlogTagController.edit()','PUT',1,'admin','研发部门','/cms/blogTags','127.0.0.1','内网IP','{\"color\":\"rgba(255, 0, 0, 1)\",\"id\":\"4\",\"name\":\"ceshi\",\"params\":{},\"status\":0}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-26 22:36:02',3),(382,'标签管理',2,'com.wisteria.cms.controller.BlogTagController.edit()','PUT',1,'admin','研发部门','/cms/blogTags','127.0.0.1','内网IP','{\"color\":\"rgba(26, 255, 0, 1)\",\"id\":\"3\",\"name\":\"言和\",\"params\":{},\"status\":1}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-26 22:36:22',4),(383,'专栏管理',3,'com.wisteria.cms.controller.BlogColumnController.remove()','DELETE',1,'admin','研发部门','/cms/blogColumn/3','127.0.0.1','内网IP','[\"3\"]','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-26 22:36:41',6),(384,'专栏管理',1,'com.wisteria.cms.controller.BlogColumnController.add()','POST',1,'admin','研发部门','/cms/blogColumn','127.0.0.1','内网IP','{\"id\":\"4\",\"img\":\"/profile/upload/2025/09/26/a8ec8a13632762d0f703154e2fb41ffa513d279768b3_20250926223654A003.jpg\",\"introduce\":\"地平线\",\"name\":\"地平线\",\"params\":{},\"status\":1}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-26 22:36:55',5),(385,'分类管理',2,'com.wisteria.cms.controller.BlogClassifyController.edit()','PUT',1,'admin','研发部门','/cms/blogClassify','127.0.0.1','内网IP','{\"color\":\"rgba(144, 238, 144, 1)\",\"id\":\"2\",\"img\":\"/profile/upload/2025/09/15/{e84fb869-5751-a948-9ed0-5106137a7e06}_20250915230411A002.jpg\",\"introduce\":\"收录与二刺螈相关的文章\",\"name\":\"二次元\",\"params\":{},\"status\":0}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-26 22:37:07',5),(386,'分类管理',2,'com.wisteria.cms.controller.BlogClassifyController.edit()','PUT',1,'admin','研发部门','/cms/blogClassify','127.0.0.1','内网IP','{\"color\":\"rgba(0, 217, 255, 1)\",\"id\":\"2\",\"img\":\"/profile/upload/2025/09/15/{e84fb869-5751-a948-9ed0-5106137a7e06}_20250915230411A002.jpg\",\"introduce\":\"收录与二刺螈相关的文章\",\"name\":\"二次元\",\"params\":{},\"status\":0}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-26 22:37:16',6),(387,'友链管理',1,'com.wisteria.cms.controller.BlogFriendLinksController.add()','POST',1,'admin','研发部门','/cms/blogFriendLinks','127.0.0.1','内网IP','{\"address\":\"\",\"color\":\"rgba(0, 206, 209, 1)\",\"id\":\"3\",\"img\":\"/profile/upload/2025/09/26/preview (2)_20250926223825A004.jpg\",\"name\":\"\",\"params\":{},\"sentence\":\"你好\",\"status\":0}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-26 22:38:39',6),(388,'文章管理',2,'com.wisteria.cms.controller.BlogArticleController.edit()','PUT',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"content\":\"<div data-inline-code-theme=\\\"red\\\" data-code-block-theme=\\\"tomorrow-night\\\"><h3 data-lines=\\\"1\\\" data-sign=\\\"705aa931996b60753d13ce0d3ced1601\\\" id=\\\"%E5%85%B3%E9%94%AE%E8%AF%8D111\\\" class=\\\"cherry-highlight-line\\\"><a href=\\\"#%E5%85%B3%E9%94%AE%E8%AF%8D111\\\" class=\\\"anchor\\\"></a>关键词111</h3><ul class=\\\"cherry-list__default\\\" data-sign=\\\"3d83990612248603aa2b55ffbceefb59\\\" data-lines=\\\"2\\\"><li><p>浮点数的数据储存方式</p></li><li><p>变量的自动转化</p></li></ul><h2 data-lines=\\\"1\\\" data-sign=\\\"ac9c1a41756496c3f855bf3ca6a73eff\\\" id=\\\"%E5%89%8D%E8%A8%80\\\"><a href=\\\"#%E5%89%8D%E8%A8%80\\\" class=\\\"anchor\\\"></a>前言</h2><p data-lines=\\\"1\\\" data-type=\\\"p\\\" data-sign=\\\"9d5aba8c294734c375d342ee2e1780b21\\\">为了探究变量自动转换的问题，我们首先需要知道为什么程序中需要有变量类型的存在？</p><p data-lines=\\\"2\\\" data-type=\\\"p\\\" data-sign=\\\"88a1381182777fe1beae78530fe090b72\\\">我们知道，人类发明的目的是为了更好得改善生活体验，其创造出的每个东西都有其存在的目的和价值。发明文字，是为了更好去进行个体交流；发明纸笔，是为了更好去传承经验和文明；而对于编程，其诞生的目的就是描述现实中的问题并丢给计算机快速解决。比如说，小明想要尽快搭车去学校，对于这个问题，由于选取的路线、车辆不同，转场时机不同，最后的结果可能有多种。对于人而言，一个个去模拟计算这个过程耗时极大的。而编程就是用计算机语言去描述这个问题，再利用计算机高效的处理效率快速解决问题。</p><p data-lines=\\\"2\\\" data-type=\\\"p\\\" data-sign=\\\"d649c1cf4c0d35e0bcd99502b08769742\\\">为了描述这个问题，我们需要先创建问题的主体（小明）以及主体作用的对象（学校）和行为（搭校车）。这里的主体和作用对象就是程序中需要声明的变量，而行为就是程序另外一个重要组成部分——函数。</p><p data-lines=\\\"2\\\" data-type=\\\"p\\\" data-sign=\\\"9c3e992a8712992743ec7d06818ac5542\\\">由于现实中对象的特征不同，因此转化为计算机变量对应的类型也不一样，常见的种类大致可以划分为：整型变量类型、字符串变量类型、浮点变量类型。本文主要围绕的，即是整型变量和浮点变量间的关系</p><h3 data-lines=\\\"1\\\" data-sign=\\\"65330317858b993c12952081c90c2020\\\" id=\\\"%E5%8F%98%E9%87%8F%E7%9A%84%E5%82%A8%E5%AD%98%E6%96%B9%E5%BC%8F\\\"><a href=\\\"#%E5%8F%98%E9%87%8F%E7%9A%84%E5%82%A8%E5%AD%98%E6%96%B9%E5%BC%8F\\\" class=\\\"anchor\\\"></a>变量的储存方式</h3><p data-lines=\\\"1\\\" data-type=\\\"p\\\" data-sign=\\\"882577c91528f74f753e19ac1cf318ca1\\\">我们都知道，计算机处理器的核心组件为二极管，本质上只能表示和处理二进制数据。而我们现在接触的编程语言之所以能够表示更加复杂的内容，是因为经过了计算机操作系统等软硬件的层层封装，把底层的二进制实现给隐藏起来。知道变量的二进制储存形式，将会对我们的代码理解、算法设计带来巨大的好处。</p><p data-lines=\\\"2\\\" data-type=\\\"p\\\" data-sign=\\\"36bd28600cd1767be3d51f2da4569cfd2\\\">计算机上的所有文件本质都是一串01二进制码，变','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-26 22:39:43',9),(389,'标签管理',3,'com.wisteria.cms.controller.BlogTagController.remove()','DELETE',1,'admin','研发部门','/cms/blogTags/1','127.0.0.1','内网IP','[\"1\"]','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-29 15:57:54',14),(390,'标签管理',3,'com.wisteria.cms.controller.BlogTagController.remove()','DELETE',1,'admin','研发部门','/cms/blogTags/2','127.0.0.1','内网IP','[\"2\"]','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-29 15:57:56',5),(391,'标签管理',3,'com.wisteria.cms.controller.BlogTagController.remove()','DELETE',1,'admin','研发部门','/cms/blogTags/3','127.0.0.1','内网IP','[\"3\"]','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-29 15:57:57',4),(392,'标签管理',3,'com.wisteria.cms.controller.BlogTagController.remove()','DELETE',1,'admin','研发部门','/cms/blogTags/4','127.0.0.1','内网IP','[\"4\"]','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-29 15:57:59',4),(393,'标签管理',1,'com.wisteria.cms.controller.BlogTagController.add()','POST',1,'admin','研发部门','/cms/blogTags','127.0.0.1','内网IP','{\"color\":\"rgba(0, 255, 8, 1)\",\"id\":\"5\",\"name\":\"Vue\",\"params\":{},\"status\":0}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-29 15:58:09',10),(394,'标签管理',1,'com.wisteria.cms.controller.BlogTagController.add()','POST',1,'admin','研发部门','/cms/blogTags','127.0.0.1','内网IP','{\"color\":\"rgba(255, 221, 0, 1)\",\"id\":\"6\",\"name\":\"HTML\",\"params\":{},\"status\":0}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-29 15:58:21',5),(395,'标签管理',1,'com.wisteria.cms.controller.BlogTagController.add()','POST',1,'admin','研发部门','/cms/blogTags','127.0.0.1','内网IP','{\"color\":\"rgba(0, 204, 255, 1)\",\"id\":\"7\",\"name\":\"CSS\",\"params\":{},\"status\":0}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-29 15:58:34',5),(396,'标签管理',1,'com.wisteria.cms.controller.BlogTagController.add()','POST',1,'admin','研发部门','/cms/blogTags','127.0.0.1','内网IP','{\"color\":\"rgba(234, 255, 0, 1)\",\"id\":\"8\",\"name\":\"JavaScript\",\"params\":{},\"status\":0}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-29 15:58:52',4),(397,'标签管理',1,'com.wisteria.cms.controller.BlogTagController.add()','POST',1,'admin','研发部门','/cms/blogTags','127.0.0.1','内网IP','{\"color\":\"rgba(102, 204, 255, 1)\",\"id\":\"9\",\"name\":\"洛天依\",\"params\":{},\"status\":0}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-29 15:59:08',6),(398,'文章管理',2,'com.wisteria.cms.controller.BlogArticleController.edit()','PUT',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"content\":\"<div data-inline-code-theme=\\\"red\\\" data-code-block-theme=\\\"tomorrow-night\\\"></div>\",\"contentMarkdown\":\"### 关键词111\\n- 浮点数的数据储存方式\\n- 变量的自动转化\\n## 前言\\n为了探究变量自动转换的问题，我们首先需要知道为什么程序中需要有变量类型的存在？\\n\\n我们知道，人类发明的目的是为了更好得改善生活体验，其创造出的每个东西都有其存在的目的和价值。发明文字，是为了更好去进行个体交流；发明纸笔，是为了更好去传承经验和文明；而对于编程，其诞生的目的就是描述现实中的问题并丢给计算机快速解决。比如说，小明想要尽快搭车去学校，对于这个问题，由于选取的路线、车辆不同，转场时机不同，最后的结果可能有多种。对于人而言，一个个去模拟计算这个过程耗时极大的。而编程就是用计算机语言去描述这个问题，再利用计算机高效的处理效率快速解决问题。\\n\\n为了描述这个问题，我们需要先创建问题的主体（小明）以及主体作用的对象（学校）和行为（搭校车）。这里的主体和作用对象就是程序中需要声明的变量，而行为就是程序另外一个重要组成部分——函数。\\n\\n由于现实中对象的特征不同，因此转化为计算机变量对应的类型也不一样，常见的种类大致可以划分为：整型变量类型、字符串变量类型、浮点变量类型。本文主要围绕的，即是整型变量和浮点变量间的关系\\n### 变量的储存方式\\n我们都知道，计算机处理器的核心组件为二极管，本质上只能表示和处理二进制数据。而我们现在接触的编程语言之所以能够表示更加复杂的内容，是因为经过了计算机操作系统等软硬件的层层封装，把底层的二进制实现给隐藏起来。知道变量的二进制储存形式，将会对我们的代码理解、算法设计带来巨大的好处。\\n\\n计算机上的所有文件本质都是一串01二进制码，变量也不例外。\\n\\n在学习字符串部分，我们不难知道，在相同编码规范下的字符，其实际储存的数值和真实数据之间是一个一一映射的关系。拿ASCLL编码举例，字符a对应数值97，二进制数值01100001（8bit，1Byte），于是我们可以通过这样的映射规则去利用二进制编码储存我们想要的数据。\\n\\n整型变量类型和浮点变量类型都是数的类型，本身组成部分就可以用二进制来表示，因此不需要实际数据和储存数据之间的转化关系表，只需要处理其中的正负值、小数值即可。\\n#### 整型变量的储存方式\\n按照需求，整型变量需要能表示一定范围内的整数，包括正数以及负数。正数可以直接用二进制码进行表示，而为了解决负数表示的问题，编程语言开发者引入了一个补码的形式\\n\\n##### 补码\\n补码的目的是实现正负数的储存、将减法转变为加法以及统一正负数的储存与运算，转换规则如下：\\n**正数补码:**与原码相同\\n例如：十进制 `5`（假设用 8 位存储）\\n原码 = 补码 = `00000101`\\n**负数补码**：先取其绝对值原码，再按位取反，最后加1\\n例如：十进制 `-5`（8 位存储）\\n绝对值原码：`00000101`\\n反码：（按位取反）：`11111010`\\n补码（反码 + 1）：`11111011`\\n按位取反后的反码与源码相加能溢出归零，因此这里的取反相当于取了一个可消去原码数值的”负数，实现了负数的表示（类比自然数中的相反数定义：两个数相加等于零，则一个数就是另一个数的负值）\\n同时，取反前后的二进制码普遍的特点是第一个二进制位正数为0，负数为1。为了统一规范，定第一个二进制位为符号位，因此，n字节的整型变量可表示范围为\\n$-2^{(n-1)} \\\\sim 2^{(n-1)}-1$\\n$Range : -32768 \\\\sim 32767$\\nint 变量类型对应4字节空间，可以储存的整数数范围为：\\n$Boundary = 2^{(n-1)} =2^{ (4*4-1)} = 2^{15} = 32768$\\n### 浮点数储存方式\\n\\n>因为本人也没有系统性了解浮点数储存方式，因此暂贴一篇文章，留待后面进行补充\\n\\n参考资料：[zhuanlan.zhihu.com](https://zhuanlan.zhihu.com/p/343033661)\\n## 变量的自动转化\\n\\n在计算机编程中，时常会遇到不同类型的数值变量计算问题。对于这个问题，理论上应该是先把所有参与运算的变量统一为标准类型，然后再进行计算，确保计算方式以及存储精度的统一。\\n不过，刚刚学习C语言的小家伙往往意识不到变量不统一带来的问题，经常出现计算表达式中int、float、double互用的场景，但又能正常运行，这是什么原因呢？\\n### 万能的编译器\\n\\n>现代编译','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-29 21:51:09',55),(399,'文章管理',2,'com.wisteria.cms.controller.BlogArticleController.edit()','PUT',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"classify\":\"1\",\"columnsList\":\"1\",\"createtime\":\"2025-09-26 20:46:34\",\"editor\":\"0\",\"id\":3,\"imgLink\":\"https://kfwimg.kafan.cn/upload/image/20250307/20250307144819_82844.png\",\"imgType\":\"1\",\"introduce\":\"3 月 7 日消息，科技媒体 Android Police 今天(3 月 7 日)发布博文，报道称谷歌为安卓系统发布了原生 Linux Terminal 终端应用，支持在虚拟机中运行 Debian 系统。\",\"isTop\":\"0\",\"params\":{},\"source\":\"https://www.kafan.cn/news/25001.html\",\"status\":\"0\",\"tags\":\"洛天依,乐正绫\",\"title\":\"谷歌安卓原生 Linux Terminal 终端应用上线\",\"type\":\"1\",\"updatetime\":\"2025-09-26 20:46:34\",\"views\":\"0\",\"words\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-29 22:21:59',9),(400,'角色管理',2,'com.wisteria.web.controller.system.SysRoleController.edit()','PUT',1,'admin','研发部门','/system/role','127.0.0.1','内网IP','{\"admin\":false,\"createTime\":\"2025-09-15 21:29:30\",\"dataScope\":\"2\",\"delFlag\":\"0\",\"deptCheckStrictly\":true,\"flag\":false,\"menuCheckStrictly\":true,\"menuIds\":[2000,2007,2013,2019,2025,2031,2049,2008,2014,2020,2026,2032,2050,1,100,1000,1001,1002,1003,1004,1005,1006,101,1007,1008,1009,1010,1011,102,1012,1013,1014,1015,103,1016,1017,1018,1019,104,1020,1021,1022,1023,1024,105,1025,1026,1027,1028,1029,106,1030,1031,1032,1033,1034,107,1035,1036,1037,1038,108,500,1039,1040,1041,501,1042,1043,1044,1045,2,109,1046,1047,1048,110,1049,1050,1051,1052,1053,1054,111,112,113,114,3,115,116,1055,1056,1057,1058,1059,1060,117,4],\"params\":{},\"remark\":\"普通角色\",\"roleId\":2,\"roleKey\":\"common\",\"roleName\":\"普通角色\",\"roleSort\":2,\"status\":\"0\",\"updateBy\":\"admin\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-30 09:54:52',55),(401,'用户管理',2,'com.wisteria.web.controller.system.SysUserController.edit()','PUT',1,'admin','研发部门','/system/user','127.0.0.1','内网IP','{\"admin\":true,\"avatar\":\"\",\"createBy\":\"admin\",\"createTime\":\"2025-09-15 21:29:29\",\"delFlag\":\"0\",\"dept\":{\"ancestors\":\"0,100,101\",\"children\":[],\"deptId\":103,\"deptName\":\"研发部门\",\"leader\":\"若依\",\"orderNum\":1,\"params\":{},\"parentId\":101,\"status\":\"0\"},\"deptId\":103,\"email\":\"ry@163.com\",\"loginDate\":\"2025-09-30 15:53:22\",\"loginIp\":\"127.0.0.1\",\"nickName\":\"Wisteria\",\"params\":{},\"phonenumber\":\"15888888888\",\"postIds\":[1],\"remark\":\"管理员\",\"roleIds\":[1],\"roles\":[{\"admin\":true,\"dataScope\":\"1\",\"deptCheckStrictly\":false,\"flag\":false,\"menuCheckStrictly\":false,\"params\":{},\"roleId\":1,\"roleKey\":\"admin\",\"roleName\":\"超级管理员\",\"roleSort\":1,\"status\":\"0\"}],\"sex\":\"0\",\"status\":\"0\",\"userId\":1,\"userName\":\"admin\"}',NULL,1,'不允许操作超级管理员用户','2025-09-30 16:03:29',7),(402,'文章管理',2,'com.wisteria.cms.controller.BlogArticleController.edit()','PUT',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"content\":\"<div data-inline-code-theme=\\\"red\\\" data-code-block-theme=\\\"tomorrow-night\\\"><h3 data-lines=\\\"1\\\" data-sign=\\\"ec126321a81ee64fc162216ad45b92f6\\\" id=\\\"%E5%85%B3%E9%94%AE%E8%AF%8D\\\"><a href=\\\"#%E5%85%B3%E9%94%AE%E8%AF%8D\\\" class=\\\"anchor\\\"></a>关键词</h3>\\n<ul class=\\\"cherry-list__default\\\" data-sign=\\\"3d83990612248603aa2b55ffbceefb59\\\" data-lines=\\\"2\\\"><li><p>浮点数的数据储存方式</p></li><li><p>变量的自动转化</p></li></ul><h2 data-lines=\\\"1\\\" data-sign=\\\"ac9c1a41756496c3f855bf3ca6a73eff\\\" id=\\\"%E5%89%8D%E8%A8%80\\\"><a href=\\\"#%E5%89%8D%E8%A8%80\\\" class=\\\"anchor\\\"></a>前言</h2><p data-lines=\\\"1\\\" data-type=\\\"p\\\" data-sign=\\\"9d5aba8c294734c375d342ee2e1780b21\\\">为了探究变量自动转换的问题，我们首先需要知道为什么程序中需要有变量类型的存在？</p><p data-lines=\\\"2\\\" data-type=\\\"p\\\" data-sign=\\\"88a1381182777fe1beae78530fe090b72\\\">我们知道，人类发明的目的是为了更好得改善生活体验，其创造出的每个东西都有其存在的目的和价值。发明文字，是为了更好去进行个体交流；发明纸笔，是为了更好去传承经验和文明；而对于编程，其诞生的目的就是描述现实中的问题并丢给计算机快速解决。比如说，小明想要尽快搭车去学校，对于这个问题，由于选取的路线、车辆不同，转场时机不同，最后的结果可能有多种。对于人而言，一个个去模拟计算这个过程耗时极大的。而编程就是用计算机语言去描述这个问题，再利用计算机高效的处理效率快速解决问题。</p><p data-lines=\\\"2\\\" data-type=\\\"p\\\" data-sign=\\\"d649c1cf4c0d35e0bcd99502b08769742\\\">为了描述这个问题，我们需要先创建问题的主体（小明）以及主体作用的对象（学校）和行为（搭校车）。这里的主体和作用对象就是程序中需要声明的变量，而行为就是程序另外一个重要组成部分——函数。</p><p data-lines=\\\"2\\\" data-type=\\\"p\\\" data-sign=\\\"9c3e992a8712992743ec7d06818ac5542\\\">由于现实中对象的特征不同，因此转化为计算机变量对应的类型也不一样，常见的种类大致可以划分为：整型变量类型、字符串变量类型、浮点变量类型。本文主要围绕的，即是整型变量和浮点变量间的关系</p><h3 data-lines=\\\"1\\\" data-sign=\\\"65330317858b993c12952081c90c2020\\\" id=\\\"%E5%8F%98%E9%87%8F%E7%9A%84%E5%82%A8%E5%AD%98%E6%96%B9%E5%BC%8F\\\"><a href=\\\"#%E5%8F%98%E9%87%8F%E7%9A%84%E5%82%A8%E5%AD%98%E6%96%B9%E5%BC%8F\\\" class=\\\"anchor\\\"></a>变量的储存方式</h3><p data-lines=\\\"1\\\" data-type=\\\"p\\\" data-sign=\\\"882577c91528f74f753e19ac1cf318ca1\\\">我们都知道，计算机处理器的核心组件为二极管，本质上只能表示和处理二进制数据。而我们现在接触的编程语言之所以能够表示更加复杂的内容，是因为经过了计算机操作系统等软硬件的层层封装，把底层的二进制实现给隐藏起来。知道变量的二进制储存形式，将会对我们的代码理解、算法设计带来巨大的好处。</p><p data-lines=\\\"2\\\" data-type=\\\"p\\\" data-sign=\\\"36bd28600cd1767be3d51f2da4569cfd2\\\">计算机上的所有文件本质都是一串01二进制码，变量也不例外。</p><p data-lines=\\\"2\\\" data-type','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-30 17:07:52',45),(403,'文章管理',2,'com.wisteria.cms.controller.BlogArticleController.edit()','PUT',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"content\":\"<div data-inline-code-theme=\\\"red\\\" data-code-block-theme=\\\"tomorrow-night\\\"><h3 data-lines=\\\"1\\\" data-sign=\\\"705aa931996b60753d13ce0d3ced1601\\\" id=\\\"%E5%85%B3%E9%94%AE%E8%AF%8D111\\\"><a href=\\\"#%E5%85%B3%E9%94%AE%E8%AF%8D111\\\" class=\\\"anchor\\\"></a>关键词111</h3>\\n<ul class=\\\"cherry-list__default\\\" data-sign=\\\"3d83990612248603aa2b55ffbceefb59\\\" data-lines=\\\"2\\\"><li><p>浮点数的数据储存方式</p></li><li><p>变量的自动转化</p></li></ul><h2 data-lines=\\\"1\\\" data-sign=\\\"ac9c1a41756496c3f855bf3ca6a73eff\\\" id=\\\"%E5%89%8D%E8%A8%80\\\"><a href=\\\"#%E5%89%8D%E8%A8%80\\\" class=\\\"anchor\\\"></a>前言</h2><p data-lines=\\\"1\\\" data-type=\\\"p\\\" data-sign=\\\"9d5aba8c294734c375d342ee2e1780b21\\\">为了探究变量自动转换的问题，我们首先需要知道为什么程序中需要有变量类型的存在？</p><p data-lines=\\\"2\\\" data-type=\\\"p\\\" data-sign=\\\"88a1381182777fe1beae78530fe090b72\\\">我们知道，人类发明的目的是为了更好得改善生活体验，其创造出的每个东西都有其存在的目的和价值。发明文字，是为了更好去进行个体交流；发明纸笔，是为了更好去传承经验和文明；而对于编程，其诞生的目的就是描述现实中的问题并丢给计算机快速解决。比如说，小明想要尽快搭车去学校，对于这个问题，由于选取的路线、车辆不同，转场时机不同，最后的结果可能有多种。对于人而言，一个个去模拟计算这个过程耗时极大的。而编程就是用计算机语言去描述这个问题，再利用计算机高效的处理效率快速解决问题。</p><p data-lines=\\\"2\\\" data-type=\\\"p\\\" data-sign=\\\"d649c1cf4c0d35e0bcd99502b08769742\\\">为了描述这个问题，我们需要先创建问题的主体（小明）以及主体作用的对象（学校）和行为（搭校车）。这里的主体和作用对象就是程序中需要声明的变量，而行为就是程序另外一个重要组成部分——函数。</p><p data-lines=\\\"2\\\" data-type=\\\"p\\\" data-sign=\\\"9c3e992a8712992743ec7d06818ac5542\\\">由于现实中对象的特征不同，因此转化为计算机变量对应的类型也不一样，常见的种类大致可以划分为：整型变量类型、字符串变量类型、浮点变量类型。本文主要围绕的，即是整型变量和浮点变量间的关系</p><h3 data-lines=\\\"1\\\" data-sign=\\\"65330317858b993c12952081c90c2020\\\" id=\\\"%E5%8F%98%E9%87%8F%E7%9A%84%E5%82%A8%E5%AD%98%E6%96%B9%E5%BC%8F\\\"><a href=\\\"#%E5%8F%98%E9%87%8F%E7%9A%84%E5%82%A8%E5%AD%98%E6%96%B9%E5%BC%8F\\\" class=\\\"anchor\\\"></a>变量的储存方式</h3><p data-lines=\\\"1\\\" data-type=\\\"p\\\" data-sign=\\\"882577c91528f74f753e19ac1cf318ca1\\\">我们都知道，计算机处理器的核心组件为二极管，本质上只能表示和处理二进制数据。而我们现在接触的编程语言之所以能够表示更加复杂的内容，是因为经过了计算机操作系统等软硬件的层层封装，把底层的二进制实现给隐藏起来。知道变量的二进制储存形式，将会对我们的代码理解、算法设计带来巨大的好处。</p><p data-lines=\\\"2\\\" data-type=\\\"p\\\" data-sign=\\\"36bd28600cd1767be3d51f2da4569cfd2\\\">计算机上的所有文件本质都是一串01二进制码，变量也不例外。</p><p data-lines=\\\"2\\\" ','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-30 17:09:29',20),(404,'文章管理',2,'com.wisteria.cms.controller.BlogArticleController.edit()','PUT',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"classify\":\"1\",\"columnsList\":\"1\",\"createtime\":\"2025-09-26 20:46:34\",\"editor\":\"0\",\"id\":3,\"imgLink\":\"https://kfwimg.kafan.cn/upload/image/20250307/20250307144819_82844.png\",\"imgType\":\"1\",\"introduce\":\"3 月 7 日消息，科技媒体 Android Police 今天(3 月 7 日)发布博文，报道称谷歌为安卓系统发布了原生 Linux Terminal 终端应用，支持在虚拟机中运行 Debian 系统。\",\"isTop\":\"0\",\"params\":{},\"source\":\"https://img-baofun.zhhainiao.com/pcwallpaper_ugc/static/3c9af28d3519b1d93665872fed1cc43b.jpg?x-oss-process=image%2fresize%2cm_lfit%2cw_3840%2ch_2160\",\"status\":\"0\",\"tags\":\"洛天依,乐正绫\",\"title\":\"谷歌安卓原生 Linux Terminal 终端应用上线\",\"type\":\"1\",\"updatetime\":\"2025-09-26 20:46:34\",\"views\":\"0\",\"words\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-30 17:24:51',6),(405,'文章管理',2,'com.wisteria.cms.controller.BlogArticleController.edit()','PUT',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"classify\":\"1\",\"columnsList\":\"1\",\"createtime\":\"2025-09-26 20:46:34\",\"editor\":\"0\",\"id\":3,\"imgLink\":\"https://img-baofun.zhhainiao.com/pcwallpaper_ugc/static/3c9af28d3519b1d93665872fed1cc43b.jpg?x-oss-process=image%2fresize%2cm_lfit%2cw_3840%2ch_2160\",\"imgType\":\"1\",\"introduce\":\"3 月 7 日消息，科技媒体 Android Police 今天(3 月 7 日)发布博文，报道称谷歌为安卓系统发布了原生 Linux Terminal 终端应用，支持在虚拟机中运行 Debian 系统。\",\"isTop\":\"0\",\"params\":{},\"source\":\"https://www.kafan.cn/news/25001.html\",\"status\":\"0\",\"tags\":\"洛天依,乐正绫\",\"title\":\"谷歌安卓原生 Linux Terminal 终端应用上线\",\"type\":\"1\",\"updatetime\":\"2025-09-26 20:46:34\",\"views\":\"0\",\"words\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-30 17:27:19',8),(406,'文章管理',2,'com.wisteria.cms.controller.BlogArticleController.edit()','PUT',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"classify\":\"1\",\"columnsList\":\"1\",\"createtime\":\"2025-09-26 20:46:34\",\"editor\":\"0\",\"id\":3,\"imgLink\":\"https://img-baofun.zhhainiao.com/pcwallpaper_ugc/static/3c9af28d3519b1d93665872fed1cc43b.jpg?x-oss-process=image%2fresize%2cm_lfit%2cw_3840%2ch_2160\",\"imgType\":\"1\",\"introduce\":\"3 月 7 日消息，科技媒体 Android Police 今天(3 月 7 日)发布博文，报道称谷歌为安卓系统发布了原生 Linux Terminal 终端应用，支持在虚拟机中运行 Debian 系统。\",\"isTop\":\"0\",\"params\":{},\"source\":\"https://www.kafan.cn/news/25001.html\",\"status\":\"0\",\"tags\":\"JavaScript,Vue\",\"title\":\"谷歌安卓原生 Linux Terminal 终端应用上线\",\"type\":\"1\",\"updatetime\":\"2025-09-26 20:46:34\",\"views\":\"0\",\"words\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-30 21:39:15',44),(407,'随笔管理',2,'com.wisteria.cms.controller.BlogEssayController.edit()','PUT',1,'admin','研发部门','/cms/blogEssay','127.0.0.1','内网IP','{\"color\":\"rgba(0, 255, 21, 1)\",\"content\":\"<p>嗨嗨嗨<img src=\\\"/dev-api/profile/upload/2025/09/15/4F47BDA4C1C14641789CB612D442AF9B_20250915232846A001.jpg\\\"></p>\",\"createtime\":\"2025-09-15 23:28:47\",\"id\":\"2\",\"params\":{},\"status\":0,\"title\":\"整蛊大法\",\"updatetime\":\"2025-09-30 14:28:27\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-09-30 22:28:27',11),(408,'友链管理',2,'com.wisteria.cms.controller.BlogFriendLinksController.edit()','PUT',1,'admin','研发部门','/cms/blogFriendLinks','127.0.0.1','内网IP','{\"address\":\"\",\"color\":\"rgba(255, 120, 0, 1)\",\"id\":\"2\",\"img\":\"/profile/upload/2025/09/16/8cc3bbb8473f1870cd0ccafd2c9a1986331850542_20250916144010A002.png\",\"name\":\"\",\"params\":{},\"sentence\":\"测试\",\"status\":0}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-01 00:04:38',58),(409,'友链管理',1,'com.wisteria.cms.controller.BlogFriendLinksController.add()','POST',1,'admin','研发部门','/cms/blogFriendLinks','127.0.0.1','内网IP','{\"address\":\"https://space.bilibili.com/1048720659?spm_id_from=333.1007.0.0\",\"color\":\"rgba(102, 204, 255, 1)\",\"id\":\"4\",\"img\":\"/profile/upload/2025/10/01/哆啦A梦头像_20251001000550A001.jpg\",\"name\":\"藤Wisteria\",\"params\":{},\"sentence\":\"挑战无处不在，为梦越战越勇！\",\"status\":0}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-01 00:05:51',18),(410,'友链管理',1,'com.wisteria.cms.controller.BlogFriendLinksController.add()','POST',1,'admin','研发部门','/cms/blogFriendLinks','127.0.0.1','内网IP','{\"address\":\"https://space.bilibili.com/1048720659?spm_id_from=333.1007.0.0\",\"color\":\"rgba(0, 0, 0, 1)\",\"id\":\"5\",\"img\":\"/profile/upload/2025/10/01/8920e6741fc2808cce5b81bc27abdbda291655d3.png@128w_128h_1c_1s_20251001001222A002.jpg\",\"name\":\"\",\"params\":{},\"sentence\":\"喜欢的话就坚持吧！\",\"status\":0}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-01 00:12:23',12),(411,'友链管理',2,'com.wisteria.cms.controller.BlogFriendLinksController.edit()','PUT',1,'admin','研发部门','/cms/blogFriendLinks','127.0.0.1','内网IP','{\"address\":\"\",\"color\":\"rgba(0, 0, 0, 1)\",\"id\":\"5\",\"img\":\"/profile/upload/2025/10/01/8920e6741fc2808cce5b81bc27abdbda291655d3.png@128w_128h_1c_1s_20251001001222A002.jpg\",\"name\":\"\",\"params\":{},\"sentence\":\"喜欢的话就坚持吧！\",\"status\":0}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-01 00:13:24',37),(412,'文章管理',2,'com.wisteria.cms.controller.BlogArticleController.edit()','PUT',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"content\":\"<div data-inline-code-theme=\\\"red\\\" data-code-block-theme=\\\"tomorrow-night\\\"></div>\",\"contentMarkdown\":\"### 关键词111\\n- 浮点数的数据储存方式\\n- 变量的自动转化\\n## 前言\\n为了探究变量自动转换的问题，我们首先需要知道为什么程序中需要有变量类型的存在？\\n\\n我们知道，人类发明的目的是为了更好得改善生活体验，其创造出的每个东西都有其存在的目的和价值。发明文字，是为了更好去进行个体交流；发明纸笔，是为了更好去传承经验和文明；而对于编程，其诞生的目的就是描述现实中的问题并丢给计算机快速解决。比如说，小明想要尽快搭车去学校，对于这个问题，由于选取的路线、车辆不同，转场时机不同，最后的结果可能有多种。对于人而言，一个个去模拟计算这个过程耗时极大的。而编程就是用计算机语言去描述这个问题，再利用计算机高效的处理效率快速解决问题。\\n\\n为了描述这个问题，我们需要先创建问题的主体（小明）以及主体作用的对象（学校）和行为（搭校车）。这里的主体和作用对象就是程序中需要声明的变量，而行为就是程序另外一个重要组成部分——函数。\\n\\n由于现实中对象的特征不同，因此转化为计算机变量对应的类型也不一样，常见的种类大致可以划分为：整型变量类型、字符串变量类型、浮点变量类型。本文主要围绕的，即是整型变量和浮点变量间的关系\\n### 变量的储存方式\\n我们都知道，计算机处理器的核心组件为二极管，本质上只能表示和处理二进制数据。而我们现在接触的编程语言之所以能够表示更加复杂的内容，是因为经过了计算机操作系统等软硬件的层层封装，把底层的二进制实现给隐藏起来。知道变量的二进制储存形式，将会对我们的代码理解、算法设计带来巨大的好处。\\n\\n计算机上的所有文件本质都是一串01二进制码，变量也不例外。\\n\\n在学习字符串部分，我们不难知道，在相同编码规范下的字符，其实际储存的数值和真实数据之间是一个一一映射的关系。拿ASCLL编码举例，字符a对应数值97，二进制数值01100001（8bit，1Byte），于是我们可以通过这样的映射规则去利用二进制编码储存我们想要的数据。\\n\\n整型变量类型和浮点变量类型都是数的类型，本身组成部分就可以用二进制来表示，因此不需要实际数据和储存数据之间的转化关系表，只需要处理其中的正负值、小数值即可。\\n#### 整型变量的储存方式\\n按照需求，整型变量需要能表示一定范围内的整数，包括正数以及负数。正数可以直接用二进制码进行表示，而为了解决负数表示的问题，编程语言开发者引入了一个补码的形式\\n\\n##### 补码\\n补码的目的是实现正负数的储存、将减法转变为加法以及统一正负数的储存与运算，转换规则如下：\\n**正数补码:**与原码相同\\n例如：十进制 `5`（假设用 8 位存储）\\n原码 = 补码 = `00000101`\\n**负数补码**：先取其绝对值原码，再按位取反，最后加1\\n例如：十进制 `-5`（8 位存储）\\n绝对值原码：`00000101`\\n反码：（按位取反）：`11111010`\\n补码（反码 + 1）：`11111011`\\n按位取反后的反码与源码相加能溢出归零，因此这里的取反相当于取了一个可消去原码数值的”负数，实现了负数的表示（类比自然数中的相反数定义：两个数相加等于零，则一个数就是另一个数的负值）\\n同时，取反前后的二进制码普遍的特点是第一个二进制位正数为0，负数为1。为了统一规范，定第一个二进制位为符号位，因此，n字节的整型变量可表示范围为\\n$-2^{(n-1)} \\\\sim 2^{(n-1)}-1$\\n$Range : -32768 \\\\sim 32767$\\nint 变量类型对应4字节空间，可以储存的整数数范围为：\\n$Boundary = 2^{(n-1)} =2^{ (4*4-1)} = 2^{15} = 32768$\\n### 浮点数储存方式\\n\\n>因为本人也没有系统性了解浮点数储存方式，因此暂贴一篇文章，留待后面进行补充\\n\\n参考资料：[zhuanlan.zhihu.com](https://zhuanlan.zhihu.com/p/343033661)\\n## 变量的自动转化\\n\\n在计算机编程中，时常会遇到不同类型的数值变量计算问题。对于这个问题，理论上应该是先把所有参与运算的变量统一为标准类型，然后再进行计算，确保计算方式以及存储精度的统一。\\n不过，刚刚学习C语言的小家伙往往意识不到变量不统一带来的问题，经常出现计算表达式中int、float、double互用的场景，但又能正常运行，这是什么原因呢？\\n### 万能的编译器\\n\\n>现代编译','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 12:26:41',34),(413,'文章管理',2,'com.wisteria.cms.controller.BlogArticleController.edit()','PUT',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"classify\":\"1\",\"columnsList\":\"1\",\"createtime\":\"2025-09-26 20:46:34\",\"editor\":\"0\",\"id\":3,\"imgLink\":\"https://img-baofun.zhhainiao.com/pcwallpaper_ugc/static/3c9af28d3519b1d93665872fed1cc43b.jpg?x-oss-process=image%2fresize%2cm_lfit%2cw_3840%2ch_2160\",\"imgType\":\"1\",\"introduce\":\"3 月 7 日消息，科技媒体 Android Police 今天(3 月 7 日)发布博文，报道称谷歌为安卓系统发布了原生 Linux Terminal 终端应用，支持在虚拟机中运行 Debian 系统。\",\"isTop\":\"1\",\"params\":{},\"source\":\"https://www.kafan.cn/news/25001.html\",\"status\":\"0\",\"tags\":\"JavaScript,Vue\",\"title\":\"谷歌安卓原生 Linux Terminal 终端应用上线\",\"type\":\"1\",\"updatetime\":\"2025-09-26 20:46:34\",\"views\":\"0\",\"words\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 12:29:03',8),(414,'文章管理',2,'com.wisteria.cms.controller.BlogArticleController.edit()','PUT',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"content\":\"<div data-inline-code-theme=\\\"red\\\" data-code-block-theme=\\\"tomorrow-night\\\"></div>\",\"contentMarkdown\":\"### 关键词111\\n- 浮点数的数据储存方式\\n- 变量的自动转化\\n## 前言\\n为了探究变量自动转换的问题，我们首先需要知道为什么程序中需要有变量类型的存在？\\n\\n我们知道，人类发明的目的是为了更好得改善生活体验，其创造出的每个东西都有其存在的目的和价值。发明文字，是为了更好去进行个体交流；发明纸笔，是为了更好去传承经验和文明；而对于编程，其诞生的目的就是描述现实中的问题并丢给计算机快速解决。比如说，小明想要尽快搭车去学校，对于这个问题，由于选取的路线、车辆不同，转场时机不同，最后的结果可能有多种。对于人而言，一个个去模拟计算这个过程耗时极大的。而编程就是用计算机语言去描述这个问题，再利用计算机高效的处理效率快速解决问题。\\n\\n为了描述这个问题，我们需要先创建问题的主体（小明）以及主体作用的对象（学校）和行为（搭校车）。这里的主体和作用对象就是程序中需要声明的变量，而行为就是程序另外一个重要组成部分——函数。\\n\\n由于现实中对象的特征不同，因此转化为计算机变量对应的类型也不一样，常见的种类大致可以划分为：整型变量类型、字符串变量类型、浮点变量类型。本文主要围绕的，即是整型变量和浮点变量间的关系\\n### 变量的储存方式\\n我们都知道，计算机处理器的核心组件为二极管，本质上只能表示和处理二进制数据。而我们现在接触的编程语言之所以能够表示更加复杂的内容，是因为经过了计算机操作系统等软硬件的层层封装，把底层的二进制实现给隐藏起来。知道变量的二进制储存形式，将会对我们的代码理解、算法设计带来巨大的好处。\\n\\n计算机上的所有文件本质都是一串01二进制码，变量也不例外。\\n\\n在学习字符串部分，我们不难知道，在相同编码规范下的字符，其实际储存的数值和真实数据之间是一个一一映射的关系。拿ASCLL编码举例，字符a对应数值97，二进制数值01100001（8bit，1Byte），于是我们可以通过这样的映射规则去利用二进制编码储存我们想要的数据。\\n\\n整型变量类型和浮点变量类型都是数的类型，本身组成部分就可以用二进制来表示，因此不需要实际数据和储存数据之间的转化关系表，只需要处理其中的正负值、小数值即可。\\n#### 整型变量的储存方式\\n按照需求，整型变量需要能表示一定范围内的整数，包括正数以及负数。正数可以直接用二进制码进行表示，而为了解决负数表示的问题，编程语言开发者引入了一个补码的形式\\n\\n##### 补码\\n补码的目的是实现正负数的储存、将减法转变为加法以及统一正负数的储存与运算，转换规则如下：\\n**正数补码:**与原码相同\\n例如：十进制 `5`（假设用 8 位存储）\\n原码 = 补码 = `00000101`\\n**负数补码**：先取其绝对值原码，再按位取反，最后加1\\n例如：十进制 `-5`（8 位存储）\\n绝对值原码：`00000101`\\n反码：（按位取反）：`11111010`\\n补码（反码 + 1）：`11111011`\\n按位取反后的反码与源码相加能溢出归零，因此这里的取反相当于取了一个可消去原码数值的”负数，实现了负数的表示（类比自然数中的相反数定义：两个数相加等于零，则一个数就是另一个数的负值）\\n同时，取反前后的二进制码普遍的特点是第一个二进制位正数为0，负数为1。为了统一规范，定第一个二进制位为符号位，因此，n字节的整型变量可表示范围为\\n$-2^{(n-1)} \\\\sim 2^{(n-1)}-1$\\n$Range : -32768 \\\\sim 32767$\\nint 变量类型对应4字节空间，可以储存的整数数范围为：\\n$Boundary = 2^{(n-1)} =2^{ (4*4-1)} = 2^{15} = 32768$\\n### 浮点数储存方式\\n\\n>因为本人也没有系统性了解浮点数储存方式，因此暂贴一篇文章，留待后面进行补充\\n\\n参考资料：[zhuanlan.zhihu.com](https://zhuanlan.zhihu.com/p/343033661)\\n## 变量的自动转化\\n\\n在计算机编程中，时常会遇到不同类型的数值变量计算问题。对于这个问题，理论上应该是先把所有参与运算的变量统一为标准类型，然后再进行计算，确保计算方式以及存储精度的统一。\\n不过，刚刚学习C语言的小家伙往往意识不到变量不统一带来的问题，经常出现计算表达式中int、float、double互用的场景，但又能正常运行，这是什么原因呢？\\n### 万能的编译器\\n\\n>现代编译','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 12:35:54',7),(415,'文章管理',2,'com.wisteria.cms.controller.BlogArticleController.edit()','PUT',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"content\":\"<div data-inline-code-theme=\\\"red\\\" data-code-block-theme=\\\"tomorrow-night\\\"><h3 data-lines=\\\"1\\\" data-sign=\\\"ec126321a81ee64fc162216ad45b92f6\\\" id=\\\"%E5%85%B3%E9%94%AE%E8%AF%8D\\\"><a href=\\\"#%E5%85%B3%E9%94%AE%E8%AF%8D\\\" class=\\\"anchor\\\"></a>关键词</h3>\\n<ul class=\\\"cherry-list__default\\\" data-sign=\\\"3d83990612248603aa2b55ffbceefb59\\\" data-lines=\\\"2\\\"><li><p>浮点数的数据储存方式</p></li><li><p>变量的自动转化</p></li></ul><h2 data-lines=\\\"1\\\" data-sign=\\\"ac9c1a41756496c3f855bf3ca6a73eff\\\" id=\\\"%E5%89%8D%E8%A8%80\\\"><a href=\\\"#%E5%89%8D%E8%A8%80\\\" class=\\\"anchor\\\"></a>前言</h2><p data-lines=\\\"1\\\" data-type=\\\"p\\\" data-sign=\\\"9d5aba8c294734c375d342ee2e1780b21\\\">为了探究变量自动转换的问题，我们首先需要知道为什么程序中需要有变量类型的存在？</p><p data-lines=\\\"2\\\" data-type=\\\"p\\\" data-sign=\\\"88a1381182777fe1beae78530fe090b72\\\">我们知道，人类发明的目的是为了更好得改善生活体验，其创造出的每个东西都有其存在的目的和价值。发明文字，是为了更好去进行个体交流；发明纸笔，是为了更好去传承经验和文明；而对于编程，其诞生的目的就是描述现实中的问题并丢给计算机快速解决。比如说，小明想要尽快搭车去学校，对于这个问题，由于选取的路线、车辆不同，转场时机不同，最后的结果可能有多种。对于人而言，一个个去模拟计算这个过程耗时极大的。而编程就是用计算机语言去描述这个问题，再利用计算机高效的处理效率快速解决问题。</p><p data-lines=\\\"2\\\" data-type=\\\"p\\\" data-sign=\\\"d649c1cf4c0d35e0bcd99502b08769742\\\">为了描述这个问题，我们需要先创建问题的主体（小明）以及主体作用的对象（学校）和行为（搭校车）。这里的主体和作用对象就是程序中需要声明的变量，而行为就是程序另外一个重要组成部分——函数。</p><p data-lines=\\\"2\\\" data-type=\\\"p\\\" data-sign=\\\"9c3e992a8712992743ec7d06818ac5542\\\">由于现实中对象的特征不同，因此转化为计算机变量对应的类型也不一样，常见的种类大致可以划分为：整型变量类型、字符串变量类型、浮点变量类型。本文主要围绕的，即是整型变量和浮点变量间的关系</p><h3 data-lines=\\\"1\\\" data-sign=\\\"65330317858b993c12952081c90c2020\\\" id=\\\"%E5%8F%98%E9%87%8F%E7%9A%84%E5%82%A8%E5%AD%98%E6%96%B9%E5%BC%8F\\\"><a href=\\\"#%E5%8F%98%E9%87%8F%E7%9A%84%E5%82%A8%E5%AD%98%E6%96%B9%E5%BC%8F\\\" class=\\\"anchor\\\"></a>变量的储存方式</h3><p data-lines=\\\"1\\\" data-type=\\\"p\\\" data-sign=\\\"882577c91528f74f753e19ac1cf318ca1\\\">我们都知道，计算机处理器的核心组件为二极管，本质上只能表示和处理二进制数据。而我们现在接触的编程语言之所以能够表示更加复杂的内容，是因为经过了计算机操作系统等软硬件的层层封装，把底层的二进制实现给隐藏起来。知道变量的二进制储存形式，将会对我们的代码理解、算法设计带来巨大的好处。</p><p data-lines=\\\"2\\\" data-type=\\\"p\\\" data-sign=\\\"36bd28600cd1767be3d51f2da4569cfd2\\\">计算机上的所有文件本质都是一串01二进制码，变量也不例外。</p><p data-lines=\\\"2\\\" data-type','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 12:38:11',9),(416,'代码生成',6,'com.wisteria.generator.controller.GenController.importTableSave()','POST',1,'admin','研发部门','/tool/gen/importTable','127.0.0.1','内网IP','{\"tables\":\"blog_announcement\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 12:42:13',70),(417,'代码生成',2,'com.wisteria.generator.controller.GenController.editSave()','PUT',1,'admin','研发部门','/tool/gen','127.0.0.1','内网IP','{\"businessName\":\"announcement\",\"className\":\"BlogAnnouncement\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"公告ID\",\"columnId\":111,\"columnName\":\"id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2025-10-02 12:42:13\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":false,\"isIncrement\":\"1\",\"isInsert\":\"0\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":10,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Title\",\"columnComment\":\"标题\",\"columnId\":112,\"columnName\":\"title\",\"columnType\":\"varchar(255)\",\"createBy\":\"admin\",\"createTime\":\"2025-10-02 12:42:13\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"title\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":10,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Content\",\"columnComment\":\"正文内容\",\"columnId\":113,\"columnName\":\"content\",\"columnType\":\"text\",\"createBy\":\"admin\",\"createTime\":\"2025-10-02 12:42:13\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"editor\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"content\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":10,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Status\",\"columnComment\":\"发布状态：0-已发布，1-未发布\",\"columnId\":114,\"columnName\":\"status\",\"columnType\":\"tinyint unsigned\",\"createBy\":\"admin\",\"createTime\":\"2025-10-02 12:42:13\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"radio\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 12:42:58',34),(418,'字典类型',1,'com.wisteria.web.controller.system.SysDictTypeController.add()','POST',1,'admin','研发部门','/system/dict/type','127.0.0.1','内网IP','{\"createBy\":\"admin\",\"dictName\":\"博客公告状态\",\"dictType\":\"blog_announcement_status\",\"params\":{},\"remark\":\"博客公告状态\",\"status\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 12:44:01',12),(419,'字典数据',1,'com.wisteria.web.controller.system.SysDictDataController.add()','POST',1,'admin','研发部门','/system/dict/data','127.0.0.1','内网IP','{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"已发布\",\"dictSort\":0,\"dictType\":\"blog_announcement_status\",\"dictValue\":\"0\",\"listClass\":\"success\",\"params\":{},\"remark\":\"已发布\",\"status\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 12:44:23',8),(420,'字典数据',1,'com.wisteria.web.controller.system.SysDictDataController.add()','POST',1,'admin','研发部门','/system/dict/data','127.0.0.1','内网IP','{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"未发布\",\"dictSort\":1,\"dictType\":\"blog_announcement_status\",\"dictValue\":\"1\",\"listClass\":\"info\",\"params\":{},\"remark\":\"未发布\",\"status\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 12:44:47',8),(421,'字典类型',1,'com.wisteria.web.controller.system.SysDictTypeController.add()','POST',1,'admin','研发部门','/system/dict/type','127.0.0.1','内网IP','{\"createBy\":\"admin\",\"dictName\":\"博客公告优先级\",\"dictType\":\"blog_announcement_priority\",\"params\":{},\"remark\":\"博客公告优先级\",\"status\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 12:45:25',6),(422,'字典数据',1,'com.wisteria.web.controller.system.SysDictDataController.add()','POST',1,'admin','研发部门','/system/dict/data','127.0.0.1','内网IP','{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"低\",\"dictSort\":0,\"dictType\":\"blog_announcement_priority\",\"dictValue\":\"0\",\"listClass\":\"success\",\"params\":{},\"remark\":\"低\",\"status\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 12:45:50',7),(423,'字典数据',1,'com.wisteria.web.controller.system.SysDictDataController.add()','POST',1,'admin','研发部门','/system/dict/data','127.0.0.1','内网IP','{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"中\",\"dictSort\":1,\"dictType\":\"blog_announcement_priority\",\"dictValue\":\"1\",\"listClass\":\"warning\",\"params\":{},\"remark\":\"中\",\"status\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 12:46:03',8),(424,'字典数据',1,'com.wisteria.web.controller.system.SysDictDataController.add()','POST',1,'admin','研发部门','/system/dict/data','127.0.0.1','内网IP','{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"高\",\"dictSort\":2,\"dictType\":\"blog_announcement_priority\",\"dictValue\":\"2\",\"listClass\":\"warning\",\"params\":{},\"remark\":\"高\",\"status\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 12:46:15',7),(425,'字典数据',2,'com.wisteria.web.controller.system.SysDictDataController.edit()','PUT',1,'admin','研发部门','/system/dict/data','127.0.0.1','内网IP','{\"createBy\":\"admin\",\"createTime\":\"2025-10-02 12:46:15\",\"default\":false,\"dictCode\":124,\"dictLabel\":\"高\",\"dictSort\":2,\"dictType\":\"blog_announcement_priority\",\"dictValue\":\"2\",\"isDefault\":\"N\",\"listClass\":\"danger\",\"params\":{},\"remark\":\"高\",\"status\":\"0\",\"updateBy\":\"admin\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 12:46:20',8),(426,'代码生成',2,'com.wisteria.generator.controller.GenController.editSave()','PUT',1,'admin','研发部门','/tool/gen','127.0.0.1','内网IP','{\"businessName\":\"blogAnnouncement\",\"className\":\"BlogAnnouncement\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"公告ID\",\"columnId\":111,\"columnName\":\"id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2025-10-02 12:42:13\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":false,\"isIncrement\":\"1\",\"isInsert\":\"0\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":10,\"updateBy\":\"\",\"updateTime\":\"2025-10-02 12:42:58\",\"usableColumn\":false},{\"capJavaField\":\"Title\",\"columnComment\":\"标题\",\"columnId\":112,\"columnName\":\"title\",\"columnType\":\"varchar(255)\",\"createBy\":\"admin\",\"createTime\":\"2025-10-02 12:42:13\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"title\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":10,\"updateBy\":\"\",\"updateTime\":\"2025-10-02 12:42:58\",\"usableColumn\":false},{\"capJavaField\":\"Content\",\"columnComment\":\"正文内容\",\"columnId\":113,\"columnName\":\"content\",\"columnType\":\"text\",\"createBy\":\"admin\",\"createTime\":\"2025-10-02 12:42:13\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"editor\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"content\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":10,\"updateBy\":\"\",\"updateTime\":\"2025-10-02 12:42:58\",\"usableColumn\":false},{\"capJavaField\":\"Status\",\"columnComment\":\"发布状态：0-已发布，1-未发布\",\"columnId\":114,\"columnName\":\"status\",\"columnType\":\"tinyint unsigned\",\"createBy\":\"admin\",\"createTime\":\"2025-10-02 12:42:13\",\"dictType\":\"blog_announcement_status\",\"edit\":true,\"htmlType\":\"sele','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 12:48:40',22),(427,'代码生成',8,'com.wisteria.generator.controller.GenController.batchGenCode()','GET',1,'admin','研发部门','/tool/gen/batchGenCode','127.0.0.1','内网IP','{\"tables\":\"blog_announcement\"}',NULL,0,NULL,'2025-10-02 12:48:49',251),(428,'菜单管理',2,'com.wisteria.web.controller.system.SysMenuController.edit()','PUT',1,'admin','研发部门','/system/menu','127.0.0.1','内网IP','{\"children\":[],\"component\":\"cms/blogAnnouncement/index\",\"createTime\":\"2025-10-02 12:52:42\",\"icon\":\"component\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2055,\"menuName\":\"公告管理\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":2000,\"path\":\"blogAnnouncement\",\"perms\":\"cms:blogAnnouncement:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 12:54:40',17),(429,'公告管理',1,'com.wisteria.cms.controller.BlogAnnouncementController.add()','POST',1,'admin','研发部门','/cms/blogAnnouncement','127.0.0.1','内网IP','{\"content\":\"<p>demo</p>\",\"id\":1,\"params\":{},\"priority\":\"0\",\"publicTime\":\"2025-10-02\",\"status\":\"0\",\"title\":\"测试\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 12:55:13',9),(430,'菜单管理',2,'com.wisteria.web.controller.system.SysMenuController.edit()','PUT',1,'admin','研发部门','/system/menu','127.0.0.1','内网IP','{\"children\":[],\"createTime\":\"2025-09-15 21:29:30\",\"icon\":\"system\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":1,\"menuName\":\"系统管理\",\"menuType\":\"M\",\"orderNum\":2,\"params\":{},\"parentId\":0,\"path\":\"system\",\"perms\":\"\",\"query\":\"\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 13:02:11',5),(431,'菜单管理',2,'com.wisteria.web.controller.system.SysMenuController.edit()','PUT',1,'admin','研发部门','/system/menu','127.0.0.1','内网IP','{\"children\":[],\"createTime\":\"2025-09-15 21:29:30\",\"icon\":\"monitor\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2,\"menuName\":\"系统监控\",\"menuType\":\"M\",\"orderNum\":3,\"params\":{},\"parentId\":0,\"path\":\"monitor\",\"perms\":\"\",\"query\":\"\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 13:02:14',5),(432,'菜单管理',2,'com.wisteria.web.controller.system.SysMenuController.edit()','PUT',1,'admin','研发部门','/system/menu','127.0.0.1','内网IP','{\"children\":[],\"createTime\":\"2025-09-15 21:29:30\",\"icon\":\"tool\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":3,\"menuName\":\"系统工具\",\"menuType\":\"M\",\"orderNum\":4,\"params\":{},\"parentId\":0,\"path\":\"tool\",\"perms\":\"\",\"query\":\"\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 13:02:18',6),(433,'菜单管理',2,'com.wisteria.web.controller.system.SysMenuController.edit()','PUT',1,'admin','研发部门','/system/menu','127.0.0.1','内网IP','{\"children\":[],\"createTime\":\"2025-09-15 21:29:30\",\"icon\":\"guide\",\"isCache\":\"0\",\"isFrame\":\"0\",\"menuId\":4,\"menuName\":\"博客前台\",\"menuType\":\"M\",\"orderNum\":5,\"params\":{},\"parentId\":0,\"path\":\"/cms/index\",\"perms\":\"\",\"query\":\"\",\"routeName\":\"\",\"status\":\"0\",\"visible\":\"0\"}','{\"msg\":\"修改菜单\'博客前台
\'失败，地址必须以http(s)://开头\",\"code\":500}',0,NULL,'2025-10-02 13:02:21',1),(434,'菜单管理',1,'com.wisteria.web.controller.system.SysMenuController.add()','POST',1,'admin','研发部门','/system/menu','127.0.0.1','内网IP','{\"children\":[],\"createBy\":\"admin\",\"icon\":\"edit\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuName\":\"图库管理\",\"menuType\":\"M\",\"orderNum\":1,\"params\":{},\"parentId\":0,\"path\":\"/images\",\"status\":\"0\",\"visible\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 13:03:54',7),(435,'公告管理',3,'com.wisteria.cms.controller.BlogAnnouncementController.remove()','DELETE',1,'admin','研发部门','/cms/blogAnnouncement/1','127.0.0.1','内网IP','[1]','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 13:17:23',6),(436,'公告管理',1,'com.wisteria.cms.controller.BlogAnnouncementController.add()','POST',1,'admin','研发部门','/cms/blogAnnouncement','127.0.0.1','内网IP','{\"content\":\"<p>亲爱的博友：​</p><p>\\t\\t若你愿以链为绳，系起我们的文字小筑，不妨点击页面「联系方式」中的邮箱，捎来一封诚意邮件。信里请告知申请友链的来意，再附上你的站点名称、访问地址、专属 logo，以及个性签名（若无，备注「个性签名无」即可）。​</p><p>\\t\\t静候每一份温暖联结，盼与你共赴文字的山海。</p>\",\"id\":2,\"params\":{},\"priority\":\"2\",\"publicTime\":\"2025-10-02\",\"status\":\"0\",\"title\":\"加入友链方法\",\"updatetime\":\"2025-10-02 05:21:24\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 13:21:24',5),(437,'公告管理',1,'com.wisteria.cms.controller.BlogAnnouncementController.add()','POST',1,'admin','研发部门','/cms/blogAnnouncement','127.0.0.1','内网IP','{\"content\":\"<p>测试</p>\",\"id\":3,\"params\":{},\"priority\":\"0\",\"publicTime\":\"2025-10-02\",\"status\":\"0\",\"title\":\"测试1\",\"updatetime\":\"2025-10-02 05:21:42\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 13:21:42',4),(438,'公告管理',1,'com.wisteria.cms.controller.BlogAnnouncementController.add()','POST',1,'admin','研发部门','/cms/blogAnnouncement','127.0.0.1','内网IP','{\"content\":\"<p>测试</p>\",\"id\":4,\"params\":{},\"priority\":\"1\",\"publicTime\":\"2025-10-02\",\"status\":\"1\",\"title\":\"测试2\",\"updatetime\":\"2025-10-02 05:21:58\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 13:21:58',4),(439,'公告管理',1,'com.wisteria.cms.controller.BlogAnnouncementController.add()','POST',1,'admin','研发部门','/cms/blogAnnouncement','127.0.0.1','内网IP','{\"content\":\"<p>测试</p>\",\"id\":5,\"params\":{},\"priority\":\"1\",\"publicTime\":\"2025-10-02\",\"status\":\"0\",\"title\":\"测试3\",\"updatetime\":\"2025-10-02 05:22:13\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 13:22:13',4),(440,'公告管理',2,'com.wisteria.cms.controller.BlogAnnouncementController.edit()','PUT',1,'admin','研发部门','/cms/blogAnnouncement','127.0.0.1','内网IP','{\"content\":\"<p>测试</p>\",\"id\":4,\"params\":{},\"priority\":\"1\",\"publicTime\":\"2025-10-02\",\"status\":\"0\",\"title\":\"测试2\",\"updatetime\":\"2025-10-02 05:40:43\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 13:40:43',15),(441,'公告管理',1,'com.wisteria.cms.controller.BlogAnnouncementController.add()','POST',1,'admin','研发部门','/cms/blogAnnouncement','127.0.0.1','内网IP','{\"content\":\"<p>测试</p>\",\"id\":6,\"params\":{},\"priority\":\"1\",\"publicTime\":\"2025-10-02\",\"status\":\"0\",\"title\":\"测试4\",\"updatetime\":\"2025-10-02 05:41:10\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 13:41:10',6),(442,'代码生成',6,'com.wisteria.generator.controller.GenController.importTableSave()','POST',1,'admin','研发部门','/tool/gen/importTable','127.0.0.1','内网IP','{\"tables\":\"blog_album\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 13:44:41',57),(443,'代码生成',2,'com.wisteria.generator.controller.GenController.synchDb()','GET',1,'admin','研发部门','/tool/gen/synchDb/blog_album','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 13:46:07',27),(444,'字典类型',1,'com.wisteria.web.controller.system.SysDictTypeController.add()','POST',1,'admin','研发部门','/system/dict/type','127.0.0.1','内网IP','{\"createBy\":\"admin\",\"dictName\":\"博客图库相册状态\",\"dictType\":\"blog_gallery_album_status\",\"params\":{},\"remark\":\"博客图库相册状态\",\"status\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 13:47:35',11),(445,'字典类型',1,'com.wisteria.web.controller.system.SysDictTypeController.add()','POST',1,'admin','研发部门','/system/dict/type','127.0.0.1','内网IP','{\"createBy\":\"admin\",\"dictName\":\"博客图库图片状态\",\"dictType\":\"blog_gallery_img_status\",\"params\":{},\"remark\":\"博客图库图片状态\",\"status\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 13:48:03',7),(446,'字典数据',1,'com.wisteria.web.controller.system.SysDictDataController.add()','POST',1,'admin','研发部门','/system/dict/data','127.0.0.1','内网IP','{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"启用\",\"dictSort\":0,\"dictType\":\"blog_gallery_album_status\",\"dictValue\":\"0\",\"listClass\":\"success\",\"params\":{},\"remark\":\"启用\",\"status\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 13:48:21',11),(447,'字典数据',1,'com.wisteria.web.controller.system.SysDictDataController.add()','POST',1,'admin','研发部门','/system/dict/data','127.0.0.1','内网IP','{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"弃用\",\"dictSort\":1,\"dictType\":\"blog_gallery_album_status\",\"dictValue\":\"1\",\"listClass\":\"info\",\"params\":{},\"remark\":\"弃用\",\"status\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 13:48:36',8),(448,'公告管理',1,'com.wisteria.cms.controller.BlogAnnouncementController.add()','POST',1,'admin','研发部门','/cms/blogAnnouncement','127.0.0.1','内网IP','{\"content\":\"<p><br></p>\",\"id\":7,\"params\":{},\"publicTime\":\"2025-10-02\",\"status\":\"1\",\"title\":\"测试5\",\"updatetime\":\"2025-10-02 05:49:00\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 13:49:00',6),(449,'公告管理',2,'com.wisteria.cms.controller.BlogAnnouncementController.edit()','PUT',1,'admin','研发部门','/cms/blogAnnouncement','127.0.0.1','内网IP','{\"content\":\"<p><br></p>\",\"id\":7,\"params\":{},\"priority\":\"1\",\"publicTime\":\"2025-10-02\",\"status\":\"1\",\"title\":\"测试5\",\"updatetime\":\"2025-10-02 05:49:06\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 13:49:06',5),(450,'公告管理',3,'com.wisteria.cms.controller.BlogAnnouncementController.remove()','DELETE',1,'admin','研发部门','/cms/blogAnnouncement/7','127.0.0.1','内网IP','[7]','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 13:49:10',5),(451,'公告管理',3,'com.wisteria.cms.controller.BlogAnnouncementController.remove()','DELETE',1,'admin','研发部门','/cms/blogAnnouncement/3,4,5,6','127.0.0.1','内网IP','[3,4,5,6]','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 13:49:23',4),(452,'公告管理',2,'com.wisteria.cms.controller.BlogAnnouncementController.edit()','PUT',1,'admin','研发部门','/cms/blogAnnouncement','127.0.0.1','内网IP','{\"content\":\"<p>亲爱的博友：​</p><p>\\t\\t若你愿以链为绳，系起我们的文字小筑，不妨点击页面「联系方式」中的邮箱，捎来一封诚意邮件。信里请告知申请友链的来意，再附上你的站点名称、访问地址、专属 logo，以及个性签名（若无，备注「个性签名无」即可）。​</p><p>\\t\\t静候每一份温暖联结，盼与你共赴文字的山海。</p>\",\"id\":2,\"params\":{},\"priority\":\"2\",\"publicTime\":\"2025-10-02\",\"status\":\"1\",\"title\":\"加入友链方法\",\"updatetime\":\"2025-10-02 05:49:49\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 13:49:49',12),(453,'公告管理',2,'com.wisteria.cms.controller.BlogAnnouncementController.edit()','PUT',1,'admin','研发部门','/cms/blogAnnouncement','127.0.0.1','内网IP','{\"content\":\"<p>亲爱的博友：​</p><p>\\t\\t若你愿以链为绳，系起我们的文字小筑，不妨点击页面「联系方式」中的邮箱，捎来一封诚意邮件。信里请告知申请友链的来意，再附上你的站点名称、访问地址、专属 logo，以及个性签名（若无，备注「个性签名无」即可）。​</p><p>\\t\\t静候每一份温暖联结，盼与你共赴文字的山海。</p>\",\"id\":2,\"params\":{},\"priority\":\"2\",\"publicTime\":\"2025-10-02\",\"status\":\"0\",\"title\":\"加入友链方法\",\"updatetime\":\"2025-10-02 05:49:59\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 13:49:59',6),(454,'代码生成',2,'com.wisteria.generator.controller.GenController.editSave()','PUT',1,'admin','研发部门','/tool/gen','127.0.0.1','内网IP','{\"businessName\":\"blogGalleryAlbum\",\"className\":\"BlogAlbum\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"相册唯一ID\",\"columnId\":118,\"columnName\":\"id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2025-10-02 13:44:41\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":false,\"isIncrement\":\"1\",\"isInsert\":\"0\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":11,\"updateBy\":\"\",\"updateTime\":\"2025-10-02 13:46:07\",\"usableColumn\":false},{\"capJavaField\":\"Title\",\"columnComment\":\"相册标题\",\"columnId\":119,\"columnName\":\"title\",\"columnType\":\"varchar(255)\",\"createBy\":\"admin\",\"createTime\":\"2025-10-02 13:44:41\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"title\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":11,\"updateBy\":\"\",\"updateTime\":\"2025-10-02 13:46:07\",\"usableColumn\":false},{\"capJavaField\":\"Status\",\"columnComment\":\"状态\",\"columnId\":120,\"columnName\":\"status\",\"columnType\":\"tinyint unsigned\",\"createBy\":\"admin\",\"createTime\":\"2025-10-02 13:44:41\",\"dictType\":\"blog_gallery_album_status\",\"edit\":true,\"htmlType\":\"select\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"status\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":11,\"updateBy\":\"\",\"updateTime\":\"2025-10-02 13:46:07\",\"usableColumn\":false}],\"crud\":true,\"functionAuthor\":\"\",\"functionName\":\"博客相册\",\"genPath\":\"/\",\"genType\":\"0\",\"moduleName\":\"gallery\",\"options\":\"{\\\"parentMenuId\\\":2061}\",\"packageName\":\"com.wisteria.gallery\",\"params\":{\"parentMenuId\":2061},\"parent','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 13:53:42',27),(455,'代码生成',8,'com.wisteria.generator.controller.GenController.batchGenCode()','GET',1,'admin','研发部门','/tool/gen/batchGenCode','127.0.0.1','内网IP','{\"tables\":\"blog_album\"}',NULL,0,NULL,'2025-10-02 13:53:45',297),(456,'菜单管理',2,'com.wisteria.web.controller.system.SysMenuController.edit()','PUT',1,'admin','研发部门','/system/menu','127.0.0.1','内网IP','{\"children\":[],\"component\":\"gallery/blogGalleryAlbum/index\",\"createTime\":\"2025-10-02 13:57:59\",\"icon\":\"component\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2062,\"menuName\":\"博客相册\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":2061,\"path\":\"blogGalleryAlbum\",\"perms\":\"gallery:blogGalleryAlbum:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 14:03:52',31),(457,'代码生成',6,'com.wisteria.generator.controller.GenController.importTableSave()','POST',1,'admin','研发部门','/tool/gen/importTable','127.0.0.1','内网IP','{\"tables\":\"blog_images\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 14:04:16',62),(458,'字典数据',1,'com.wisteria.web.controller.system.SysDictDataController.add()','POST',1,'admin','研发部门','/system/dict/data','127.0.0.1','内网IP','{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"已发布\",\"dictSort\":0,\"dictType\":\"blog_gallery_img_status\",\"dictValue\":\"0\",\"listClass\":\"success\",\"params\":{},\"remark\":\"已发布\",\"status\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 14:04:50',13),(459,'字典数据',1,'com.wisteria.web.controller.system.SysDictDataController.add()','POST',1,'admin','研发部门','/system/dict/data','127.0.0.1','内网IP','{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"未发布\",\"dictSort\":1,\"dictType\":\"blog_gallery_img_status\",\"dictValue\":\"1\",\"listClass\":\"info\",\"params\":{},\"remark\":\"未发布\",\"status\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 14:05:02',9),(460,'代码生成',2,'com.wisteria.generator.controller.GenController.editSave()','PUT',1,'admin','研发部门','/tool/gen','127.0.0.1','内网IP','{\"businessName\":\"blogGalleryImages\",\"className\":\"BlogImages\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"图片唯一ID\",\"columnId\":123,\"columnName\":\"id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2025-10-02 14:04:16\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":false,\"isIncrement\":\"1\",\"isInsert\":\"0\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":12,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Title\",\"columnComment\":\"图片标题\",\"columnId\":124,\"columnName\":\"title\",\"columnType\":\"varchar(255)\",\"createBy\":\"admin\",\"createTime\":\"2025-10-02 14:04:16\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"title\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":12,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Status\",\"columnComment\":\"状态: 0-已发布, 1-未发布\",\"columnId\":125,\"columnName\":\"status\",\"columnType\":\"tinyint unsigned\",\"createBy\":\"admin\",\"createTime\":\"2025-10-02 14:04:16\",\"dictType\":\"blog_gallery_img_status\",\"edit\":true,\"htmlType\":\"select\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"status\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":12,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Pid\",\"columnComment\":\"所属相册ID（关联blog_album.id）\",\"columnId\":126,\"columnName\":\"pid\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2025-10-02 14:04:16\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 14:06:50',44),(461,'代码生成',8,'com.wisteria.generator.controller.GenController.batchGenCode()','GET',1,'admin','研发部门','/tool/gen/batchGenCode','127.0.0.1','内网IP','{\"tables\":\"blog_images\"}',NULL,0,NULL,'2025-10-02 14:06:53',213),(462,'菜单管理',2,'com.wisteria.web.controller.system.SysMenuController.edit()','PUT',1,'admin','研发部门','/system/menu','127.0.0.1','内网IP','{\"children\":[],\"component\":\"gallery/blogGalleryImages/index\",\"createTime\":\"2025-10-02 14:10:22\",\"icon\":\"code\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2068,\"menuName\":\"图片管理\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":2061,\"path\":\"blogGalleryImages\",\"perms\":\"gallery:blogGalleryImages:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 14:10:56',18),(463,'博客相册',1,'com.wisteria.gallery.controller.BlogAlbumController.add()','POST',1,'admin','研发部门','/gallery/blogGalleryAlbum','127.0.0.1','内网IP','{\"id\":1,\"params\":{},\"status\":\"0\",\"title\":\"洛天依\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 14:11:30',8),(464,'博客相册',1,'com.wisteria.gallery.controller.BlogAlbumController.add()','POST',1,'admin','研发部门','/gallery/blogGalleryAlbum','127.0.0.1','内网IP','{\"id\":2,\"params\":{},\"status\":\"0\",\"title\":\"言和\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 14:13:55',7),(465,'博客相册',1,'com.wisteria.gallery.controller.BlogAlbumController.add()','POST',1,'admin','研发部门','/gallery/blogGalleryAlbum','127.0.0.1','内网IP','{\"id\":3,\"params\":{},\"status\":\"0\",\"title\":\"乐正绫\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 14:14:02',6),(466,'博客相册',1,'com.wisteria.gallery.controller.BlogAlbumController.add()','POST',1,'admin','研发部门','/gallery/blogGalleryAlbum','127.0.0.1','内网IP','{\"id\":4,\"params\":{},\"status\":\"0\",\"title\":\"墨清弦\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 14:14:08',4),(467,'博客相册',1,'com.wisteria.gallery.controller.BlogAlbumController.add()','POST',1,'admin','研发部门','/gallery/blogGalleryAlbum','127.0.0.1','内网IP','{\"id\":5,\"params\":{},\"status\":\"0\",\"title\":\"徵羽摩柯\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 14:14:14',5),(468,'博客相册',1,'com.wisteria.gallery.controller.BlogAlbumController.add()','POST',1,'admin','研发部门','/gallery/blogGalleryAlbum','127.0.0.1','内网IP','{\"id\":6,\"params\":{},\"status\":\"0\",\"title\":\"乐正龙牙\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 14:14:25',5),(469,'博客相册',1,'com.wisteria.gallery.controller.BlogAlbumController.add()','POST',1,'admin','研发部门','/gallery/blogGalleryAlbum','127.0.0.1','内网IP','{\"id\":7,\"params\":{},\"status\":\"0\",\"title\":\"Forza Horizon 4\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 14:14:36',5),(470,'博客相册',2,'com.wisteria.gallery.controller.BlogAlbumController.edit()','PUT',1,'admin','研发部门','/gallery/blogGalleryAlbum','127.0.0.1','内网IP','{\"id\":6,\"params\":{},\"status\":\"1\",\"title\":\"乐正龙牙\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 14:22:46',5),(471,'博客相册',2,'com.wisteria.gallery.controller.BlogAlbumController.edit()','PUT',1,'admin','研发部门','/gallery/blogGalleryAlbum','127.0.0.1','内网IP','{\"id\":5,\"params\":{},\"status\":\"1\",\"title\":\"徵羽摩柯\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 14:22:49',4),(472,'图片管理',1,'com.wisteria.gallery.controller.BlogImagesController.add()','POST',1,'admin','研发部门','/gallery/blogGalleryImages','127.0.0.1','内网IP','{\"id\":1,\"imgPath\":\"/profile/upload/2025/10/02/洛天依_20251002142641A001.jpg\",\"params\":{},\"pid\":1,\"status\":\"0\",\"title\":\"洛天依1\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 14:26:43',6),(473,'图片管理',1,'com.wisteria.gallery.controller.BlogImagesController.add()','POST',1,'admin','研发部门','/gallery/blogGalleryImages','127.0.0.1','内网IP','{\"id\":2,\"imgPath\":\"/profile/upload/2025/10/02/Luo Tianyi_20251002142850A002.jpg\",\"params\":{},\"pid\":1,\"status\":\"0\",\"title\":\"洛天依2\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 14:28:58',5),(474,'图片管理',1,'com.wisteria.gallery.controller.BlogImagesController.add()','POST',1,'admin','研发部门','/gallery/blogGalleryImages','127.0.0.1','内网IP','{\"id\":3,\"imgPath\":\"/profile/upload/2025/10/02/洛天依7_20251002142923A003.png\",\"params\":{},\"pid\":1,\"status\":\"0\",\"title\":\"洛天依3\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 14:29:30',3),(475,'图片管理',1,'com.wisteria.gallery.controller.BlogImagesController.add()','POST',1,'admin','研发部门','/gallery/blogGalleryImages','127.0.0.1','内网IP','{\"id\":4,\"imgPath\":\"/profile/upload/2025/10/02/言和1_20251002142947A004.png\",\"params\":{},\"pid\":2,\"status\":\"0\",\"title\":\"言和1\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 14:29:47',5),(476,'图片管理',1,'com.wisteria.gallery.controller.BlogImagesController.add()','POST',1,'admin','研发部门','/gallery/blogGalleryImages','127.0.0.1','内网IP','{\"id\":5,\"imgPath\":\"/profile/upload/2025/10/02/言和2_20251002142957A005.png\",\"params\":{},\"pid\":2,\"status\":\"0\",\"title\":\"言和2\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 14:29:58',4),(477,'图片管理',1,'com.wisteria.gallery.controller.BlogImagesController.add()','POST',1,'admin','研发部门','/gallery/blogGalleryImages','127.0.0.1','内网IP','{\"id\":6,\"imgPath\":\"/profile/upload/2025/10/02/言和3_20251002143009A006.png\",\"params\":{},\"pid\":2,\"status\":\"1\",\"title\":\"言和3\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 14:30:09',4),(478,'字典类型',9,'com.wisteria.web.controller.system.SysDictTypeController.refreshCache()','DELETE',1,'admin','研发部门','/system/dict/type/refreshCache','127.0.0.1','内网IP','','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 14:41:08',17),(479,'图片管理',1,'com.wisteria.gallery.controller.BlogImagesController.add()','POST',1,'admin','研发部门','/gallery/blogGalleryImages','127.0.0.1','内网IP','{\"id\":7,\"imgPath\":\"/profile/upload/2025/10/02/微信图片_20251002153613_7_238_20251002155129A001.jpg\",\"params\":{},\"pid\":7,\"status\":\"0\",\"title\":\"FH4-1\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 15:51:30',27),(480,'图片管理',1,'com.wisteria.gallery.controller.BlogImagesController.add()','POST',1,'admin','研发部门','/gallery/blogGalleryImages','127.0.0.1','内网IP','{\"id\":8,\"imgPath\":\"/profile/upload/2025/10/02/微信图片_20251002153704_9_238_20251002155140A002.jpg\",\"params\":{},\"pid\":7,\"status\":\"0\",\"title\":\"FH4-2\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 15:51:41',5),(481,'图片管理',1,'com.wisteria.gallery.controller.BlogImagesController.add()','POST',1,'admin','研发部门','/gallery/blogGalleryImages','127.0.0.1','内网IP','{\"id\":9,\"imgPath\":\"/profile/upload/2025/10/02/微信图片_20251002153717_11_238_20251002155151A003.jpg\",\"params\":{},\"pid\":7,\"status\":\"0\",\"title\":\"FH4-3\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 15:51:51',4),(482,'图片管理',1,'com.wisteria.gallery.controller.BlogImagesController.add()','POST',1,'admin','研发部门','/gallery/blogGalleryImages','127.0.0.1','内网IP','{\"id\":10,\"imgPath\":\"/profile/upload/2025/10/02/微信图片_20251002153751_12_238_20251002155202A004.jpg\",\"params\":{},\"pid\":7,\"status\":\"0\",\"title\":\"FH4-4\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 15:52:03',5),(483,'图片管理',1,'com.wisteria.gallery.controller.BlogImagesController.add()','POST',1,'admin','研发部门','/gallery/blogGalleryImages','127.0.0.1','内网IP','{\"id\":11,\"imgPath\":\"/profile/upload/2025/10/02/微信图片_20251002153752_13_238_20251002155216A005.jpg\",\"params\":{},\"pid\":7,\"status\":\"0\",\"title\":\"FH4-5\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 15:52:16',4),(484,'图片管理',1,'com.wisteria.gallery.controller.BlogImagesController.add()','POST',1,'admin','研发部门','/gallery/blogGalleryImages','127.0.0.1','内网IP','{\"id\":12,\"imgPath\":\"/profile/upload/2025/10/02/微信图片_20251002153922_15_238_20251002155231A006.jpg\",\"params\":{},\"pid\":7,\"status\":\"0\",\"title\":\"FH4-6\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 15:52:31',5),(485,'图片管理',1,'com.wisteria.gallery.controller.BlogImagesController.add()','POST',1,'admin','研发部门','/gallery/blogGalleryImages','127.0.0.1','内网IP','{\"id\":13,\"imgPath\":\"/profile/upload/2025/10/02/微信图片_20251002154005_16_238_20251002155245A007.jpg\",\"params\":{},\"pid\":7,\"status\":\"0\",\"title\":\"FH4-7\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 15:52:45',4),(486,'图片管理',1,'com.wisteria.gallery.controller.BlogImagesController.add()','POST',1,'admin','研发部门','/gallery/blogGalleryImages','127.0.0.1','内网IP','{\"id\":14,\"imgPath\":\"/profile/upload/2025/10/02/微信图片_20251002154016_17_238_20251002155256A008.jpg\",\"params\":{},\"pid\":7,\"status\":\"0\",\"title\":\"FH4-8\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 15:52:57',5),(487,'图片管理',1,'com.wisteria.gallery.controller.BlogImagesController.add()','POST',1,'admin','研发部门','/gallery/blogGalleryImages','127.0.0.1','内网IP','{\"id\":15,\"imgPath\":\"/profile/upload/2025/10/02/微信图片_20251002154137_19_238_20251002155308A009.jpg\",\"params\":{},\"pid\":7,\"status\":\"0\",\"title\":\"FH4-9\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 15:53:09',4),(488,'图片管理',1,'com.wisteria.gallery.controller.BlogImagesController.add()','POST',1,'admin','研发部门','/gallery/blogGalleryImages','127.0.0.1','内网IP','{\"id\":16,\"imgPath\":\"/profile/upload/2025/10/02/微信图片_20251002154142_22_238_20251002155325A010.jpg\",\"params\":{},\"pid\":7,\"status\":\"0\",\"title\":\"FH4-10\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 15:53:26',3),(489,'图片管理',1,'com.wisteria.gallery.controller.BlogImagesController.add()','POST',1,'admin','研发部门','/gallery/blogGalleryImages','127.0.0.1','内网IP','{\"id\":17,\"imgPath\":\"/profile/upload/2025/10/02/微信图片_20251002154202_30_238_20251002155337A011.jpg\",\"params\":{},\"pid\":7,\"status\":\"0\",\"title\":\"FH4-11\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 15:53:38',3),(490,'图片管理',1,'com.wisteria.gallery.controller.BlogImagesController.add()','POST',1,'admin','研发部门','/gallery/blogGalleryImages','127.0.0.1','内网IP','{\"id\":18,\"imgPath\":\"/profile/upload/2025/10/02/微信图片_20251002154207_32_238_20251002155420A012.jpg\",\"params\":{},\"pid\":7,\"status\":\"0\",\"title\":\"FH4-12\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 15:54:21',4),(491,'图片管理',1,'com.wisteria.gallery.controller.BlogImagesController.add()','POST',1,'admin','研发部门','/gallery/blogGalleryImages','127.0.0.1','内网IP','{\"id\":19,\"imgPath\":\"/profile/upload/2025/10/02/微信图片_20251002154439_37_238_20251002155433A013.jpg\",\"params\":{},\"pid\":7,\"status\":\"0\",\"title\":\"FH4-13\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 15:54:34',4),(492,'图片管理',1,'com.wisteria.gallery.controller.BlogImagesController.add()','POST',1,'admin','研发部门','/gallery/blogGalleryImages','127.0.0.1','内网IP','{\"id\":20,\"imgPath\":\"/profile/upload/2025/10/02/微信图片_20251002154451_39_238_20251002155443A014.jpg\",\"params\":{},\"pid\":7,\"status\":\"0\",\"title\":\"FH4-14\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 15:54:44',3),(493,'图片管理',1,'com.wisteria.gallery.controller.BlogImagesController.add()','POST',1,'admin','研发部门','/gallery/blogGalleryImages','127.0.0.1','内网IP','{\"id\":21,\"imgPath\":\"/profile/upload/2025/10/02/微信图片_20251002154534_40_238_20251002155454A015.jpg\",\"params\":{},\"pid\":7,\"status\":\"0\",\"title\":\"FH4-15\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 15:54:54',4),(494,'专栏管理',2,'com.wisteria.cms.controller.BlogColumnController.edit()','PUT',1,'admin','研发部门','/cms/blogColumn','127.0.0.1','内网IP','{\"id\":\"4\",\"img\":\"/profile/upload/2025/09/26/a8ec8a13632762d0f703154e2fb41ffa513d279768b3_20250926223654A003.jpg\",\"introduce\":\"地平线\",\"name\":\"地平线\",\"params\":{},\"status\":0}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 17:12:35',10),(495,'代码生成',6,'com.wisteria.generator.controller.GenController.importTableSave()','POST',1,'admin','研发部门','/tool/gen/importTable','127.0.0.1','内网IP','{\"tables\":\"blog_config\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 17:55:26',37),(496,'代码生成',2,'com.wisteria.generator.controller.GenController.editSave()','PUT',1,'admin','研发部门','/tool/gen','127.0.0.1','内网IP','{\"businessName\":\"config\",\"className\":\"BlogConfig\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"配置ID\",\"columnId\":128,\"columnName\":\"id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2025-10-02 17:55:26\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":false,\"isIncrement\":\"1\",\"isInsert\":\"0\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":13,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Avatar\",\"columnComment\":\"头像路径\",\"columnId\":129,\"columnName\":\"avatar\",\"columnType\":\"varchar(500)\",\"createBy\":\"admin\",\"createTime\":\"2025-10-02 17:55:26\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"imageUpload\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"avatar\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":13,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Motto\",\"columnComment\":\"个人格言\",\"columnId\":130,\"columnName\":\"motto\",\"columnType\":\"varchar(255)\",\"createBy\":\"admin\",\"createTime\":\"2025-10-02 17:55:26\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"motto\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":13,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"SiteName\",\"columnComment\":\"网站名称\",\"columnId\":131,\"columnName\":\"site_name\",\"columnType\":\"varchar(255)\",\"createBy\":\"admin\",\"createTime\":\"2025-10-02 17:55:26\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaF','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 17:56:26',40),(497,'代码生成',2,'com.wisteria.generator.controller.GenController.synchDb()','GET',1,'admin','研发部门','/tool/gen/synchDb/blog_config','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 17:56:30',37),(498,'代码生成',2,'com.wisteria.generator.controller.GenController.editSave()','PUT',1,'admin','研发部门','/tool/gen','127.0.0.1','内网IP','{\"businessName\":\"blogConfig\",\"className\":\"BlogConfig\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"配置ID\",\"columnId\":128,\"columnName\":\"id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2025-10-02 17:55:26\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":13,\"updateBy\":\"\",\"updateTime\":\"2025-10-02 17:56:30\",\"usableColumn\":false},{\"capJavaField\":\"Avatar\",\"columnComment\":\"头像路径\",\"columnId\":129,\"columnName\":\"avatar\",\"columnType\":\"varchar(500)\",\"createBy\":\"admin\",\"createTime\":\"2025-10-02 17:55:26\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"imageUpload\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"avatar\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":13,\"updateBy\":\"\",\"updateTime\":\"2025-10-02 17:56:30\",\"usableColumn\":false},{\"capJavaField\":\"Motto\",\"columnComment\":\"个人格言\",\"columnId\":130,\"columnName\":\"motto\",\"columnType\":\"varchar(255)\",\"createBy\":\"admin\",\"createTime\":\"2025-10-02 17:55:26\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"motto\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":13,\"updateBy\":\"\",\"updateTime\":\"2025-10-02 17:56:30\",\"usableColumn\":false},{\"capJavaField\":\"SiteName\",\"columnComment\":\"网站名称\",\"columnId\":131,\"columnName\":\"site_name\",\"columnType\":\"varchar(255)\",\"createBy\":\"admin\",\"createTime\":\"2025-10-02 17:55:26\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 17:59:16',28),(499,'代码生成',8,'com.wisteria.generator.controller.GenController.batchGenCode()','GET',1,'admin','研发部门','/tool/gen/batchGenCode','127.0.0.1','内网IP','{\"tables\":\"blog_config\"}',NULL,0,NULL,'2025-10-02 17:59:20',66),(500,'菜单管理',2,'com.wisteria.web.controller.system.SysMenuController.edit()','PUT',1,'admin','研发部门','/system/menu','127.0.0.1','内网IP','{\"children\":[],\"component\":\"config/blogConfig/index\",\"createTime\":\"2025-10-02 18:08:07\",\"icon\":\"drag\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2074,\"menuName\":\"全局配置\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":0,\"path\":\"blogConfig\",\"perms\":\"config:blogConfig:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 18:14:02',40),(501,'全局配置',1,'com.wisteria.config.controller.BlogConfigController.add()','POST',1,'admin','研发部门','/config/blogConfig','127.0.0.1','内网IP','{\"albumEnabled\":\"1\",\"avatar\":\"/profile/upload/2025/10/02/哆啦A梦头像_20251002182424A001.jpg\",\"bloggerName\":\"Wisteria\",\"commentEnabled\":\"1\",\"friendLinkEnabled\":\"1\",\"id\":1,\"motto\":\"挑战无处不在，为梦越战越勇！\",\"noteEnabled\":\"1\",\"params\":{},\"siteName\":\"Wisteria\'s Blog
\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 18:24:29',14),(502,'代码生成',2,'com.wisteria.generator.controller.GenController.synchDb()','GET',1,'admin','研发部门','/tool/gen/synchDb/blog_config','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 19:59:57',68),(503,'代码生成',2,'com.wisteria.generator.controller.GenController.synchDb()','GET',1,'admin','研发部门','/tool/gen/synchDb/blog_config','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 20:01:28',25),(504,'全局配置',2,'com.wisteria.config.controller.BlogConfigController.edit()','PUT',1,'admin','研发部门','/config/blogConfig','127.0.0.1','内网IP','{\"albumEnabled\":\"1\",\"avatar\":\"/profile/upload/2025/10/02/哆啦A梦头像_20251002182424A001.jpg\",\"bloggerName\":\"Wisteria\",\"commentEnabled\":\"1\",\"friendLinkEnabled\":\"1\",\"id\":1,\"introBgImg\":\"/profile/upload/2025/10/02/15359500093244100_a700x398_20251002200759A001.jpg\",\"motto\":\"挑战无处不在，为梦越战越勇！\",\"noteEnabled\":\"1\",\"params\":{},\"siteName\":\"Wisteria\'s Blog\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 20:08:12',12),(505,'全局配置',2,'com.wisteria.config.controller.BlogConfigController.edit()','PUT',1,'admin','研发部门','/config/blogConfig','127.0.0.1','内网IP','{\"albumEnabled\":\"1\",\"avatar\":\"/profile/upload/2025/10/02/哆啦A梦头像_20251002200822A002.jpg\",\"bloggerName\":\"Wisteria\",\"commentEnabled\":\"1\",\"friendLinkEnabled\":\"1\",\"id\":1,\"introBgImg\":\"/profile/upload/2025/10/02/15359500093244100_a700x398_20251002200759A001.jpg\",\"motto\":\"挑战无处不在，为梦越战越勇！\",\"noteEnabled\":\"1\",\"params\":{},\"siteName\":\"Wisteria\'s Blog\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 20:08:25',4),(506,'全局配置',2,'com.wisteria.config.controller.BlogConfigController.edit()','PUT',1,'admin','研发部门','/config/blogConfig','127.0.0.1','内网IP','{\"albumEnabled\":\"1\",\"avatar\":\"/profile/upload/2025/10/02/肥城市实验中学logo_20251002202315A001.png\",\"bloggerName\":\"Wisteria\",\"commentEnabled\":\"1\",\"friendLinkEnabled\":\"1\",\"id\":1,\"introBgImg\":\"/profile/upload/2025/10/02/15359500093244100_a700x398_20251002200759A001.jpg\",\"motto\":\"挑战无处不在，为梦越战越勇！\",\"noteEnabled\":\"1\",\"params\":{},\"siteName\":\"Wisteria\'s Blog\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 20:23:24',8),(507,'全局配置',2,'com.wisteria.config.controller.BlogConfigController.edit()','PUT',1,'admin','研发部门','/config/blogConfig','127.0.0.1','内网IP','{\"albumEnabled\":\"1\",\"avatar\":\"/profile/upload/2025/10/02/肥城市实验中学logo_20251002202315A001.png\",\"bloggerName\":\"Wisteria\",\"commentEnabled\":\"1\",\"friendLinkEnabled\":\"1\",\"id\":1,\"introBgImg\":\"/profile/upload/2025/10/02/15359500093244100_a700x398_20251002200759A001.jpg\",\"motto\":\"挑战无处不在，为梦越战越勇！\",\"noteEnabled\":\"0\",\"params\":{},\"siteName\":\"Wisteria\'s Blog\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 20:34:15',4),(508,'全局配置',2,'com.wisteria.config.controller.BlogConfigController.edit()','PUT',1,'admin','研发部门','/config/blogConfig','127.0.0.1','内网IP','{\"albumEnabled\":\"1\",\"avatar\":\"/profile/upload/2025/10/02/肥城市实验中学logo_20251002202315A001.png\",\"bloggerName\":\"Wisteria\",\"commentEnabled\":\"1\",\"friendLinkEnabled\":\"1\",\"id\":1,\"introBgImg\":\"/profile/upload/2025/10/02/15359500093244100_a700x398_20251002200759A001.jpg\",\"motto\":\"挑战无处不在，为梦越战越勇！\",\"noteEnabled\":\"1\",\"params\":{},\"siteName\":\"Wisteria\'s Blog\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 20:34:18',5),(509,'全局配置',2,'com.wisteria.config.controller.BlogConfigController.edit()','PUT',1,'admin','研发部门','/config/blogConfig','127.0.0.1','内网IP','{\"albumEnabled\":\"1\",\"avatar\":\"/profile/upload/2025/10/02/肥城市实验中学logo_20251002202315A001.png\",\"bloggerName\":\"紫藤\",\"commentEnabled\":\"1\",\"friendLinkEnabled\":\"1\",\"id\":1,\"introBgImg\":\"/profile/upload/2025/10/02/15359500093244100_a700x398_20251002200759A001.jpg\",\"motto\":\"加油！\",\"noteEnabled\":\"1\",\"params\":{},\"siteName\":\"紫藤的小窝\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 20:43:02',4),(510,'全局配置',2,'com.wisteria.config.controller.BlogConfigController.edit()','PUT',1,'admin','研发部门','/config/blogConfig','127.0.0.1','内网IP','{\"albumEnabled\":\"1\",\"avatar\":\"/profile/upload/2025/10/02/肥城市实验中学logo_20251002202315A001.png\",\"bloggerName\":\"紫藤\",\"commentEnabled\":\"0\",\"friendLinkEnabled\":\"1\",\"id\":1,\"introBgImg\":\"/profile/upload/2025/10/02/15359500093244100_a700x398_20251002200759A001.jpg\",\"motto\":\"加油！\",\"noteEnabled\":\"1\",\"params\":{},\"siteName\":\"紫藤的小窝\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 20:45:44',5),(511,'全局配置',2,'com.wisteria.config.controller.BlogConfigController.edit()','PUT',1,'admin','研发部门','/config/blogConfig','127.0.0.1','内网IP','{\"albumEnabled\":\"1\",\"avatar\":\"/profile/upload/2025/10/02/肥城市实验中学logo_20251002202315A001.png\",\"bloggerName\":\"紫藤\",\"commentEnabled\":\"1\",\"friendLinkEnabled\":\"1\",\"id\":1,\"introBgImg\":\"/profile/upload/2025/10/02/15359500093244100_a700x398_20251002200759A001.jpg\",\"motto\":\"加油！\",\"noteEnabled\":\"1\",\"params\":{},\"siteName\":\"紫藤的小窝\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 20:49:45',4),(512,'全局配置',2,'com.wisteria.config.controller.BlogConfigController.edit()','PUT',1,'admin','研发部门','/config/blogConfig','127.0.0.1','内网IP','{\"albumEnabled\":\"0\",\"avatar\":\"/profile/upload/2025/10/02/肥城市实验中学logo_20251002202315A001.png\",\"bloggerName\":\"紫藤\",\"commentEnabled\":\"0\",\"friendLinkEnabled\":\"0\",\"id\":1,\"introBgImg\":\"/profile/upload/2025/10/02/15359500093244100_a700x398_20251002200759A001.jpg\",\"motto\":\"加油！\",\"noteEnabled\":\"0\",\"params\":{},\"siteName\":\"紫藤的小窝\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 20:56:50',4),(513,'全局配置',2,'com.wisteria.config.controller.BlogConfigController.edit()','PUT',1,'admin','研发部门','/config/blogConfig','127.0.0.1','内网IP','{\"albumEnabled\":\"1\",\"avatar\":\"/profile/upload/2025/10/02/肥城市实验中学logo_20251002202315A001.png\",\"bloggerName\":\"紫藤\",\"commentEnabled\":\"1\",\"friendLinkEnabled\":\"1\",\"id\":1,\"introBgImg\":\"/profile/upload/2025/10/02/15359500093244100_a700x398_20251002200759A001.jpg\",\"motto\":\"加油！\",\"noteEnabled\":\"1\",\"params\":{},\"siteName\":\"紫藤的小窝\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 20:57:02',4),(514,'全局配置',2,'com.wisteria.config.controller.BlogConfigController.edit()','PUT',1,'admin','研发部门','/config/blogConfig','127.0.0.1','内网IP','{\"albumEnabled\":\"1\",\"avatar\":\"/profile/upload/2025/10/02/哆啦A梦_20251002205816A002.jpg\",\"bloggerName\":\"Wisteria\",\"commentEnabled\":\"1\",\"friendLinkEnabled\":\"1\",\"id\":1,\"introBgImg\":\"/profile/upload/2025/10/02/3f06da5ffa977f859773484b208eff02_20251002205847A003.png\",\"motto\":\"挑战无处不在，为梦越战越勇！\",\"noteEnabled\":\"1\",\"params\":{},\"siteName\":\"Wisteria\'s Blog\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 20:58:50',6),(515,'代码生成',6,'com.wisteria.generator.controller.GenController.importTableSave()','POST',1,'admin','研发部门','/tool/gen/importTable','127.0.0.1','内网IP','{\"tables\":\"blog_guestbook\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 21:15:03',32),(516,'字典类型',1,'com.wisteria.web.controller.system.SysDictTypeController.add()','POST',1,'admin','研发部门','/system/dict/type','127.0.0.1','内网IP','{\"createBy\":\"admin\",\"dictName\":\"博客留言板留言状态\",\"dictType\":\"blog_guestbook_status\",\"params\":{},\"remark\":\"博客留言板留言状态\",\"status\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 21:16:16',8),(517,'字典数据',1,'com.wisteria.web.controller.system.SysDictDataController.add()','POST',1,'admin','研发部门','/system/dict/data','127.0.0.1','内网IP','{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"已审核\",\"dictSort\":0,\"dictType\":\"blog_guestbook_status\",\"dictValue\":\"0\",\"listClass\":\"success\",\"params\":{},\"remark\":\"已审核\",\"status\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 21:17:09',9),(518,'字典数据',1,'com.wisteria.web.controller.system.SysDictDataController.add()','POST',1,'admin','研发部门','/system/dict/data','127.0.0.1','内网IP','{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"已删除\",\"dictSort\":1,\"dictType\":\"blog_guestbook_status\",\"dictValue\":\"1\",\"listClass\":\"danger\",\"params\":{},\"remark\":\"已删除\",\"status\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 21:17:28',6),(519,'字典数据',1,'com.wisteria.web.controller.system.SysDictDataController.add()','POST',1,'admin','研发部门','/system/dict/data','127.0.0.1','内网IP','{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"待审核\",\"dictSort\":2,\"dictType\":\"blog_guestbook_status\",\"dictValue\":\"2\",\"listClass\":\"warning\",\"params\":{},\"remark\":\"待审核\",\"status\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 21:17:44',5),(520,'代码生成',2,'com.wisteria.generator.controller.GenController.editSave()','PUT',1,'admin','研发部门','/tool/gen','127.0.0.1','内网IP','{\"businessName\":\"blogGuestbook\",\"className\":\"BlogGuestbook\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"留言ID\",\"columnId\":139,\"columnName\":\"id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2025-10-02 21:15:03\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":false,\"isIncrement\":\"1\",\"isInsert\":\"0\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":14,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Content\",\"columnComment\":\"留言内容\",\"columnId\":140,\"columnName\":\"content\",\"columnType\":\"text\",\"createBy\":\"admin\",\"createTime\":\"2025-10-02 21:15:03\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"editor\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"content\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":14,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Nickname\",\"columnComment\":\"昵称\",\"columnId\":141,\"columnName\":\"nickname\",\"columnType\":\"varchar(50)\",\"createBy\":\"admin\",\"createTime\":\"2025-10-02 21:15:03\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"nickname\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"LIKE\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":14,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Email\",\"columnComment\":\"邮箱（可选）\",\"columnId\":142,\"columnName\":\"email\",\"columnType\":\"varchar(100)\",\"createBy\":\"admin\",\"createTime\":\"2025-10-02 21:15:03\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"java','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 21:20:14',19),(521,'代码生成',8,'com.wisteria.generator.controller.GenController.batchGenCode()','GET',1,'admin','研发部门','/tool/gen/batchGenCode','127.0.0.1','内网IP','{\"tables\":\"blog_guestbook\"}',NULL,0,NULL,'2025-10-02 21:20:17',59),(522,'菜单管理',2,'com.wisteria.web.controller.system.SysMenuController.edit()','PUT',1,'admin','研发部门','/system/menu','127.0.0.1','内网IP','{\"children\":[],\"component\":\"guestbook/blogGuestbook/index\",\"createTime\":\"2025-10-02 21:26:13\",\"icon\":\"#\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2080,\"menuName\":\"留言管理\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":0,\"path\":\"blogGuestbook\",\"perms\":\"guestbook:blogGuestbook:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 21:28:43',33),(523,'菜单管理',2,'com.wisteria.web.controller.system.SysMenuController.edit()','PUT',1,'admin','研发部门','/system/menu','127.0.0.1','内网IP','{\"children\":[],\"component\":\"guestbook/blogGuestbook/index\",\"createTime\":\"2025-10-02 21:26:13\",\"icon\":\"date\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2080,\"menuName\":\"留言管理\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":0,\"path\":\"blogGuestbook\",\"perms\":\"guestbook:blogGuestbook:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 21:28:59',10),(524,'代码生成',2,'com.wisteria.generator.controller.GenController.synchDb()','GET',1,'admin','研发部门','/tool/gen/synchDb/blog_guestbook','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 21:29:50',77),(525,'代码生成',2,'com.wisteria.generator.controller.GenController.editSave()','PUT',1,'admin','研发部门','/tool/gen','127.0.0.1','内网IP','{\"businessName\":\"blogGuestbook\",\"className\":\"BlogGuestbook\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"留言ID\",\"columnId\":139,\"columnName\":\"id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2025-10-02 21:15:03\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":false,\"isIncrement\":\"1\",\"isInsert\":\"0\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":14,\"updateBy\":\"\",\"updateTime\":\"2025-10-02 21:29:50\",\"usableColumn\":false},{\"capJavaField\":\"Content\",\"columnComment\":\"留言内容\",\"columnId\":140,\"columnName\":\"content\",\"columnType\":\"text\",\"createBy\":\"admin\",\"createTime\":\"2025-10-02 21:15:03\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"editor\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"content\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":14,\"updateBy\":\"\",\"updateTime\":\"2025-10-02 21:29:50\",\"usableColumn\":false},{\"capJavaField\":\"Nickname\",\"columnComment\":\"昵称\",\"columnId\":141,\"columnName\":\"nickname\",\"columnType\":\"varchar(50)\",\"createBy\":\"admin\",\"createTime\":\"2025-10-02 21:15:03\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"nickname\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"LIKE\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":14,\"updateBy\":\"\",\"updateTime\":\"2025-10-02 21:29:50\",\"usableColumn\":false},{\"capJavaField\":\"Email\",\"columnComment\":\"邮箱（可选）\",\"columnId\":142,\"columnName\":\"email\",\"columnType\":\"varchar(100)\",\"createBy\":\"admin\",\"createTime\":\"2025-10-02 21:15:03\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 21:30:00',45),(526,'留言管理',1,'com.wisteria.guestbook.controller.BlogGuestbookController.add()','POST',1,'admin','研发部门','/guestbook/blogGuestbook','127.0.0.1','内网IP','{\"content\":\"<p>评论测试</p>\",\"email\":\"\",\"nickname\":\"admin\",\"params\":{},\"status\":\"0\",\"uid\":\"1\"}',NULL,1,'\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'public_time\' doesn\'t have a default value\r\n### The error may exist in file [E:\\WBLOG\\WBLOG-Server\\wblog-guestbook\\target\\classes\\mapper\\guestbook\\BlogGuestbookMapper.xml]\r\n### The error may involve com.wisteria.guestbook.mapper.BlogGuestbookMapper.insertBlogGuestbook-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into blog_guestbook          ( content,             nickname,             email,                          status,             uid )           values ( ?,             ?,             ?,                          ?,             ? )\r\n### Cause: java.sql.SQLException: Field \'public_time\' doesn\'t have a default value\n; Field \'public_time\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'public_time\' doesn\'t have a default value','2025-10-02 22:06:24',147),(527,'留言管理',1,'com.wisteria.guestbook.controller.BlogGuestbookController.add()','POST',1,'admin','研发部门','/guestbook/blogGuestbook','127.0.0.1','内网IP','{\"content\":\"<p>留言测试</p>\",\"email\":\"\",\"id\":1,\"nickname\":\"admin\",\"params\":{},\"publicTime\":\"2025-10-02\",\"status\":\"0\",\"uid\":\"1\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 22:10:02',8),(528,'留言管理',1,'com.wisteria.guestbook.controller.BlogGuestbookController.add()','POST',1,'admin','研发部门','/guestbook/blogGuestbook','127.0.0.1','内网IP','{\"content\":\"<p>留言测试</p>\",\"email\":\"\",\"id\":2,\"nickname\":\"admin\",\"params\":{},\"publicTime\":\"2025-10-02\",\"status\":\"0\",\"uid\":\"1\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 22:10:04',5),(529,'留言管理',1,'com.wisteria.guestbook.controller.BlogGuestbookController.add()','POST',1,'admin','研发部门','/guestbook/blogGuestbook','127.0.0.1','内网IP','{\"content\":\"<p>测试</p>\",\"email\":\"\",\"id\":3,\"nickname\":\"admin\",\"params\":{},\"publicTime\":\"2025-10-02\",\"status\":\"0\",\"uid\":\"1\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 22:14:11',5),(530,'代码生成',6,'com.wisteria.generator.controller.GenController.importTableSave()','POST',1,'admin','研发部门','/tool/gen/importTable','127.0.0.1','内网IP','{\"tables\":\"email_codes\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 22:17:30',50),(531,'代码生成',2,'com.wisteria.generator.controller.GenController.editSave()','PUT',1,'admin','研发部门','/tool/gen','127.0.0.1','内网IP','{\"businessName\":\"blogEmailCodes\",\"className\":\"EmailCodes\",\"columns\":[{\"capJavaField\":\"Email\",\"columnId\":147,\"columnName\":\"email\",\"columnType\":\"varchar(150)\",\"createBy\":\"admin\",\"createTime\":\"2025-10-02 22:17:30\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"email\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":15,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Code\",\"columnId\":148,\"columnName\":\"code\",\"columnType\":\"varchar(5)\",\"createBy\":\"admin\",\"createTime\":\"2025-10-02 22:17:30\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"code\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":15,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"CreateTime\",\"columnId\":149,\"columnName\":\"create_time\",\"columnType\":\"datetime\",\"createBy\":\"admin\",\"createTime\":\"2025-10-02 22:17:30\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"datetime\",\"increment\":false,\"insert\":true,\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isPk\":\"0\",\"isRequired\":\"0\",\"javaField\":\"createTime\",\"javaType\":\"Date\",\"list\":false,\"params\":{},\"pk\":false,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":true,\"tableId\":15,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Status\",\"columnId\":150,\"columnName\":\"status\",\"columnType\":\"tinyint(1)\",\"createBy\":\"admin\",\"createTime\":\"2025-10-02 22:17:30\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"radio\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"status\",\"javaType\":\"Integer\",\"list\":true,\"params\":{},\"pk\":false,\"que','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 22:18:38',28),(532,'代码生成',8,'com.wisteria.generator.controller.GenController.batchGenCode()','GET',1,'admin','研发部门','/tool/gen/batchGenCode','127.0.0.1','内网IP','{\"tables\":\"email_codes\"}',NULL,0,NULL,'2025-10-02 22:19:02',65),(533,'留言管理',1,'com.wisteria.guestbook.controller.BlogGuestbookController.add()','POST',1,'admin','研发部门','/guestbook/blogGuestbook','127.0.0.1','内网IP','{\"content\":\"<p>你好</p>\",\"email\":\"\",\"id\":4,\"nickname\":\"admin\",\"params\":{},\"parentId\":0,\"publicTime\":\"2025-10-02\",\"status\":\"0\",\"uid\":\"1\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 22:19:50',6),(534,'留言管理',1,'com.wisteria.guestbook.controller.BlogGuestbookController.add()','POST',1,'admin','研发部门','/guestbook/blogGuestbook','127.0.0.1','内网IP','{\"content\":\"<p>你好世界</p>\",\"email\":\"\",\"id\":5,\"nickname\":\"admin\",\"params\":{},\"parentId\":0,\"publicTime\":\"2025-10-02\",\"status\":\"0\",\"uid\":\"1\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 22:22:49',14),(535,'留言管理',1,'com.wisteria.guestbook.controller.BlogGuestbookController.add()','POST',1,'admin','研发部门','/guestbook/blogGuestbook','127.0.0.1','内网IP','{\"content\":\"<p>你好世界111</p>\",\"email\":\"\",\"id\":6,\"nickname\":\"admin\",\"params\":{},\"parentId\":0,\"publicTime\":\"2025-10-02\",\"status\":\"0\",\"uid\":\"1\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 22:23:06',5),(536,'留言管理',1,'com.wisteria.guestbook.controller.BlogGuestbookController.add()','POST',1,'admin','研发部门','/guestbook/blogGuestbook','127.0.0.1','内网IP','{\"content\":\"<p>测试</p>\",\"email\":\"\",\"id\":7,\"nickname\":\"admin\",\"params\":{},\"parentId\":0,\"publicTime\":\"2025-10-02\",\"status\":\"0\",\"uid\":\"1\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 22:40:29',41),(537,'留言管理',1,'com.wisteria.guestbook.controller.BlogGuestbookController.add()','POST',1,'admin','研发部门','/guestbook/blogGuestbook','127.0.0.1','内网IP','{\"content\":\"<p>hello</p>\",\"email\":\"\",\"id\":8,\"nickname\":\"admin\",\"params\":{},\"parentId\":7,\"publicTime\":\"2025-10-02\",\"status\":\"0\",\"uid\":\"1\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 23:25:04',439),(538,'留言管理',1,'com.wisteria.guestbook.controller.BlogGuestbookController.add()','POST',1,'admin','研发部门','/guestbook/blogGuestbook','127.0.0.1','内网IP','{\"content\":\"<p>world</p>\",\"email\":\"\",\"id\":9,\"nickname\":\"admin\",\"params\":{},\"parentId\":8,\"publicTime\":\"2025-10-02\",\"status\":\"0\",\"uid\":\"1\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 23:28:35',39),(539,'留言管理',1,'com.wisteria.guestbook.controller.BlogGuestbookController.add()','POST',1,'admin','研发部门','/guestbook/blogGuestbook','127.0.0.1','内网IP','{\"content\":\"<p><img src=\\\"/dev-api/profile/upload/2025/10/02/4DF0CBE089611AD19959AA4ABDC88E2D_20251002233126A002.jpg\\\">nihao</p>\",\"email\":\"\",\"id\":10,\"nickname\":\"admin\",\"params\":{},\"parentId\":9,\"publicTime\":\"2025-10-02\",\"status\":\"0\",\"uid\":\"1\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-02 23:31:32',11),(540,'用户管理',2,'com.wisteria.web.controller.system.SysUserController.resetPwd()','PUT',1,'admin','研发部门','/system/user/resetPwd','127.0.0.1','内网IP','{\"admin\":false,\"params\":{},\"updateBy\":\"admin\",\"userId\":2}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-03 09:56:59',86),(541,'留言管理',1,'com.wisteria.guestbook.controller.BlogGuestbookController.add()','POST',1,'ry','测试部门','/guestbook/blogGuestbook','127.0.0.1','内网IP','{\"content\":\"<p>你好</p>\",\"email\":\"\",\"id\":11,\"nickname\":\"ry\",\"params\":{},\"parentId\":0,\"publicTime\":\"2025-10-03\",\"status\":\"2\",\"uid\":\"2\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-03 10:01:43',19),(542,'留言管理',2,'com.wisteria.guestbook.controller.BlogGuestbookController.edit()','PUT',1,'admin','研发部门','/guestbook/blogGuestbook','127.0.0.1','内网IP','{\"content\":\"<p>你好</p>\",\"email\":\"\",\"id\":11,\"nickname\":\"ry\",\"params\":{},\"parentId\":0,\"publicTime\":\"2025-10-03\",\"status\":\"0\",\"uid\":\"2\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-03 10:03:20',5),(543,'角色管理',2,'com.wisteria.web.controller.system.SysRoleController.edit()','PUT',1,'admin','研发部门','/system/role','127.0.0.1','内网IP','{\"admin\":false,\"createTime\":\"2025-09-15 21:29:30\",\"dataScope\":\"2\",\"delFlag\":\"0\",\"deptCheckStrictly\":true,\"flag\":false,\"menuCheckStrictly\":true,\"menuIds\":[1,100,1000,1001,1002,1003,1006],\"params\":{},\"remark\":\"普通角色\",\"roleId\":2,\"roleKey\":\"common\",\"roleName\":\"普通角色\",\"roleSort\":2,\"status\":\"0\",\"updateBy\":\"admin\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-03 10:08:31',31),(544,'留言管理',1,'com.wisteria.guestbook.controller.BlogGuestbookController.add()','POST',1,'',NULL,'/guestbook/blogGuestbook','127.0.0.1','内网IP','{\"content\":\"<p>测试</p>\",\"email\":\"\",\"id\":12,\"nickname\":\"\",\"params\":{},\"parentId\":0,\"publicTime\":\"2025-10-03\",\"status\":\"2\",\"uid\":\"100\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-03 10:23:54',6),(545,'留言管理',2,'com.wisteria.guestbook.controller.BlogGuestbookController.edit()','PUT',1,'admin','研发部门','/guestbook/blogGuestbook','127.0.0.1','内网IP','{\"content\":\"<p>测试</p>\",\"email\":\"\",\"id\":12,\"nickname\":\"\",\"params\":{},\"parentId\":0,\"publicTime\":\"2025-10-03\",\"status\":\"0\",\"uid\":\"100\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-03 10:24:08',5),(546,'留言管理',1,'com.wisteria.guestbook.controller.BlogGuestbookController.add()','POST',1,'admin','研发部门','/guestbook/blogGuestbook','127.0.0.1','内网IP','{\"content\":\"<p>你好</p>\",\"email\":\"\",\"id\":13,\"nickname\":\"Wisteria\",\"params\":{},\"parentId\":0,\"publicTime\":\"2025-10-03\",\"status\":\"0\",\"uid\":\"1\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-03 14:15:14',17),(547,'留言管理',1,'com.wisteria.guestbook.controller.BlogGuestbookController.add()','POST',1,'admin','研发部门','/guestbook/blogGuestbook','127.0.0.1','内网IP','{\"content\":\"<p>留言测试</p>\",\"email\":\"\",\"id\":14,\"nickname\":\"Wisteria\",\"params\":{},\"parentId\":0,\"publicTime\":\"2025-10-03\",\"status\":\"0\",\"uid\":\"1\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-03 14:24:17',5),(548,'留言管理',1,'com.wisteria.guestbook.controller.BlogGuestbookController.add()','POST',1,'admin','研发部门','/guestbook/blogGuestbook','127.0.0.1','内网IP','{\"content\":\"<p>你好世界</p>\",\"email\":\"\",\"id\":15,\"nickname\":\"Wisteria\",\"params\":{},\"parentId\":0,\"publicTime\":\"2025-10-03\",\"status\":\"0\",\"uid\":\"1\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-03 14:33:34',8),(549,'留言管理',2,'com.wisteria.guestbook.controller.BlogGuestbookController.edit()','PUT',1,'admin','研发部门','/guestbook/blogGuestbook','127.0.0.1','内网IP','{\"content\":\"<p>留言测试</p>\",\"email\":\"\",\"id\":14,\"nickname\":\"Wisteria\",\"params\":{},\"parentId\":0,\"publicTime\":\"2025-10-03 14:24:18\",\"status\":\"0\",\"uid\":\"1\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-03 14:50:19',23),(550,'留言管理',2,'com.wisteria.guestbook.controller.BlogGuestbookController.edit()','PUT',1,'admin','研发部门','/guestbook/blogGuestbook','127.0.0.1','内网IP','{\"content\":\"<p>你好世界</p>\",\"email\":\"\",\"id\":15,\"nickname\":\"Wisteria\",\"params\":{},\"parentId\":0,\"publicTime\":\"2025-10-03 14:33:35\",\"status\":\"0\",\"uid\":\"1\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-03 14:50:21',4),(551,'留言管理',2,'com.wisteria.guestbook.controller.BlogGuestbookController.edit()','PUT',1,'admin','研发部门','/guestbook/blogGuestbook','127.0.0.1','内网IP','{\"content\":\"<p>留言测试</p>\",\"email\":\"\",\"id\":14,\"nickname\":\"Wisteria\",\"params\":{},\"parentId\":0,\"publicTime\":\"2025-10-03 14:24:18\",\"status\":\"2\",\"uid\":\"1\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-03 14:50:25',5),(552,'留言管理',2,'com.wisteria.guestbook.controller.BlogGuestbookController.edit()','PUT',1,'admin','研发部门','/guestbook/blogGuestbook','127.0.0.1','内网IP','{\"content\":\"<p>留言测试</p>\",\"email\":\"\",\"id\":14,\"nickname\":\"Wisteria\",\"params\":{},\"parentId\":0,\"publicTime\":\"2025-10-03 14:24:18\",\"status\":\"0\",\"uid\":\"1\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-03 14:50:51',5),(553,'留言管理',1,'com.wisteria.guestbook.controller.BlogGuestbookController.add()','POST',1,'admin','研发部门','/guestbook/blogGuestbook','127.0.0.1','内网IP','{\"content\":\"<p>你也很好</p>\",\"email\":\"\",\"id\":16,\"nickname\":\"Wisteria\",\"params\":{},\"parentId\":15,\"publicTime\":\"2025-10-03 14:51:03\",\"status\":\"0\",\"uid\":\"1\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-03 14:51:03',8),(554,'留言管理',1,'com.wisteria.guestbook.controller.BlogGuestbookController.add()','POST',1,'admin','研发部门','/guestbook/blogGuestbook','127.0.0.1','内网IP','{\"content\":\"<p>好，很好，非常好</p>\",\"email\":\"\",\"id\":17,\"nickname\":\"Wisteria\",\"params\":{},\"parentId\":16,\"publicTime\":\"2025-10-03 14:51:14\",\"status\":\"0\",\"uid\":\"1\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-03 14:51:15',5),(555,'留言管理',2,'com.wisteria.guestbook.controller.BlogGuestbookController.edit()','PUT',1,'admin','研发部门','/guestbook/blogGuestbook','127.0.0.1','内网IP','{\"content\":\"<p>你好世界</p>\",\"email\":\"\",\"id\":15,\"nickname\":\"Wisteria\",\"params\":{},\"parentId\":0,\"publicTime\":\"2025-10-03 14:33:35\",\"status\":\"0\",\"uid\":\"1\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-03 14:51:23',3),(556,'留言管理',3,'com.wisteria.guestbook.controller.BlogGuestbookController.remove()','DELETE',1,'admin','研发部门','/guestbook/blogGuestbook/17','127.0.0.1','内网IP','[17]','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-03 14:51:32',8),(557,'字典数据',2,'com.wisteria.web.controller.system.SysDictDataController.edit()','PUT',1,'admin','研发部门','/system/dict/data','127.0.0.1','内网IP','{\"createBy\":\"admin\",\"createTime\":\"2025-10-02 21:17:09\",\"default\":false,\"dictCode\":129,\"dictLabel\":\"通过\",\"dictSort\":0,\"dictType\":\"blog_guestbook_status\",\"dictValue\":\"0\",\"isDefault\":\"N\",\"listClass\":\"success\",\"params\":{},\"remark\":\"已审核\",\"status\":\"0\",\"updateBy\":\"admin\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-03 14:54:51',10),(558,'字典数据',2,'com.wisteria.web.controller.system.SysDictDataController.edit()','PUT',1,'admin','研发部门','/system/dict/data','127.0.0.1','内网IP','{\"createBy\":\"admin\",\"createTime\":\"2025-10-02 21:17:28\",\"default\":false,\"dictCode\":130,\"dictLabel\":\"驳回\",\"dictSort\":1,\"dictType\":\"blog_guestbook_status\",\"dictValue\":\"1\",\"isDefault\":\"N\",\"listClass\":\"danger\",\"params\":{},\"remark\":\"已删除\",\"status\":\"0\",\"updateBy\":\"admin\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-03 14:54:57',8),(559,'留言管理',2,'com.wisteria.guestbook.controller.BlogGuestbookController.edit()','PUT',1,'admin','研发部门','/guestbook/blogGuestbook','127.0.0.1','内网IP','{\"content\":\"<p>留言测试</p>\",\"email\":\"\",\"id\":14,\"nickname\":\"Wisteria\",\"params\":{},\"parentId\":0,\"publicTime\":\"2025-10-03 14:24:18\",\"status\":\"0\",\"uid\":\"1\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-03 14:58:00',3),(560,'留言管理',2,'com.wisteria.guestbook.controller.BlogGuestbookController.edit()','PUT',1,'admin','研发部门','/guestbook/blogGuestbook','127.0.0.1','内网IP','{\"content\":\"<p>留言测试</p>\",\"email\":\"\",\"id\":14,\"nickname\":\"Wisteria\",\"params\":{},\"parentId\":0,\"publicTime\":\"2025-10-03 14:24:18\",\"status\":\"2\",\"uid\":\"1\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-03 14:59:43',5),(561,'留言管理',2,'com.wisteria.guestbook.controller.BlogGuestbookController.edit()','PUT',1,'admin','研发部门','/guestbook/blogGuestbook','127.0.0.1','内网IP','{\"content\":\"<p>你好世界</p>\",\"email\":\"\",\"id\":15,\"nickname\":\"Wisteria\",\"params\":{},\"parentId\":0,\"publicTime\":\"2025-10-03 14:33:35\",\"status\":\"2\",\"uid\":\"1\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-03 15:00:05',5),(562,'留言管理',2,'com.wisteria.guestbook.controller.BlogGuestbookController.edit()','PUT',1,'admin','研发部门','/guestbook/blogGuestbook','127.0.0.1','内网IP','{\"content\":\"<p>留言测试</p>\",\"email\":\"\",\"id\":14,\"nickname\":\"Wisteria\",\"params\":{},\"parentId\":0,\"publicTime\":\"2025-10-03 14:24:18\",\"status\":\"1\",\"uid\":\"1\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-03 15:12:57',4),(563,'留言管理',2,'com.wisteria.guestbook.controller.BlogGuestbookController.edit()','PUT',1,'admin','研发部门','/guestbook/blogGuestbook','127.0.0.1','内网IP','{\"content\":\"<p>留言测试</p>\",\"email\":\"\",\"id\":14,\"nickname\":\"Wisteria\",\"params\":{},\"parentId\":0,\"publicTime\":\"2025-10-03 14:24:18\",\"status\":\"0\",\"uid\":\"1\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-03 15:13:00',5),(564,'留言管理',2,'com.wisteria.guestbook.controller.BlogGuestbookController.edit()','PUT',1,'admin','研发部门','/guestbook/blogGuestbook','127.0.0.1','内网IP','{\"content\":\"<p>你好世界</p>\",\"email\":\"\",\"id\":15,\"nickname\":\"Wisteria\",\"params\":{},\"parentId\":0,\"publicTime\":\"2025-10-03 14:33:35\",\"status\":\"1\",\"uid\":\"1\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-03 15:13:03',6),(565,'留言管理',2,'com.wisteria.guestbook.controller.BlogGuestbookController.edit()','PUT',1,'admin','研发部门','/guestbook/blogGuestbook','127.0.0.1','内网IP','{\"content\":\"<p>你好世界</p>\",\"email\":\"\",\"id\":15,\"nickname\":\"Wisteria\",\"params\":{},\"parentId\":0,\"publicTime\":\"2025-10-03 14:33:35\",\"status\":\"0\",\"uid\":\"1\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-03 15:13:06',6),(566,'留言管理',2,'com.wisteria.guestbook.controller.BlogGuestbookController.edit()','PUT',1,'admin','研发部门','/guestbook/blogGuestbook','127.0.0.1','内网IP','{\"content\":\"<p>你也很好</p>\",\"email\":\"\",\"id\":16,\"nickname\":\"Wisteria\",\"params\":{},\"parentId\":15,\"publicTime\":\"2025-10-03 14:51:04\",\"status\":\"1\",\"uid\":\"1\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-03 15:13:08',3),(567,'留言管理',2,'com.wisteria.guestbook.controller.BlogGuestbookController.edit()','PUT',1,'admin','研发部门','/guestbook/blogGuestbook','127.0.0.1','内网IP','{\"content\":\"<p>你也很好</p>\",\"email\":\"\",\"id\":16,\"nickname\":\"Wisteria\",\"params\":{},\"parentId\":15,\"publicTime\":\"2025-10-03 14:51:04\",\"status\":\"0\",\"uid\":\"1\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-03 15:13:10',5),(568,'留言管理',2,'com.wisteria.guestbook.controller.BlogGuestbookController.edit()','PUT',1,'admin','研发部门','/guestbook/blogGuestbook','127.0.0.1','内网IP','{\"content\":\"<p>你好世界</p>\",\"email\":\"\",\"id\":15,\"nickname\":\"Wisteria\",\"params\":{},\"parentId\":0,\"publicTime\":\"2025-10-03 14:33:35\",\"status\":\"1\",\"uid\":\"1\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-03 15:13:13',5),(569,'留言管理',2,'com.wisteria.guestbook.controller.BlogGuestbookController.edit()','PUT',1,'admin','研发部门','/guestbook/blogGuestbook','127.0.0.1','内网IP','{\"content\":\"<p>留言测试</p>\",\"email\":\"\",\"id\":14,\"nickname\":\"Wisteria\",\"params\":{},\"parentId\":0,\"publicTime\":\"2025-10-03 14:24:18\",\"status\":\"1\",\"uid\":\"1\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-03 15:20:37',5),(570,'留言管理',1,'com.wisteria.guestbook.controller.BlogGuestbookController.add()','POST',1,'admin','研发部门','/guestbook/blogGuestbook','127.0.0.1','内网IP','{\"content\":\"<p><img src=\\\"/dev-api/profile/upload/2025/10/03/8cc3bbb8473f1870cd0ccafd2c9a1986331850542_20251003152402A001.png\\\"></p><p>好好好</p>\",\"email\":\"\",\"id\":18,\"nickname\":\"Wisteria\",\"params\":{},\"parentId\":0,\"publicTime\":\"2025-10-03 15:24:10\",\"status\":\"0\",\"uid\":\"1\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-03 15:24:10',5),(571,'留言管理',2,'com.wisteria.guestbook.controller.BlogGuestbookController.edit()','PUT',1,'admin','研发部门','/guestbook/blogGuestbook','127.0.0.1','内网IP','{\"content\":\"<p><img src=\\\"/dev-api/profile/upload/2025/10/03/8cc3bbb8473f1870cd0ccafd2c9a1986331850542_20251003152402A001.png\\\"></p><p>好好好</p>\",\"email\":\"\",\"id\":18,\"nickname\":\"Wisteria\",\"params\":{},\"parentId\":0,\"publicTime\":\"2025-10-03 15:24:11\",\"status\":\"1\",\"uid\":\"1\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-03 15:25:18',5),(572,'留言管理',2,'com.wisteria.guestbook.controller.BlogGuestbookController.edit()','PUT',1,'admin','研发部门','/guestbook/blogGuestbook','127.0.0.1','内网IP','{\"content\":\"<p><img src=\\\"/dev-api/profile/upload/2025/10/03/8cc3bbb8473f1870cd0ccafd2c9a1986331850542_20251003152402A001.png\\\"></p><p>好好好</p>\",\"email\":\"\",\"id\":18,\"nickname\":\"Wisteria\",\"params\":{},\"parentId\":0,\"publicTime\":\"2025-10-03 15:24:11\",\"status\":\"0\",\"uid\":\"1\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-03 15:25:34',5),(573,'公告管理',1,'com.wisteria.cms.controller.BlogAnnouncementController.add()','POST',1,'admin','研发部门','/cms/blogAnnouncement','127.0.0.1','内网IP','{\"content\":\"<p><img src=\\\"/dev-api/profile/upload/2025/10/03/哆啦A梦头像_20251003154121A002.jpg\\\"></p>\",\"id\":8,\"params\":{},\"priority\":\"2\",\"publicTime\":\"2025-10-03\",\"status\":\"0\",\"title\":\"站点声明\",\"updatetime\":\"2025-10-03 07:41:22\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-03 15:41:22',17),(574,'个人信息',2,'com.wisteria.web.controller.system.SysProfileController.updateProfile()','PUT',1,'admin','研发部门','/system/user/profile','127.0.0.1','内网IP','{\"admin\":false,\"email\":\"\",\"nickName\":\"Wisteria\",\"params\":{},\"phonenumber\":\"15888888888\",\"sex\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-03 15:43:13',10),(575,'文章管理',1,'com.wisteria.cms.controller.BlogArticleController.add()','POST',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"content\":\"<p>你好，感谢你访问我的博客，这是一篇测试文章</p>\",\"editor\":\"0\",\"id\":5,\"img\":\"/profile/upload/2025/10/03/4DF0CBE089611AD19959AA4ABDC88E2D_20251003165311A001.jpg\",\"imgType\":\"0\",\"introduce\":\"这是一篇用于测试的文章\",\"isTop\":\"1\",\"params\":{},\"status\":\"0\",\"subtitle\":\"测试文章\",\"tags\":\"Vue,CSS\",\"title\":\"测试\",\"type\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-03 16:54:04',129),(576,'用户头像',2,'com.wisteria.web.controller.system.SysProfileController.avatar()','POST',1,'',NULL,'/system/user/profile/avatar','127.0.0.1','内网IP','','{\"msg\":\"操作成功\",\"imgUrl\":\"/profile/avatar/2025/10/03/祁厅长_20251003165640A001.png\",\"code\":200}',0,NULL,'2025-10-03 16:56:40',39),(577,'个人信息',2,'com.wisteria.web.controller.system.SysProfileController.updateProfile()','PUT',1,'',NULL,'/system/user/profile','127.0.0.1','内网IP','{\"admin\":false,\"nickName\":\"紫藤\",\"params\":{}}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-03 16:56:49',14),(578,'文章管理',2,'com.wisteria.cms.controller.BlogArticleController.edit()','PUT',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"content\":\"<p><img src=\\\"/dev-api/profile/upload/2025/10/03/图片_20251003170409A001.png\\\">你好，感谢你访问我的博客，这是一篇测试文章</p><p><br></p><p><br></p><p><img src=\\\"/dev-api/profile/upload/2025/10/03/图片_20251003170414A002.png\\\"></p><p>你好，感谢你访问我的博客，这是一篇测试文章</p><p><br></p><p><br></p><p><br></p><p><br></p>\",\"createtime\":\"2025-10-03 16:54:04\",\"editor\":\"0\",\"id\":5,\"img\":\"/profile/upload/2025/10/03/4DF0CBE089611AD19959AA4ABDC88E2D_20251003165311A001.jpg\",\"imgType\":\"0\",\"introduce\":\"这是一篇用于测试的文章\",\"isTop\":\"1\",\"params\":{},\"status\":\"0\",\"subtitle\":\"测试文章\",\"tags\":\"Vue,CSS\",\"title\":\"测试\",\"type\":\"0\",\"updatetime\":\"2025-10-03 16:54:04\",\"views\":\"0\",\"words\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-03 17:04:22',21),(579,'文章管理',2,'com.wisteria.cms.controller.BlogArticleController.edit()','PUT',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"content\":\"<div data-inline-code-theme=\\\"red\\\" data-code-block-theme=\\\"tomorrow-night\\\"><h3 data-lines=\\\"1\\\" data-sign=\\\"270dd1d0f592b83f06a92ea4bea2510e\\\" id=\\\"\\\"><a href=\\\"#\\\" class=\\\"anchor\\\"></a></h3>\\n<ul class=\\\"cherry-list__default\\\" data-sign=\\\"3d83990612248603aa2b55ffbceefb59\\\" data-lines=\\\"2\\\"><li><p>浮点数的数据储存方式</p></li><li><p>变量的自动转化</p></li></ul><h2 data-lines=\\\"1\\\" data-sign=\\\"ac9c1a41756496c3f855bf3ca6a73eff\\\" id=\\\"%E5%89%8D%E8%A8%80\\\"><a href=\\\"#%E5%89%8D%E8%A8%80\\\" class=\\\"anchor\\\"></a>前言</h2><p data-lines=\\\"1\\\" data-type=\\\"p\\\" data-sign=\\\"9d5aba8c294734c375d342ee2e1780b21\\\">为了探究变量自动转换的问题，我们首先需要知道为什么程序中需要有变量类型的存在？</p><p data-lines=\\\"2\\\" data-type=\\\"p\\\" data-sign=\\\"88a1381182777fe1beae78530fe090b72\\\">我们知道，人类发明的目的是为了更好得改善生活体验，其创造出的每个东西都有其存在的目的和价值。发明文字，是为了更好去进行个体交流；发明纸笔，是为了更好去传承经验和文明；而对于编程，其诞生的目的就是描述现实中的问题并丢给计算机快速解决。比如说，小明想要尽快搭车去学校，对于这个问题，由于选取的路线、车辆不同，转场时机不同，最后的结果可能有多种。对于人而言，一个个去模拟计算这个过程耗时极大的。而编程就是用计算机语言去描述这个问题，再利用计算机高效的处理效率快速解决问题。</p><p data-lines=\\\"2\\\" data-type=\\\"p\\\" data-sign=\\\"d649c1cf4c0d35e0bcd99502b08769742\\\">为了描述这个问题，我们需要先创建问题的主体（小明）以及主体作用的对象（学校）和行为（搭校车）。这里的主体和作用对象就是程序中需要声明的变量，而行为就是程序另外一个重要组成部分——函数。</p><p data-lines=\\\"2\\\" data-type=\\\"p\\\" data-sign=\\\"9c3e992a8712992743ec7d06818ac5542\\\">由于现实中对象的特征不同，因此转化为计算机变量对应的类型也不一样，常见的种类大致可以划分为：整型变量类型、字符串变量类型、浮点变量类型。本文主要围绕的，即是整型变量和浮点变量间的关系</p><h3 data-lines=\\\"1\\\" data-sign=\\\"65330317858b993c12952081c90c2020\\\" id=\\\"%E5%8F%98%E9%87%8F%E7%9A%84%E5%82%A8%E5%AD%98%E6%96%B9%E5%BC%8F\\\"><a href=\\\"#%E5%8F%98%E9%87%8F%E7%9A%84%E5%82%A8%E5%AD%98%E6%96%B9%E5%BC%8F\\\" class=\\\"anchor\\\"></a>变量的储存方式</h3><p data-lines=\\\"1\\\" data-type=\\\"p\\\" data-sign=\\\"882577c91528f74f753e19ac1cf318ca1\\\">我们都知道，计算机处理器的核心组件为二极管，本质上只能表示和处理二进制数据。而我们现在接触的编程语言之所以能够表示更加复杂的内容，是因为经过了计算机操作系统等软硬件的层层封装，把底层的二进制实现给隐藏起来。知道变量的二进制储存形式，将会对我们的代码理解、算法设计带来巨大的好处。</p><p data-lines=\\\"2\\\" data-type=\\\"p\\\" data-sign=\\\"36bd28600cd1767be3d51f2da4569cfd2\\\">计算机上的所有文件本质都是一串01二进制码，变量也不例外。</p><p data-lines=\\\"2\\\" data-type=\\\"p\\\" data-sign=\\\"7e4b5ad34ebfe98df86c78eaebd4ba5f2\\\">在学','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-03 17:10:05',37),(580,'文章管理',2,'com.wisteria.cms.controller.BlogArticleController.edit()','PUT',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"content\":\"<div data-inline-code-theme=\\\"red\\\" data-code-block-theme=\\\"tomorrow-night\\\"><h3 data-lines=\\\"1\\\" data-sign=\\\"ec126321a81ee64fc162216ad45b92f6\\\" id=\\\"%E5%85%B3%E9%94%AE%E8%AF%8D\\\"><a href=\\\"#%E5%85%B3%E9%94%AE%E8%AF%8D\\\" class=\\\"anchor\\\"></a>关键词</h3>\\n<ul class=\\\"cherry-list__default\\\" data-sign=\\\"3d83990612248603aa2b55ffbceefb59\\\" data-lines=\\\"2\\\"><li><p>浮点数的数据储存方式</p></li><li><p>变量的自动转化</p></li></ul><h2 data-lines=\\\"1\\\" data-sign=\\\"ac9c1a41756496c3f855bf3ca6a73eff\\\" id=\\\"%E5%89%8D%E8%A8%80\\\"><a href=\\\"#%E5%89%8D%E8%A8%80\\\" class=\\\"anchor\\\"></a>前言</h2><p data-lines=\\\"1\\\" data-type=\\\"p\\\" data-sign=\\\"9d5aba8c294734c375d342ee2e1780b21\\\">为了探究变量自动转换的问题，我们首先需要知道为什么程序中需要有变量类型的存在？</p><p data-lines=\\\"2\\\" data-type=\\\"p\\\" data-sign=\\\"88a1381182777fe1beae78530fe090b72\\\">我们知道，人类发明的目的是为了更好得改善生活体验，其创造出的每个东西都有其存在的目的和价值。发明文字，是为了更好去进行个体交流；发明纸笔，是为了更好去传承经验和文明；而对于编程，其诞生的目的就是描述现实中的问题并丢给计算机快速解决。比如说，小明想要尽快搭车去学校，对于这个问题，由于选取的路线、车辆不同，转场时机不同，最后的结果可能有多种。对于人而言，一个个去模拟计算这个过程耗时极大的。而编程就是用计算机语言去描述这个问题，再利用计算机高效的处理效率快速解决问题。</p><p data-lines=\\\"2\\\" data-type=\\\"p\\\" data-sign=\\\"d649c1cf4c0d35e0bcd99502b08769742\\\">为了描述这个问题，我们需要先创建问题的主体（小明）以及主体作用的对象（学校）和行为（搭校车）。这里的主体和作用对象就是程序中需要声明的变量，而行为就是程序另外一个重要组成部分——函数。</p><p data-lines=\\\"2\\\" data-type=\\\"p\\\" data-sign=\\\"9c3e992a8712992743ec7d06818ac5542\\\">由于现实中对象的特征不同，因此转化为计算机变量对应的类型也不一样，常见的种类大致可以划分为：整型变量类型、字符串变量类型、浮点变量类型。本文主要围绕的，即是整型变量和浮点变量间的关系</p><h3 data-lines=\\\"1\\\" data-sign=\\\"65330317858b993c12952081c90c2020\\\" id=\\\"%E5%8F%98%E9%87%8F%E7%9A%84%E5%82%A8%E5%AD%98%E6%96%B9%E5%BC%8F\\\"><a href=\\\"#%E5%8F%98%E9%87%8F%E7%9A%84%E5%82%A8%E5%AD%98%E6%96%B9%E5%BC%8F\\\" class=\\\"anchor\\\"></a>变量的储存方式</h3><p data-lines=\\\"1\\\" data-type=\\\"p\\\" data-sign=\\\"882577c91528f74f753e19ac1cf318ca1\\\">我们都知道，计算机处理器的核心组件为二极管，本质上只能表示和处理二进制数据。而我们现在接触的编程语言之所以能够表示更加复杂的内容，是因为经过了计算机操作系统等软硬件的层层封装，把底层的二进制实现给隐藏起来。知道变量的二进制储存形式，将会对我们的代码理解、算法设计带来巨大的好处。</p><p data-lines=\\\"2\\\" data-type=\\\"p\\\" data-sign=\\\"36bd28600cd1767be3d51f2da4569cfd2\\\">计算机上的所有文件本质都是一串01二进制码，变量也不例外。</p><p data-lines=\\\"2\\\" data-type','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-03 17:10:19',13),(581,'文章管理',2,'com.wisteria.cms.controller.BlogArticleController.edit()','PUT',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"content\":\"<div data-inline-code-theme=\\\"red\\\" data-code-block-theme=\\\"tomorrow-night\\\"><h3 data-lines=\\\"1\\\" data-sign=\\\"ec126321a81ee64fc162216ad45b92f6\\\" id=\\\"%E5%85%B3%E9%94%AE%E8%AF%8D\\\"><a href=\\\"#%E5%85%B3%E9%94%AE%E8%AF%8D\\\" class=\\\"anchor\\\"></a>关键词</h3>\\n<ul class=\\\"cherry-list__default\\\" data-sign=\\\"3d83990612248603aa2b55ffbceefb59\\\" data-lines=\\\"2\\\"><li><p>浮点数的数据储存方式</p></li><li><p>变量的自动转化</p></li></ul><h2 data-lines=\\\"1\\\" data-sign=\\\"ac9c1a41756496c3f855bf3ca6a73eff\\\" id=\\\"%E5%89%8D%E8%A8%80\\\"><a href=\\\"#%E5%89%8D%E8%A8%80\\\" class=\\\"anchor\\\"></a>前言</h2><p data-lines=\\\"1\\\" data-type=\\\"p\\\" data-sign=\\\"9d5aba8c294734c375d342ee2e1780b21\\\">为了探究变量自动转换的问题，我们首先需要知道为什么程序中需要有变量类型的存在？</p><p data-lines=\\\"2\\\" data-type=\\\"p\\\" data-sign=\\\"88a1381182777fe1beae78530fe090b72\\\">我们知道，人类发明的目的是为了更好得改善生活体验，其创造出的每个东西都有其存在的目的和价值。发明文字，是为了更好去进行个体交流；发明纸笔，是为了更好去传承经验和文明；而对于编程，其诞生的目的就是描述现实中的问题并丢给计算机快速解决。比如说，小明想要尽快搭车去学校，对于这个问题，由于选取的路线、车辆不同，转场时机不同，最后的结果可能有多种。对于人而言，一个个去模拟计算这个过程耗时极大的。而编程就是用计算机语言去描述这个问题，再利用计算机高效的处理效率快速解决问题。</p><p data-lines=\\\"2\\\" data-type=\\\"p\\\" data-sign=\\\"d649c1cf4c0d35e0bcd99502b08769742\\\">为了描述这个问题，我们需要先创建问题的主体（小明）以及主体作用的对象（学校）和行为（搭校车）。这里的主体和作用对象就是程序中需要声明的变量，而行为就是程序另外一个重要组成部分——函数。</p><p data-lines=\\\"2\\\" data-type=\\\"p\\\" data-sign=\\\"9c3e992a8712992743ec7d06818ac5542\\\">由于现实中对象的特征不同，因此转化为计算机变量对应的类型也不一样，常见的种类大致可以划分为：整型变量类型、字符串变量类型、浮点变量类型。本文主要围绕的，即是整型变量和浮点变量间的关系</p><h3 data-lines=\\\"1\\\" data-sign=\\\"65330317858b993c12952081c90c2020\\\" id=\\\"%E5%8F%98%E9%87%8F%E7%9A%84%E5%82%A8%E5%AD%98%E6%96%B9%E5%BC%8F\\\"><a href=\\\"#%E5%8F%98%E9%87%8F%E7%9A%84%E5%82%A8%E5%AD%98%E6%96%B9%E5%BC%8F\\\" class=\\\"anchor\\\"></a>变量的储存方式</h3><p data-lines=\\\"1\\\" data-type=\\\"p\\\" data-sign=\\\"882577c91528f74f753e19ac1cf318ca1\\\">我们都知道，计算机处理器的核心组件为二极管，本质上只能表示和处理二进制数据。而我们现在接触的编程语言之所以能够表示更加复杂的内容，是因为经过了计算机操作系统等软硬件的层层封装，把底层的二进制实现给隐藏起来。知道变量的二进制储存形式，将会对我们的代码理解、算法设计带来巨大的好处。</p><p data-lines=\\\"2\\\" data-type=\\\"p\\\" data-sign=\\\"36bd28600cd1767be3d51f2da4569cfd2\\\">计算机上的所有文件本质都是一串01二进制码，变量也不例外。</p><p data-lines=\\\"2\\\" data-type','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-03 17:12:50',28),(582,'用户头像',2,'com.wisteria.web.controller.system.SysProfileController.avatar()','POST',1,'',NULL,'/system/user/profile/avatar','127.0.0.1','内网IP','','{\"msg\":\"操作成功\",\"imgUrl\":\"/profile/avatar/2025/10/03/avatar_20251003172750A001.png\",\"code\":200}',0,NULL,'2025-10-03 17:27:50',101),(583,'菜单管理',2,'com.wisteria.web.controller.system.SysMenuController.edit()','PUT',1,'admin','研发部门','/system/menu','127.0.0.1','内网IP','{\"children\":[],\"component\":\"config/blogConfig/index\",\"createTime\":\"2025-10-02 18:08:07\",\"icon\":\"drag\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2074,\"menuName\":\"全局配置\",\"menuType\":\"C\",\"orderNum\":2,\"params\":{},\"parentId\":0,\"path\":\"blogConfig\",\"perms\":\"config:blogConfig:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-03 17:29:52',17),(584,'菜单管理',2,'com.wisteria.web.controller.system.SysMenuController.edit()','PUT',1,'admin','研发部门','/system/menu','127.0.0.1','内网IP','{\"children\":[],\"component\":\"guestbook/blogGuestbook/index\",\"createTime\":\"2025-10-02 21:26:13\",\"icon\":\"date\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2080,\"menuName\":\"留言管理\",\"menuType\":\"C\",\"orderNum\":2,\"params\":{},\"parentId\":0,\"path\":\"blogGuestbook\",\"perms\":\"guestbook:blogGuestbook:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-03 17:30:14',7),(585,'菜单管理',2,'com.wisteria.web.controller.system.SysMenuController.edit()','PUT',1,'admin','研发部门','/system/menu','127.0.0.1','内网IP','{\"children\":[],\"createTime\":\"2025-09-15 21:29:30\",\"icon\":\"system\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":1,\"menuName\":\"系统管理\",\"menuType\":\"M\",\"orderNum\":3,\"params\":{},\"parentId\":0,\"path\":\"system\",\"perms\":\"\",\"query\":\"\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-03 17:30:36',8),(586,'菜单管理',2,'com.wisteria.web.controller.system.SysMenuController.edit()','PUT',1,'admin','研发部门','/system/menu','127.0.0.1','内网IP','{\"children\":[],\"component\":\"guestbook/blogGuestbook/index\",\"createTime\":\"2025-10-02 21:26:13\",\"icon\":\"date\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2080,\"menuName\":\"留言管理\",\"menuType\":\"C\",\"orderNum\":3,\"params\":{},\"parentId\":0,\"path\":\"blogGuestbook\",\"perms\":\"guestbook:blogGuestbook:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-03 17:30:47',8),(587,'菜单管理',2,'com.wisteria.web.controller.system.SysMenuController.edit()','PUT',1,'admin','研发部门','/system/menu','127.0.0.1','内网IP','{\"children\":[],\"createTime\":\"2025-09-15 21:29:30\",\"icon\":\"system\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":1,\"menuName\":\"系统管理\",\"menuType\":\"M\",\"orderNum\":4,\"params\":{},\"parentId\":0,\"path\":\"system\",\"perms\":\"\",\"query\":\"\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-03 17:30:53',8),(588,'菜单管理',2,'com.wisteria.web.controller.system.SysMenuController.edit()','PUT',1,'admin','研发部门','/system/menu','127.0.0.1','内网IP','{\"children\":[],\"createTime\":\"2025-09-15 21:29:30\",\"icon\":\"monitor\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2,\"menuName\":\"系统监控\",\"menuType\":\"M\",\"orderNum\":5,\"params\":{},\"parentId\":0,\"path\":\"monitor\",\"perms\":\"\",\"query\":\"\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-03 17:30:59',7),(589,'用户头像',2,'com.wisteria.web.controller.system.SysProfileController.avatar()','POST',1,'',NULL,'/system/user/profile/avatar','127.0.0.1','内网IP','','{\"msg\":\"操作成功\",\"imgUrl\":\"/profile/avatar/2025/10/03/哆啦A梦头像_20251003173155A002.jpg\",\"code\":200}',0,NULL,'2025-10-03 17:31:55',8),(590,'文章管理',3,'com.wisteria.cms.controller.BlogArticleController.remove()','DELETE',1,'admin','研发部门','/cms/blogArticle/5','127.0.0.1','内网IP','[5]','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-03 17:34:36',9),(591,'菜单管理',2,'com.wisteria.web.controller.system.SysMenuController.edit()','PUT',1,'admin','研发部门','/system/menu','127.0.0.1','内网IP','{\"children\":[],\"createTime\":\"2025-09-15 21:29:30\",\"icon\":\"system\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":1,\"menuName\":\"系统管理\",\"menuType\":\"M\",\"orderNum\":100,\"params\":{},\"parentId\":0,\"path\":\"system\",\"perms\":\"\",\"query\":\"\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-03 18:15:50',12),(592,'菜单管理',2,'com.wisteria.web.controller.system.SysMenuController.edit()','PUT',1,'admin','研发部门','/system/menu','127.0.0.1','内网IP','{\"children\":[],\"createTime\":\"2025-09-15 21:29:30\",\"icon\":\"tool\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":3,\"menuName\":\"系统工具\",\"menuType\":\"M\",\"orderNum\":101,\"params\":{},\"parentId\":0,\"path\":\"tool\",\"perms\":\"\",\"query\":\"\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-03 18:15:55',6),(593,'菜单管理',2,'com.wisteria.web.controller.system.SysMenuController.edit()','PUT',1,'admin','研发部门','/system/menu','127.0.0.1','内网IP','{\"children\":[],\"createTime\":\"2025-09-15 21:29:30\",\"icon\":\"monitor\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2,\"menuName\":\"系统监控\",\"menuType\":\"M\",\"orderNum\":102,\"params\":{},\"parentId\":0,\"path\":\"monitor\",\"perms\":\"\",\"query\":\"\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-03 18:16:02',5),(594,'代码生成',2,'com.wisteria.generator.controller.GenController.synchDb()','GET',1,'admin','研发部门','/tool/gen/synchDb/blog_config','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-03 18:16:35',52),(595,'代码生成',2,'com.wisteria.generator.controller.GenController.editSave()','PUT',1,'admin','研发部门','/tool/gen','127.0.0.1','内网IP','{\"businessName\":\"blogConfig\",\"className\":\"BlogConfig\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"配置ID\",\"columnId\":128,\"columnName\":\"id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2025-10-02 17:55:26\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":false,\"isIncrement\":\"1\",\"isInsert\":\"0\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":13,\"updateBy\":\"\",\"updateTime\":\"2025-10-03 18:16:35\",\"usableColumn\":false},{\"capJavaField\":\"Avatar\",\"columnComment\":\"头像路径\",\"columnId\":129,\"columnName\":\"avatar\",\"columnType\":\"varchar(500)\",\"createBy\":\"admin\",\"createTime\":\"2025-10-02 17:55:26\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"imageUpload\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"avatar\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":13,\"updateBy\":\"\",\"updateTime\":\"2025-10-03 18:16:35\",\"usableColumn\":false},{\"capJavaField\":\"Motto\",\"columnComment\":\"个人格言\",\"columnId\":130,\"columnName\":\"motto\",\"columnType\":\"varchar(255)\",\"createBy\":\"admin\",\"createTime\":\"2025-10-02 17:55:26\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"motto\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":13,\"updateBy\":\"\",\"updateTime\":\"2025-10-03 18:16:35\",\"usableColumn\":false},{\"capJavaField\":\"SiteName\",\"columnComment\":\"网站名称\",\"columnId\":131,\"columnName\":\"site_name\",\"columnType\":\"varchar(255)\",\"createBy\":\"admin\",\"createTime\":\"2025-10-02 17:55:26\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":tru','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-03 18:16:49',24),(596,'文章管理',2,'com.wisteria.cms.controller.BlogArticleController.edit()','PUT',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"classify\":\"3\",\"columnsList\":\"4\",\"content\":\"<div data-inline-code-theme=\\\"red\\\" data-code-block-theme=\\\"tomorrow-night\\\"></div>\",\"contentMarkdown\":\"### 关键词\\n- 浮点数的数据储存方式\\n- 变量的自动转化\\n## 前言\\n为了探究变量自动转换的问题，我们首先需要知道为什么程序中需要有变量类型的存在？\\n\\n我们知道，人类发明的目的是为了更好得改善生活体验，其创造出的每个东西都有其存在的目的和价值。发明文字，是为了更好去进行个体交流；发明纸笔，是为了更好去传承经验和文明；而对于编程，其诞生的目的就是描述现实中的问题并丢给计算机快速解决。比如说，小明想要尽快搭车去学校，对于这个问题，由于选取的路线、车辆不同，转场时机不同，最后的结果可能有多种。对于人而言，一个个去模拟计算这个过程耗时极大的。而编程就是用计算机语言去描述这个问题，再利用计算机高效的处理效率快速解决问题。\\n\\n为了描述这个问题，我们需要先创建问题的主体（小明）以及主体作用的对象（学校）和行为（搭校车）。这里的主体和作用对象就是程序中需要声明的变量，而行为就是程序另外一个重要组成部分——函数。\\n\\n由于现实中对象的特征不同，因此转化为计算机变量对应的类型也不一样，常见的种类大致可以划分为：整型变量类型、字符串变量类型、浮点变量类型。本文主要围绕的，即是整型变量和浮点变量间的关系\\n### 变量的储存方式\\n我们都知道，计算机处理器的核心组件为二极管，本质上只能表示和处理二进制数据。而我们现在接触的编程语言之所以能够表示更加复杂的内容，是因为经过了计算机操作系统等软硬件的层层封装，把底层的二进制实现给隐藏起来。知道变量的二进制储存形式，将会对我们的代码理解、算法设计带来巨大的好处。\\n\\n计算机上的所有文件本质都是一串01二进制码，变量也不例外。\\n\\n在学习字符串部分，我们不难知道，在相同编码规范下的字符，其实际储存的数值和真实数据之间是一个一一映射的关系。拿ASCLL编码举例，字符a对应数值97，二进制数值01100001（8bit，1Byte），于是我们可以通过这样的映射规则去利用二进制编码储存我们想要的数据。\\n\\n整型变量类型和浮点变量类型都是数的类型，本身组成部分就可以用二进制来表示，因此不需要实际数据和储存数据之间的转化关系表，只需要处理其中的正负值、小数值即可。\\n#### 整型变量的储存方式\\n按照需求，整型变量需要能表示一定范围内的整数，包括正数以及负数。正数可以直接用二进制码进行表示，而为了解决负数表示的问题，编程语言开发者引入了一个补码的形式\\n\\n##### 补码\\n补码的目的是实现正负数的储存、将减法转变为加法以及统一正负数的储存与运算，转换规则如下：\\n**正数补码:**与原码相同\\n例如：十进制 `5`（假设用 8 位存储）\\n原码 = 补码 = `00000101`\\n**负数补码**：先取其绝对值原码，再按位取反，最后加1\\n例如：十进制 `-5`（8 位存储）\\n绝对值原码：`00000101`\\n反码：（按位取反）：`11111010`\\n补码（反码 + 1）：`11111011`\\n按位取反后的反码与源码相加能溢出归零，因此这里的取反相当于取了一个可消去原码数值的”负数，实现了负数的表示（类比自然数中的相反数定义：两个数相加等于零，则一个数就是另一个数的负值）\\n同时，取反前后的二进制码普遍的特点是第一个二进制位正数为0，负数为1。为了统一规范，定第一个二进制位为符号位，因此，n字节的整型变量可表示范围为\\n$-2^{(n-1)} \\\\sim 2^{(n-1)}-1$\\n$Range : -32768 \\\\sim 32767$\\nint 变量类型对应4字节空间，可以储存的整数数范围为：\\n$Boundary = 2^{(n-1)} =2^{ (4*4-1)} = 2^{15} = 32768$\\n### 浮点数储存方式\\n\\n>因为本人也没有系统性了解浮点数储存方式，因此暂贴一篇文章，留待后面进行补充\\n\\n参考资料：[zhuanlan.zhihu.com](https://zhuanlan.zhihu.com/p/343033661)\\n## 变量的自动转化\\n\\n在计算机编程中，时常会遇到不同类型的数值变量计算问题。对于这个问题，理论上应该是先把所有参与运算的变量统一为标准类型，然后再进行计算，确保计算方式以及存储精度的统一。\\n不过，刚刚学习C语言的小家伙往往意识不到变量不统一带来的问题，经常出现计算表达式中int、float、double互用的场景，但又能正常运行','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-03 18:34:31',29),(597,'全局配置',2,'com.wisteria.config.controller.BlogConfigController.edit()','PUT',1,'admin','研发部门','/config/blogConfig','127.0.0.1','内网IP','{\"albumEnabled\":\"1\",\"avatar\":\"/profile/upload/2025/10/02/哆啦A梦_20251002205816A002.jpg\",\"bloggerName\":\"Wisteria\",\"commentEnabled\":\"1\",\"friendLinkEnabled\":\"1\",\"id\":1,\"introBgImg\":\"/profile/upload/2025/10/02/3f06da5ffa977f859773484b208eff02_20251002205847A003.png\",\"motto\":\"挑战无处不在，为梦越战越勇！\",\"noteEnabled\":\"1\",\"params\":{},\"personalSite\":\"https://www.wisteria0712.top\",\"siteName\":\"Wisteria\'s Blog\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-03 18:38:41',8),(598,'全局配置',2,'com.wisteria.config.controller.BlogConfigController.edit()','PUT',1,'admin','研发部门','/config/blogConfig','127.0.0.1','内网IP','{\"albumEnabled\":\"1\",\"avatar\":\"/profile/upload/2025/10/02/哆啦A梦_20251002205816A002.jpg\",\"bloggerName\":\"Wisteria\",\"commentEnabled\":\"1\",\"filingInformation\":\"zanwu\",\"friendLinkEnabled\":\"1\",\"id\":1,\"introBgImg\":\"/profile/upload/2025/10/02/3f06da5ffa977f859773484b208eff02_20251002205847A003.png\",\"motto\":\"挑战无处不在，为梦越战越勇！\",\"noteEnabled\":\"1\",\"params\":{},\"personalSite\":\"https://www.wisteria0712.top\",\"siteName\":\"Wisteria\'s Blog\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-03 18:41:21',5),(599,'个人信息',2,'com.wisteria.web.controller.system.SysProfileController.updatePwd()','PUT',1,'admin','研发部门','/system/user/profile/updatePwd','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-03 22:08:14',247),(600,'个人信息',2,'com.wisteria.web.controller.system.SysProfileController.updatePwd()','PUT',1,'ceshi',NULL,'/system/user/profile/updatePwd','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-03 22:09:01',264),(601,'留言管理',1,'com.wisteria.guestbook.controller.BlogGuestbookController.add()','POST',1,'admin','研发部门','/guestbook/blogGuestbook','127.0.0.1','内网IP','{\"content\":\"<p>你好</p>\",\"email\":\"\",\"id\":19,\"nickname\":\"Wisteria\",\"params\":{},\"parentId\":0,\"publicTime\":\"2025-10-04 00:37:03\",\"status\":\"0\",\"uid\":\"1\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-04 00:37:03',64),(602,'文章管理',2,'com.wisteria.cms.controller.BlogArticleController.edit()','PUT',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"classify\":\"3\",\"columnsList\":\"4\",\"content\":\"<div data-inline-code-theme=\\\"red\\\" data-code-block-theme=\\\"tomorrow-night\\\"></div>\",\"contentMarkdown\":\"### 关键词\\n- 浮点数的数据储存方式\\n- 变量的自动转化\\n## 前言\\n为了探究变量自动转换的问题，我们首先需要知道为什么程序中需要有变量类型的存在？\\n\\n我们知道，人类发明的目的是为了更好得改善生活体验，其创造出的每个东西都有其存在的目的和价值。发明文字，是为了更好去进行个体交流；发明纸笔，是为了更好去传承经验和文明；而对于编程，其诞生的目的就是描述现实中的问题并丢给计算机快速解决。比如说，小明想要尽快搭车去学校，对于这个问题，由于选取的路线、车辆不同，转场时机不同，最后的结果可能有多种。对于人而言，一个个去模拟计算这个过程耗时极大的。而编程就是用计算机语言去描述这个问题，再利用计算机高效的处理效率快速解决问题。\\n\\n为了描述这个问题，我们需要先创建问题的主体（小明）以及主体作用的对象（学校）和行为（搭校车）。这里的主体和作用对象就是程序中需要声明的变量，而行为就是程序另外一个重要组成部分——函数。\\n\\n由于现实中对象的特征不同，因此转化为计算机变量对应的类型也不一样，常见的种类大致可以划分为：整型变量类型、字符串变量类型、浮点变量类型。本文主要围绕的，即是整型变量和浮点变量间的关系\\n### 变量的储存方式\\n我们都知道，计算机处理器的核心组件为二极管，本质上只能表示和处理二进制数据。而我们现在接触的编程语言之所以能够表示更加复杂的内容，是因为经过了计算机操作系统等软硬件的层层封装，把底层的二进制实现给隐藏起来。知道变量的二进制储存形式，将会对我们的代码理解、算法设计带来巨大的好处。\\n\\n计算机上的所有文件本质都是一串01二进制码，变量也不例外。\\n\\n在学习字符串部分，我们不难知道，在相同编码规范下的字符，其实际储存的数值和真实数据之间是一个一一映射的关系。拿ASCLL编码举例，字符a对应数值97，二进制数值01100001（8bit，1Byte），于是我们可以通过这样的映射规则去利用二进制编码储存我们想要的数据。\\n\\n整型变量类型和浮点变量类型都是数的类型，本身组成部分就可以用二进制来表示，因此不需要实际数据和储存数据之间的转化关系表，只需要处理其中的正负值、小数值即可。\\n#### 整型变量的储存方式\\n按照需求，整型变量需要能表示一定范围内的整数，包括正数以及负数。正数可以直接用二进制码进行表示，而为了解决负数表示的问题，编程语言开发者引入了一个补码的形式\\n\\n##### 补码\\n补码的目的是实现正负数的储存、将减法转变为加法以及统一正负数的储存与运算，转换规则如下：\\n**正数补码:**与原码相同\\n例如：十进制 `5`（假设用 8 位存储）\\n原码 = 补码 = `00000101`\\n**负数补码**：先取其绝对值原码，再按位取反，最后加1\\n例如：十进制 `-5`（8 位存储）\\n绝对值原码：`00000101`\\n反码：（按位取反）：`11111010`\\n补码（反码 + 1）：`11111011`\\n按位取反后的反码与源码相加能溢出归零，因此这里的取反相当于取了一个可消去原码数值的”负数，实现了负数的表示（类比自然数中的相反数定义：两个数相加等于零，则一个数就是另一个数的负值）\\n同时，取反前后的二进制码普遍的特点是第一个二进制位正数为0，负数为1。为了统一规范，定第一个二进制位为符号位，因此，n字节的整型变量可表示范围为\\n$-2^{(n-1)} \\\\sim 2^{(n-1)}-1$\\n$Range : -32768 \\\\sim 32767$\\nint 变量类型对应4字节空间，可以储存的整数数范围为：\\n$Boundary = 2^{(n-1)} =2^{ (4*4-1)} = 2^{15} = 32768$\\n### 浮点数储存方式\\n\\n>因为本人也没有系统性了解浮点数储存方式，因此暂贴一篇文章，留待后面进行补充\\n\\n参考资料：[zhuanlan.zhihu.com](https://zhuanlan.zhihu.com/p/343033661)\\n## 变量的自动转化\\n\\n在计算机编程中，时常会遇到不同类型的数值变量计算问题。对于这个问题，理论上应该是先把所有参与运算的变量统一为标准类型，然后再进行计算，确保计算方式以及存储精度的统一。\\n不过，刚刚学习C语言的小家伙往往意识不到变量不统一带来的问题，经常出现计算表达式中int、float、double互用的场景，但又能正常运行','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-04 01:14:23',56),(603,'文章管理',2,'com.wisteria.cms.controller.BlogArticleController.edit()','PUT',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"classify\":\"3\",\"columnsList\":\"4\",\"content\":\"<div data-inline-code-theme=\\\"red\\\" data-code-block-theme=\\\"tomorrow-night\\\"><h3 data-lines=\\\"1\\\" data-sign=\\\"0c12824f001709b60b672c4ce226f89a\\\" id=\\\"%E5%85%B3%E9%94%AE%E8%AF%8D1\\\"><a href=\\\"#%E5%85%B3%E9%94%AE%E8%AF%8D1\\\" class=\\\"anchor\\\"></a>关键词1</h3>\\n<ul class=\\\"cherry-list__default\\\" data-sign=\\\"3d83990612248603aa2b55ffbceefb59\\\" data-lines=\\\"2\\\"><li><p>浮点数的数据储存方式</p></li><li><p>变量的自动转化</p></li></ul><h2 data-lines=\\\"1\\\" data-sign=\\\"ac9c1a41756496c3f855bf3ca6a73eff\\\" id=\\\"%E5%89%8D%E8%A8%80\\\"><a href=\\\"#%E5%89%8D%E8%A8%80\\\" class=\\\"anchor\\\"></a>前言</h2><p data-lines=\\\"1\\\" data-type=\\\"p\\\" data-sign=\\\"9d5aba8c294734c375d342ee2e1780b21\\\">为了探究变量自动转换的问题，我们首先需要知道为什么程序中需要有变量类型的存在？</p><p data-lines=\\\"2\\\" data-type=\\\"p\\\" data-sign=\\\"88a1381182777fe1beae78530fe090b72\\\">我们知道，人类发明的目的是为了更好得改善生活体验，其创造出的每个东西都有其存在的目的和价值。发明文字，是为了更好去进行个体交流；发明纸笔，是为了更好去传承经验和文明；而对于编程，其诞生的目的就是描述现实中的问题并丢给计算机快速解决。比如说，小明想要尽快搭车去学校，对于这个问题，由于选取的路线、车辆不同，转场时机不同，最后的结果可能有多种。对于人而言，一个个去模拟计算这个过程耗时极大的。而编程就是用计算机语言去描述这个问题，再利用计算机高效的处理效率快速解决问题。</p><p data-lines=\\\"2\\\" data-type=\\\"p\\\" data-sign=\\\"d649c1cf4c0d35e0bcd99502b08769742\\\">为了描述这个问题，我们需要先创建问题的主体（小明）以及主体作用的对象（学校）和行为（搭校车）。这里的主体和作用对象就是程序中需要声明的变量，而行为就是程序另外一个重要组成部分——函数。</p><p data-lines=\\\"2\\\" data-type=\\\"p\\\" data-sign=\\\"9c3e992a8712992743ec7d06818ac5542\\\">由于现实中对象的特征不同，因此转化为计算机变量对应的类型也不一样，常见的种类大致可以划分为：整型变量类型、字符串变量类型、浮点变量类型。本文主要围绕的，即是整型变量和浮点变量间的关系</p><h3 data-lines=\\\"1\\\" data-sign=\\\"65330317858b993c12952081c90c2020\\\" id=\\\"%E5%8F%98%E9%87%8F%E7%9A%84%E5%82%A8%E5%AD%98%E6%96%B9%E5%BC%8F\\\"><a href=\\\"#%E5%8F%98%E9%87%8F%E7%9A%84%E5%82%A8%E5%AD%98%E6%96%B9%E5%BC%8F\\\" class=\\\"anchor\\\"></a>变量的储存方式</h3><p data-lines=\\\"1\\\" data-type=\\\"p\\\" data-sign=\\\"882577c91528f74f753e19ac1cf318ca1\\\">我们都知道，计算机处理器的核心组件为二极管，本质上只能表示和处理二进制数据。而我们现在接触的编程语言之所以能够表示更加复杂的内容，是因为经过了计算机操作系统等软硬件的层层封装，把底层的二进制实现给隐藏起来。知道变量的二进制储存形式，将会对我们的代码理解、算法设计带来巨大的好处。</p><p data-lines=\\\"2\\\" data-type=\\\"p\\\" data-sign=\\\"36bd28600cd1767be3d51f2da4569cfd2\\\">计算机上的所有文件本质都是一串01二进制码，变量也不','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-04 01:14:38',31),(604,'文章管理',2,'com.wisteria.cms.controller.BlogArticleController.edit()','PUT',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"classify\":\"3\",\"columnsList\":\"4\",\"content\":\"<div data-inline-code-theme=\\\"red\\\" data-code-block-theme=\\\"tomorrow-night\\\"><h3 data-lines=\\\"1\\\" data-sign=\\\"ec126321a81ee64fc162216ad45b92f6\\\" id=\\\"%E5%85%B3%E9%94%AE%E8%AF%8D\\\"><a href=\\\"#%E5%85%B3%E9%94%AE%E8%AF%8D\\\" class=\\\"anchor\\\"></a>关键词</h3>\\n<ul class=\\\"cherry-list__default\\\" data-sign=\\\"3d83990612248603aa2b55ffbceefb59\\\" data-lines=\\\"2\\\"><li><p>浮点数的数据储存方式</p></li><li><p>变量的自动转化</p></li></ul><h2 data-lines=\\\"1\\\" data-sign=\\\"ac9c1a41756496c3f855bf3ca6a73eff\\\" id=\\\"%E5%89%8D%E8%A8%80\\\"><a href=\\\"#%E5%89%8D%E8%A8%80\\\" class=\\\"anchor\\\"></a>前言</h2><p data-lines=\\\"1\\\" data-type=\\\"p\\\" data-sign=\\\"9d5aba8c294734c375d342ee2e1780b21\\\">为了探究变量自动转换的问题，我们首先需要知道为什么程序中需要有变量类型的存在？</p><p data-lines=\\\"2\\\" data-type=\\\"p\\\" data-sign=\\\"88a1381182777fe1beae78530fe090b72\\\">我们知道，人类发明的目的是为了更好得改善生活体验，其创造出的每个东西都有其存在的目的和价值。发明文字，是为了更好去进行个体交流；发明纸笔，是为了更好去传承经验和文明；而对于编程，其诞生的目的就是描述现实中的问题并丢给计算机快速解决。比如说，小明想要尽快搭车去学校，对于这个问题，由于选取的路线、车辆不同，转场时机不同，最后的结果可能有多种。对于人而言，一个个去模拟计算这个过程耗时极大的。而编程就是用计算机语言去描述这个问题，再利用计算机高效的处理效率快速解决问题。</p><p data-lines=\\\"2\\\" data-type=\\\"p\\\" data-sign=\\\"d649c1cf4c0d35e0bcd99502b08769742\\\">为了描述这个问题，我们需要先创建问题的主体（小明）以及主体作用的对象（学校）和行为（搭校车）。这里的主体和作用对象就是程序中需要声明的变量，而行为就是程序另外一个重要组成部分——函数。</p><p data-lines=\\\"2\\\" data-type=\\\"p\\\" data-sign=\\\"9c3e992a8712992743ec7d06818ac5542\\\">由于现实中对象的特征不同，因此转化为计算机变量对应的类型也不一样，常见的种类大致可以划分为：整型变量类型、字符串变量类型、浮点变量类型。本文主要围绕的，即是整型变量和浮点变量间的关系</p><h3 data-lines=\\\"1\\\" data-sign=\\\"65330317858b993c12952081c90c2020\\\" id=\\\"%E5%8F%98%E9%87%8F%E7%9A%84%E5%82%A8%E5%AD%98%E6%96%B9%E5%BC%8F\\\"><a href=\\\"#%E5%8F%98%E9%87%8F%E7%9A%84%E5%82%A8%E5%AD%98%E6%96%B9%E5%BC%8F\\\" class=\\\"anchor\\\"></a>变量的储存方式</h3><p data-lines=\\\"1\\\" data-type=\\\"p\\\" data-sign=\\\"882577c91528f74f753e19ac1cf318ca1\\\">我们都知道，计算机处理器的核心组件为二极管，本质上只能表示和处理二进制数据。而我们现在接触的编程语言之所以能够表示更加复杂的内容，是因为经过了计算机操作系统等软硬件的层层封装，把底层的二进制实现给隐藏起来。知道变量的二进制储存形式，将会对我们的代码理解、算法设计带来巨大的好处。</p><p data-lines=\\\"2\\\" data-type=\\\"p\\\" data-sign=\\\"36bd28600cd1767be3d51f2da4569cfd2\\\">计算机上的所有文件本质都是一串01二进制码，变量也不例外。','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-04 01:14:47',40),(605,'留言管理',2,'com.wisteria.guestbook.controller.BlogGuestbookController.edit()','PUT',1,'admin','研发部门','/guestbook/blogGuestbook','127.0.0.1','内网IP','{\"content\":\"<p>你好</p>\",\"email\":\"\",\"id\":19,\"nickname\":\"Wisteria\",\"params\":{},\"parentId\":0,\"publicTime\":\"2025-10-04 00:37:03\",\"status\":\"1\",\"uid\":\"1\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-04 10:19:39',11),(606,'留言管理',2,'com.wisteria.guestbook.controller.BlogGuestbookController.edit()','PUT',1,'admin','研发部门','/guestbook/blogGuestbook','127.0.0.1','内网IP','{\"content\":\"<p>你好</p>\",\"email\":\"\",\"id\":19,\"nickname\":\"Wisteria\",\"params\":{},\"parentId\":0,\"publicTime\":\"2025-10-04 00:37:03\",\"status\":\"0\",\"uid\":\"1\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-04 10:19:51',5),(607,'文章管理',2,'com.wisteria.cms.controller.BlogArticleController.edit()','PUT',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"content\":\"<div data-inline-code-theme=\\\"red\\\" data-code-block-theme=\\\"tomorrow-night\\\"></div>\",\"contentMarkdown\":\"### 关键词\\n- 浮点数的数据储存方式\\n- 变量的自动转化\\n## 前言\\n为了探究变量自动转换的问题，我们首先需要知道为什么程序中需要有变量类型的存在？\\n\\n我们知道，人类发明的目的是为了更好得改善生活体验，其创造出的每个东西都有其存在的目的和价值。发明文字，是为了更好去进行个体交流；发明纸笔，是为了更好去传承经验和文明；而对于编程，其诞生的目的就是描述现实中的问题并丢给计算机快速解决。比如说，小明想要尽快搭车去学校，对于这个问题，由于选取的路线、车辆不同，转场时机不同，最后的结果可能有多种。对于人而言，一个个去模拟计算这个过程耗时极大的。而编程就是用计算机语言去描述这个问题，再利用计算机高效的处理效率快速解决问题。\\n\\n为了描述这个问题，我们需要先创建问题的主体（小明）以及主体作用的对象（学校）和行为（搭校车）。这里的主体和作用对象就是程序中需要声明的变量，而行为就是程序另外一个重要组成部分——函数。\\n\\n由于现实中对象的特征不同，因此转化为计算机变量对应的类型也不一样，常见的种类大致可以划分为：整型变量类型、字符串变量类型、浮点变量类型。本文主要围绕的，即是整型变量和浮点变量间的关系\\n### 变量的储存方式\\n我们都知道，计算机处理器的核心组件为二极管，本质上只能表示和处理二进制数据。而我们现在接触的编程语言之所以能够表示更加复杂的内容，是因为经过了计算机操作系统等软硬件的层层封装，把底层的二进制实现给隐藏起来。知道变量的二进制储存形式，将会对我们的代码理解、算法设计带来巨大的好处。\\n\\n计算机上的所有文件本质都是一串01二进制码，变量也不例外。\\n\\n在学习字符串部分，我们不难知道，在相同编码规范下的字符，其实际储存的数值和真实数据之间是一个一一映射的关系。拿ASCLL编码举例，字符a对应数值97，二进制数值01100001（8bit，1Byte），于是我们可以通过这样的映射规则去利用二进制编码储存我们想要的数据。\\n\\n整型变量类型和浮点变量类型都是数的类型，本身组成部分就可以用二进制来表示，因此不需要实际数据和储存数据之间的转化关系表，只需要处理其中的正负值、小数值即可。\\n#### 整型变量的储存方式\\n按照需求，整型变量需要能表示一定范围内的整数，包括正数以及负数。正数可以直接用二进制码进行表示，而为了解决负数表示的问题，编程语言开发者引入了一个补码的形式\\n\\n##### 补码\\n补码的目的是实现正负数的储存、将减法转变为加法以及统一正负数的储存与运算，转换规则如下：\\n**正数补码:**与原码相同\\n例如：十进制 `5`（假设用 8 位存储）\\n原码 = 补码 = `00000101`\\n**负数补码**：先取其绝对值原码，再按位取反，最后加1\\n例如：十进制 `-5`（8 位存储）\\n绝对值原码：`00000101`\\n反码：（按位取反）：`11111010`\\n补码（反码 + 1）：`11111011`\\n按位取反后的反码与源码相加能溢出归零，因此这里的取反相当于取了一个可消去原码数值的”负数，实现了负数的表示（类比自然数中的相反数定义：两个数相加等于零，则一个数就是另一个数的负值）\\n同时，取反前后的二进制码普遍的特点是第一个二进制位正数为0，负数为1。为了统一规范，定第一个二进制位为符号位，因此，n字节的整型变量可表示范围为\\n$-2^{(n-1)} \\\\sim 2^{(n-1)}-1$\\n$Range : -32768 \\\\sim 32767$\\nint 变量类型对应4字节空间，可以储存的整数数范围为：\\n$Boundary = 2^{(n-1)} =2^{ (4*4-1)} = 2^{15} = 32768$\\n### 浮点数储存方式\\n\\n>因为本人也没有系统性了解浮点数储存方式，因此暂贴一篇文章，留待后面进行补充\\n\\n参考资料：[zhuanlan.zhihu.com](https://zhuanlan.zhihu.com/p/343033661)\\n## 变量的自动转化\\n\\n在计算机编程中，时常会遇到不同类型的数值变量计算问题。对于这个问题，理论上应该是先把所有参与运算的变量统一为标准类型，然后再进行计算，确保计算方式以及存储精度的统一。\\n不过，刚刚学习C语言的小家伙往往意识不到变量不统一带来的问题，经常出现计算表达式中int、float、double互用的场景，但又能正常运行，这是什么原因呢？\\n### 万能的编译器\\n\\n>现代编译器设计','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-04 12:54:21',31),(608,'文章管理',2,'com.wisteria.cms.controller.BlogArticleController.edit()','PUT',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"classify\":\"3\",\"columnsList\":\"4\",\"content\":\"<div data-inline-code-theme=\\\"red\\\" data-code-block-theme=\\\"tomorrow-night\\\"><h3 data-lines=\\\"1\\\" data-sign=\\\"0c12824f001709b60b672c4ce226f89a\\\" id=\\\"%E5%85%B3%E9%94%AE%E8%AF%8D1\\\"><a href=\\\"#%E5%85%B3%E9%94%AE%E8%AF%8D1\\\" class=\\\"anchor\\\"></a>关键词1</h3>\\n<ul class=\\\"cherry-list__default\\\" data-sign=\\\"3d83990612248603aa2b55ffbceefb59\\\" data-lines=\\\"2\\\"><li><p>浮点数的数据储存方式</p></li><li><p>变量的自动转化</p></li></ul><h2 data-lines=\\\"1\\\" data-sign=\\\"ac9c1a41756496c3f855bf3ca6a73eff\\\" id=\\\"%E5%89%8D%E8%A8%80\\\"><a href=\\\"#%E5%89%8D%E8%A8%80\\\" class=\\\"anchor\\\"></a>前言</h2><p data-lines=\\\"1\\\" data-type=\\\"p\\\" data-sign=\\\"9d5aba8c294734c375d342ee2e1780b21\\\">为了探究变量自动转换的问题，我们首先需要知道为什么程序中需要有变量类型的存在？</p><p data-lines=\\\"2\\\" data-type=\\\"p\\\" data-sign=\\\"88a1381182777fe1beae78530fe090b72\\\">我们知道，人类发明的目的是为了更好得改善生活体验，其创造出的每个东西都有其存在的目的和价值。发明文字，是为了更好去进行个体交流；发明纸笔，是为了更好去传承经验和文明；而对于编程，其诞生的目的就是描述现实中的问题并丢给计算机快速解决。比如说，小明想要尽快搭车去学校，对于这个问题，由于选取的路线、车辆不同，转场时机不同，最后的结果可能有多种。对于人而言，一个个去模拟计算这个过程耗时极大的。而编程就是用计算机语言去描述这个问题，再利用计算机高效的处理效率快速解决问题。</p><p data-lines=\\\"2\\\" data-type=\\\"p\\\" data-sign=\\\"d649c1cf4c0d35e0bcd99502b08769742\\\">为了描述这个问题，我们需要先创建问题的主体（小明）以及主体作用的对象（学校）和行为（搭校车）。这里的主体和作用对象就是程序中需要声明的变量，而行为就是程序另外一个重要组成部分——函数。</p><p data-lines=\\\"2\\\" data-type=\\\"p\\\" data-sign=\\\"9c3e992a8712992743ec7d06818ac5542\\\">由于现实中对象的特征不同，因此转化为计算机变量对应的类型也不一样，常见的种类大致可以划分为：整型变量类型、字符串变量类型、浮点变量类型。本文主要围绕的，即是整型变量和浮点变量间的关系</p><h3 data-lines=\\\"1\\\" data-sign=\\\"65330317858b993c12952081c90c2020\\\" id=\\\"%E5%8F%98%E9%87%8F%E7%9A%84%E5%82%A8%E5%AD%98%E6%96%B9%E5%BC%8F\\\"><a href=\\\"#%E5%8F%98%E9%87%8F%E7%9A%84%E5%82%A8%E5%AD%98%E6%96%B9%E5%BC%8F\\\" class=\\\"anchor\\\"></a>变量的储存方式</h3><p data-lines=\\\"1\\\" data-type=\\\"p\\\" data-sign=\\\"882577c91528f74f753e19ac1cf318ca1\\\">我们都知道，计算机处理器的核心组件为二极管，本质上只能表示和处理二进制数据。而我们现在接触的编程语言之所以能够表示更加复杂的内容，是因为经过了计算机操作系统等软硬件的层层封装，把底层的二进制实现给隐藏起来。知道变量的二进制储存形式，将会对我们的代码理解、算法设计带来巨大的好处。</p><p data-lines=\\\"2\\\" data-type=\\\"p\\\" data-sign=\\\"36bd28600cd1767be3d51f2da4569cfd2\\\">计算机上的所有文件本质都是一串01二进制码，变量也不','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-04 12:54:30',12),(609,'文章管理',2,'com.wisteria.cms.controller.BlogArticleController.edit()','PUT',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"content\":\"<div data-inline-code-theme=\\\"red\\\" data-code-block-theme=\\\"tomorrow-night\\\"><h3 data-lines=\\\"1\\\" data-sign=\\\"ec126321a81ee64fc162216ad45b92f6\\\" id=\\\"%E5%85%B3%E9%94%AE%E8%AF%8D\\\"><a href=\\\"#%E5%85%B3%E9%94%AE%E8%AF%8D\\\" class=\\\"anchor\\\"></a>关键词</h3>\\n<ul class=\\\"cherry-list__default\\\" data-sign=\\\"3d83990612248603aa2b55ffbceefb59\\\" data-lines=\\\"2\\\"><li><p>浮点数的数据储存方式</p></li><li><p>变量的自动转化</p></li></ul><h2 data-lines=\\\"1\\\" data-sign=\\\"ac9c1a41756496c3f855bf3ca6a73eff\\\" id=\\\"%E5%89%8D%E8%A8%80\\\"><a href=\\\"#%E5%89%8D%E8%A8%80\\\" class=\\\"anchor\\\"></a>前言</h2><p data-lines=\\\"1\\\" data-type=\\\"p\\\" data-sign=\\\"9d5aba8c294734c375d342ee2e1780b21\\\">为了探究变量自动转换的问题，我们首先需要知道为什么程序中需要有变量类型的存在？</p><p data-lines=\\\"2\\\" data-type=\\\"p\\\" data-sign=\\\"88a1381182777fe1beae78530fe090b72\\\">我们知道，人类发明的目的是为了更好得改善生活体验，其创造出的每个东西都有其存在的目的和价值。发明文字，是为了更好去进行个体交流；发明纸笔，是为了更好去传承经验和文明；而对于编程，其诞生的目的就是描述现实中的问题并丢给计算机快速解决。比如说，小明想要尽快搭车去学校，对于这个问题，由于选取的路线、车辆不同，转场时机不同，最后的结果可能有多种。对于人而言，一个个去模拟计算这个过程耗时极大的。而编程就是用计算机语言去描述这个问题，再利用计算机高效的处理效率快速解决问题。</p><p data-lines=\\\"2\\\" data-type=\\\"p\\\" data-sign=\\\"d649c1cf4c0d35e0bcd99502b08769742\\\">为了描述这个问题，我们需要先创建问题的主体（小明）以及主体作用的对象（学校）和行为（搭校车）。这里的主体和作用对象就是程序中需要声明的变量，而行为就是程序另外一个重要组成部分——函数。</p><p data-lines=\\\"2\\\" data-type=\\\"p\\\" data-sign=\\\"9c3e992a8712992743ec7d06818ac5542\\\">由于现实中对象的特征不同，因此转化为计算机变量对应的类型也不一样，常见的种类大致可以划分为：整型变量类型、字符串变量类型、浮点变量类型。本文主要围绕的，即是整型变量和浮点变量间的关系</p><h3 data-lines=\\\"1\\\" data-sign=\\\"65330317858b993c12952081c90c2020\\\" id=\\\"%E5%8F%98%E9%87%8F%E7%9A%84%E5%82%A8%E5%AD%98%E6%96%B9%E5%BC%8F\\\"><a href=\\\"#%E5%8F%98%E9%87%8F%E7%9A%84%E5%82%A8%E5%AD%98%E6%96%B9%E5%BC%8F\\\" class=\\\"anchor\\\"></a>变量的储存方式</h3><p data-lines=\\\"1\\\" data-type=\\\"p\\\" data-sign=\\\"882577c91528f74f753e19ac1cf318ca1\\\">我们都知道，计算机处理器的核心组件为二极管，本质上只能表示和处理二进制数据。而我们现在接触的编程语言之所以能够表示更加复杂的内容，是因为经过了计算机操作系统等软硬件的层层封装，把底层的二进制实现给隐藏起来。知道变量的二进制储存形式，将会对我们的代码理解、算法设计带来巨大的好处。</p><p data-lines=\\\"2\\\" data-type=\\\"p\\\" data-sign=\\\"36bd28600cd1767be3d51f2da4569cfd2\\\">计算机上的所有文件本质都是一串01二进制码，变量也不例外。</p><p data-lines=\\\"2\\\" data-type','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-04 12:54:44',17),(610,'文章管理',2,'com.wisteria.cms.controller.BlogArticleController.edit()','PUT',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"content\":\"<div data-inline-code-theme=\\\"red\\\" data-code-block-theme=\\\"tomorrow-night\\\"></div>\",\"contentMarkdown\":\"### 关键词\\n- 浮点数的数据储存方式\\n- 变量的自动转化\\n## 前言\\n为了探究变量自动转换的问题，我们首先需要知道为什么程序中需要有变量类型的存在？\\n\\n我们知道，人类发明的目的是为了更好得改善生活体验，其创造出的每个东西都有其存在的目的和价值。发明文字，是为了更好去进行个体交流；发明纸笔，是为了更好去传承经验和文明；而对于编程，其诞生的目的就是描述现实中的问题并丢给计算机快速解决。比如说，小明想要尽快搭车去学校，对于这个问题，由于选取的路线、车辆不同，转场时机不同，最后的结果可能有多种。对于人而言，一个个去模拟计算这个过程耗时极大的。而编程就是用计算机语言去描述这个问题，再利用计算机高效的处理效率快速解决问题。\\n\\n为了描述这个问题，我们需要先创建问题的主体（小明）以及主体作用的对象（学校）和行为（搭校车）。这里的主体和作用对象就是程序中需要声明的变量，而行为就是程序另外一个重要组成部分——函数。\\n\\n由于现实中对象的特征不同，因此转化为计算机变量对应的类型也不一样，常见的种类大致可以划分为：整型变量类型、字符串变量类型、浮点变量类型。本文主要围绕的，即是整型变量和浮点变量间的关系\\n### 变量的储存方式\\n我们都知道，计算机处理器的核心组件为二极管，本质上只能表示和处理二进制数据。而我们现在接触的编程语言之所以能够表示更加复杂的内容，是因为经过了计算机操作系统等软硬件的层层封装，把底层的二进制实现给隐藏起来。知道变量的二进制储存形式，将会对我们的代码理解、算法设计带来巨大的好处。\\n\\n计算机上的所有文件本质都是一串01二进制码，变量也不例外。\\n\\n在学习字符串部分，我们不难知道，在相同编码规范下的字符，其实际储存的数值和真实数据之间是一个一一映射的关系。拿ASCLL编码举例，字符a对应数值97，二进制数值01100001（8bit，1Byte），于是我们可以通过这样的映射规则去利用二进制编码储存我们想要的数据。\\n\\n整型变量类型和浮点变量类型都是数的类型，本身组成部分就可以用二进制来表示，因此不需要实际数据和储存数据之间的转化关系表，只需要处理其中的正负值、小数值即可。\\n#### 整型变量的储存方式\\n按照需求，整型变量需要能表示一定范围内的整数，包括正数以及负数。正数可以直接用二进制码进行表示，而为了解决负数表示的问题，编程语言开发者引入了一个补码的形式\\n\\n##### 补码\\n补码的目的是实现正负数的储存、将减法转变为加法以及统一正负数的储存与运算，转换规则如下：\\n**正数补码:**与原码相同\\n例如：十进制 `5`（假设用 8 位存储）\\n原码 = 补码 = `00000101`\\n**负数补码**：先取其绝对值原码，再按位取反，最后加1\\n例如：十进制 `-5`（8 位存储）\\n绝对值原码：`00000101`\\n反码：（按位取反）：`11111010`\\n补码（反码 + 1）：`11111011`\\n按位取反后的反码与源码相加能溢出归零，因此这里的取反相当于取了一个可消去原码数值的”负数，实现了负数的表示（类比自然数中的相反数定义：两个数相加等于零，则一个数就是另一个数的负值）\\n同时，取反前后的二进制码普遍的特点是第一个二进制位正数为0，负数为1。为了统一规范，定第一个二进制位为符号位，因此，n字节的整型变量可表示范围为\\n$-2^{(n-1)} \\\\sim 2^{(n-1)}-1$\\n$Range : -32768 \\\\sim 32767$\\nint 变量类型对应4字节空间，可以储存的整数数范围为：\\n$Boundary = 2^{(n-1)} =2^{ (4*4-1)} = 2^{15} = 32768$\\n### 浮点数储存方式\\n\\n>因为本人也没有系统性了解浮点数储存方式，因此暂贴一篇文章，留待后面进行补充\\n\\n参考资料：[zhuanlan.zhihu.com](https://zhuanlan.zhihu.com/p/343033661)\\n## 变量的自动转化\\n\\n在计算机编程中，时常会遇到不同类型的数值变量计算问题。对于这个问题，理论上应该是先把所有参与运算的变量统一为标准类型，然后再进行计算，确保计算方式以及存储精度的统一。\\n不过，刚刚学习C语言的小家伙往往意识不到变量不统一带来的问题，经常出现计算表达式中int、float、double互用的场景，但又能正常运行，这是什么原因呢？\\n### 万能的编译器\\n\\n>现代编译器设计','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-04 13:05:10',8),(611,'文章管理',2,'com.wisteria.cms.controller.BlogArticleController.edit()','PUT',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"classify\":\"3\",\"columnsList\":\"4\",\"content\":\"<div data-inline-code-theme=\\\"red\\\" data-code-block-theme=\\\"tomorrow-night\\\"><h3 data-lines=\\\"1\\\" data-sign=\\\"0c12824f001709b60b672c4ce226f89a\\\" id=\\\"%E5%85%B3%E9%94%AE%E8%AF%8D1\\\"><a href=\\\"#%E5%85%B3%E9%94%AE%E8%AF%8D1\\\" class=\\\"anchor\\\"></a>关键词1</h3>\\n<ul class=\\\"cherry-list__default\\\" data-sign=\\\"3d83990612248603aa2b55ffbceefb59\\\" data-lines=\\\"2\\\"><li><p>浮点数的数据储存方式</p></li><li><p>变量的自动转化</p></li></ul><h2 data-lines=\\\"1\\\" data-sign=\\\"ac9c1a41756496c3f855bf3ca6a73eff\\\" id=\\\"%E5%89%8D%E8%A8%80\\\"><a href=\\\"#%E5%89%8D%E8%A8%80\\\" class=\\\"anchor\\\"></a>前言</h2><p data-lines=\\\"1\\\" data-type=\\\"p\\\" data-sign=\\\"9d5aba8c294734c375d342ee2e1780b21\\\">为了探究变量自动转换的问题，我们首先需要知道为什么程序中需要有变量类型的存在？</p><p data-lines=\\\"2\\\" data-type=\\\"p\\\" data-sign=\\\"88a1381182777fe1beae78530fe090b72\\\">我们知道，人类发明的目的是为了更好得改善生活体验，其创造出的每个东西都有其存在的目的和价值。发明文字，是为了更好去进行个体交流；发明纸笔，是为了更好去传承经验和文明；而对于编程，其诞生的目的就是描述现实中的问题并丢给计算机快速解决。比如说，小明想要尽快搭车去学校，对于这个问题，由于选取的路线、车辆不同，转场时机不同，最后的结果可能有多种。对于人而言，一个个去模拟计算这个过程耗时极大的。而编程就是用计算机语言去描述这个问题，再利用计算机高效的处理效率快速解决问题。</p><p data-lines=\\\"2\\\" data-type=\\\"p\\\" data-sign=\\\"d649c1cf4c0d35e0bcd99502b08769742\\\">为了描述这个问题，我们需要先创建问题的主体（小明）以及主体作用的对象（学校）和行为（搭校车）。这里的主体和作用对象就是程序中需要声明的变量，而行为就是程序另外一个重要组成部分——函数。</p><p data-lines=\\\"2\\\" data-type=\\\"p\\\" data-sign=\\\"9c3e992a8712992743ec7d06818ac5542\\\">由于现实中对象的特征不同，因此转化为计算机变量对应的类型也不一样，常见的种类大致可以划分为：整型变量类型、字符串变量类型、浮点变量类型。本文主要围绕的，即是整型变量和浮点变量间的关系</p><h3 data-lines=\\\"1\\\" data-sign=\\\"65330317858b993c12952081c90c2020\\\" id=\\\"%E5%8F%98%E9%87%8F%E7%9A%84%E5%82%A8%E5%AD%98%E6%96%B9%E5%BC%8F\\\"><a href=\\\"#%E5%8F%98%E9%87%8F%E7%9A%84%E5%82%A8%E5%AD%98%E6%96%B9%E5%BC%8F\\\" class=\\\"anchor\\\"></a>变量的储存方式</h3><p data-lines=\\\"1\\\" data-type=\\\"p\\\" data-sign=\\\"882577c91528f74f753e19ac1cf318ca1\\\">我们都知道，计算机处理器的核心组件为二极管，本质上只能表示和处理二进制数据。而我们现在接触的编程语言之所以能够表示更加复杂的内容，是因为经过了计算机操作系统等软硬件的层层封装，把底层的二进制实现给隐藏起来。知道变量的二进制储存形式，将会对我们的代码理解、算法设计带来巨大的好处。</p><p data-lines=\\\"2\\\" data-type=\\\"p\\\" data-sign=\\\"36bd28600cd1767be3d51f2da4569cfd2\\\">计算机上的所有文件本质都是一串01二进制码，变量也不','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-04 13:05:23',11),(612,'文章管理',2,'com.wisteria.cms.controller.BlogArticleController.edit()','PUT',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"classify\":\"3\",\"columnsList\":\"4\",\"content\":\"<div data-inline-code-theme=\\\"red\\\" data-code-block-theme=\\\"tomorrow-night\\\"><h3 data-lines=\\\"1\\\" data-sign=\\\"ec126321a81ee64fc162216ad45b92f6\\\" id=\\\"%E5%85%B3%E9%94%AE%E8%AF%8D\\\"><a href=\\\"#%E5%85%B3%E9%94%AE%E8%AF%8D\\\" class=\\\"anchor\\\"></a>关键词</h3>\\n<ul class=\\\"cherry-list__default\\\" data-sign=\\\"3d83990612248603aa2b55ffbceefb59\\\" data-lines=\\\"2\\\"><li><p>浮点数的数据储存方式</p></li><li><p>变量的自动转化</p></li></ul><h2 data-lines=\\\"1\\\" data-sign=\\\"ac9c1a41756496c3f855bf3ca6a73eff\\\" id=\\\"%E5%89%8D%E8%A8%80\\\"><a href=\\\"#%E5%89%8D%E8%A8%80\\\" class=\\\"anchor\\\"></a>前言</h2><p data-lines=\\\"1\\\" data-type=\\\"p\\\" data-sign=\\\"9d5aba8c294734c375d342ee2e1780b21\\\">为了探究变量自动转换的问题，我们首先需要知道为什么程序中需要有变量类型的存在？</p><p data-lines=\\\"2\\\" data-type=\\\"p\\\" data-sign=\\\"88a1381182777fe1beae78530fe090b72\\\">我们知道，人类发明的目的是为了更好得改善生活体验，其创造出的每个东西都有其存在的目的和价值。发明文字，是为了更好去进行个体交流；发明纸笔，是为了更好去传承经验和文明；而对于编程，其诞生的目的就是描述现实中的问题并丢给计算机快速解决。比如说，小明想要尽快搭车去学校，对于这个问题，由于选取的路线、车辆不同，转场时机不同，最后的结果可能有多种。对于人而言，一个个去模拟计算这个过程耗时极大的。而编程就是用计算机语言去描述这个问题，再利用计算机高效的处理效率快速解决问题。</p><p data-lines=\\\"2\\\" data-type=\\\"p\\\" data-sign=\\\"d649c1cf4c0d35e0bcd99502b08769742\\\">为了描述这个问题，我们需要先创建问题的主体（小明）以及主体作用的对象（学校）和行为（搭校车）。这里的主体和作用对象就是程序中需要声明的变量，而行为就是程序另外一个重要组成部分——函数。</p><p data-lines=\\\"2\\\" data-type=\\\"p\\\" data-sign=\\\"9c3e992a8712992743ec7d06818ac5542\\\">由于现实中对象的特征不同，因此转化为计算机变量对应的类型也不一样，常见的种类大致可以划分为：整型变量类型、字符串变量类型、浮点变量类型。本文主要围绕的，即是整型变量和浮点变量间的关系</p><h3 data-lines=\\\"1\\\" data-sign=\\\"65330317858b993c12952081c90c2020\\\" id=\\\"%E5%8F%98%E9%87%8F%E7%9A%84%E5%82%A8%E5%AD%98%E6%96%B9%E5%BC%8F\\\"><a href=\\\"#%E5%8F%98%E9%87%8F%E7%9A%84%E5%82%A8%E5%AD%98%E6%96%B9%E5%BC%8F\\\" class=\\\"anchor\\\"></a>变量的储存方式</h3><p data-lines=\\\"1\\\" data-type=\\\"p\\\" data-sign=\\\"882577c91528f74f753e19ac1cf318ca1\\\">我们都知道，计算机处理器的核心组件为二极管，本质上只能表示和处理二进制数据。而我们现在接触的编程语言之所以能够表示更加复杂的内容，是因为经过了计算机操作系统等软硬件的层层封装，把底层的二进制实现给隐藏起来。知道变量的二进制储存形式，将会对我们的代码理解、算法设计带来巨大的好处。</p><p data-lines=\\\"2\\\" data-type=\\\"p\\\" data-sign=\\\"36bd28600cd1767be3d51f2da4569cfd2\\\">计算机上的所有文件本质都是一串01二进制码，变量也不例外。','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-04 13:05:32',11),(613,'文章管理',2,'com.wisteria.cms.controller.BlogArticleController.edit()','PUT',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"classify\":\"2\",\"columnsList\":\"1\",\"createtime\":\"2025-09-26 20:46:34\",\"editor\":\"0\",\"id\":3,\"imgLink\":\"https://img-baofun.zhhainiao.com/pcwallpaper_ugc/static/3c9af28d3519b1d93665872fed1cc43b.jpg?x-oss-process=image%2fresize%2cm_lfit%2cw_3840%2ch_2160\",\"imgType\":\"1\",\"introduce\":\"3 月 7 日消息，科技媒体 Android Police 今天(3 月 7 日)发布博文，报道称谷歌为安卓系统发布了原生 Linux Terminal 终端应用，支持在虚拟机中运行 Debian 系统。\",\"isTop\":\"1\",\"params\":{},\"source\":\"https://www.kafan.cn/news/25001.html\",\"status\":\"0\",\"tags\":\"JavaScript,Vue\",\"title\":\"谷歌安卓原生 Linux Terminal 终端应用上线\",\"type\":\"1\",\"updatetime\":\"2025-09-26 20:46:34\",\"views\":\"3\",\"words\":\"0\"}',NULL,1,'Cannot invoke \"String.replaceAll(String, String)\" because \"html\" is null','2025-10-04 13:06:23',3),(614,'文章管理',1,'com.wisteria.cms.controller.BlogArticleController.add()','POST',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"classify\":\"2\",\"columnsList\":\"4\",\"content\":\"<p>测试</p>\",\"editor\":\"0\",\"img\":\"/profile/upload/2025/10/04/4DF0CBE089611AD19959AA4ABDC88E2D_20251004130654A001.jpg\",\"imgType\":\"0\",\"introduce\":\"测试\",\"isTop\":\"0\",\"params\":{},\"status\":\"0\",\"subtitle\":\"测试\",\"tags\":\"HTML,CSS\",\"title\":\"测试\",\"type\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-04 13:07:17',17),(615,'文章管理',2,'com.wisteria.cms.controller.BlogArticleController.edit()','PUT',1,'admin','研发部门','/cms/blogArticle','127.0.0.1','内网IP','{\"classify\":\"2\",\"columnsList\":\"4\",\"content\":\"<p>测试文章</p>\",\"createtime\":\"2025-10-04 13:07:17\",\"editor\":\"0\",\"id\":6,\"img\":\"/profile/upload/2025/10/04/4DF0CBE089611AD19959AA4ABDC88E2D_20251004130654A001.jpg\",\"imgType\":\"0\",\"introduce\":\"测试\",\"isTop\":\"0\",\"params\":{},\"status\":\"0\",\"subtitle\":\"测试\",\"tags\":\"HTML,CSS\",\"title\":\"测试\",\"type\":\"0\",\"updatetime\":\"2025-10-04 13:07:17\",\"views\":\"2\",\"words\":\"2\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-10-04 13:13:03',8),(616,'友链管理',3,'com.wisteria.cms.controller.BlogFriendLinksController.remove()','DELETE',1,'admin','研发部门','/cms/blogFriendLinks/5','127.0.0.1','内网IP','[\"5\"]','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2026-07-17 18:35:19',10),(617,'友链管理',3,'com.wisteria.cms.controller.BlogFriendLinksController.remove()','DELETE',1,'admin','研发部门','/cms/blogFriendLinks/3','127.0.0.1','内网IP','[\"3\"]','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2026-07-17 18:35:21',7),(618,'友链管理',3,'com.wisteria.cms.controller.BlogFriendLinksController.remove()','DELETE',1,'admin','研发部门','/cms/blogFriendLinks/2','127.0.0.1','内网IP','[\"2\"]','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2026-07-17 18:35:23',5),(619,'友链管理',3,'com.wisteria.cms.controller.BlogFriendLinksController.remove()','DELETE',1,'admin','研发部门','/cms/blogFriendLinks/1','127.0.0.1','内网IP','[\"1\"]','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2026-07-17 18:35:25',5);
/*!40000 ALTER TABLE `sys_oper_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_post`
--

DROP TABLE IF EXISTS `sys_post`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_post` (
  `post_id` bigint NOT NULL AUTO_INCREMENT COMMENT '岗位ID',
  `post_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '岗位编码',
  `post_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '岗位名称',
  `post_sort` int NOT NULL COMMENT '显示顺序',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '状态（0正常 1停用）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`post_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='岗位信息表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_post`
--

LOCK TABLES `sys_post` WRITE;
/*!40000 ALTER TABLE `sys_post` DISABLE KEYS */;
INSERT INTO `sys_post` (`post_id`, `post_code`, `post_name`, `post_sort`, `status`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (1,'ceo','董事长',1,'0','admin','2025-09-15 21:29:29','',NULL,''),(2,'se','项目经理',2,'0','admin','2025-09-15 21:29:29','',NULL,''),(3,'hr','人力资源',3,'0','admin','2025-09-15 21:29:29','',NULL,''),(4,'user','普通员工',4,'0','admin','2025-09-15 21:29:29','',NULL,'');
/*!40000 ALTER TABLE `sys_post` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_role`
--

DROP TABLE IF EXISTS `sys_role`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_role` (
  `role_id` bigint NOT NULL AUTO_INCREMENT COMMENT '角色ID',
  `role_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '角色名称',
  `role_key` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '角色权限字符串',
  `role_sort` int NOT NULL COMMENT '显示顺序',
  `data_scope` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '1' COMMENT '数据范围（1：全部数据权限 2：自定数据权限 3：本部门数据权限 4：本部门及以下数据权限）',
  `menu_check_strictly` tinyint(1) DEFAULT '1' COMMENT '菜单树选择项是否关联显示',
  `dept_check_strictly` tinyint(1) DEFAULT '1' COMMENT '部门树选择项是否关联显示',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '角色状态（0正常 1停用）',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`role_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=100 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='角色信息表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_role`
--

LOCK TABLES `sys_role` WRITE;
/*!40000 ALTER TABLE `sys_role` DISABLE KEYS */;
INSERT INTO `sys_role` (`role_id`, `role_name`, `role_key`, `role_sort`, `data_scope`, `menu_check_strictly`, `dept_check_strictly`, `status`, `del_flag`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (1,'超级管理员','admin',1,'1',1,1,'0','0','admin','2025-09-15 21:29:30','',NULL,'超级管理员'),(2,'普通角色','common',2,'2',1,1,'0','0','admin','2025-09-15 21:29:30','admin','2025-10-03 10:08:31','普通角色');
/*!40000 ALTER TABLE `sys_role` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_role_dept`
--

DROP TABLE IF EXISTS `sys_role_dept`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_role_dept` (
  `role_id` bigint NOT NULL COMMENT '角色ID',
  `dept_id` bigint NOT NULL COMMENT '部门ID',
  PRIMARY KEY (`role_id`,`dept_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='角色和部门关联表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_role_dept`
--

LOCK TABLES `sys_role_dept` WRITE;
/*!40000 ALTER TABLE `sys_role_dept` DISABLE KEYS */;
INSERT INTO `sys_role_dept` (`role_id`, `dept_id`) VALUES (2,100),(2,101),(2,105);
/*!40000 ALTER TABLE `sys_role_dept` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_role_menu`
--

DROP TABLE IF EXISTS `sys_role_menu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_role_menu` (
  `role_id` bigint NOT NULL COMMENT '角色ID',
  `menu_id` bigint NOT NULL COMMENT '菜单ID',
  PRIMARY KEY (`role_id`,`menu_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='角色和菜单关联表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_role_menu`
--

LOCK TABLES `sys_role_menu` WRITE;
/*!40000 ALTER TABLE `sys_role_menu` DISABLE KEYS */;
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2,1),(2,100),(2,1000),(2,1001),(2,1002),(2,1003),(2,1006);
/*!40000 ALTER TABLE `sys_role_menu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_user`
--

DROP TABLE IF EXISTS `sys_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_user` (
  `user_id` bigint NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `dept_id` bigint DEFAULT NULL COMMENT '部门ID',
  `user_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '用户账号',
  `nick_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '用户昵称',
  `user_type` varchar(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '00' COMMENT '用户类型（00系统用户）',
  `email` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '用户邮箱',
  `phonenumber` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '手机号码',
  `sex` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '0' COMMENT '用户性别（0男 1女 2未知）',
  `avatar` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '头像地址',
  `password` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '密码',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '0' COMMENT '账号状态（0正常 1停用）',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `login_ip` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '最后登录IP',
  `login_date` datetime DEFAULT NULL COMMENT '最后登录时间',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`user_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=106 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='用户信息表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_user`
--

LOCK TABLES `sys_user` WRITE;
/*!40000 ALTER TABLE `sys_user` DISABLE KEYS */;
INSERT INTO `sys_user` (`user_id`, `dept_id`, `user_name`, `nick_name`, `user_type`, `email`, `phonenumber`, `sex`, `avatar`, `password`, `status`, `del_flag`, `login_ip`, `login_date`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (1,103,'admin','Wisteria','00','','15888888888','0','','$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2','0','0','127.0.0.1','2026-07-17 18:33:33','admin','2025-09-15 21:29:29','','2026-07-17 18:33:32','管理员'),(2,105,'ceshi','测试','00','ry@qq.com','15666666666','1','','$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2','0','0','127.0.0.1','2025-10-03 23:31:24','admin','2025-09-15 21:29:29','admin','2025-10-03 23:31:23','测试员');
/*!40000 ALTER TABLE `sys_user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_user_post`
--

DROP TABLE IF EXISTS `sys_user_post`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_user_post` (
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `post_id` bigint NOT NULL COMMENT '岗位ID',
  PRIMARY KEY (`user_id`,`post_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='用户与岗位关联表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_user_post`
--

LOCK TABLES `sys_user_post` WRITE;
/*!40000 ALTER TABLE `sys_user_post` DISABLE KEYS */;
INSERT INTO `sys_user_post` (`user_id`, `post_id`) VALUES (1,1),(2,2);
/*!40000 ALTER TABLE `sys_user_post` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_user_role`
--

DROP TABLE IF EXISTS `sys_user_role`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_user_role` (
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `role_id` bigint NOT NULL COMMENT '角色ID',
  PRIMARY KEY (`user_id`,`role_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='用户和角色关联表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_user_role`
--

LOCK TABLES `sys_user_role` WRITE;
/*!40000 ALTER TABLE `sys_user_role` DISABLE KEYS */;
INSERT INTO `sys_user_role` (`user_id`, `role_id`) VALUES (1,1),(2,2);
/*!40000 ALTER TABLE `sys_user_role` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-07-17 18:49:04
