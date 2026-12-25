# ShineDrive website: how to run and edit it

## 1. Start and stop the website
- **Start:** double-click **`Start ShineDrive.bat`**. It starts the server, opens the site and the dashboard, and shows the **online link**.
- **Stop:** double-click **`Stop ShineDrive.bat`**.
- After restarting your PC, run Start again.
- On a new laptop, run **`SETUP.bat`** once first (see README.md).

| What | Address |
|---|---|
| Website | http://localhost/shinedrive/ |
| Dashboard (admin) | http://localhost/shinedrive/wp-admin/ |
| Username | `admin` |
| Password | the one you were given. Change it in **Users → Profile**. (It isn't stored in this file because the project goes to GitHub.) |

---

## 2. Where to edit things (no code needed)

| I want to change… | Go to |
|---|---|
| **Brand name** | Settings → General → Site Title |
| **Logo** | Appearance → Customize → Header → Logo (upload new image) |
| **Browser tab icon** | Appearance → Customize → General → Site Identity → Site Icon |
| **Colors (whole site)** | Appearance → Customize → Colors & Fonts → Global Palette. Color 1 = main blue, Colors 3/4 = charcoal |
| **Fonts** | Appearance → Customize → Colors & Fonts → Typography |
| **Header top bar text** (delivery message) | Customize → Header → HTML |
| **Social media links** | Customize → Header → Social (and Footer → Social) |
| **Footer text / columns** | Customize → Footer, and Appearance → Widgets (Footer 1–4) |
| **Menu** | Appearance → Menus (Main Menu, Footer – Shop, Footer – Help) |
| **Homepage text, images, buttons** | Pages → Home → Edit. Click any block to change it |
| **About / Contact / FAQ / Policies** | Pages → (page) → Edit |
| **Product name, price, images, description, stock** | Products → All Products → Edit |
| **Add a new product** | Products → Add New |
| **Sizes / packs** (500 ml, 1 L, 3 Pack…) | Edit product → Product data → Variations |
| **Categories** | Products → Categories |
| **Coupons** (`WELCOME10`, `FREESHIP`) | Marketing → Coupons |
| **Delivery charges** | WooCommerce → Settings → Shipping → Pakistan. Keep the word "Lahore" in Lahore-only rate names |
| **Cash on Delivery text** | WooCommerce → Settings → Payments → Cash on Delivery |
| **Orders** | WooCommerce → Orders (change status: Processing → Completed) |
| **WhatsApp button number / message** | Click to Chat → Main settings |
| **Contact form fields** | Contact → Contact Forms |
| **Messages and emails sent from the site** | Tools → WP Mail Logging |
| **Product "Delivery & Returns" tab text** | Pages → "Product Delivery & Returns Info" |
| **SEO titles and descriptions** | Edit any page or product → Rank Math box at the bottom |
| **Blog posts** | Posts |
| **Extra design styles** | Customize → Additional CSS (section styles. It uses the palette colors) |

**Rename the brand everywhere:** change the Site Title and logo, then use the free plugin **"Better Search Replace"** to replace `ShineDrive` with the new name. The product images have "ShineDrive" printed on them, so replace those images in **Media** too.

---

## 3. What's built (for the presentation)
- **WordPress + WooCommerce** store with prices in PKR (Rs)
- **9 products:** 6 single products and 3 kits on sale. Car Shampoo has **size** options and Microfiber Cloth has **pack** options. The **5 Pack is set to Out of Stock** to show stock handling.
- **6 categories**, shop **search, category list, price filter and in-stock filter**, sorting
- **Cart → Checkout → Cash on Delivery → Order received**, with orders in the dashboard
- **Smart delivery:** if the city is Lahore, delivery is Rs 200 (free over Rs 3,000). Any other city gets Rs 350 courier delivery.
- **Pages:** Home, Shop, Category, Product, About, Contact (form + WhatsApp), FAQs, Shipping, Returns, Privacy, Terms, Order Tracking, Blog (2 posts)
- **Plugins:**
  - **WooCommerce** (store)
  - **Kadence theme + Kadence Blocks** (design, customized)
  - **Rank Math SEO** (titles, meta descriptions, product schema, sitemap at `/sitemap_index.xml`)
  - **Contact Form 7** (contact form)
  - **Wordfence** (security: firewall and login attempt limits)
  - **Click to Chat** (WhatsApp button)
  - **Variation Swatches** (size/pack buttons)
  - **WP Mail Logging** (email log)
- **Mobile responsive:** hamburger menu, sticky header, stacked layouts

### Suggested 3–4 minute live demo
1. **Home** (30s): hero, trust bar, shop by category, featured products, kits banner, WhatsApp button.
2. **Shop** (30s): use the **price filter**, click **Exterior Care**, change sorting.
3. **Product page** (45s): open **Car Shampoo**, switch **500 ml / 1 Litre** (the price changes), show stock, tabs (Directions, Precautions, Delivery & Returns), upsell kits. Open **Microfiber Cloth** to show the **5 Pack is out of stock**.
4. **Cart and checkout** (60s): add to cart, apply **`WELCOME10`**, enter city **Lahore** (Rs 200 delivery), choose **Cash on Delivery**, place order, show the confirmation page.
5. **Dashboard** (30s): **WooCommerce → Orders** to show the new order. Mention Rank Math, Wordfence and Contact Form 7.
6. **Mobile** (15s): press **F12 → phone icon** in Chrome, or open the site on your phone.

---

## 4. Demo content to replace before a real launch
These are placeholders: brand name and logo, product images, sizes, prices, descriptions and directions, kit contents, phone/WhatsApp number, email, social links, delivery charges and times, and all policies (marked "Sample policy").

## 5. Saving changes and moving to another laptop
See **README.md**. In short:
1. Double-click **Save Changes for GitHub.bat**.
2. Run `git add .`, `git commit -m "Update shop"` and `git push`.
3. On the other laptop, run `git pull` and then **SETUP.bat**.

## 6. Technical notes
- **Server:** XAMPP (portable) in `C:\xampp` with PHP 8.3, installed by `SETUP.bat`.
- **Site files:** the real files live in this project folder under `site\wp-content`. `C:\xampp\htdocs\shinedrive\wp-content` is a link to them.
- **Database:** `database\shinedrive.sql` is loaded by SETUP and saved by "Save Changes for GitHub".
- **Online link:** a Cloudflare Quick Tunnel to a private port (8080) that serves only the shop. phpMyAdmin and the XAMPP pages are blocked online, and the database only accepts connections from this PC.
- **Small store tweaks** (Rs symbol, optional postcode, city-based delivery, Delivery & Returns tab, email logging, online-link support) live in `site\wp-content\mu-plugins\shinedrive-store-tweaks.php`.
- **Emails** aren't really sent from this PC, but they're logged under Tools → WP Mail Logging.
- **Local backups** in `backup\` are not pushed to GitHub.
