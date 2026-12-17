/// Interface extracted from Supra mainnet ABI for `0xe30a26a598182ea2e7d8b984d261ecca63c595e1c0c8a9b5f8b51b7387ed4c48::oracle_pool`.
/// Signatures only; all function bodies abort.
module dex::oracle_pool {

    struct Added has drop, store {
        pool: address,
        who: address,
        base: u64,
        quote: u64,
        lp: u64,
        price: u256,
    }

    struct Bucket has copy, drop, store {
        idx: u64,
        lo: u256,
        hi: u256,
    }

    struct Config has key {
        operator: address,
        pending_operator: address,
        treasury: address,
        protocol_share_bps: u64,
    }

    struct ConfigChanged has drop, store {
        operator: address,
        pending_operator: address,
        treasury: address,
        protocol_share_bps: u64,
    }

    struct Feeds has key {
        t: supra_framework::table::Table<u32, vector<dex::oracle_pool::Bucket>>,
    }

    struct Params has copy, drop, store {
        amp: u64,
        fee_bps: u64,
        surge_pct: u64,
        max_fee_bps: u64,
        max_age_secs: u64,
        max_jump_bps: u64,
        jump_window_secs: u64,
        max_out_bps: u64,
        min_side_bps: u64,
    }

    struct ParamsSet has drop, store {
        pool: address,
        params: dex::oracle_pool::Params,
    }

    struct PausedSet has drop, store {
        pool: address,
        paused: bool,
    }

    struct Pool has key {
        base: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        quote: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        store_base: supra_framework::object::Object<supra_framework::fungible_asset::FungibleStore>,
        store_quote: supra_framework::object::Object<supra_framework::fungible_asset::FungibleStore>,
        reserve_base: u64,
        reserve_quote: u64,
        base_pair: u32,
        quote_pair: u32,
        params: dex::oracle_pool::Params,
        paused: bool,
        last_price: u256,
        last_at: u64,
        ref_price: u256,
        ref_at: u64,
        win_at: u64,
        win_lo: u256,
        win_hi: u256,
        win_out_base: u64,
        win_out_quote: u64,
        prev_at: u64,
        prev_lo: u256,
        prev_hi: u256,
        prev_out_base: u64,
        prev_out_quote: u64,
        volume_base: u128,
        volume_quote: u128,
        created_at: u64,
        index: u64,
    }

    struct PoolCreated has drop, store {
        pool: address,
        base: address,
        quote: address,
        base_pair: u32,
        quote_pair: u32,
        index: u64,
    }

    struct PoolRefs has key {
        extend_ref: supra_framework::object::ExtendRef,
        mint_ref: supra_framework::fungible_asset::MintRef,
        burn_ref: supra_framework::fungible_asset::BurnRef,
    }

    struct PoolView has copy, drop {
        pool: address,
        base: address,
        quote: address,
        reserve_base: u64,
        reserve_quote: u64,
        lp_supply: u128,
        base_pair: u32,
        quote_pair: u32,
        params: dex::oracle_pool::Params,
        paused: bool,
        last_price: u256,
        last_at: u64,
        ref_price: u256,
        ref_at: u64,
        win_at: u64,
        win_lo: u256,
        win_hi: u256,
        win_out_base: u64,
        win_out_quote: u64,
        prev_at: u64,
        prev_lo: u256,
        prev_hi: u256,
        prev_out_base: u64,
        prev_out_quote: u64,
        base_lo: u256,
        base_hi: u256,
        quote_lo: u256,
        quote_hi: u256,
        volume_base: u128,
        volume_quote: u128,
        created_at: u64,
    }

    struct Px has copy, drop {
        num: u256,
        den: u256,
        ts_ms: u64,
        b18: u256,
        q18: u256,
    }

    struct Registry has key {
        extend_ref: supra_framework::object::ExtendRef,
        pools: vector<address>,
    }

    struct Removed has drop, store {
        pool: address,
        who: address,
        base: u64,
        quote: u64,
        lp: u64,
    }

    struct SplitSwapped has drop, store {
        pool: address,
        who: address,
        asset_in: address,
        oracle_in: u64,
        oracle_out: u64,
        rest_in: u64,
        rest_out: u64,
    }

    struct Swapped has drop, store {
        pool: address,
        who: address,
        base_in: bool,
        amount_in: u64,
        amount_out: u64,
        fee: u64,
        cut: u64,
        fee_bps: u64,
        price: u256,
        reserve_base: u64,
        reserve_quote: u64,
    }

    public entry fun accept_operator(
        arg0: &signer
    ) {
        abort 0
    }

    public fun add_liquidity(
        arg0: &signer,
        arg1: address,
        arg2: supra_framework::fungible_asset::FungibleAsset,
        arg3: supra_framework::fungible_asset::FungibleAsset,
        arg4: vector<u8>
    ): supra_framework::fungible_asset::FungibleAsset {
        abort 0
    }

    public entry fun add_liquidity_entry(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: u64,
        arg4: u64,
        arg5: u64,
        arg6: vector<u8>
    ) {
        abort 0
    }

    #[view]
    public fun config(): (address, address, address, u64) {
        abort 0
    }

    public entry fun create_pool(
        arg0: &signer,
        arg1: address,
        arg2: address,
        arg3: u32,
        arg4: u32
    ) {
        abort 0
    }

    #[view]
    public fun fixed_usd(): u32 {
        abort 0
    }

    #[view]
    public fun is_pool(
        arg0: address
    ): bool {
        abort 0
    }

    #[view]
    public fun lp_value(
        arg0: address,
        arg1: u64
    ): (u64, u64) {
        abort 0
    }

    public entry fun move_in(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: address,
        arg4: u64,
        arg5: u64,
        arg6: vector<u8>
    ) {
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
    public fun pool_view(
        arg0: address
    ): dex::oracle_pool::PoolView {
        abort 0
    }

    #[view]
    public fun pool_views(): vector<dex::oracle_pool::PoolView> {
        abort 0
    }

    #[view]
    public fun pools(): vector<address> {
        abort 0
    }

    #[view]
    public fun price_now(
        arg0: address
    ): (u256, u64, bool) {
        abort 0
    }

    public entry fun propose_operator(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    #[view]
    public fun quote_out(
        arg0: address,
        arg1: address,
        arg2: u64
    ): (u64, u64, bool) {
        abort 0
    }

    #[view]
    public fun registry_address(): address {
        abort 0
    }

    public fun remove_liquidity(
        arg0: &signer,
        arg1: address,
        arg2: supra_framework::fungible_asset::FungibleAsset
    ): (supra_framework::fungible_asset::FungibleAsset, supra_framework::fungible_asset::FungibleAsset) {
        abort 0
    }

    public entry fun remove_liquidity_entry(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: u64,
        arg4: u64,
        arg5: u64
    ) {
        abort 0
    }

    public entry fun set_params(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: u64,
        arg4: u64,
        arg5: u64,
        arg6: u64,
        arg7: u64,
        arg8: u64,
        arg9: u64,
        arg10: u64
    ) {
        abort 0
    }

    public entry fun set_paused(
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

    public entry fun set_treasury(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public fun swap(
        arg0: &signer,
        arg1: address,
        arg2: supra_framework::fungible_asset::FungibleAsset,
        arg3: vector<u8>
    ): supra_framework::fungible_asset::FungibleAsset {
        abort 0
    }

    public entry fun swap_entry(
        arg0: &signer,
        arg1: address,
        arg2: address,
        arg3: u64,
        arg4: u64,
        arg5: u64,
        arg6: vector<u8>
    ) {
        abort 0
    }

    public entry fun swap_split_entry(
        arg0: &signer,
        arg1: address,
        arg2: address,
        arg3: u64,
        arg4: vector<address>,
        arg5: u64,
        arg6: u64,
        arg7: u64,
        arg8: vector<u8>
    ) {
        abort 0
    }
}
