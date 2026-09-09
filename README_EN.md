<p align="center">
  <img src="./asserts/logo.png" alt="WBLOG Logo" width="160">
</p>

<h1 align="center">WBLOG-Server</h1>
<h3 align="center">Wisteria Blog - A Simple Personal Blogging System</h3>
<p align="center">
  <strong>Backend for the WBLOG blogging system</strong> - Built on <a href="https://gitee.com/y_project/RuoYi-Vue">RuoYi-Vue</a> v3.8.9
</p>

<p align="center">
  <a href="./README.md">中文</a> - <a href="./README_EN.md">English</a>
</p>

---

## Before You Start

> This is a **personal learning project** - not a commercial product, and not production-ready. The goal is simple: *
*make it run, make it work, learn along the way**. Imperfections are expected. **No hate please, feedback welcome.**

This is a **side project from my student days**.

After finishing a JavaWeb course in college, I had some free time and my own server, so I thought, why not build a blog
for fun? That's how **WBLOG (Wisteria Blog)** came to be.

Honestly, the main purpose back then was **to learn**: how to set up a separated frontend/backend, how permissions work,
how to send emails... If it ran, that was a win. Looking back, there are plenty of bugs, questionable design choices,
and rough edges. I was learning as I went, mostly by reading docs and trial and error. I tidied things up after
graduation and put it out there on a whim, partly as a record, partly to share.

Email verification registration was my **first end-to-end implementation** of that feature. Email delivery and code
validation may still be flaky, thanks for your understanding.

> **Important:** This project is built on the **[RuoYi](https://gitee.com/y_project/RuoYi-Vue)** separated
> frontend/backend framework. RuoYi provides permission management, JWT auth, code generation, system monitoring, and
> more - the solid foundation this project stands on. Heartfelt thanks to the RuoYi authors and community!

---

## Overview

WBLOG-Server is the **backend** of the WBLOG blogging system, built with Spring Boot + MyBatis + Spring Security + JWT,
and pairs with the WBLOG-Front frontend.

On top of RuoYi, 5 custom business modules were added for content management, gallery, guestbook, site config, and email
verification. Many public read-only APIs are exposed via `@Anonymous`, so visitors can browse the blog without logging
in.

- Default port: **9191**
- Database: **MySQL** (schema `wblog`)
- File storage: local disk (configurable)

<table>
  <tr>
    <td>Name</td>
    <td>Gitee</td>
    <td>Github</td>
  </tr>
  <tr>  
    <td>WBLOG-Server</td>
    <td>https://gitee.com/wisterialee/wblog-server</td>
    <td>https://github.com/Wisteria0712/WBLOG-Server</td>
  </tr>
  <tr>
    <td>WBLOG-Front</td>
    <td>https://gitee.com/wisterialee/wblog-front</td>
    <td>https://github.com/Wisteria0712/WBLOG-Front</td>
  </tr>
</table>

---

## Features

### Blog Business (Custom Modules)

#### Content Management (wblog-cms)

| Feature           | API Prefix              | Description                                                                                                               |
|-------------------|-------------------------|---------------------------------------------------------------------------------------------------------------------------|
| **Articles**      | `/cms/blogArticle`      | CRUD; HTML + Markdown dual storage; auto word count; view count; title fuzzy search; original/repost, pin, publish status |
| **Categories**    | `/cms/blogClassify`     | Category management with cover and theme color                                                                            |
| **Columns**       | `/cms/blogColumn`       | Column management                                                                                                         |
| **Tags**          | `/cms/blogTags`         | Tag name and color config                                                                                                 |
| **Essays**        | `/cms/blogEssay`        | Short essay CRUD                                                                                                          |
| **Announcements** | `/cms/blogAnnouncement` | Frontend announcement bar with priority                                                                                   |
| **Friend Links**  | `/cms/blogFriendLinks`  | Friend link management                                                                                                    |

#### Gallery (wblog-gallery)

| Feature    | API Prefix                   | Description                                                     |
|------------|------------------------------|-----------------------------------------------------------------|
| **Albums** | `/gallery/blogGalleryAlbum`  | Album CRUD                                                      |
| **Images** | `/gallery/blogGalleryImages` | Image management within albums; cascade delete on album removal |

#### Site Config (wblog-config)

| Feature           | API Prefix           | Description                                                                            |
|-------------------|----------------------|----------------------------------------------------------------------------------------|
| **Global Config** | `/config/blogConfig` | Site name, avatar, motto, ICP info; toggles for essays/gallery/links/guestbook modules |

#### Guestbook (wblog-guestbook)

| Feature      | API Prefix                 | Description                                                                                                         |
|--------------|----------------------------|---------------------------------------------------------------------------------------------------------------------|
| **Messages** | `/guestbook/blogGuestbook` | CRUD; nested replies via `parent_id`; message count; regular user messages pending approval, admin messages instant |

> Note: There is no separate article comment module. User interaction is handled through the guestbook.

#### Email Verification (wblog-email)

| Feature          | API Prefix                            | Description                                                             |
|------------------|---------------------------------------|-------------------------------------------------------------------------|
| **Code Records** | `/email/blogEmailCodes`               | Verification code send records (admin)                                  |
| **Send Code**    | `POST /system/user/getEmailCheckCode` | Send 6-digit email code on registration (15 min expiry, 60s rate limit) |
| **Register**     | `POST /register`                      | Account + email + email code + captcha registration                     |

**Email registration flow:**

1. Frontend calls `getEmailCheckCode` to send code to email (FreeMarker HTML template)
2. User submits registration info to `/register`
3. Backend validates captcha -> email code -> writes to `sys_user`
4. Code marked invalid after successful registration

#### User Extensions

| Feature              | Description                                                                                    |
|----------------------|------------------------------------------------------------------------------------------------|
| **User Count**       | `GET /system/user/getTotalUserCount` - total registered users                                  |
| **Account Deletion** | `POST /system/user/delId4User` - hard delete user; guestbook nickname set to "Account Deleted" |
| **Profile Sync**     | Nickname changes sync to guestbook display name                                                |

#### File Service

| Feature           | API                    | Description                                     |
|-------------------|------------------------|-------------------------------------------------|
| **Single Upload** | `POST /common/upload`  | Upload file; returns `/profile/upload/...` path |
| **Multi Upload**  | `POST /common/uploads` | Batch upload                                    |
| **Static Access** | `GET /profile/**`      | Anonymous access to uploaded files              |

#### Site Statistics APIs

| Endpoint                                              | Description                          |
|-------------------------------------------------------|--------------------------------------|
| `GET /cms/blogArticle/getTotalWords`                  | Total word count across all articles |
| `GET /cms/blogArticle/getTotalReading`                | Total view count                     |
| `GET /system/user/getTotalUserCount`                  | Total registered users               |
| `GET /guestbook/blogGuestbook/getTotalGuestbookCount` | Total guestbook messages             |

### RuoYi Built-in Features (Brief)

The backend retains RuoYi standard capabilities:

- **User / role / menu / department / post / dictionary / parameter** management
- **Notices, operation logs, login logs, online users** monitoring
- **Scheduled tasks** (Quartz)
- **Code generator** - one-click frontend/backend CRUD code
- **API docs** - Swagger 3 auto-generated
- **Server, cache, connection pool monitoring** (Druid)

---

## Tech Stack

| Category        | Technology                             | Version |
|-----------------|----------------------------------------|---------|
| Language        | Java                                   | 1.8     |
| Framework       | Spring Boot                            | 2.5.15  |
| Security        | Spring Security                        | 5.7.12  |
| ORM             | MyBatis + PageHelper                   | 1.4.7   |
| Database        | MySQL                                  | 8.0+    |
| Connection Pool | Druid                                  | 1.2.23  |
| Cache           | Redis (Lettuce)                        | -       |
| Auth            | JWT (jjwt)                             | 0.9.1   |
| API Docs        | Swagger 3 (Springfox)                  | 3.0.0   |
| JSON            | Fastjson2                              | 2.0.53  |
| Captcha         | Kaptcha                                | 2.3.3   |
| Email           | Spring Mail + FreeMarker               | -       |
| Utilities       | Apache POI, Commons IO, Velocity, OSHI | -       |

---

## Project Structure

```text
WBLOG-Server/
|-- wblog-admin/          # Web entry, startup class, aggregates all modules (port 9191)
|-- wblog-framework/      # Core: Security, JWT, AOP, datasource
|-- wblog-system/         # System management + blog user extensions
|-- wblog-common/         # Common utilities, annotations, base entities
|-- wblog-cms/            # Content (articles/categories/tags/columns/essays/links/announcements)
|-- wblog-gallery/        # Gallery (albums/images)
|-- wblog-config/         # Blog global config
|-- wblog-guestbook/      # Guestbook
|-- wblog-email/          # Email verification codes
|-- wblog-quartz/         # Scheduled tasks (RuoYi default)
|-- wblog-generator/      # Code generator (RuoYi default)
|-- sql/                  # Database scripts (wblog.sql)
`-- pom.xml
```

### Database Tables (Blog Business)

| Table               | Description                                                                         |
|---------------------|-------------------------------------------------------------------------------------|
| `blog_article`      | Articles (HTML + Markdown dual storage, views, word count, tag/category/column IDs) |
| `blog_classify`     | Categories                                                                          |
| `blog_tag`          | Tags                                                                                |
| `blog_column`       | Columns                                                                             |
| `blog_essay`        | Essays                                                                              |
| `blog_friend_links` | Friend links                                                                        |
| `blog_announcement` | Announcements                                                                       |
| `blog_album`        | Albums                                                                              |
| `blog_images`       | Album images                                                                        |
| `blog_config`       | Site global config                                                                  |
| `blog_guestbook`    | Guestbook (nested replies)                                                          |
| `email_codes`       | Email verification code records                                                     |

---

## Quick Start

### Requirements

- JDK 1.8+
- Maven 3.6+
- MySQL 8.0+
- Redis

### Database Setup

```bash
# Create database and import schema
mysql -u root -p < sql/wblog.sql
```

### Configuration

Edit `wblog-admin/src/main/resources/application.yml`:

| Key              | Description                                            |
|------------------|--------------------------------------------------------|
| `ruoyi.profile`  | File upload path (e.g. `D:/Project/WBLOG/WBLOG-Store`) |
| `server.port`    | Server port (default 9191)                             |
| `spring.redis.*` | Redis connection                                       |
| `spring.mail.*`  | SMTP config for registration verification emails       |

Edit `wblog-admin/src/main/resources/application-druid.yml` for database connection.

### Build & Run

```bash
# Enter project directory
cd WBLOG-Server

# Maven package
mvn clean package -DskipTests

# Option 1: Run Jar directly
cd wblog-admin/target
java -jar wblog-admin.jar

# Option 2: Use script (Windows)
bin\run.bat
```

### API Documentation

After startup, visit Swagger (dev environment):

```text
http://localhost:9191/swagger-ui/index.html
```

---

## Screenshots

<table border="0" cellspacing="8" cellpadding="0">
  <tr>
    <td width="50%"><img src="./asserts/图片1.png" width="100%"></td>
    <td width="50%"><img src="./asserts/图片2.png" width="100%"></td>
  </tr>
  <tr>
    <td width="50%"><img src="./asserts/图片3.png" width="100%"></td>
    <td width="50%"><img src="./asserts/图片4.png" width="100%"></td>
  </tr>
  <tr>
    <td width="50%"><img src="./asserts/图片5.png" width="100%"></td>
    <td width="50%"><img src="./asserts/图片6.png" width="100%"></td>
  </tr>
  <tr>
    <td width="50%"><img src="./asserts/图片7.png" width="100%"></td>
    <td width="50%"><img src="./asserts/图片8.png" width="100%"></td>
  </tr>
  <tr>
    <td width="50%"><img src="./asserts/图片9.png" width="100%"></td>
    <td width="50%"><img src="./asserts/图片10.png" width="100%"></td>
  </tr>
  <tr>
    <td width="50%"><img src="./asserts/图片11.png" width="100%"></td>
    <td width="50%"><img src="./asserts/图片12.png" width="100%"></td>
  </tr>
  <tr>
    <td width="50%"><img src="./asserts/图片13.png" width="100%"></td>
    <td width="50%"><img src="./asserts/图片14.png" width="100%"></td>
  </tr>
  <tr>
    <td width="50%"><img src="./asserts/图片15.png" width="100%"></td>
    <td width="50%"><img src="./asserts/图片16.png" width="100%"></td>
  </tr>
  <tr>
    <td width="50%"><img src="./asserts/图片17.png" width="100%"></td>
    <td width="50%"><img src="./asserts/图片18.png" width="100%"></td>
  </tr>
  <tr>
    <td width="50%"><img src="./asserts/图片19.png" width="100%"></td>
    <td width="50%"><img src="./asserts/图片20.png" width="100%"></td>
  </tr>
  <tr>
    <td width="50%"><img src="./asserts/图片21.png" width="100%"></td>
    <td width="50%"><img src="./asserts/图片22.png" width="100%"></td>
  </tr>
  <tr>
    <td width="50%"><img src="./asserts/图片23.png" width="100%"></td>
    <td width="50%"><img src="./asserts/图片24.png" width="100%"></td>
  </tr>
</table>

---

## Acknowledgments

- **[RuoYi](https://gitee.com/y_project/RuoYi-Vue)** - Spring Boot scaffold, permission management, JWT auth, code
  generation, and system monitoring - the core foundation. No RuoYi, no WBLOG.
- **[MyBatis](https://mybatis.org/)** - Persistence framework
- **[Druid](https://github.com/alibaba/druid)** - Database connection pool and monitoring

---

<p align="center">
  <sub>WBLOG - Wisteria Blog - A student side project - as long as it runs, that's good enough</sub>
</p>
