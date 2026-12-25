/// Interface extracted from Supra testnet ABI for `0xc555f2820d96eec426c4155352711fb9668c7cb8ec68ec053eeb337cb1decb2f::config`.
/// Signatures only; all function bodies abort. Not original upstream source.
module hoglet_intents::config {

    struct AdminProposed has drop, store {
        current_admin: address,
        pending_admin: address,
    }

    struct AdminTransferred has drop, store {
        previous_admin: address,
        new_admin: address,
    }

    struct ConfigBondUpdated has drop, store {
        bond_token: address,
        min_solver_bond: u64,
        unbond_cooldown_secs: u64,
    }

    struct ConfigFeeUpdated has drop, store {
        fee_bps: u64,
        fee_recipient: address,
    }

    struct ConfigFlashLoanUpdated has drop, store {
        enabled: bool,
        fee_bps: u64,
    }

    struct ConfigPauseUpdated has drop, store {
        paused: bool,
    }

    struct ConfigPermissionlessUpdated has drop, store {
        permissionless_solvers: bool,
    }

    struct ConfigSurplusUpdated has drop, store {
        surplus_solver_bps: u64,
    }

    struct IntentConfig has key {
        admin: address,
        pending_admin: address,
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

    struct SolverAllowedUpdated has drop, store {
        solver: address,
        allowed: bool,
    }

    public entry fun accept_admin(arg0: &signer) {
        abort 0
    }

    public fun assert_admin(arg0: &signer) {
        abort 0
    }

    public fun assert_flash_loan_enabled() {
        abort 0
    }

    public fun assert_not_paused() {
        abort 0
    }

    public fun compute_flash_loan_fee(arg0: u64): u64 {
        abort 0
    }

    public fun compute_integrator_fee(arg0: u64, arg1: u64, arg2: address): u64 {
        abort 0
    }

    public fun compute_protocol_fee(arg0: u64): (u64, address) {
        abort 0
    }

    public fun compute_solver_surplus(arg0: u64): u64 {
        abort 0
    }

    #[view]
    public fun get_bond_config(): (address, u64, u64) {
        abort 0
    }

    #[view]
    public fun get_config(): (address, address, address, u64, u64, bool, bool, vector<address>, u64, bool, address, u64, u64) {
        abort 0
    }

    #[view]
    public fun get_flash_loan_config(): (bool, u64) {
        abort 0
    }

    #[view]
    public fun is_permissionless_solvers(): bool {
        abort 0
    }

    #[view]
    public fun is_solver_allowed(arg0: address): bool {
        abort 0
    }

    public entry fun propose_admin(arg0: &signer, arg1: address) {
        abort 0
    }

    public entry fun set_bond_config(arg0: &signer, arg1: address, arg2: u64, arg3: u64) {
        abort 0
    }

    public entry fun set_fee(arg0: &signer, arg1: u64, arg2: address) {
        abort 0
    }

    public entry fun set_flash_loan_config(arg0: &signer, arg1: bool, arg2: u64) {
        abort 0
    }

    public entry fun set_paused(arg0: &signer, arg1: bool) {
        abort 0
    }

    public entry fun set_permissionless_solvers(arg0: &signer, arg1: bool) {
        abort 0
    }

    public entry fun set_solver_allowed(arg0: &signer, arg1: address, arg2: bool) {
        abort 0
    }

    public entry fun set_surplus_solver_bps(arg0: &signer, arg1: u64) {
        abort 0
    }

}
