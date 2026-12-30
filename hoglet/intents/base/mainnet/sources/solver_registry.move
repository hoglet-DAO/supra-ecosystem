/// Interface derived from the project mainnet source for `hoglet_intents::solver_registry`.
/// Signatures only; all function bodies abort. Not original upstream source.
module hoglet_intents::solver_registry {

    struct BondRecord has drop, store {
        token: address,
        amount: u64,
        unlock_at: u64, // 0 = active; > 0 = unbond requested, disabled for new leases,
        pending_slashes: u64,
    }

    struct PendingSlash has store {
        solver: address,
        recipient: address,
        amount: u64,
        reason_hash: vector<u8>,
        execute_after: u64,
    }

    struct BondRegistry has key {
        vault_addr: address,
        extend_ref: supra_framework::object::ExtendRef,
        bonds: supra_framework::table::Table<address, BondRecord>,
        slasher: address,
        slash_dispute_window_secs: u64,
        pending_slashes: supra_framework::table::Table<u64, PendingSlash>,
        next_slash_id: u64,
    }

    struct SlasherUpdated has drop, store {
        slasher: address,
    }

    struct SlashDisputeWindowUpdated has drop, store {
        window_secs: u64,
    }

    struct SolverSlashProposed has drop, store {
        slash_id: u64,
        solver: address,
        amount: u64,
        recipient: address,
        reason_hash: vector<u8>,
        execute_after: u64,
    }

    struct SolverSlashCancelled has drop, store {
        slash_id: u64,
        solver: address,
        amount: u64,
    }

    struct SolverSlashExecuted has drop, store {
        slash_id: u64,
        solver: address,
        amount: u64,
        recipient: address,
    }

    public entry fun deposit_bond(solver: &signer, amount: u64) {
        abort 0
    }

    public entry fun set_slasher(admin: &signer, slasher: address) {
        abort 0
    }

    public entry fun set_slash_dispute_window(admin: &signer, window_secs: u64) {
        abort 0
    }

    public entry fun propose_slash(slasher: &signer, solver: address, amount: u64, recipient: address, reason_hash: vector<u8>) {
        abort 0
    }

    public entry fun cancel_slash(admin: &signer, slash_id: u64) {
        abort 0
    }

    public entry fun execute_slash(slash_id: u64) {
        abort 0
    }

    public entry fun request_unbond(solver: &signer) {
        abort 0
    }

    public entry fun complete_unbond(solver: &signer) {
        abort 0
    }

    #[view]
    public fun slasher(): address {
        abort 0
    }

    #[view]
    public fun slash_dispute_window_secs(): u64 {
        abort 0
    }

    #[view]
    public fun get_pending_slash(slash_id: u64): (address, address, u64, vector<u8>, u64) {
        abort 0
    }

    #[view]
    public fun pending_slash_count(solver: address): u64 {
        abort 0
    }

    public fun assert_solver_active(solver: address) {
        abort 0
    }

    #[view]
    public fun is_solver_active(solver: address): bool {
        abort 0
    }

    #[view]
    public fun get_solver_bond(solver: address): (address, u64, u64) {
        abort 0
    }

}
