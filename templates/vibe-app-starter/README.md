# Vibe App Starter

Placeholder cho starter Next.js + Cloudflare Workers.

`team-vibe` sẽ generate code thật vào `build/` của project. Folder này chỉ giữ chuẩn khi cần custom starter sau.

**Default stack:**
- Next.js (App Router)
- Cloudflare Workers via `@opennextjs/cloudflare`
- shadcn/ui + Tailwind
- TypeScript

**Setup quick (manual):**
```bash
pnpm dlx create-next-app@latest --ts --tailwind --app
pnpm add @opennextjs/cloudflare
```

Khi cần starter mature, maintainer sẽ thay README này bằng template thực.
