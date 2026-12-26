/// Interface extracted from Supra mainnet ABI for `0x93cc6143f53b3bea6aa8a95691fc7af8a505e22a4c7929f2188c7d21ecb7bb64::pool`.
/// Signatures only; all function bodies abort. Not original upstream source.
module hellotrade::pool {

    struct CoinReserved has drop, store {
        token: address,
        by: address,
        reserved: bool,
    }

    struct Collected has drop, store {
        pool: address,
        position: address,
        amount0: u64,
        amount1: u64,
    }

    struct Crossing has copy, drop {
        tick: hellotrade::i32::I32,
        fg0: u128,
        fg1: u128,
    }

    struct Factory has key {
        owner: address,
        pending_owner: address,
        extend_ref: supra_framework::object::ExtendRef,
        fee_tiers: supra_framework::smart_table::SmartTable<u64, u32>,
        pools: supra_framework::smart_table::SmartTable<hellotrade::pool::PoolKey, address>,
        all_pools: supra_framework::smart_vector::SmartVector<address>,
        reserved: supra_framework::smart_table::SmartTable<address, address>,
    }

    struct FeeProtocolSet has drop, store {
        pool: address,
        fee_protocol: u64,
    }

    struct FeeTierEnabled has drop, store {
        fee: u64,
        tick_spacing: u32,
    }

    struct LiquidityAdded has drop, store {
        pool: address,
        position: address,
        liquidity: u128,
        amount0: u64,
        amount1: u64,
    }

    struct LiquidityRemoved has drop, store {
        pool: address,
        position: address,
        liquidity: u128,
        amount0: u64,
        amount1: u64,
    }

    struct OwnerTransfer has drop, store {
        from: address,
        to: address,
        accepted: bool,
    }

    struct Pool has key {
        token0: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        token1: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        store0: supra_framework::object::Object<supra_framework::fungible_asset::FungibleStore>,
        store1: supra_framework::object::Object<supra_framework::fungible_asset::FungibleStore>,
        fee: u64,
        tick_spacing: u32,
        max_liquidity_per_tick: u128,
        sqrt_price: u128,
        tick: hellotrade::i32::I32,
        liquidity: u128,
        fee_growth_global0: u128,
        fee_growth_global1: u128,
        fee_protocol: u64,
        protocol_fees0: u64,
        protocol_fees1: u64,
        ticks: supra_framework::smart_table::SmartTable<u32, hellotrade::pool::TickInfo>,
        bitmap: supra_framework::smart_table::SmartTable<u32, u256>,
        extend_ref: supra_framework::object::ExtendRef,
    }

    struct PoolCreated has drop, store {
        pool: address,
        token0: address,
        token1: address,
        fee: u64,
        tick_spacing: u32,
        sqrt_price: u128,
        tick: u32,
    }

    struct PoolKey has copy, drop, store {
        token0: address,
        token1: address,
        fee: u64,
    }

    struct Position has key {
        pool: address,
        tick_lower: hellotrade::i32::I32,
        tick_upper: hellotrade::i32::I32,
        liquidity: u128,
        fee_growth_inside0_last: u128,
        fee_growth_inside1_last: u128,
        owed0: u64,
        owed1: u64,
        delete_ref: supra_framework::object::DeleteRef,
    }

    struct PositionOpened has drop, store {
        pool: address,
        position: address,
        owner: address,
        tick_lower: u32,
        tick_upper: u32,
    }

    struct ProtocolFeesCollected has drop, store {
        pool: address,
        amount0: u64,
        amount1: u64,
    }

    struct Swap has drop, store {
        pool: address,
        zero_for_one: bool,
        amount_in: u64,
        amount_out: u64,
        fee: u64,
        protocol_fee: u64,
        sqrt_price: u128,
        liquidity: u128,
        tick: u32,
    }

    struct SwapResult has copy, drop {
        amount_in: u64,
        amount_out: u64,
        fee: u64,
        protocol_fee: u64,
        sqrt_price: u128,
        tick: hellotrade::i32::I32,
        liquidity: u128,
        fee_growth_global: u128,
        crossings: vector<hellotrade::pool::Crossing>,
    }

    struct TickInfo has copy, drop, store {
        liquidity_gross: u128,
        liquidity_net: hellotrade::i128::I128,
        fee_growth_outside0: u128,
        fee_growth_outside1: u128,
    }

    public entry fun accept_owner(arg0: &signer) {
        abort 0
    }

    public fun add_liquidity(arg0: supra_framework::object::Object<hellotrade::pool::Position>, arg1: u128, arg2: supra_framework::fungible_asset::FungibleAsset, arg3: supra_framework::fungible_asset::FungibleAsset): (supra_framework::fungible_asset::FungibleAsset, supra_framework::fungible_asset::FungibleAsset) {
        abort 0
    }

    public fun close_position(arg0: &signer, arg1: supra_framework::object::Object<hellotrade::pool::Position>) {
        abort 0
    }

    public fun collect(arg0: &signer, arg1: supra_framework::object::Object<hellotrade::pool::Position>, arg2: u64, arg3: u64): (supra_framework::fungible_asset::FungibleAsset, supra_framework::fungible_asset::FungibleAsset) {
        abort 0
    }

    public(friend) fun collect_protocol_fees(arg0: address): (supra_framework::fungible_asset::FungibleAsset, supra_framework::fungible_asset::FungibleAsset) {
        abort 0
    }

    public fun create_pool(arg0: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>, arg1: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>, arg2: u64, arg3: u128): address {
        abort 0
    }

    public entry fun create_pool_entry(arg0: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>, arg1: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>, arg2: u64, arg3: u128) {
        abort 0
    }

    public fun create_pool_reserved(arg0: &signer, arg1: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>, arg2: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>, arg3: u64, arg4: u128): address {
        abort 0
    }

    public entry fun enable_fee_tier(arg0: &signer, arg1: u64, arg2: u32) {
        abort 0
    }

    #[view]
    public fun factory_owner(): address {
        abort 0
    }

    #[view]
    public fun fee_growth_global(arg0: address): (u128, u128) {
        abort 0
    }

    #[view]
    public fun fee_tier_spacing(arg0: u64): u32 {
        abort 0
    }

    #[view]
    public fun observe(arg0: address, arg1: vector<u64>): (vector<u128>, vector<u256>) {
        abort 0
    }

    public fun open_position(arg0: &signer, arg1: address, arg2: hellotrade::i32::I32, arg3: hellotrade::i32::I32): supra_framework::object::Object<hellotrade::pool::Position> {
        abort 0
    }

    #[view]
    public fun oracle_info(arg0: address): (u64, u64, u64, u64) {
        abort 0
    }

    #[view]
    public fun pool_address(arg0: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>, arg1: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>, arg2: u64): std::option::Option<address> {
        abort 0
    }

    #[view]
    public fun pool_count(): u64 {
        abort 0
    }

    public fun pool_exists(arg0: address): bool {
        abort 0
    }

    #[view]
    public fun pool_info(arg0: address): (supra_framework::object::Object<supra_framework::fungible_asset::Metadata>, supra_framework::object::Object<supra_framework::fungible_asset::Metadata>, u64, u32) {
        abort 0
    }

    public fun pool_sqrt_price(arg0: address): u128 {
        abort 0
    }

    public fun pool_tick_spacing(arg0: address): u32 {
        abort 0
    }

    public fun pool_tokens(arg0: address): (supra_framework::object::Object<supra_framework::fungible_asset::Metadata>, supra_framework::object::Object<supra_framework::fungible_asset::Metadata>) {
        abort 0
    }

    #[view]
    public fun pools(arg0: u64, arg1: u64): vector<address> {
        abort 0
    }

    #[view]
    public fun position(arg0: supra_framework::object::Object<hellotrade::pool::Position>): (address, u32, u32, u128, u64, u64) {
        abort 0
    }

    #[view]
    public fun position_fees(arg0: supra_framework::object::Object<hellotrade::pool::Position>): (u64, u64) {
        abort 0
    }

    public fun position_liquidity(arg0: supra_framework::object::Object<hellotrade::pool::Position>): u128 {
        abort 0
    }

    public fun position_pool(arg0: supra_framework::object::Object<hellotrade::pool::Position>): address {
        abort 0
    }

    public fun position_ticks(arg0: supra_framework::object::Object<hellotrade::pool::Position>): (hellotrade::i32::I32, hellotrade::i32::I32) {
        abort 0
    }

    #[view]
    public fun protocol_fees(arg0: address): (u64, u64) {
        abort 0
    }

    #[view]
    public fun quote(arg0: address, arg1: bool, arg2: bool, arg3: u64, arg4: u128): (u64, u64, u64) {
        abort 0
    }

    public fun remove_liquidity(arg0: &signer, arg1: supra_framework::object::Object<hellotrade::pool::Position>, arg2: u128): (u64, u64) {
        abort 0
    }

    public fun reserve(arg0: &signer, arg1: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>) {
        abort 0
    }

    #[view]
    public fun reserved_by(arg0: address): address {
        abort 0
    }

    #[view]
    public fun reserves(arg0: address): (u64, u64) {
        abort 0
    }

    public entry fun set_fee_protocol(arg0: &signer, arg1: address, arg2: u64) {
        abort 0
    }

    public(friend) fun set_fee_protocol_by_engine(arg0: address, arg1: u64) {
        abort 0
    }

    public entry fun set_owner(arg0: &signer, arg1: address) {
        abort 0
    }

    #[view]
    public fun slot0(arg0: address): (u128, u32, u128, u64) {
        abort 0
    }

    public fun sort_tokens(arg0: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>, arg1: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>): (supra_framework::object::Object<supra_framework::fungible_asset::Metadata>, supra_framework::object::Object<supra_framework::fungible_asset::Metadata>) {
        abort 0
    }

    public fun swap(arg0: address, arg1: bool, arg2: supra_framework::fungible_asset::FungibleAsset, arg3: u64, arg4: u128): (supra_framework::fungible_asset::FungibleAsset, supra_framework::fungible_asset::FungibleAsset) {
        abort 0
    }

    public(friend) fun swap_exempt(arg0: address, arg1: bool, arg2: supra_framework::fungible_asset::FungibleAsset, arg3: u64, arg4: u128): (supra_framework::fungible_asset::FungibleAsset, supra_framework::fungible_asset::FungibleAsset) {
        abort 0
    }

    public(friend) fun swap_for(arg0: address, arg1: address, arg2: bool, arg3: supra_framework::fungible_asset::FungibleAsset, arg4: u64, arg5: u128): (supra_framework::fungible_asset::FungibleAsset, supra_framework::fungible_asset::FungibleAsset, u64) {
        abort 0
    }

    #[view]
    public fun tick(arg0: address, arg1: u32): (u128, u128, bool) {
        abort 0
    }

    #[view]
    public fun twap(arg0: address, arg1: u64): (u32, u128) {
        abort 0
    }

}
