# MurMax® Rideshare – Stack-Ready Starter

**Chosen stack**
- App: **Next.js on Vercel**
- Jobs: **Cloudflare Workers (Cron)**; **Upstash Redis** for simple queues/rate limits
- DB: **Supabase** (or **Neon** as a swap)

## 1) Local Dev
```bash
npm install
npm run dev
# http://localhost:3000
```

## 2) Environment
Copy `.env.example` → `.env.local` and fill values:
- `NEXT_PUBLIC_SUPABASE_URL`, `NEXT_PUBLIC_SUPABASE_ANON_KEY`
- `UPSTASH_REDIS_REST_URL`, `UPSTASH_REDIS_REST_TOKEN` (optional but recommended)
- `APP_BASE_URL` for Worker to call your deployed app

## 3) Deploy to Vercel
- Import repo
- **Root Directory** = this folder (contains `package.json`)
- Leave `Build Command` default; no Output dir
- Add the env vars above in Vercel → Settings → Environment Variables

### Scheduled job on Vercel
`vercel.json` includes a daily cron:
```json
{
  "crons": [{ "path": "/api/cron/nightly", "schedule": "0 5 * * *" }]
}
```
The handler lives at `app/api/cron/nightly/route.ts` (POST).

## 4) Supabase (DB)
- Create a project → copy URL & keys
- Run `supabase.schema.sql` in the SQL editor to create initial tables (`profiles`, `loads`, `bids`).

## 5) Cloudflare Worker (Cron)
- Go to `worker/` folder, then:
```bash
npm create cloudflare@latest .  # or use existing global wrangler
# ensure wrangler is installed
npx wrangler deploy
```
- Update `APP_BASE_URL` in `wrangler.toml` to your Vercel URL.
- The Worker will POST to `/api/cron/nightly` at 05:00 UTC daily.

## 6) Upstash Redis (optional but useful)
- Create a Redis DB in Upstash, copy REST URL & TOKEN
- Add to env; rate limiting is wired via `lib/rateLimit.ts` and used by `/api/onboard`

---

© 2025 MurMax Express®. All rights reserved.
