/// Interface derived from the project mainnet source for `hoglet_intents_core::hook_registry`.
/// Signatures only; all function bodies abort. Not original upstream source.
module hoglet_intents_core::hook_registry {

    struct TokenRoute has copy, drop, store {
        vault_kind: u8,
        vault_address: address,
        tier: u8,
        enabled: bool,
        order_rails_enabled: bool,
    }

    struct HookRegistry has key {
        routes: supra_framework::table::Table<address, TokenRoute>,
        tokens: vector<address>,
    }

    struct TokenRegistered has drop, store {
        token: address,
        vault_kind: u8,
        vault_address: address,
        tier: u8,
        use_user_stores: bool,
    }

    struct TokenEnabledUpdated has drop, store {
        token: address,
        enabled: bool,
    }

    struct TokenFlashConfigUpdated has drop, store {
        token: address,
        flash_enabled: bool,
        max_flash_loan: u64,
    }

    struct HookFlashLoanFeeUpdated has drop, store {
        fee_bps: u64,
    }

    struct TokenOrderRailsUpdated has drop, store {
        token: address,
        enabled: bool,
    }

    public fun tier_vanilla(): u8 {
        abort 0
    }

    public fun tier_hook_standard(): u8 {
        abort 0
    }

    public fun tier_hook_restricted(): u8 {
        abort 0
    }

    public fun vault_kind_core(): u8 {
        abort 0
    }

    public fun vault_kind_hook(): u8 {
        abort 0
    }

    public fun profile_unknown(): u8 {
        abort 0
    }

    public fun profile_vanilla(): u8 {
        abort 0
    }

    public fun profile_deposit_only(): u8 {
        abort 0
    }

    public fun profile_withdraw_only(): u8 {
        abort 0
    }

    public fun profile_deposit_and_withdraw(): u8 {
        abort 0
    }

    public fun profile_derived_only(): u8 {
        abort 0
    }

    public entry fun register_vanilla_token(admin: &signer, token: address) {
        abort 0
    }

    public entry fun register_hook_token(admin: &signer, token: address, tier: u8, flash_enabled: bool, max_flash_loan: u64, use_user_stores: bool) {
        abort 0
    }

    public entry fun set_token_enabled(admin: &signer, token: address, enabled: bool) {
        abort 0
    }

    public entry fun set_token_flash_config(admin: &signer, token: address, flash_enabled: bool, max_flash_loan: u64) {
        abort 0
    }

    public entry fun set_token_order_rails_enabled(admin: &signer, token: address, enabled: bool) {
        abort 0
    }

    public entry fun set_flash_loan_fee_bps(admin: &signer, fee_bps: u64) {
        abort 0
    }

    #[view]
    public fun admin(): address {
        abort 0
    }

    #[view]
    public fun route_of(token: address): TokenRoute {
        abort 0
    }

    public fun assert_route_enabled(token: address): TokenRoute {
        abort 0
    }

    public fun route_vault_kind(route: &TokenRoute): u8 {
        abort 0
    }

    public fun route_vault_address(route: &TokenRoute): address {
        abort 0
    }

    public fun route_tier(route: &TokenRoute): u8 {
        abort 0
    }

    public fun route_order_rails_enabled(route: &TokenRoute): bool {
        abort 0
    }

    #[view]
    public fun token_flash_config(token: address): (bool, u64) {
        abort 0
    }

    #[view]
    public fun is_token_registered(token: address): bool {
        abort 0
    }

    #[view]
    public fun is_token_enabled(token: address): bool {
        abort 0
    }

    #[view]
    public fun vault_for_token(token: address): address {
        abort 0
    }

    #[view]
    public fun uses_user_stores(token: address): bool {
        abort 0
    }

    #[view]
    public fun order_rails_enabled(token: address): bool {
        abort 0
    }

    public fun assert_order_rails_enabled(token: address) {
        abort 0
    }

    #[view]
    public fun token_count(): u64 {
        abort 0
    }

    #[view]
    public fun token_at(index: u64): address {
        abort 0
    }

    #[view]
    public fun get_flash_loan_fee_bps(): u64 {
        abort 0
    }

    #[view]
    public fun classify_token(owner: address, token: address): u8 {
        abort 0
    }

}
