/// Interface derived from the project mainnet source for `hoglet_intents::solver_registry`.
/// Signatures only; all function bodies abort. Not original upstream source.
module hoglet_intents::solver_registry {

    struct BondRecord has drop, store {
        token: address,
        amount: u64,
        unlock_at: u64, // 0 = active; > 0 = unbond requested, disabled for new leases,
    }

    struct BondRegistry has key {
        vault_addr: address,
        extend_ref: supra_framework::object::ExtendRef,
        bonds: supra_framework::table::Table<address, BondRecord>,
    }

    public entry fun deposit_bond(solver: &signer, amount: u64) {
        abort 0
    }

    public entry fun request_unbond(solver: &signer) {
        abort 0
    }

    public entry fun complete_unbond(solver: &signer) {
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
