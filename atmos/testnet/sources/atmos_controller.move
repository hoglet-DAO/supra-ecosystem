/// Interface extracted from Supra testnet ABI for `0x1dea3f2de13090f2c46a22bedb9cc06f5c2487b583039851ffe8012b0fff246c::atmos_controller`.
/// Signatures only; all function bodies abort.
module atmos::atmos_controller {

    struct ControllerConfig has key {
        acl: atmos::acl_controller::ACL,
        is_paused_global: bool,
        is_paused_pools: bool,
        is_paused_pump: bool,
        is_paused_agg: bool,
        is_paused_profile: bool,
        is_paused_fee: bool,
    }

    struct OperationsToggleEvent has drop, store {
        scope: std::string::String,
        is_paused: bool,
    }

    #[view]
    public fun get_agg_admin_role_id(): u8 {
        abort 0
    }

    #[view]
    public fun get_agg_resource_account_role_id(): u8 {
        abort 0
    }

    #[view]
    public fun get_dex_admin_role_id(): u8 {
        abort 0
    }

    #[view]
    public fun get_dex_resource_account_role_id(): u8 {
        abort 0
    }

    #[view]
    public fun get_fee_admin_role_id(): u8 {
        abort 0
    }

    #[view]
    public fun get_profile_admin_role_id(): u8 {
        abort 0
    }

    #[view]
    public fun get_profile_resource_account_role_id(): u8 {
        abort 0
    }

    #[view]
    public fun get_pump_admin_role_id(): u8 {
        abort 0
    }

    #[view]
    public fun get_super_admin_role_id(): u8 {
        abort 0
    }

    #[view]
    public fun has_role(
        arg0: address,
        arg1: u8
    ): bool {
        abort 0
    }

    #[view]
    public fun is_paused_agg(): bool {
        abort 0
    }

    #[view]
    public fun is_paused_fee(): bool {
        abort 0
    }

    #[view]
    public fun is_paused_global(): bool {
        abort 0
    }

    #[view]
    public fun is_paused_pools(): bool {
        abort 0
    }

    #[view]
    public fun is_paused_profile(): bool {
        abort 0
    }

    #[view]
    public fun is_paused_pump(): bool {
        abort 0
    }

    public entry fun remove_role(
        arg0: &signer,
        arg1: address,
        arg2: u8
    ) {
        abort 0
    }

    public entry fun set_role(
        arg0: &signer,
        arg1: address,
        arg2: u8
    ) {
        abort 0
    }

    public entry fun toggle_agg_operations(
        arg0: &signer
    ) {
        abort 0
    }

    public entry fun toggle_fee_operations(
        arg0: &signer
    ) {
        abort 0
    }

    public entry fun toggle_global_operations(
        arg0: &signer
    ) {
        abort 0
    }

    public entry fun toggle_pool_operations(
        arg0: &signer
    ) {
        abort 0
    }

    public entry fun toggle_profile_operations(
        arg0: &signer
    ) {
        abort 0
    }

    public entry fun toggle_pump_operations(
        arg0: &signer
    ) {
        abort 0
    }

    public fun validate_swap_fee(
        arg0: u64
    ): bool {
        abort 0
    }

}
