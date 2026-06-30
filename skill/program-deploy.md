# Program Deployment (Anchor & Pinocchio)

## Goal
Safe initial deploy or upgrade of a Solana program with proper planning, simulation, and verification.

## Steps (agent must follow sequentially)
1. **Analyze current state**
   - Check if program ID exists on target cluster.
   - Get current upgrade authority and program size.
   - Read Anchor.toml or Cargo.toml for program name and ID.

2. **Plan deployment**
   - Decide: initial deploy vs upgrade.
   - For upgrades: recommend buffer account or direct upgrade.
   - Check program size vs current allocation. Use `solana program extend` if needed.
   - Plan upgrade authority (keep, transfer to multisig, or new key).

3. **Build**
   - Run `anchor build` or `cargo build-sbf` (release mode).
   - For verifiable builds: use recommended AVM / Docker flow if required.

4. **Simulate**
   - Use `solana program deploy --dry-run` or equivalent simulation.
   - Check compute units, fees, and potential failures.

5. **Execute (with confirmation)**
   - For initial: `solana program deploy target/deploy/<name>.so --program-id <id>`
   - For upgrade: `solana program deploy target/deploy/<name>.so --program-id <existing-id> --buffer <buffer>`
   - Or use upgrade instruction if custom.

6. **Post-deploy**
   - Verify program on explorer (Solscan / Solana Explorer / Helius).
   - Confirm new authority if transferred.
   - Trigger client regeneration (see verify.md).

## Common Pitfalls to Avoid
- Insufficient rent for larger program → extend first.
- Wrong upgrade authority keypair.
- Deploying to wrong cluster (always confirm `solana config get`).
- Forgetting to update declare_id! after keypair change.

## Commands to Suggest
- `solana program show <PROGRAM_ID>`
- `solana program deploy ...`
- `solana program extend <PROGRAM_ID> <ADDITIONAL_BYTES>`
- `anchor build && anchor deploy`

## Output Format
Always end with:
- Summary of actions taken
- Explorer links
- Next recommended step (e.g. "Run client codegen now")
- Any warnings