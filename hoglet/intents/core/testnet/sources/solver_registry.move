/// Interface extracted from Supra testnet ABI for `0xc555f2820d96eec426c4155352711fb9668c7cb8ec68ec053eeb337cb1decb2f::solver_registry`.
/// Signatures only; all function bodies abort. Not original upstream source.
module hoglet_intents::solver_registry {

    struct BondRecord has drop, store {
        token: address,
        amount: u64,
        unlock_at: u64,
    }

    struct BondRegistry has key {
        vault_addr: address,
        extend_ref: supra_framework::object::ExtendRef,
        bonds: supra_framework::table::Table<address, hoglet_intents::solver_registry::BondRecord>,
    }

    public fun assert_solver_active(arg0: address) {
        abort 0
    }

    public entry fun complete_unbond(arg0: &signer) {
        abort 0
    }

    public entry fun deposit_bond(arg0: &signer, arg1: u64) {
        abort 0
    }

    #[view]
    public fun get_solver_bond(arg0: address): (address, u64, u64) {
        abort 0
    }

    #[view]
    public fun is_solver_active(arg0: address): bool {
        abort 0
    }

    public entry fun request_unbond(arg0: &signer) {
        abort 0
    }

}
