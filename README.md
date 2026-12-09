# Task Manager (short-video task platform)

Members claim short-video tasks under a daily quota, upload deliverables, and admins review them in a console.

**English | [中文](#中文)**

## What it does

- **Task pool** — admins publish tasks (title, description, required upload count, enabled/disabled); members only see enabled tasks they have not claimed.
- **Daily quota** — each member may claim N tasks per day (default 3). The counter resets at midnight and claiming stops at 23:00 so same-day review stays possible.
- **Claim / submit** — claiming copies the task definition into a per-member record, tracks upload progress and stores submitted image URLs.
- **Admin console** — task, member, permission-rule and system modules, with operation logs and rule-based RBAC.
- **Member centre** — profile, password change, claimed-task list with status.

## Tech stack

| Layer | Choice |
|---|---|
| Framework | ThinkPHP 8 (`topthink/framework ^8.0`) |
| Admin UI | Layui 2 |
| Front end | Server-rendered H5 pages, jQuery, Dropzone uploads |
| Database | MySQL 5.7+ / 8.0 |
| Auth | YznCMS-style rule RBAC, password = `md5(md5(plain) + salt)` |

## Project structure

```
app/admin/      admin console: task, user, auth rules, general settings
app/index/      member H5 pages: task list, detail, upload, submit
app/common/     shared auth, upload, validation libraries
config/         framework + site config (yzn.php holds site switches)
data/           base dump + demo task tables
public/         web root: index.php (member), backend.php (admin), assets
extend/libs/    RBAC implementation
templates/      front-end views
```

## Usage

```bash
composer install
cp .example.env .env                    # fill in DB credentials
mysql -u root -p -e "CREATE DATABASE phptask DEFAULT CHARACTER SET utf8mb4"
mysql -u root -p phptask < data/phptask_dump.sql
mysql -u root -p phptask < data/demo-task-tables.sql
php -S 127.0.0.1:8090 -t public public/router.php
```

- Member side: `http://127.0.0.1:8090/`
- Admin console: `http://127.0.0.1:8090/backend.php/index/login.html`

For Nginx/Apache, point the document root at `public/` and keep `backend.php` as a separate entry.

## Configuration

**`.env`** (copy from `.example.env`; never commit the real file)

| Key | Meaning |
|---|---|
| `APP_DEBUG` | Debug output on/off |
| `DATABASE.TYPE` | `mysql` |
| `DATABASE.HOSTNAME` | DB host |
| `DATABASE.DATABASE` | DB name (default `phptask`) |
| `DATABASE.USERNAME` / `DATABASE.PASSWORD` | DB credentials |
| `DATABASE.HOSTPORT` | DB port |
| `DATABASE.PREFIX` | Table prefix (default `ml_`) |
| `DATABASE.CHARSET` | `utf8mb4` |
| `USER.IMPORT_PASSWORD` | Initial password for bulk member import; import refuses to run when empty |

**`config/yzn.php`** (site switches)

| Key | Default | Meaning |
|---|---|---|
| `user_login_captcha` | `true` | Captcha on member login |
| `user_register` | `false` | Allow self-registration |
| `user_register_verify` | `false` | New members need approval |
| `task_daily_limit` | `3` | Claims per member per day (add the key to override) |

**Notes**

- `data/phptask_dump.sql` is the base schema and does **not** include `ml_dsptask` / `ml_dsptask_pro`; `data/demo-task-tables.sql` creates them and seeds 6 tasks + 1 claimed record.
- Bundled member/admin accounts have unknown passwords. Reset with `md5(md5('<new-password>') . '<row encrypt>')` written into `password`.

## Screenshots

| Claimed tasks | Task detail |
|---|---|
| ![tasks](screenshots/tasks-mobile.png) | ![detail](screenshots/task-detail-mobile.png) |

| Member login | Member centre |
|---|---|
| ![login](screenshots/login-mobile.png) | ![profile](screenshots/profile-mobile.png) |

Admin login: ![admin](screenshots/admin-login.png)

Captured from a local instance with the demo data above (Playwright, 390×844 at 2× DPR).

---

## 中文

# 任务管理系统（短视频任务平台）

会员按每日额度领取短视频任务、上传交付物，管理员在后台审核。

## 做什么

- **任务池**：管理员发布任务（标题、说明、需上传数量、启停），会员只看到启用且未领取的任务。
- **每日额度**：每人每天可领 N 条（默认 3），零点重置，23 点后停止领取以保证当天审核。
- **领取与提交**：领取时把任务内容复制成会员自己的记录，跟踪上传进度，提交图片以 JSON 保存。
- **管理后台**：任务、会员、权限规则、系统设置，带操作日志与基于规则的权限控制。
- **会员中心**：资料、改密、已领取任务与状态。

## 技术栈

- 框架：ThinkPHP 8
- 后台界面：Layui 2
- 前台：服务端渲染 H5 + jQuery + Dropzone 上传
- 数据库：MySQL 5.7+ / 8.0
- 鉴权：YznCMS 风格规则权限，口令为 `md5(md5(明文) + 盐)`

## 目录结构

```
app/admin/      后台：任务、会员、权限规则、系统设置
app/index/      前台 H5：任务列表、详情、上传、提交
app/common/     共用鉴权、上传、校验
config/         框架与站点配置（yzn.php 放站点开关）
data/           基础 dump + 演示任务表
public/         站点根：index.php（前台）、backend.php（后台）、静态资源
extend/libs/    权限实现
templates/      前台视图
```

## 使用

```bash
composer install
cp .example.env .env                    # 填数据库账号口令
mysql -u root -p -e "CREATE DATABASE phptask DEFAULT CHARACTER SET utf8mb4"
mysql -u root -p phptask < data/phptask_dump.sql
mysql -u root -p phptask < data/demo-task-tables.sql
php -S 127.0.0.1:8090 -t public public/router.php
```

- 前台：`http://127.0.0.1:8090/`
- 后台：`http://127.0.0.1:8090/backend.php/index/login.html`

Nginx/Apache 部署时把站点根指向 `public/`，`backend.php` 作为独立入口保留。

## 配置项

**`.env`**（从 `.example.env` 复制，切勿提交真实文件）

| 键 | 说明 |
|---|---|
| `APP_DEBUG` | 调试开关 |
| `DATABASE.TYPE` | `mysql` |
| `DATABASE.HOSTNAME` | 数据库地址 |
| `DATABASE.DATABASE` | 库名（默认 `phptask`） |
| `DATABASE.USERNAME` / `DATABASE.PASSWORD` | 账号口令 |
| `DATABASE.HOSTPORT` | 端口 |
| `DATABASE.PREFIX` | 表前缀（默认 `ml_`） |
| `DATABASE.CHARSET` | `utf8mb4` |
| `USER.IMPORT_PASSWORD` | 批量导入成员的初始密码；留空则导入直接报错 |

**`config/yzn.php`**（站点开关）

| 键 | 默认 | 说明 |
|---|---|---|
| `user_login_captcha` | `true` | 会员登录验证码 |
| `user_register` | `false` | 是否开放注册 |
| `user_register_verify` | `false` | 新会员是否需审核 |
| `task_daily_limit` | `3` | 每人每日领取上限（需自行添加该键） |

**说明**

- `data/phptask_dump.sql` 是基础结构，**不含** `ml_dsptask` / `ml_dsptask_pro`；`data/demo-task-tables.sql` 负责建表并写入 6 条任务 + 1 条已领取记录。
- 随附会员/管理员账号口令未知，用 `md5(md5('新密码') . '该行 encrypt 值')` 写回 `password` 字段重置。

## 截图

均来自本地实跑实例（Playwright，390×844 @2x），非示意图。