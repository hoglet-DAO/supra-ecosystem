/// Interface derived from the project mainnet source for `hoglet_intents::config`.
/// Signatures only; all function bodies abort. Not original upstream source.
module hoglet_intents::config {

    struct IntentConfig has key {
        admin: address,
        pending_admin: address,
        pauser: address,
        fee_recipient: address,
        fee_bps: u64,
        surplus_solver_bps: u64,
        flash_loan_fee_bps: u64,
        flash_loan_enabled: bool,
        bond_token: address,
        min_solver_bond: u64,
        unbond_cooldown_secs: u64,
        paused: bool,
        permissionless_solvers: bool,
        allowed_solvers: vector<address>,
    }

    struct ConfigFeeUpdated has drop, store {
        fee_bps: u64,
        fee_recipient: address,
    }

    struct ConfigSurplusUpdated has drop, store {
        surplus_solver_bps: u64,
    }

    struct ConfigFlashLoanUpdated has drop, store {
        enabled: bool,
        fee_bps: u64,
    }

    struct ConfigBondUpdated has drop, store {
        bond_token: address,
        min_solver_bond: u64,
        unbond_cooldown_secs: u64,
    }

    struct ConfigPauseUpdated has drop, store {
        paused: bool,
    }

    struct ConfigPauserUpdated has drop, store {
        pauser: address,
    }

    struct ConfigPermissionlessUpdated has drop, store {
        permissionless_solvers: bool,
    }

    struct SolverAllowedUpdated has drop, store {
        solver: address,
        allowed: bool,
    }

    struct AdminProposed has drop, store {
        current_admin: address,
        pending_admin: address,
    }

    struct AdminTransferred has drop, store {
        previous_admin: address,
        new_admin: address,
    }

    public entry fun set_paused(caller: &signer, paused: bool) {
        abort 0
    }

    public entry fun set_pauser(admin: &signer, pauser: address) {
        abort 0
    }

    public entry fun set_fee(admin: &signer, fee_bps: u64, fee_recipient: address) {
        abort 0
    }

    public entry fun set_surplus_solver_bps(admin: &signer, surplus_solver_bps: u64) {
        abort 0
    }

    public entry fun set_flash_loan_config(admin: &signer, enabled: bool, fee_bps: u64) {
        abort 0
    }

    public entry fun set_bond_config(admin: &signer, bond_token: address, min_solver_bond: u64, unbond_cooldown_secs: u64) {
        abort 0
    }

    public entry fun set_permissionless_solvers(admin: &signer, permissionless: bool) {
        abort 0
    }

    public entry fun set_solver_allowed(admin: &signer, solver: address, allowed: bool) {
        abort 0
    }

    public entry fun propose_admin(admin: &signer, new_admin: address) {
        abort 0
    }

    public entry fun accept_admin(new_admin: &signer) {
        abort 0
    }

    public fun assert_not_paused() {
        abort 0
    }

    public fun assert_admin(caller: &signer) {
        abort 0
    }

    public fun assert_flash_loan_enabled() {
        abort 0
    }

    public fun compute_flash_loan_fee(principal: u64): u64 {
        abort 0
    }

    public fun compute_protocol_fee(gross_out: u64): (u64, address) {
        abort 0
    }

    public fun compute_integrator_fee(gross_out: u64, integrator_fee_bps: u64, integrator_recipient: address): u64 {
        abort 0
    }

    public fun compute_solver_surplus(surplus: u64): u64 {
        abort 0
    }

    #[view]
    public fun get_config(): ( address, address, address, u64, u64, bool, bool, vector<address>, u64, bool, address, u64, u64 ) {
        abort 0
    }

    #[view]
    public fun admin_address(): address {
        abort 0
    }

    #[view]
    public fun pauser_address(): address {
        abort 0
    }

    #[view]
    public fun is_solver_whitelisted(solver: address): bool {
        abort 0
    }

    #[view]
    public fun is_solver_allowed(solver: address): bool {
        abort 0
    }

    #[view]
    public fun get_flash_loan_config(): (bool, u64) {
        abort 0
    }

    #[view]
    public fun get_bond_config(): (address, u64, u64) {
        abort 0
    }

    #[view]
    public fun is_permissionless_solvers(): bool {
        abort 0
    }

}
