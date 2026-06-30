# Solana Deploy Skill

Routes deployment and upgrade tasks to focused, token-efficient files.

## When to Load
- User asks about deploy, upgrade, stage, verify, rollback, or post-deploy health for Solana programs or frontends.
- Mentions Anchor, Pinocchio, program ID, upgrade authority, buffer, IDL, client generation, or frontend deploy.

## Routing Rules (progressive loading)
1. **Core deployment planning** → program-deploy.md (always load first for any deploy query)
2. **Upgrades & authority** → upgrade.md (if "upgrade", "authority", "buffer", "extend")
3. **Frontend / full-stack deploy** → frontend-deploy.md (if "frontend", "Next.js", "Vercel", "Cloudflare")
4. **Verification & on-chain check** → verify.md (if "verify", "explorer", "IDL match", "build verification")
5. **Rollback & recovery** → rollback.md (if "rollback", "revert", "previous version", "failed deploy")

Load only the needed file(s). Never dump everything.

## Key Principles (always active)
- Prefer simulation before any on-chain action.
- Use upgrade authority best practices (multisig or cold wallet preferred).
- Check program size and rent before upgrade.
- Regenerate clients after successful deploy/upgrade.
- Generate clear reports with links to explorers.
- Support both Anchor and native/Pinocchio flows.
- Default to devnet for testing; require explicit mainnet confirmation.

## 2026 Stack References
- Anchor 0.30+ / latest stable
- Pinocchio for high-perf programs
- Solana CLI + Kit
- Helius for verification and webhooks
- Verifiable builds where possible

This skill extends core solana-dev-skill patterns. Delegate program logic and basic testing to core skill.