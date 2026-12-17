/// Interface extracted from Supra mainnet ABI for `0xe30a26a598182ea2e7d8b984d261ecca63c595e1c0c8a9b5f8b51b7387ed4c48::launch_pool`.
/// Signatures only; all function bodies abort.
module dex::launch_pool {

    struct Burn has drop, store {
        pool: address,
        who: address,
        amount_a: u64,
        amount_b: u64,
        lp: u64,
    }

    struct Config has key {
        creation_paused: bool,
        flash_open: bool,
        flash_callers: vector<address>,
    }

    struct FeeSplit has drop, store {
        pool: address,
        asset: address,
        protocol: u64,
        creator: u64,
        lp: u64,
    }

    struct Flash {
        pool: address,
        asset: address,
        amount: u64,
        fee: u64,
    }

    struct FlashLoan has drop, store {
        pool: address,
        who: address,
        asset: address,
        amount: u64,
        fee: u64,
    }

    struct LaunchPool has key {
        asset_a: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        asset_b: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        store_a: supra_framework::object::Object<supra_framework::fungible_asset::FungibleStore>,
        store_b: supra_framework::object::Object<supra_framework::fungible_asset::FungibleStore>,
        reserve_a: u64,
        reserve_b: u64,
        weight_a: u64,
        fee_bps: u64,
        creator: address,
        launch_token: address,
        tax_start_bps: u64,
        tax_secs: u64,
        cap_bps: u64,
        cap_secs: u64,
        creator_share_bps: u64,
        created_at: u64,
        swaps_paused: bool,
        locked: bool,
        volume_a: u128,
        volume_b: u128,
        index: u64,
    }

    struct Mint has drop, store {
        pool: address,
        who: address,
        amount_a: u64,
        amount_b: u64,
        lp: u64,
    }

    struct PoolCreated has drop, store {
        pool: address,
        asset_a: address,
        asset_b: address,
        weight_a: u64,
        fee_bps: u64,
        creator: address,
        launch_token: address,
        tax_start_bps: u64,
        tax_secs: u64,
        cap_bps: u64,
        cap_secs: u64,
        creator_share_bps: u64,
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
        weight_a: u64,
        fee_bps: u64,
        creator: address,
        launch_token: address,
        tax_start_bps: u64,
        tax_secs: u64,
        cap_bps: u64,
        cap_secs: u64,
        creator_share_bps: u64,
        created_at: u64,
        swaps_paused: bool,
        locked: bool,
        lp_supply: u128,
        volume_a: u128,
        volume_b: u128,
        index: u64,
    }

    struct PoolPaused has drop, store {
        pool: address,
        swaps_paused: bool,
    }

    struct PoolRefs has key {
        extend_ref: supra_framework::object::ExtendRef,
        mint_ref: supra_framework::fungible_asset::MintRef,
        burn_ref: supra_framework::fungible_asset::BurnRef,
    }

    struct Registry has key {
        extend_ref: supra_framework::object::ExtendRef,
        pools: supra_framework::table::Table<u64, address>,
        count: u64,
    }

    struct SettingsChanged has drop, store {
        creation_paused: bool,
        flash_open: bool,
        flash_callers: vector<address>,
    }

    struct Swap has drop, store {
        pool: address,
        who: address,
        asset_in: address,
        amount_in: u64,
        asset_out: address,
        amount_out: u64,
        fee: u64,
        fee_bps: u64,
    }

    struct Sync has drop, store {
        pool: address,
        reserve_a: u64,
        reserve_b: u64,
    }

    public fun add_liquidity(
        arg0: &signer,
        arg1: supra_framework::object::Object<dex::launch_pool::LaunchPool>,
        arg2: supra_framework::fungible_asset::FungibleAsset,
        arg3: supra_framework::fungible_asset::FungibleAsset
    ): (supra_framework::fungible_asset::FungibleAsset, supra_framework::fungible_asset::FungibleAsset, supra_framework::fungible_asset::FungibleAsset) {
        abort 0
    }

    public entry fun add_liquidity_entry(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: u64,
        arg4: u64,
        arg5: u64
    ) {
        abort 0
    }

    public fun amounts(
        arg0: u64,
        arg1: u64,
        arg2: u64,
        arg3: u64,
        arg4: u64,
        arg5: u64,
        arg6: bool
    ): (u64, u64) {
        abort 0
    }

    #[view]
    public fun asset_a_of(
        arg0: address
    ): address {
        abort 0
    }

    #[view]
    public fun can_borrow(
        arg0: address
    ): bool {
        abort 0
    }

    public fun create(
        arg0: &signer,
        arg1: supra_framework::fungible_asset::FungibleAsset,
        arg2: supra_framework::fungible_asset::FungibleAsset,
        arg3: u64,
        arg4: u64,
        arg5: address,
        arg6: u64,
        arg7: u64,
        arg8: u64,
        arg9: u64,
        arg10: u64
    ): (supra_framework::object::Object<dex::launch_pool::LaunchPool>, supra_framework::fungible_asset::FungibleAsset) {
        abort 0
    }

    public entry fun create_entry(
        arg0: &signer,
        arg1: address,
        arg2: address,
        arg3: u64,
        arg4: u64,
        arg5: u64,
        arg6: u64,
        arg7: address,
        arg8: u64,
        arg9: u64,
        arg10: u64,
        arg11: u64,
        arg12: u64,
        arg13: u64
    ) {
        abort 0
    }

    public fun flash(
        arg0: &signer,
        arg1: supra_framework::object::Object<dex::launch_pool::LaunchPool>,
        arg2: address,
        arg3: u64
    ): (supra_framework::fungible_asset::FungibleAsset, dex::launch_pool::Flash) {
        abort 0
    }

    #[view]
    public fun is_pool(
        arg0: address
    ): bool {
        abort 0
    }

    #[view]
    public fun pool_count(): u64 {
        abort 0
    }

    #[view]
    public fun pool_for(
        arg0: address,
        arg1: address,
        arg2: address,
        arg3: u64,
        arg4: u64
    ): address {
        abort 0
    }

    #[view]
    public fun pool_info(
        arg0: address
    ): dex::launch_pool::PoolInfo {
        abort 0
    }

    #[view]
    public fun pool_list(
        arg0: u64,
        arg1: u64
    ): vector<dex::launch_pool::PoolInfo> {
        abort 0
    }

    #[view]
    public fun quote_out(
        arg0: address,
        arg1: address,
        arg2: u64
    ): (u64, u64) {
        abort 0
    }

    #[view]
    public fun registry_address(): address {
        abort 0
    }

    public fun remove_liquidity(
        arg0: &signer,
        arg1: supra_framework::object::Object<dex::launch_pool::LaunchPool>,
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

    public fun repay(
        arg0: dex::launch_pool::Flash,
        arg1: supra_framework::fungible_asset::FungibleAsset
    ) {
        abort 0
    }

    public entry fun set_creation_paused(
        arg0: &signer,
        arg1: bool
    ) {
        abort 0
    }

    public entry fun set_flash(
        arg0: &signer,
        arg1: bool,
        arg2: vector<address>
    ) {
        abort 0
    }

    public entry fun set_pool_paused(
        arg0: &signer,
        arg1: address,
        arg2: bool
    ) {
        abort 0
    }

    #[view]
    public fun settings(): (bool, bool, vector<address>) {
        abort 0
    }

    public fun swap(
        arg0: &signer,
        arg1: supra_framework::object::Object<dex::launch_pool::LaunchPool>,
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

    public entry fun swap_path(
        arg0: &signer,
        arg1: vector<address>,
        arg2: vector<u8>,
        arg3: address,
        arg4: u64,
        arg5: u64,
        arg6: u64
    ) {
        abort 0
    }

    public fun weighted_out(
        arg0: u64,
        arg1: u64,
        arg2: u64,
        arg3: u64,
        arg4: u64
    ): u64 {
        abort 0
    }
}
