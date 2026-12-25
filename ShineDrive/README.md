# ShineDrive: car care WooCommerce store

A WordPress + WooCommerce demo store that runs on your own Windows PC. It can also be opened from anywhere online through a free Cloudflare link.

**New here? Read [README-BASIC.md](README-BASIC.md) first: 6 commands to install and run it.**

---

## Set up on a new laptop

**You need:**
- Windows 10 or 11 (64-bit)
- Internet
- About 2 GB of free space
- **Git** (free download from https://git-scm.com/download/win; install with the default options)

**Steps:**
1. Open **Command Prompt** and run (the project is the **ShineDrive** folder inside the **learning** repository):
   ```
   cd %USERPROFILE%\Desktop
   git clone https://github.com/YOUR-GITHUB-NAME/learning.git
   ```
2. Open **Desktop\learning\ShineDrive**.
3. Double-click **`SETUP.bat`** and wait 5–10 minutes. It downloads and installs everything automatically:
   - Web server
   - Database
   - PHP
   - WordPress
   - The Cloudflare tool

   If Windows asks *"Do you want to allow this app to make changes?"*, click **Yes**. That is the Microsoft Visual C++ runtime and only appears if it's missing.
4. When you see **SETUP COMPLETE**, you're done.

From then on you only need two files:

| File | What it does |
|---|---|
| **`Start ShineDrive.bat`** | Starts the website, opens it, and shows the **online link** |
| **`Stop ShineDrive.bat`** | Turns everything off |

**Login:** http://localhost/shinedrive/wp-admin/. Use the same username and password as on the original laptop.

---

## Open the site online (from any phone or laptop)
1. Double-click **Start ShineDrive.bat**.
2. The window shows a line like:
   `ONLINE LINK : https://some-random-words.trycloudflare.com/shinedrive/`
3. Open that link on any device, anywhere. It's also copied to your clipboard and saved in `ONLINE-LINK.txt`.

**Good to know:**
- The link is **new every time** you start. Share the new one each time.
- The link works only while this PC is **on** and Start is running. **Stop** takes the site offline.
- Only the shop is online. The database and admin tools (phpMyAdmin, XAMPP pages) stay private on your PC.
- The dashboard login is reachable online, so **use a strong admin password** (Users → Profile).
- This is Cloudflare's free "Quick Tunnel". It's meant for demos and testing, not a busy live shop.

---

## Moving your changes between laptops (GitHub)

**On the laptop where you made changes:**
1. Double-click **`Save Changes for GitHub.bat`**. This saves products, pages, orders and settings into `database\shinedrive.sql`. Images and plugins are already inside the folder.
2. In Command Prompt, inside the project folder:
   ```
   git add .
   git commit -m "Update shop"
   git push
   ```

**On the other laptop:**
1. Run `git pull` inside the project folder.
2. Double-click **`SETUP.bat`** again. It skips what's already installed, asks to replace the database, and you type **Y**. Takes about a minute.
3. Double-click **Start ShineDrive.bat**.

⚠️ The shop data is one database file. Don't make changes on two laptops at the same time, or the later push will overwrite the other laptop's changes.

🔒 Keep the GitHub repository **Private**. It contains your admin account (password stored encrypted) and order data.

---

## If something goes wrong

| Problem | Fix |
|---|---|
| SETUP says **"Port 80 / 8080 / 3306 is already used"** | Another program is using that port (Skype, IIS, another XAMPP or MySQL). Close it, or restart the PC, then run SETUP or Start again. |
| SETUP says **"C:\xampp already exists"** | You have another XAMPP. Rename that folder, or install ShineDrive elsewhere: open Command Prompt in the project folder and run `SETUP.bat -XamppDir D:\shinedrive-xampp` |
| A download fails | Check the internet connection and run SETUP again. It continues where it stopped. |
| No online link appears | Check the internet connection, then run Stop and Start again. The site still works on this PC. |
| The site shows an error after `git pull` | Run SETUP again and choose **Y** to reload the database. |

---

## What's inside

| Path | Contents |
|---|---|
| `site/wp-content/` | Theme, plugins, uploaded images and store tweaks (the real site files) |
| `database/shinedrive.sql` | Products, pages, orders and settings |
| `scripts/` | Setup, start, stop and save scripts, plus server config templates |
| `HOW-TO-EDIT.md` | Where to change everything in the WordPress dashboard |

**Not in the repo:**
- The server (`C:\xampp`), WordPress core files and `wp-config.php` are downloaded or created by SETUP.
- `backup/` stays only on your PC.
