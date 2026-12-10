# Wisp

A static poetry site (`index.html` + `logo.png`) for GitHub Pages, with accounts and posts stored in Supabase.

## Setup
1. Create a free project at supabase.com.
2. **SQL Editor**: paste and run `supabase-setup.sql`. It creates every table, the length limits, the row-level security rules, and the avatar bucket. It is safe to re-run, so run it again whenever this file changes (the latest version adds the `reports` table used by the Report button).
3. **Project Settings > API**: copy the Project URL and the publishable (anon) key into the `SUPABASE_URL` / `SUPABASE_KEY` line in `index.html`. Never put the `service_role` key in this file.
4. Push `index.html` and `logo.png` to a GitHub repo, then **Settings > Pages**: deploy from the main branch, root folder.
5. In Supabase **Authentication > URL Configuration**, set **Site URL** to your Pages address and add it under **Redirect URLs**. Confirmation and password-reset emails link back there.

## Features
Daily and random prompts, cloud drafts (saved in place), posting and editing poems, likes, bookmarks, comments with @mentions, follows, profile accent colors and pictures, password reset, reporting, and shareable links such as `#/u/username`.

## Before opening to the public
- Keep **Confirm email** on (Authentication > Providers > Email).
- Turn on **CAPTCHA** (Authentication > Attack Protection) if spam appears. The sign-up form would need a small addition.
- Supabase's built-in email sender is rate-limited. Add your own SMTP provider for real traffic.
- Review reports in the Table Editor (`reports` table) and remove poems or accounts there.
