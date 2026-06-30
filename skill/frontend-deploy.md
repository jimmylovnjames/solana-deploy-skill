# Frontend Deployment (Next.js, React, etc.)

## Scope
Deploys Solana frontends (Next.js App Router recommended) to Vercel, Cloudflare Pages, or static hosting while keeping on-chain program references in sync.

## Flow
1. **Pre-deploy checks**
   - Confirm program IDs in env or config match deployed on-chain versions.
   - Check for IDL updates needed (run codegen if program upgraded).
   - Validate wallet adapter and RPC endpoints.

2. **Build**
   - `npm run build` or `next build`.
   - Ensure environment variables for mainnet vs devnet are correct.
   - Use `.env.production` or Vercel env sync.

3. **Deploy**
   - **Vercel**: `vercel --prod` or via dashboard. Link project if first time.
   - **Cloudflare Pages**: `wrangler pages deploy dist` or Git integration.
   - Set custom domain and HTTPS.

4. **Post-deploy verification**
   - Visit deployed URL.
   - Test wallet connection on target cluster.
   - Verify transaction simulation works.
   - Check console for RPC or program ID errors.

## Sync with On-chain**
- After any program deploy/upgrade, update frontend env with new program ID and re-deploy frontend.
- Use this skill's verify step to confirm IDL/client match.

## Commands
- `vercel deploy --prod`
- `npm run build && npm run start` (local test)
- Update env: edit .env.local or Vercel dashboard

## Tips for Solana Frontends
- Use @solana/kit or @solana/web3.js v2 where possible.
- Implement proper cluster switching.
- Add loading states for RPC calls.
- Use Helius or QuickNode for reliable mainnet RPC.
