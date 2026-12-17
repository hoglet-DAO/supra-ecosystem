/// Interface extracted from Supra mainnet ABI for `0x83e6ebf0e08121734b117daf65677c77185e151114364f7c53bc2366f2c64a12::leoex`.
/// Signatures only (not original source); all function bodies abort.
module leoex::leoex {

    struct BurnEvent has drop, store {
        pool_addr: address,
        caller: address,
        supra_in: u64,
        supra_swapped: u64,
        token_received: u64,
        supra_added: u64,
        token_added: u64,
        lp_burned: u64,
    }

    struct DexConfig has key {
        signer_cap: supra_framework::account::SignerCapability,
        admin: address,
    }

    struct InitializedEvent has drop, store {
        resource_address: address,
    }

    struct LPRefs has store {
        mint_ref: supra_framework::fungible_asset::MintRef,
        burn_ref: supra_framework::fungible_asset::BurnRef,
        transfer_ref: supra_framework::fungible_asset::TransferRef,
    }

    struct LiquidityAddedEvent has drop, store {
        pool_addr: address,
        provider: address,
        amount0: u64,
        amount1: u64,
        lp_minted: u64,
    }

    struct LiquidityRemovedEvent has drop, store {
        pool_addr: address,
        provider: address,
        amount0: u64,
        amount1: u64,
        lp_burned: u64,
    }

    struct OriginDescriptor has store {
        is_ct: bool,
        ct_type_name: supra_framework::string::String,
        fa_meta_addr: address,
    }

    struct Pool has key {
        store0: supra_framework::object::Object<supra_framework::fungible_asset::FungibleStore>,
        store1: supra_framework::object::Object<supra_framework::fungible_asset::FungibleStore>,
        lp_refs: leoex::leoex::LPRefs,
        locked: bool,
    }

    struct PoolCreatedEvent has drop, store {
        pool_addr: address,
        meta0: address,
        meta1: address,
    }

    struct QuoteCache has copy, drop {
        metas: vector<vector<supra_framework::object::Object<supra_framework::fungible_asset::Metadata>>>,
        pools: vector<vector<supra_framework::option::Option<supra_framework::object::Object<0xa4a4a31116e114bf3c4f4728914e6b43db73279a4421b0768993e07248fe2234::liquidity_pool::Pool>>>>,
        stable: vector<vector<bool>>,
    }

    struct RouterEvent has drop, store {
        trader: address,
        dir: u64,
        spent: u64,
        received: u64,
        profit: u64,
        leoex_x: u64,
        route_in: vector<u64>,
        route_out: vector<u64>,
    }

    struct Routes has copy, drop {
        dex: vector<vector<u8>>,
        tokens: vector<vector<address>>,
        slots: vector<vector<u8>>,
        pools: vector<vector<address>>,
    }

    struct SwapEvent has drop, store {
        pool_addr: address,
        trader: address,
        amount_in: u64,
        amount_out: u64,
        meta_in: address,
        meta_out: address,
    }

    struct VolumeTracker has key {
        total_volume_in: u128,
    }

    struct Whitelist has key {
        allowed: supra_framework::smart_table::SmartTable<address, u8>,
    }

    struct WrappedRefs has store {
        mint_ref: supra_framework::fungible_asset::MintRef,
        burn_ref: supra_framework::fungible_asset::BurnRef,
        metadata: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
    }

    struct WrapperRegistry has key {
        ct_to_wrapped: supra_framework::smart_table::SmartTable<supra_framework::string::String, leoex::leoex::WrappedRefs>,
        fa_to_wrapped: supra_framework::smart_table::SmartTable<address, leoex::leoex::WrappedRefs>,
        wrapped_to_origin: supra_framework::smart_table::SmartTable<address, leoex::leoex::OriginDescriptor>,
    }

    public entry fun add_liquidity<T0, T1>(
        arg0: &signer,
        arg1: u8,
        arg2: address,
        arg3: u64,
        arg4: u8,
        arg5: address,
        arg6: u64,
        arg7: u64
    ) {
        abort 0
    }

    public entry fun add_to_whitelist(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun arb<T0, T1, T2, T3, T4, T5, T6, T7, T8, T9, T10, T11, T12, T13, T14, T15, T16, T17, T18, T19, T20, T21, T22, T23, T24, T25, T26, T27, T28, T29, T30, T31>(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: u8,
        arg4: vector<u8>,
        arg5: vector<vector<vector<u8>>>,
        arg6: vector<vector<vector<u64>>>,
        arg7: vector<vector<vector<bool>>>,
        arg8: vector<vector<u8>>,
        arg9: vector<vector<vector<address>>>,
        arg10: vector<vector<address>>,
        arg11: vector<vector<address>>,
        arg12: supra_framework::option::Option<vector<vector<vector<vector<vector<u8>>>>>>,
        arg13: vector<vector<vector<u64>>>,
        arg14: supra_framework::option::Option<vector<vector<vector<u8>>>>,
        arg15: address,
        arg16: vector<u64>,
        arg17: u64,
        arg18: u64,
        arg19: address,
        arg20: address,
        arg21: u64,
        arg22: address,
        arg23: u64,
        arg24: u64,
        arg25: u64,
        arg26: u8,
        arg27: u8
    ) {
        abort 0
    }

    public entry fun arb_route2<T0, T1, T2, T3, T4, T5, T6, T7, T8, T9, T10, T11, T12, T13, T14, T15, T16, T17, T18, T19, T20, T21, T22, T23, T24, T25, T26, T27, T28, T29, T30, T31>(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: u8,
        arg4: vector<u8>,
        arg5: vector<vector<vector<u8>>>,
        arg6: vector<vector<vector<u64>>>,
        arg7: vector<vector<vector<bool>>>,
        arg8: vector<vector<u8>>,
        arg9: vector<vector<vector<address>>>,
        arg10: vector<vector<address>>,
        arg11: vector<vector<address>>,
        arg12: supra_framework::option::Option<vector<vector<vector<vector<vector<u8>>>>>>,
        arg13: vector<vector<vector<u64>>>,
        arg14: supra_framework::option::Option<vector<vector<vector<u8>>>>,
        arg15: address,
        arg16: vector<u64>,
        arg17: u64,
        arg18: u64,
        arg19: address,
        arg20: address,
        arg21: u64,
        arg22: address,
        arg23: u64,
        arg24: u64,
        arg25: u64
    ) {
        abort 0
    }

    public entry fun burn<T0>(
        arg0: &signer,
        arg1: u8,
        arg2: address,
        arg3: u64,
        arg4: u64,
        arg5: u64
    ) {
        abort 0
    }

    public entry fun claim_rewards(
        arg0: &signer,
        arg1: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>
    ) {
        abort 0
    }

    #[view]
    public fun get_amount_out(
        arg0: u64,
        arg1: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg2: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>
    ): u64 {
        abort 0
    }

    #[view]
    public fun get_iasset_data(
        arg0: address,
        arg1: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>
    ): vector<u64> {
        abort 0
    }

    #[view]
    public fun get_pool_address_ct_ct<T0, T1>(
    ): address {
        abort 0
    }

    #[view]
    public fun get_pool_address_ct_fa<T0>(
        arg0: address
    ): address {
        abort 0
    }

    #[view]
    public fun get_pool_address_fa_fa(
        arg0: address,
        arg1: address
    ): address {
        abort 0
    }

    #[view]
    public fun get_pool_reserves(
        arg0: address
    ): (u64, u64) {
        abort 0
    }

    #[view]
    public fun get_pool_tokens(
        arg0: address
    ): (supra_framework::object::Object<supra_framework::fungible_asset::Metadata>, supra_framework::object::Object<supra_framework::fungible_asset::Metadata>) {
        abort 0
    }

    #[view]
    public fun get_reserves_all<T0, T1, T2>(
        arg0: address,
        arg1: u64,
        arg2: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg3: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg4: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg5: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg6: supra_framework::object::Object<0xa4a4a31116e114bf3c4f4728914e6b43db73279a4421b0768993e07248fe2234::liquidity_pool::Pool>,
        arg7: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg8: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>
    ): vector<u64> {
        abort 0
    }

    #[view]
    public fun get_reserves_all_v2<T0, T1, T2>(
        arg0: address,
        arg1: u64,
        arg2: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg3: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg4: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg5: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg6: supra_framework::object::Object<0xa4a4a31116e114bf3c4f4728914e6b43db73279a4421b0768993e07248fe2234::liquidity_pool::Pool>,
        arg7: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg8: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg9: address,
        arg10: address,
        arg11: address
    ): vector<u64> {
        abort 0
    }

    #[view]
    public fun get_reserves_data0<T0, T1, T2>(
        arg0: address,
        arg1: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg2: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>
    ): vector<u64> {
        abort 0
    }

    #[view]
    public fun get_reserves_data1<T0, T1, T2>(
        arg0: address,
        arg1: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg2: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>
    ): vector<u64> {
        abort 0
    }

    #[view]
    public fun get_reserves_data2(
        arg0: address,
        arg1: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg2: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg3: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg4: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>
    ): vector<u64> {
        abort 0
    }

    #[view]
    public fun get_reserves_data3(
        arg0: address,
        arg1: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg2: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg3: supra_framework::object::Object<0xa4a4a31116e114bf3c4f4728914e6b43db73279a4421b0768993e07248fe2234::liquidity_pool::Pool>,
        arg4: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg5: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>
    ): vector<u64> {
        abort 0
    }

    #[view]
    public fun get_reserves_data4<T0, T1, T2>(
        arg0: address,
        arg1: supra_framework::object::Object<0xa4a4a31116e114bf3c4f4728914e6b43db73279a4421b0768993e07248fe2234::liquidity_pool::Pool>,
        arg2: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg3: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>
    ): vector<u64> {
        abort 0
    }

    #[view]
    public fun get_reserves_data5(
        arg0: address,
        arg1: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg2: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg3: supra_framework::object::Object<0xa4a4a31116e114bf3c4f4728914e6b43db73279a4421b0768993e07248fe2234::liquidity_pool::Pool>,
        arg4: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg5: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>
    ): vector<u64> {
        abort 0
    }

    #[view]
    public fun get_routes_split<T0, T1, T2, T3, T4, T5, T6, T7, T8>(
        arg0: address,
        arg1: u64,
        arg2: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg3: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg4: vector<vector<u8>>,
        arg5: vector<vector<address>>,
        arg6: vector<vector<u8>>,
        arg7: vector<vector<address>>
    ): vector<u64> {
        abort 0
    }

    #[view]
    public fun get_total_volume(
    ): u128 {
        abort 0
    }

    public entry fun init(
        arg0: &signer
    ) {
        abort 0
    }

    public entry fun init_patch(
        arg0: &signer
    ) {
        abort 0
    }

    #[view]
    public fun is_whitelisted(
        arg0: address
    ): bool {
        abort 0
    }

    #[view]
    public fun leoex_resource_address(
    ): address {
        abort 0
    }

    public entry fun loan(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun remove_from_whitelist(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun remove_liquidity<T0, T1>(
        arg0: &signer,
        arg1: u8,
        arg2: address,
        arg3: u8,
        arg4: address,
        arg5: u64,
        arg6: u64,
        arg7: u64
    ) {
        abort 0
    }

    public entry fun repay(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun router<T0, T1, T2, T3, T4, T5, T6, T7, T8>(
        arg0: &signer,
        arg1: vector<vector<u8>>,
        arg2: vector<vector<address>>,
        arg3: vector<vector<u8>>,
        arg4: vector<vector<address>>,
        arg5: vector<u64>
    ) {
        abort 0
    }

    public entry fun swap<T0, T1>(
        arg0: &signer,
        arg1: u8,
        arg2: address,
        arg3: u64,
        arg4: u8,
        arg5: address,
        arg6: u64
    ) {
        abort 0
    }
}
