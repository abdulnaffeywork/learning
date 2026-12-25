# ShineDrive: quick install on a new laptop

ShineDrive is a WordPress + WooCommerce car-care store. Follow these steps to run it on any
Windows 10/11 (64-bit) laptop and share it online with a free Cloudflare link.

You need internet and about 2 GB of free space. Nothing else has to be installed first.

## Install (one time, about 10 minutes)

Open **Command Prompt** (press Start, type `cmd`, press Enter) and run these commands one by one:

**1. Install Git** (skip if Git is already installed):
```
winget install --id Git.Git -e
```
When it finishes, **close Command Prompt and open a new one**, so Windows can find Git.

**2. Go to the Desktop:**
```
cd %USERPROFILE%\Desktop
```

**3. Download the project:**
```
git clone https://github.com/abdulnaffeywork/learning.git
```

**4. Open the project folder:**
```
cd learning\ShineDrive
```

**5. Install everything** (web server, database, PHP, WordPress, Cloudflare tool, shop data):
```
SETUP.bat
```
Wait until it says **SETUP COMPLETE**. If Windows asks "Do you want to allow this app to make changes?", click **Yes**.

**6. Start the website:**
```
"Start ShineDrive.bat"
```

That's it. The site opens in your browser, and the window shows the **ONLINE LINK**
(`https://something.trycloudflare.com/shinedrive/`). Anyone can open that link while the site is running.
The link is also saved in `ONLINE-LINK.txt` and copied to your clipboard.

## Every day after that

You don't need the commands again. Just open the `Desktop\learning\ShineDrive` folder and double-click:

- **Start ShineDrive.bat** to turn the site on (you get a new online link each time)
- **Stop ShineDrive.bat** to turn it off

## Good to know

- **Website on this laptop:** http://localhost/shinedrive/
- **Dashboard (edit products, pages, prices):** http://localhost/shinedrive/wp-admin/
  Ask the project owner for the admin password, and change it after your first login (Users → Profile).
- The online link only works while this laptop is on and Start has been run.
- If SETUP stops with an error, just run `SETUP.bat` again. It continues where it stopped.
- More details and troubleshooting: see `README.md`. How to edit the shop: see `HOW-TO-EDIT.md`.
