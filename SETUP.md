# Shoab Ahmed Shiul - portfolio

Static site with 8 themes. No build step. `index.html` is the entry point, `admin.html` the dashboard.

## Turn on the dashboard and theme switching

The current Supabase project is already set up. These steps are only for a fresh one.
1. Create a new project at supabase.com (do not reuse another person's project).
2. SQL Editor: run `setup.sql`.
3. Authentication > Users > Add user: `shoabahmedshiul@shoabshiul.example.com`, strong password, auto-confirm.
4. SQL Editor: `insert into public.admins select id from auth.users where email = 'shoabahmedshiul@shoabshiul.example.com';`
5. Authentication settings: turn off new user sign-ups.
6. Paste the project URL and publishable key into `supabase-config.js`.
7. Sign in at `admin.html` as `Shoab Ahmed Shiul`, choose a theme, then save.

## Replace before publishing
The portrait, email, phone, social links, CV link, job title, projects, skills,
seminars, school results and achievements are sample data, not Shoab's.
