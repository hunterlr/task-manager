# Task Manager (short-video task platform)

Members claim short-video tasks under a daily quota, upload deliverables, and admins review them in a console.

**English | [中文](README.zh-CN.md)**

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
