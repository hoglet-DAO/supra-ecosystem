/// Interface derived from the project testnet source for `hoglet_intents_xchain::xchain_solver_registry`.
/// Signatures only; all function bodies abort. Not original upstream source.
module hoglet_intents_xchain::xchain_solver_registry {

    struct SolverInfo has copy, drop, store {
        evm_solver: address,
        active: bool,
    }

    struct SolverRegistry has key {
        solvers: supra_framework::table::Table<address, SolverInfo>,
    }

    struct SolverUpdated has drop, store {
        solver: address,
        evm_solver: address,
        active: bool,
    }

    public entry fun set_solver(admin: &signer, solver: address, evm_solver: address, active: bool) {
        abort 0
    }

    #[view]
    public fun is_solver_active(solver: address): bool {
        abort 0
    }

    #[view]
    public fun evm_solver_of(solver: address): address {
        abort 0
    }

    public fun assert_solver_active(solver: address) {
        abort 0
    }

}
