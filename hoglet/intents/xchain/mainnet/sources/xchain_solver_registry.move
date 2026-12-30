/// Interface derived from the project mainnet source for `hoglet_intents_xchain::xchain_solver_registry`.
/// Signatures only; all function bodies abort. Not original upstream source.
module hoglet_intents_xchain::xchain_solver_registry {

    struct SolverInfo has copy, drop, store {
        evm_solver: address,
        allowlisted: bool,
        blocked: bool,
    }

    struct BondRecord has copy, drop, store {
        token: address,
        amount: u64,
        unlock_at: u64,
    }

    struct SolverRegistry has key {
        solvers: supra_framework::table::Table<address, SolverInfo>,
        bonds: supra_framework::table::Table<address, BondRecord>,
        bond_vault_addr: address,
        bond_vault_cap: supra_framework::account::SignerCapability,
        bond_token: address,
        min_solver_bond: u64,
        lease_slash_amount: u64,
        unbond_cooldown_secs: u64,
        permissionless_solvers: bool,
        slash_credits: supra_framework::table::Table<address, u64>,
        slash_credit_recipients: vector<address>,
        active_leases: supra_framework::table::Table<address, u64>,
        total_bonded: u64,
        total_slash_credits: u64,
    }

    struct SolverUpdated has drop, store {
        solver: address,
        evm_solver: address,
        active: bool,
    }

    struct SolverBlockedUpdated has drop, store {
        solver: address,
        blocked: bool,
    }

    struct BondConfigUpdated has drop, store {
        bond_token: address,
        min_solver_bond: u64,
        lease_slash_amount: u64,
        unbond_cooldown_secs: u64,
    }

    struct PermissionlessUpdated has drop, store {
        permissionless: bool,
    }

    struct SolverBondDeposited has drop, store {
        solver: address,
        token: address,
        amount: u64,
        total_bond: u64,
    }

    struct SolverBondUnbondRequested has drop, store {
        solver: address,
        amount: u64,
        unlock_at: u64,
    }

    struct SolverBondUnbondCompleted has drop, store {
        solver: address,
        token: address,
        amount: u64,
    }

    struct XChainSolverSlashed has drop, store {
        solver: address,
        token: address,
        amount: u64,
        recipient: address,
    }

    struct XChainSlashCreditsCollected has drop, store {
        recipient: address,
        token: address,
        amount: u64,
    }

    public entry fun set_solver(admin: &signer, solver: address, evm_solver: address, active: bool) {
        abort 0
    }

    public entry fun set_solver_blocked(admin: &signer, solver: address, blocked: bool) {
        abort 0
    }

    public entry fun set_permissionless_solvers(admin: &signer, permissionless: bool) {
        abort 0
    }

    public entry fun set_bond_config(admin: &signer, bond_token: address, min_solver_bond: u64, lease_slash_amount: u64, unbond_cooldown_secs: u64) {
        abort 0
    }

    public entry fun register_solver(solver: &signer, evm_solver: address) {
        abort 0
    }

    public entry fun deposit_bond(solver: &signer, amount: u64) {
        abort 0
    }

    public entry fun request_bond_unbond(solver: &signer) {
        abort 0
    }

    public entry fun complete_bond_unbond(solver: &signer) {
        abort 0
    }

    public entry fun collect_slash_credits() {
        abort 0
    }

    public(friend) fun on_lease_opened(solver: address) {
        abort 0
    }

    public(friend) fun on_lease_closed(solver: address) {
        abort 0
    }

    public(friend) fun slash_expired_lease(solver: address): u64 {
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

    #[view]
    public fun is_solver_blocked(solver: address): bool {
        abort 0
    }

    #[view]
    public fun is_solver_allowlisted(solver: address): bool {
        abort 0
    }

    #[view]
    public fun permissionless_solvers_enabled(): bool {
        abort 0
    }

    #[view]
    public fun bond_config(): (address, u64, u64, u64) {
        abort 0
    }

    #[view]
    public fun get_bond(solver: address): (address, u64, u64, u64) {
        abort 0
    }

    #[view]
    public fun slash_credit_of(recipient: address): u64 {
        abort 0
    }

    #[view]
    public fun total_bonded(): u64 {
        abort 0
    }

    #[view]
    public fun total_slash_credits(): u64 {
        abort 0
    }

    #[view]
    public fun bond_vault_balance(): u64 {
        abort 0
    }

    public fun assert_solver_active(solver: address) {
        abort 0
    }

}
