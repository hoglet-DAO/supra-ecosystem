/// Interface extracted from Supra mainnet ABI for `0xe30a26a598182ea2e7d8b984d261ecca63c595e1c0c8a9b5f8b51b7387ed4c48::pool`.
/// Signatures only; all function bodies abort.
module dex::pool {

    struct Bridge has key {
        floor: address,
    }

    struct BridgeChanged has drop, store {
        floor: address,
    }

    struct Burn has drop, store {
        pool: address,
        who: address,
        amount_a: u64,
        amount_b: u64,
        lp: u64,
    }

    struct Config has key {
        operator: address,
        pending_operator: address,
        treasury: address,
        creation_fee: u64,
        protocol_share: u64,
        creation_paused: bool,
        supra_cap: u64,
        share_epoch: u64,
    }

    struct ConfigChanged has drop, store {
        operator: address,
        pending_operator: address,
        treasury: address,
        creation_fee: u64,
        protocol_share: u64,
        creation_paused: bool,
        supra_cap: u64,
        share_epoch: u64,
    }

    struct FloorFee has key {
        share_bps: u64,
        to: address,
    }

    struct FloorFeeChanged has drop, store {
        share_bps: u64,
        to: address,
    }

    struct FloorPool has key {
        reserved: bool,
        token: address,
    }

    struct Mint has drop, store {
        pool: address,
        who: address,
        amount_a: u64,
        amount_b: u64,
        lp: u64,
    }

    struct PlatformCut has drop, store {
        pool: address,
        to: address,
        amount: u64,
    }

    struct Pool has key {
        asset_a: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        asset_b: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        store_a: supra_framework::object::Object<supra_framework::fungible_asset::FungibleStore>,
        store_b: supra_framework::object::Object<supra_framework::fungible_asset::FungibleStore>,
        reserve_a: u64,
        reserve_b: u64,
        fee_bps: u64,
        k_last: u128,
        epoch_last: u64,
        swaps_paused: bool,
        protocol_fee_exempt: bool,
        volume_a: u128,
        volume_b: u128,
        index: u64,
        created_at: u64,
    }

    struct PoolCreated has drop, store {
        pool: address,
        asset_a: address,
        asset_b: address,
        fee_bps: u64,
        creator: address,
        amount_a: u64,
        amount_b: u64,
        lp: u64,
        index: u64,
    }

    struct PoolInfo has copy, drop, store {
        pool: address,
        asset_a: address,
        asset_b: address,
        reserve_a: u64,
        reserve_b: u64,
        fee_bps: u64,
        lp_supply: u128,
        locked_lp: u64,
        swaps_paused: bool,
        protocol_fee_exempt: bool,
        volume_a: u128,
        volume_b: u128,
        created_at: u64,
    }

    struct PoolRefs has key {
        extend_ref: supra_framework::object::ExtendRef,
        mint_ref: supra_framework::fungible_asset::MintRef,
        burn_ref: supra_framework::fungible_asset::BurnRef,
    }

    struct PoolReserved has drop, store {
        pool: address,
        asset_a: address,
        asset_b: address,
        fee_bps: u64,
        token: address,
        index: u64,
    }

    struct PoolSeeded has drop, store {
        pool: address,
        amount_a: u64,
        amount_b: u64,
        lp: u64,
    }

    struct PoolSettingsChanged has drop, store {
        pool: address,
        swaps_paused: bool,
        protocol_fee_exempt: bool,
    }

    struct ProtocolFee has drop, store {
        pool: address,
        treasury: address,
        lp: u64,
    }

    struct Registry has key {
        extend_ref: supra_framework::object::ExtendRef,
        pools: supra_framework::table::Table<u64, address>,
        count: u64,
    }

    struct Swap has drop, store {
        pool: address,
        who: address,
        asset_in: address,
        amount_in: u64,
        asset_out: address,
        amount_out: u64,
        fee: u64,
    }

    struct Sync has drop, store {
        pool: address,
        reserve_a: u64,
        reserve_b: u64,
    }

    public entry fun accept_operator(
        arg0: &signer
    ) {
        abort 0
    }

    public fun add_liquidity(
        arg0: &signer,
        arg1: supra_framework::object::Object<dex::pool::Pool>,
        arg2: supra_framework::fungible_asset::FungibleAsset,
        arg3: supra_framework::fungible_asset::FungibleAsset
    ): (supra_framework::fungible_asset::FungibleAsset, supra_framework::fungible_asset::FungibleAsset, supra_framework::fungible_asset::FungibleAsset) {
        abort 0
    }

    public entry fun add_liquidity_entry(
        arg0: &signer,
        arg1: address,
        arg2: address,
        arg3: u64,
        arg4: u64,
        arg5: u64,
        arg6: u64,
        arg7: u64
    ) {
        abort 0
    }

    #[view]
    public fun bridge(): address {
        abort 0
    }

    public entry fun collect_protocol_fee(
        arg0: address
    ) {
        abort 0
    }

    #[view]
    public fun config(): (address, address, address, u64, u64, bool, u64, u64) {
        abort 0
    }

    public fun create_pool(
        arg0: &signer,
        arg1: supra_framework::fungible_asset::FungibleAsset,
        arg2: supra_framework::fungible_asset::FungibleAsset,
        arg3: u64
    ): (supra_framework::object::Object<dex::pool::Pool>, supra_framework::fungible_asset::FungibleAsset) {
        abort 0
    }

    public entry fun create_pool_entry(
        arg0: &signer,
        arg1: address,
        arg2: address,
        arg3: u64,
        arg4: u64,
        arg5: u64
    ) {
        abort 0
    }

    #[view]
    public fun fee_tier(
        arg0: address
    ): u64 {
        abort 0
    }

    #[view]
    public fun floor_fee(): (u64, address) {
        abort 0
    }

    #[view]
    public fun floor_flags(
        arg0: u64,
        arg1: u64
    ): vector<u8> {
        abort 0
    }

    #[view]
    public fun floor_pool(
        arg0: address
    ): (bool, bool, address) {
        abort 0
    }

    public fun get_amount_in(
        arg0: u64,
        arg1: u64,
        arg2: u64,
        arg3: u64
    ): u64 {
        abort 0
    }

    public fun get_amount_out(
        arg0: u64,
        arg1: u64,
        arg2: u64,
        arg3: u64
    ): u64 {
        abort 0
    }

    #[view]
    public fun lp_value(
        arg0: address,
        arg1: u64
    ): (u64, u64) {
        abort 0
    }

    public fun optimal_amounts(
        arg0: u64,
        arg1: u64,
        arg2: u64,
        arg3: u64
    ): (u64, u64) {
        abort 0
    }

    #[view]
    public fun pool_address(
        arg0: address,
        arg1: address
    ): address {
        abort 0
    }

    #[view]
    public fun pool_count(): u64 {
        abort 0
    }

    #[view]
    public fun pool_exists(
        arg0: address,
        arg1: address
    ): bool {
        abort 0
    }

    #[view]
    public fun pool_info(
        arg0: address
    ): dex::pool::PoolInfo {
        abort 0
    }

    #[view]
    public fun pool_list(
        arg0: u64,
        arg1: u64
    ): vector<dex::pool::PoolInfo> {
        abort 0
    }

    public entry fun propose_operator(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    #[view]
    public fun quote_in(
        arg0: address,
        arg1: address,
        arg2: u64
    ): u64 {
        abort 0
    }

    #[view]
    public fun quote_out(
        arg0: address,
        arg1: address,
        arg2: u64
    ): u64 {
        abort 0
    }

    #[view]
    public fun registry_address(): address {
        abort 0
    }

    public fun remove_liquidity(
        arg0: &signer,
        arg1: supra_framework::object::Object<dex::pool::Pool>,
        arg2: supra_framework::fungible_asset::FungibleAsset
    ): (supra_framework::fungible_asset::FungibleAsset, supra_framework::fungible_asset::FungibleAsset) {
        abort 0
    }

    public entry fun remove_liquidity_entry(
        arg0: &signer,
        arg1: address,
        arg2: address,
        arg3: u64,
        arg4: u64,
        arg5: u64,
        arg6: u64
    ) {
        abort 0
    }

    public fun reserve_pool(
        arg0: &signer,
        arg1: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg2: u64
    ): supra_framework::object::Object<dex::pool::Pool> {
        abort 0
    }

    #[view]
    public fun reserves(
        arg0: address
    ): (address, address, u64, u64) {
        abort 0
    }

    public fun seed_pool(
        arg0: &signer,
        arg1: supra_framework::fungible_asset::FungibleAsset,
        arg2: supra_framework::fungible_asset::FungibleAsset
    ): (supra_framework::object::Object<dex::pool::Pool>, supra_framework::fungible_asset::FungibleAsset) {
        abort 0
    }

    public entry fun set_creation_fee(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun set_creation_paused(
        arg0: &signer,
        arg1: bool
    ) {
        abort 0
    }

    public entry fun set_floor(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun set_floor_fee(
        arg0: &signer,
        arg1: u64,
        arg2: address
    ) {
        abort 0
    }

    public entry fun set_protocol_fee_exempt(
        arg0: &signer,
        arg1: address,
        arg2: bool
    ) {
        abort 0
    }

    public entry fun set_protocol_share(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun set_supra_cap(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun set_swaps_paused(
        arg0: &signer,
        arg1: address,
        arg2: bool
    ) {
        abort 0
    }

    public entry fun set_treasury(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    #[view]
    public fun supra_asset(): address {
        abort 0
    }

    public fun swap(
        arg0: &signer,
        arg1: supra_framework::object::Object<dex::pool::Pool>,
        arg2: supra_framework::fungible_asset::FungibleAsset
    ): supra_framework::fungible_asset::FungibleAsset {
        abort 0
    }

    public entry fun swap_exact_in(
        arg0: &signer,
        arg1: address,
        arg2: address,
        arg3: u64,
        arg4: u64,
        arg5: u64
    ) {
        abort 0
    }

    public fun swap_exact_out(
        arg0: &signer,
        arg1: supra_framework::object::Object<dex::pool::Pool>,
        arg2: supra_framework::fungible_asset::FungibleAsset,
        arg3: u64
    ): (supra_framework::fungible_asset::FungibleAsset, supra_framework::fungible_asset::FungibleAsset) {
        abort 0
    }

    public entry fun swap_exact_out_entry(
        arg0: &signer,
        arg1: address,
        arg2: address,
        arg3: u64,
        arg4: u64,
        arg5: u64
    ) {
        abort 0
    }

    public entry fun sync(
        arg0: address
    ) {
        abort 0
    }
}
