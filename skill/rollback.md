# Rollback & Recovery

## When Needed
Failed upgrade, bad authority transfer, or need to revert to previous program version.

## Rollback Options (in order of preference)
1. **Buffer rollback** (if you kept the previous buffer or binary)
   - Redeploy previous .so using the same buffer method.

2. **Re-deploy previous build**
   - Keep previous build artifacts in git or CI.
   - Run the deploy command with the old binary.

3. **Authority recovery**
   - If authority was transferred incorrectly, use any remaining authority keys or multisig to set it back.
   - Worst case: redeploy to a new program ID (breaking change for all clients).

4. **Emergency pause pattern** (if your program supports it)
   - Many programs have a global pause flag controlled by authority.
   - Activate pause via instruction instead of full rollback.

## Prevention (better than cure)
- Always use buffer + staged upgrade.
- Test thoroughly on devnet / testnet.
- Keep previous build artifacts + git tags for every mainnet deploy.
- Use multisig for authority from day one.

## Post-rollback actions
- Verify the old version is live.
- Regenerate clients pointing to the rolled-back program.
- Communicate clearly to users / frontends.
- Investigate root cause before next attempt.

## Commands
- Re-run previous `solana program deploy` command with old binary.
- `solana program set-upgrade-authority <ID> --new-upgrade-authority <OLD_AUTHORITY>`

Always simulate and get explicit user confirmation before any rollback on mainnet.