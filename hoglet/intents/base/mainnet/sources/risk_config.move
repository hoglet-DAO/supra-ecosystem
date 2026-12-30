/// Interface derived from the project mainnet source for `hoglet_intents::risk_config`.
/// Signatures only; all function bodies abort. Not original upstream source.
module hoglet_intents::risk_config {

    struct SolverLeaseLimits has copy, drop, store {
        max_active_leases: u64,
        max_opens_per_window: u64,
        window_secs: u64,
    }

    struct LeaseWindow has copy, drop, store {
        window_start: u64,
        opens: u64,
    }

    struct RiskConfig has key {
        token_lock_caps: supra_framework::table::Table<address, u64>,
        token_flash_caps: supra_framework::table::Table<address, u64>,
        default_max_active_leases: u64,
        default_max_opens_per_window: u64,
        default_window_secs: u64,
        solver_limits: supra_framework::table::Table<address, SolverLeaseLimits>,
        solver_windows: supra_framework::table::Table<address, LeaseWindow>,
        token_lock_usd_caps: supra_framework::table::Table<address, u256>,
        token_flash_usd_caps: supra_framework::table::Table<address, u256>,
        global_lock_usd_cap: u256,
        tracked_locked_tokens: vector<address>,
        locked_amounts: supra_framework::table::Table<address, u64>,
    }

    struct TokenLockCapUpdated has drop, store {
        token: address, cap: u64,
    }

    struct TokenFlashCapUpdated has drop, store {
        token: address, cap: u64,
    }

    struct LeaseRiskDefaultsUpdated has drop, store {
        max_active_leases: u64,
        max_opens_per_window: u64,
        window_secs: u64,
    }

    struct SolverLeaseLimitsUpdated has drop, store {
        solver: address,
        max_active_leases: u64,
        max_opens_per_window: u64,
        window_secs: u64,
    }

    struct SolverLeaseLimitsCleared has drop, store {
        solver: address,
    }

    struct TokenLockUsdCapUpdated has drop, store {
        token: address, cap_1e8: u256,
    }

    struct TokenFlashUsdCapUpdated has drop, store {
        token: address, cap_1e8: u256,
    }

    struct GlobalLockUsdCapUpdated has drop, store {
        cap_1e8: u256,
    }

    public entry fun set_token_lock_cap(admin: &signer, token: address, cap: u64) {
        abort 0
    }

    public entry fun set_token_flash_cap(admin: &signer, token: address, cap: u64) {
        abort 0
    }

    public entry fun set_lease_risk_defaults(admin: &signer, max_active_leases: u64, max_opens_per_window: u64, window_secs: u64) {
        abort 0
    }

    public entry fun set_solver_lease_limits(admin: &signer, solver: address, max_active_leases: u64, max_opens_per_window: u64, window_secs: u64) {
        abort 0
    }

    public entry fun clear_solver_lease_limits(admin: &signer, solver: address) {
        abort 0
    }

    public entry fun set_token_lock_usd_cap(admin: &signer, token: address, cap_1e8: u256) {
        abort 0
    }

    public entry fun set_token_flash_usd_cap(admin: &signer, token: address, cap_1e8: u256) {
        abort 0
    }

    public entry fun set_global_lock_usd_cap(admin: &signer, cap_1e8: u256) {
        abort 0
    }

    #[view]
    public fun token_lock_cap(token: address): u64 {
        abort 0
    }

    #[view]
    public fun token_flash_cap(token: address): u64 {
        abort 0
    }

    #[view]
    public fun token_lock_usd_cap(token: address): u256 {
        abort 0
    }

    #[view]
    public fun token_flash_usd_cap(token: address): u256 {
        abort 0
    }

    #[view]
    public fun global_lock_usd_cap(): u256 {
        abort 0
    }

    #[view]
    public fun locked_amount(token: address): u64 {
        abort 0
    }

    public fun global_locked_usd_1e8(): u256 {
        abort 0
    }

    #[view]
    public fun lease_risk_defaults(): (u64, u64, u64) {
        abort 0
    }

    #[view]
    public fun has_solver_lease_limits(solver: address): bool {
        abort 0
    }

    #[view]
    public fun effective_lease_limits(solver: address): (u64, u64, u64) {
        abort 0
    }

    #[view]
    public fun lease_window_of(solver: address): (u64, u64) {
        abort 0
    }

    public fun assert_token_lock_cap(token: address, current_locked: u64, amount: u64) {
        abort 0
    }

    public fun assert_flash_cap(token: address, amount: u64) {
        abort 0
    }

    public fun on_lock(token: address, amount: u64) {
        abort 0
    }

    public fun on_unlock(token: address, amount: u64) {
        abort 0
    }

    public fun record_lease_opened(solver: address, current_active_leases: u64) {
        abort 0
    }

}
