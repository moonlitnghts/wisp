WISP WEBSITE UPDATE

Files:
- index.html: replace the index.html in your GitHub Pages repository with this file.
- supabase-social-features.sql: run this once in Supabase Dashboard > SQL Editor > New query.

What's new:
- Like/heart buttons on poems.
- Bookmark buttons and a Saved poems area on your profile.
- Expandable comments on each poem.
- Save to drafts button; drafts are stored in your Supabase account and can be reopened/deleted from Profile > My drafts.
- Profile accent color choices.
- Profile picture upload (PNG, JPG, WEBP, or GIF; max 3 MB).

Important setup:
1. Open your Supabase project.
2. Go to SQL Editor, create a new query, paste/run supabase-social-features.sql.
3. Replace the existing index.html in your GitHub repository with this updated index.html.
4. Wait for GitHub Pages to redeploy, then refresh the site.

The existing automatic browser draft remains in place. The new Save to drafts button adds a separate cloud-saved copy tied to the signed-in account.
