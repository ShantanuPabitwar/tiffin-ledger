# Tiffin Ledger — deployment guide

This gives you a real, shared web app: both of you can open the same link, from
different phones, and see each other's entries update live.

## Part 1 — Create the database (Supabase, free)

1. Go to https://supabase.com → sign up → **New project** (pick any name/region, set a database password and save it somewhere).
2. Once the project is ready, open **SQL Editor** → **New query**.
3. Paste in the entire contents of `supabase-setup.sql` (included alongside this file) and click **Run**.
   This creates the two tables (`tiffin_entries`, `tiffin_settings`), turns on the permissive access policies, and enables realtime sync.
4. Go to **Settings → API**. You'll need two values from this page:
   - **Project URL** (looks like `https://xxxxxxxx.supabase.co`)
   - **anon public** key (a long string under "Project API keys")

## Part 2 — Connect the app to your database

1. Open `index.html` in any text editor (Notepad, TextEdit, VS Code, whatever you have).
2. Near the top, find:
   ```js
   const SUPABASE_URL = "PASTE_YOUR_SUPABASE_URL_HERE";
   const SUPABASE_ANON_KEY = "PASTE_YOUR_SUPABASE_ANON_KEY_HERE";
   ```
3. Replace both placeholder strings with the values from Part 1, step 4. Keep the quotes. Save the file.

## Part 3 — Deploy it (Netlify, free, no signup needed for this step)

1. Go to https://app.netlify.com/drop
2. Drag the `index.html` file (just that one file, in its own folder is fine too) onto the page.
3. Netlify gives you a live URL immediately, like `https://random-name-123.netlify.app`.
4. Send that link to your roommate. Open it on both phones — you're live.

   (Optional: on Netlify you can claim the site with a free account afterward to get a
   nicer name and keep the deployment from expiring.)

## Notes

- **Both of you edit the same data.** There's no login — anyone with the link can view and edit. That's the tradeoff for zero setup; fine for two roommates, not something to post publicly.
- **Realtime sync**: when either of you taps a stepper, the change is pushed to Supabase and the other person's open tab updates within a second or two, no refresh needed.
- **Free tier limits**: Supabase's free tier and Netlify's free tier are both far more than enough for this — you won't hit any limits with normal daily use.
- **If something breaks**: open the deployed page, right-click → Inspect → Console tab, and see if there's a red error. Most common cause is a typo in the URL/key from Part 2.
