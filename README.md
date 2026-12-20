# GePay

Static web app (`index.html`) on GitHub Pages. Accounts, email OTP and data storage run on Supabase (project `gepay`, already created and wired into `index.html`).

## Remaining setup in the Supabase dashboard
1. Authentication > Emails > Templates: in **Confirm signup** and **Reset password**, put `{{ .Token }}` in the body (for example `Your GePay code is {{ .Token }}`) so a 6-digit code is sent instead of a link.
2. Authentication > URL Configuration: set **Site URL** to your `https://<user>.github.io/<repo>/` address.
3. Before real users: Project Settings > Authentication > SMTP, add your own SMTP (Resend, Brevo). The built-in sender allows only a few emails per hour.

## Publish
Push to GitHub, then Settings > Pages > deploy from the `main` branch.

`supabase/schema.sql` is the table and security rules already applied to the project; keep it for reference.
