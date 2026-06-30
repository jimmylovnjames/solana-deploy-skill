# Verification & Client Sync

## Purpose
Confirm on-chain program matches built binary, IDL is up to date, and clients are regenerated.

## Steps
1. **Program verification**
   - `solana program show <PROGRAM_ID>` — check authority, size, last deploy slot.
   - Compare on-chain data hash or use verifiable build tools if set up.
   - Explorer check: Solscan, Solana Explorer, or Helius dashboard.

2. **IDL verification**
   - Extract current IDL from program if possible, or compare local `target/idl/<name>.json` with on-chain state.
   - For Anchor: `anchor idl fetch <PROGRAM_ID> --provider.cluster mainnet`

3. **Client regeneration**
   - Anchor: `anchor build` (auto-generates clients in target/types or specified path).
   - For custom: run your codegen script.
   - Update frontend imports and types.

4. **Full-stack check**
   - Confirm frontend env vars point to correct program ID and cluster.
   - Test a read instruction and a simple write (on devnet first).

5. **Report**
   - Generate markdown summary:
     - Program ID
     - Current authority
     - Last upgrade slot
     - IDL version / hash match?
     - Client files updated?
     - Explorer links
     - Recommended next action

## Tools
- Solana CLI
- Anchor CLI
- Helius API for enhanced verification
- `solana program dump` for binary comparison if needed

## Red Flags
- IDL hash mismatch after upgrade → clients are stale.
- Upgrade authority still on hot wallet for valuable program.
- Program size close to limit.
