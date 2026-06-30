# Program Upgrades & Authority Management

## When to Use
User wants to upgrade an existing program, change upgrade authority, or manage buffer accounts.

## Upgrade Flow
1. **Pre-check**
   - Confirm current upgrade authority controls the keypair.
   - Check current program size vs new binary size.
   - Recommend `solana program extend` if needed.

2. **Buffer method (recommended for safety)**
   - Create buffer: `solana program write-buffer target/deploy/<name>.so`
   - Verify buffer: `solana program show <BUFFER_ID>`
   - Upgrade: `solana program deploy --program-id <PROGRAM_ID> --buffer <BUFFER_ID>`
   - Close buffer after success (saves rent).

3. **Direct upgrade**
   - Simpler but less safe for large changes.
   - `solana program deploy target/deploy/<name>.so --program-id <PROGRAM_ID>`

4. **Authority transfer**
   - After successful upgrade, offer to transfer authority to multisig or new wallet.
   - Command: `solana program set-upgrade-authority <PROGRAM_ID> --new-upgrade-authority <NEW_KEY>`

## Best Practices (2026)
- Use multisig (Squads, Squads v4, or custom) for production programs.
- Keep upgrade authority on cold wallet or hardware for high-value programs.
- For immutable programs: set authority to None after final upgrade.
- Always simulate before mainnet.

## Size Management
- Programs are allocated with extra space by default.
- Use `solana program extend <ID> <BYTES>` to increase.
- Monitor rent-exempt minimum.

## Common Errors
- "insufficient funds for rent" → extend program first.
- Authority mismatch → wrong keypair loaded.
- Buffer too small → recreate buffer with larger size.

## After Upgrade
- Immediately regenerate clients (see verify.md).
- Update any off-chain references to new program ID if changed (rare).
- Monitor for a few hours on mainnet.
