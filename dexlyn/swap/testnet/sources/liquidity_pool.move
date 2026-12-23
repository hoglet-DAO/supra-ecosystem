/// Interface extracted from Supra testnet ABI for `0x4496a672452b0bf5eff5e1616ebfaf7695e14b02a12ed211dd4f28ac38a5d54c::liquidity_pool`.
/// Signatures only; all function bodies abort.
module dexlyn_swap::liquidity_pool {

    struct AdminObjectController has key {
        transfer_ref: supra_framework::object::TransferRef,
        extend_ref: supra_framework::object::ExtendRef,
    }

    struct LPObjectController has store {
        transfer_ref: supra_framework::object::TransferRef,
        extend_ref: supra_framework::object::ExtendRef,
    }

    struct LiquidityAddedEvent has drop, store {
        pair_x: std::string::String,
        pair_y: std::string::String,
        curve: std::string::String,
        added_x_val: u64,
        added_y_val: u64,
        lp_tokens_received: u64,
        timestamp: u64,
        reserve_x: u64,
        reserve_y: u64,
    }

    struct LiquidityPool<phantom T0, phantom T1, phantom T2> has key {
        coin_x_reserve: supra_framework::coin::Coin<T0>,
        coin_y_reserve: supra_framework::coin::Coin<T1>,
        last_block_timestamp: u64,
        last_price_x_cumulative: u128,
        last_price_y_cumulative: u128,
        lp_mint_cap: supra_framework::coin::MintCapability<0xf4c4a507aa6ff75e680ebf8a7f65aeb265751a40dcf60bb0275aa0af7338a46e::lp_coin::LP<T0, T1, T2>>,
        lp_burn_cap: supra_framework::coin::BurnCapability<0xf4c4a507aa6ff75e680ebf8a7f65aeb265751a40dcf60bb0275aa0af7338a46e::lp_coin::LP<T0, T1, T2>>,
        x_scale: u64,
        y_scale: u64,
        locked: bool,
        fee: u64,
        dao_fee: u64,
    }

    struct LiquidityRemovedEvent has drop, store {
        pair_x: std::string::String,
        pair_y: std::string::String,
        curve: std::string::String,
        returned_x_val: u64,
        returned_y_val: u64,
        lp_tokens_burned: u64,
        timestamp: u64,
        reserve_x: u64,
        reserve_y: u64,
    }

    struct LockedLP<phantom T0, phantom T1, phantom T2> has key {
        lp_coins_reserved: supra_framework::coin::Coin<0xf4c4a507aa6ff75e680ebf8a7f65aeb265751a40dcf60bb0275aa0af7338a46e::lp_coin::LP<T0, T1, T2>>,
    }

    struct OracleUpdatedEvent has drop, store {
        pair_x: std::string::String,
        pair_y: std::string::String,
        curve: std::string::String,
        last_price_x_cumulative: u128,
        last_price_y_cumulative: u128,
        timestamp: u64,
    }

    struct PoolAccountCapability has key {
        signer_cap: supra_framework::account::SignerCapability,
        lp_controller_map: supra_framework::table::Table<address, dexlyn_swap::liquidity_pool::LPObjectController>,
    }

    struct PoolCreatedEvent has drop, store {
        pair_x: std::string::String,
        pair_y: std::string::String,
        curve: std::string::String,
        creator: address,
        pool_address: address,
        timestamp: u64,
    }

    struct PoolId has drop {
        pair_x: supra_framework::type_info::TypeInfo,
        pair_y: supra_framework::type_info::TypeInfo,
        curve: supra_framework::type_info::TypeInfo,
    }

    struct PoolLockChangedEvent has drop, store {
        pair_x: std::string::String,
        pair_y: std::string::String,
        curve: std::string::String,
        locked: bool,
        timestamp: u64,
    }

    struct SwapEvent has drop, store {
        pair_x: std::string::String,
        pair_y: std::string::String,
        curve: std::string::String,
        x_in: u64,
        x_out: u64,
        y_in: u64,
        y_out: u64,
        timestamp: u64,
        reserve_x: u64,
        reserve_y: u64,
    }

    struct UpdateDAOFeeEvent has drop, store {
        pair_x: std::string::String,
        pair_y: std::string::String,
        curve: std::string::String,
        new_fee: u64,
        timestamp: u64,
    }

    struct UpdateFeeEvent has drop, store {
        pair_x: std::string::String,
        pair_y: std::string::String,
        curve: std::string::String,
        new_fee: u64,
        timestamp: u64,
    }

    public fun burn<T0, T1, T2>(
        arg0: supra_framework::coin::Coin<0xf4c4a507aa6ff75e680ebf8a7f65aeb265751a40dcf60bb0275aa0af7338a46e::lp_coin::LP<T0, T1, T2>>
    ): (supra_framework::coin::Coin<T0>, supra_framework::coin::Coin<T1>) {
        abort 0
    }

    #[view]
    public fun generate_lp_object_address<T0, T1, T2>(): address {
        abort 0
    }

    #[view]
    public fun get_cumulative_prices<T0, T1, T2>(): (u128, u128, u64) {
        abort 0
    }

    public fun get_dao_fee<T0, T1, T2>(): u64 {
        abort 0
    }

    #[view]
    public fun get_dao_fees_config<T0, T1, T2>(): (u64, u64) {
        abort 0
    }

    #[view]
    public fun get_decimals_scales<T0, T1, T2>(): (u64, u64) {
        abort 0
    }

    public fun get_fee<T0, T1, T2>(): u64 {
        abort 0
    }

    #[view]
    public fun get_fees_config<T0, T1, T2>(): (u64, u64) {
        abort 0
    }

    #[view]
    public fun get_liquidity_pool_admin_object_address(): address {
        abort 0
    }

    #[view]
    public fun get_lp_supply_for_burn<T0, T1, T2>(): u128 {
        abort 0
    }

    #[view]
    public fun get_pool<T0, T1, T2>(): std::option::Option<address> {
        abort 0
    }

    #[view]
    public fun get_reserves_size<T0, T1, T2>(): (u64, u64) {
        abort 0
    }

    public entry fun initialize(
        arg0: &signer
    ) {
        abort 0
    }

    #[view]
    public fun is_pool_exists<T0, T1, T2>(): bool {
        abort 0
    }

    #[view]
    public fun is_pool_locked<T0, T1, T2>(): bool {
        abort 0
    }

    public entry fun lock_pool<T0, T1, T2>(
        arg0: &signer
    ) {
        abort 0
    }

    public fun mint<T0, T1, T2>(
        arg0: supra_framework::coin::Coin<T0>,
        arg1: supra_framework::coin::Coin<T1>
    ): supra_framework::coin::Coin<0xf4c4a507aa6ff75e680ebf8a7f65aeb265751a40dcf60bb0275aa0af7338a46e::lp_coin::LP<T0, T1, T2>> {
        abort 0
    }

    public fun register<T0, T1, T2>(
        arg0: &signer
    ) {
        abort 0
    }

    public entry fun set_dao_fee<T0, T1, T2>(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun set_fee<T0, T1, T2>(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public fun swap<T0, T1, T2>(
        arg0: supra_framework::coin::Coin<T0>,
        arg1: u64,
        arg2: supra_framework::coin::Coin<T1>,
        arg3: u64
    ): (supra_framework::coin::Coin<T0>, supra_framework::coin::Coin<T1>) {
        abort 0
    }

    public entry fun unlock_pool<T0, T1, T2>(
        arg0: &signer
    ) {
        abort 0
    }

}
