/// Interface extracted from Supra mainnet ABI for `0xd6a0e979c0a05fadc1e545e0a445beb4de2dd33405f985948e0ea4a2abd89885::pool`.
/// Signatures only; all function bodies abort. Not original upstream source.
module hoglet_core::pool {

    friend hoglet_core::hoglet_core;
    friend hoglet_core::migration;

    struct Pool has key {
        token_address: address,
        quote_metadata: address,
        initial_virtual_token_supply: u128,
        initial_virtual_quote_reserves: u128,
        target_threshold: u64,
        min_trade_amount: u64,
        raising_percent: u64,
        is_completed: bool,
        is_migrated_to_dex: bool,
        dev: address,
        migration_snapshot_v_token_reserves: u128,
        migration_snapshot_v_quote_reserves: u128,
        quote_store: supra_framework::object::Object<supra_framework::fungible_asset::FungibleStore>,
        quote_balance_internal: u64,
        pool_extend_ref: supra_framework::object::ExtendRef,
        is_meme: bool,
        quote_tax_aware: bool,
        buffer_iasset: supra_framework::option::Option<address>,
    }

    public(friend) fun create_pool(arg0: &signer, arg1: address, arg2: address, arg3: bool, arg4: u128, arg5: u128, arg6: u64, arg7: u64, arg8: u64, arg9: address, arg10: bool, arg11: supra_framework::option::Option<address>): (address) {
        abort 0
    }

    public(friend) fun deposit_quote(arg0: address, arg1: supra_framework::fungible_asset::FungibleAsset) {
        abort 0
    }

    public(friend) fun extract_all_quote(arg0: address): (supra_framework::fungible_asset::FungibleAsset) {
        abort 0
    }

    public(friend) fun extract_quote(arg0: address, arg1: u64): (supra_framework::fungible_asset::FungibleAsset) {
        abort 0
    }

    public fun get_buffer_iasset(arg0: address): (supra_framework::option::Option<address>) {
        abort 0
    }

    public fun get_dev_address(arg0: address): (address) {
        abort 0
    }

    public fun get_initial_reserves(arg0: address): (u128, u128) {
        abort 0
    }

    public fun get_initial_virtual_pools(arg0: address): (u128, u128) {
        abort 0
    }

    public fun get_min_trade_amount(arg0: address): (u64) {
        abort 0
    }

    public fun get_pool_address(arg0: address, arg1: address): (address) {
        abort 0
    }

    public fun get_quote_balance(arg0: address): (u64) {
        abort 0
    }

    public fun get_quote_metadata(arg0: address): (address) {
        abort 0
    }

    public fun get_quote_store_address(arg0: address): (address) {
        abort 0
    }

    public fun get_raising_percent(arg0: address): (u64) {
        abort 0
    }

    public fun get_reserves(arg0: address): (u128, u128) {
        abort 0
    }

    public fun get_snapshots(arg0: address): (u128, u128) {
        abort 0
    }

    public fun get_target_threshold(arg0: address): (u64) {
        abort 0
    }

    public fun has_pool(arg0: address): (bool) {
        abort 0
    }

    public fun is_completed(arg0: address): (bool) {
        abort 0
    }

    public fun is_meme(arg0: address): (bool) {
        abort 0
    }

    public fun is_migrated(arg0: address): (bool) {
        abort 0
    }

    public fun pool_exists(arg0: address): (bool) {
        abort 0
    }

    public(friend) fun set_completed(arg0: address, arg1: u128, arg2: u128) {
        abort 0
    }

    public(friend) fun set_migrated(arg0: address) {
        abort 0
    }

}
