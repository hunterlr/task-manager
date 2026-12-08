# Short-video Task Platform

A member-facing task platform where short-video tasks are published, claimed under a daily quota, submitted with image uploads, and reviewed in an admin console.

**English | [中文](#中文)**

## What it does

- **Task pool** — admins publish short-video tasks with a description, required upload count and status; members see only active tasks they have not claimed yet.
- **Daily quota** — each member can claim a configurable number of tasks per day (default 3). The quota resets at midnight and claiming is blocked after 23:00 so submissions can still be reviewed the same day.
- **Claim and submit** — claiming a task copies its definition into a per-member record, tracks upload progress and stores submitted image URLs as JSON.
- **Admin console** — task, member, permission-rule and system settings modules, with operation logs and role-based access.
- **Member centre** — profile, password change and a list of claimed tasks with status badges.

## Tech stack

| Layer | Choice |
|---|---|
| Framework | ThinkPHP 8 (`topthink/framework ^8.0`) |
| Admin UI | Layui 2 |
| Front end | Server-rendered H5 pages, jQuery, Dropzone uploads |
| Database | MySQL 5.7+ / 8.0 |
| Auth | YznCMS-style rule-based RBAC with per-user salt (`md5(md5(pwd) + salt)`) |

## Screenshots

| Claimed tasks | Task detail |
|---|---|
| ![tasks](screenshots/tasks-mobile.png) | ![detail](screenshots/task-detail-mobile.png) |

| Member login | Member centre |
|---|---|
| ![login](screenshots/login-mobile.png) | ![profile](screenshots/profile-mobile.png) |

Admin console login: ![admin](screenshots/admin-login.png)

All screenshots were captured from a locally running instance against seeded demo data (Playwright, mobile viewport 390×844 at 2× DPR).

## Getting started

```bash
composer install
cp .example.env .env          # then fill in database credentials
mysql -u root -p -e "CREATE DATABASE phptask DEFAULT CHARACTER SET utf8mb4"
mysql -u root -p phptask < data/phptask_dump.sql
mysql -u root -p phptask < data/demo-task-tables.sql
php -S 127.0.0.1:8090 -t public public/router.php
```

Then open `http://127.0.0.1:8090/` for the member side and `http://127.0.0.1:8090/backend.php/index/login.html` for the admin console.

Notes:

- `data/phptask_dump.sql` is the base schema dump and does **not** include the two task tables. `data/demo-task-tables.sql` creates `ml_dsptask` / `ml_dsptask_pro` and seeds six demo tasks plus one claimed record.
- The bundled dump ships three member accounts and three admin accounts whose passwords are unknown; reset one by generating `md5(md5('<new-password>') . '<row encrypt>')` into `ml_user.password` (or `ml_admin.password`).
- Member login captcha is on by default (`config/yzn.php` → `user_login_captcha`); turn it off locally if you need scripted logins.
- Bulk member import asks for an initial password from `[USER] IMPORT_PASSWORD` in `.env`; leave it unset and the import refuses to run rather than falling back to a hard-coded value.

## Project structure

```
app/admin/        admin console (task, member, auth rules, settings)
app/index/        member-facing H5 pages (claim, detail, upload, submit)
app/common/       shared auth, upload and helper libraries
config/           framework and site configuration
data/             base dump + demo task tables
public/           web root (index.php, backend.php, assets, uploads)
extend/libs/      RBAC implementation
```

## Licence

The base framework is Apache-2.0 (ThinkPHP / YznCMS). No separate licence is declared for the application code; contact the author before commercial reuse.

---

## 中文

# 短视频任务平台

一个面向会员的短视频任务平台：任务发布后由会员按每日额度领取，上传素材提交，管理员在后台审核。

## 功能

- **任务池**：管理员发布短视频任务（说明、需上传数量、启停状态），会员只看到启用且自己未领取过的任务。
- **每日额度**：每人每天可领取数量可配置（默认 3 条），零点重置；23 点后停止领取，保证当天还能审核完。
- **领取与提交**：领取时把任务定义复制到会员自己的记录里，跟踪上传进度，提交的图片以 JSON 保存。
- **管理后台**：任务、会员、权限规则、系统设置等模块，带操作日志与基于规则的角色权限。
- **会员中心**：资料、修改密码、已领取任务列表与状态标识。

## 技术栈

- 框架：ThinkPHP 8
- 后台界面：Layui 2
- 前台：服务端渲染的 H5 页面 + jQuery + Dropzone 上传
- 数据库：MySQL 5.7+ / 8.0
- 鉴权：YznCMS 风格的规则权限，密码为 `md5(md5(明文) + 盐)`

## 截图

截图全部来自本地实际运行实例（Playwright 抓取，390×844 @2x），不是示意图。

## 运行

```bash
composer install
cp .example.env .env          # 填入数据库账号口令
mysql -u root -p -e "CREATE DATABASE phptask DEFAULT CHARACTER SET utf8mb4"
mysql -u root -p phptask < data/phptask_dump.sql
mysql -u root -p phptask < data/demo-task-tables.sql
php -S 127.0.0.1:8090 -t public public/router.php
```

前台 `http://127.0.0.1:8090/`，后台 `http://127.0.0.1:8090/backend.php/index/login.html`。

说明：

- `data/phptask_dump.sql` 是基础结构，**不含**两张任务表；`data/demo-task-tables.sql` 负责建表并写入 6 条演示任务和 1 条已领取记录。
- 随附 dump 里的 3 个会员、3 个管理员口令未知，可用 `md5(md5('新密码') . '该行的 encrypt 值')` 写回 `password` 字段重置。
- 会员登录验证码默认开启（`config/yzn.php` → `user_login_captcha`），本地需要脚本登录时可临时关闭。
- 批量导入成员时的初始密码从 `.env` 的 `[USER] IMPORT_PASSWORD` 读取，未配置会直接报错，不会回落到写死的口令。