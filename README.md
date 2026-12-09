# Wisp setup

A static site (one `index.html`) for GitHub Pages, with public sign-up through Supabase.

## 1. Create the backend (free tier)
1. Create a project at supabase.com.
2. Open **SQL Editor**, paste `schema.sql`, and run it. This creates the tables (profiles, poems and follows) and the rules that let anyone read but only let each person change their own rows. If you ran an earlier version of `schema.sql`, run only the "Following" section at the bottom.
3. Open **Project Settings > API**. Copy the **Project URL** and the **anon public** key.

## 2. Connect the site
Open `index.html`, find the two lines near the start of the account code, and paste your values:

    var SUPABASE_URL="https://xxxx.supabase.co", SUPABASE_KEY="your anon key";

The anon key is meant to be public. The rules in `schema.sql` are what protect your data. Never put the `service_role` key in this file.

## 3. Publish on GitHub
1. Push `index.html` and `logo.png` (keep them in the same folder) to a repository.
2. **Settings > Pages**: deploy from the main branch, root folder.
3. In Supabase, go to **Authentication > URL Configuration** and set **Site URL** to your GitHub Pages address, so confirmation emails link back to your site.

## Before you open it to the public
- Keep **Confirm email** on (Authentication > Providers > Email) to cut down on fake accounts.
- Turn on **CAPTCHA** (Authentication > Attack Protection) if spam shows up. The sign-up form would need a small addition for it.
- Supabase's built-in email sender is rate-limited. For real traffic, add your own SMTP provider under Authentication.
- To remove a post or account, use the Supabase **Table Editor** (you can edit any row there).
