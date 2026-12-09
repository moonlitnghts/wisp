Wisp – updated HTML

1. Upload index.html to your website host, replacing the previous HTML file.
2. In Supabase, open Authentication > URL Configuration.
3. Set Site URL to your published Wisp website URL.
4. Add your published Wisp website URL (and any required subpaths) to Redirect URLs.
5. Request a NEW confirmation email after deploying this update. Old confirmation links may already be expired.

The signup code now sets emailRedirectTo dynamically to the page's current hosted URL,
instead of relying on Supabase's default localhost redirect.
