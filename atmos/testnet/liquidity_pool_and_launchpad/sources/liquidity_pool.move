/// Interface extracted from Supra testnet ABI for `0x1dea3f2de13090f2c46a22bedb9cc06f5c2487b583039851ffe8012b0fff246c::liquidity_pool`.
/// Signatures only; all function bodies abort.
module atmos::liquidity_pool {

    struct AddLiquidityEvent has drop, store {
        pool_address: address,
        coins: vector<supra_framework::object::Object<supra_framework::fungible_asset::Metadata>>,
        amounts: vector<u64>,
        minted_lp_token_amount: u64,
        pool_balances: vector<u64>,
    }

    struct AddLiquiditySimulate has drop {
        minted_lp_token_amount: u64,
        refund_amounts: vector<u64>,
    }

    struct AmpFactorChangeEvent has drop, store {
        pool_address: address,
        prev_amp_value: u64,
        new_amp_value: u64,
    }

    struct AtmosTreasuryInflowEvent has drop, store {
        asset: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        amount: u256,
    }

    struct DaoFeeAllocationPercentageChangeEvent has drop, store {
        prev_value: u64,
        new_value: u64,
    }

    struct DebugEvent has drop, store, key {
        idx_in: u64,
        idx_out: u64,
        aI: u64,
        balances: vector<u64>,
        weights: vector<u64>,
    }

    struct LaunchpadList has key {
        tokens: supra_framework::smart_table::SmartTable<supra_framework::object::Object<supra_framework::fungible_asset::Metadata>, u64>,
    }

    struct LiquidityBalancesSimulate has drop {
        pool: address,
        lp_balance: u64,
        tokens: vector<std::string::String>,
        withdrawn_amounts: vector<u64>,
    }

    struct PLACEHOLDER has key {
        dummy_field: bool,
    }

    struct Pool has key {
        extend_ref: supra_framework::object::ExtendRef,
        assets_metadata: vector<supra_framework::object::Object<supra_framework::fungible_asset::Metadata>>,
        pool_type: u8,
        swap_fee_bps: u64,
        locked: bool,
        lp_token_mint_ref: supra_framework::fungible_asset::MintRef,
        lp_token_transfer_ref: supra_framework::fungible_asset::TransferRef,
        lp_token_burn_ref: supra_framework::fungible_asset::BurnRef,
    }

    struct PoolCreationEvent has drop, store {
        pool_address: address,
        coins: vector<supra_framework::object::Object<supra_framework::fungible_asset::Metadata>>,
        amounts: vector<u64>,
        minted_lp_token_amount: u64,
        swap_fee_bps: u64,
        weights: vector<u64>,
        amp_factor: u64,
        precision_multipliers: vector<u64>,
        pool_type: u64,
    }

    struct PoolDetailsRes has drop, key {
        pool_type: u8,
        assets_metadata: vector<supra_framework::object::Object<supra_framework::fungible_asset::Metadata>>,
        weights: vector<u64>,
        amp_factor: u64,
        swap_fee_bps: u64,
        locked: bool,
    }

    struct PoolOperationsToggleEvent has drop, store {
        pool_address: address,
        is_locked: bool,
    }

    struct PoolResponse has copy, drop, store {
        pool_address: address,
        coins: vector<supra_framework::object::Object<supra_framework::fungible_asset::Metadata>>,
        pool_balances: vector<u64>,
        lp_token_supply: u64,
        amp_factor: u64,
        precision_multipliers: vector<u64>,
        weights: vector<u64>,
        swap_fee_bps: u64,
        pool_type: u8,
        locked: bool,
    }

    struct PoolSnapshotEvent has drop, store {
        pool_address: address,
        coins: vector<supra_framework::object::Object<supra_framework::fungible_asset::Metadata>>,
        pool_balances: vector<u64>,
        lp_token_supply: u64,
        amp_factor: u64,
        precision_multipliers: vector<u64>,
        weights: vector<u64>,
        swap_fee_bps: u64,
        pool_type: u8,
        locked: bool,
        timestamp: u64,
    }

    struct PoolStore has store, key {
        pools: supra_framework::smart_table::SmartTable<address, atmos::liquidity_pool::PoolResponse>,
        protocol_fee_ratio: u64,
        pools_vec: supra_framework::smart_vector::SmartVector<address>,
    }

    struct ProtocolFeeRatioChangeEvent has drop, store {
        prev_value: u64,
        new_value: u64,
    }

    struct RateLimiterConfig has drop, store, key {
        is_active: bool,
        current_qty: u128,
        window_max_qty: u128,
        token_supply_bps: u64,
        window_duration: u64,
        window_start: u64,
        window_end: u64,
    }

    struct RateLimiterStore has key {
        pools_list: supra_framework::smart_table::SmartTable<address, atmos::liquidity_pool::RateLimiterConfig>,
    }

    struct RemoveLiquidityEvent has drop, store {
        pool_address: address,
        coins: vector<supra_framework::object::Object<supra_framework::fungible_asset::Metadata>>,
        amounts: vector<u64>,
        burned_lp_token_amount: u64,
        pool_balances: vector<u64>,
    }

    struct RemoveLiquiditySimulate has drop {
        withdrawn_amounts: vector<u64>,
    }

    struct RemoveLiquiditySimulateV2 has drop {
        withdrawn_amounts: vector<u64>,
        assets: vector<supra_framework::object::Object<supra_framework::fungible_asset::Metadata>>,
    }

    struct StablePool has key {
        amp_factor: u64,
        precision_multipliers: vector<u64>,
    }

    struct SwapEvent has drop, store {
        pool_address: address,
        coins: vector<supra_framework::object::Object<supra_framework::fungible_asset::Metadata>>,
        idx_in: u64,
        idx_out: u64,
        amount_in: u64,
        amount_out: u64,
        total_fee_amount: u64,
        protocol_fee_amount: u64,
        pool_balances: vector<u64>,
    }

    struct SwapSimulate has drop {
        amount_in: u64,
        amount_in_post_fee: u64,
        amount_out: u64,
        amount_normalized_in: u128,
        amount_normalized_out: u128,
        total_fee_amount: u64,
        protocol_fee_amount: u64,
        idx_in: u64,
        idx_out: u64,
        swap_fee_bps: u64,
    }

    struct UserPoolBalancesPagigatedRes {
        user_balances: vector<atmos::liquidity_pool::UserPoolbalances>,
        next_bucket_num: std::option::Option<u64>,
        start_idx: std::option::Option<u64>,
    }

    struct UserPoolbalances {
        pool_address: address,
        lp_balance: u64,
    }

    struct WeightedPool has key {
        weights: vector<u64>,
    }

    public fun add_liquidity_stable(
        arg0: supra_framework::object::Object<atmos::liquidity_pool::Pool>,
        arg1: vector<supra_framework::fungible_asset::FungibleAsset>
    ): supra_framework::fungible_asset::FungibleAsset {
        abort 0
    }

    public fun add_liquidity_weighted(
        arg0: supra_framework::object::Object<atmos::liquidity_pool::Pool>,
        arg1: vector<supra_framework::fungible_asset::FungibleAsset>
    ): (supra_framework::fungible_asset::FungibleAsset, vector<supra_framework::fungible_asset::FungibleAsset>) {
        abort 0
    }

    public(friend) fun add_token_to_launchpad(
        arg0: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>
    ) {
        abort 0
    }

    entry fun admin_add_rate_limit_config(
        arg0: &signer,
        arg1: address,
        arg2: u64
    ) {
        abort 0
    }

    entry fun admin_disable_rate_limit(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    entry fun admin_update_rate_limit_bps(
        arg0: &signer,
        arg1: address,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun auto_update_pool_rewards(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun claim_pool_rewards(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public fun create_pool_stable(
        arg0: vector<supra_framework::fungible_asset::FungibleAsset>,
        arg1: u64,
        arg2: u64
    ): (supra_framework::object::Object<atmos::liquidity_pool::Pool>, supra_framework::fungible_asset::FungibleAsset) {
        abort 0
    }

    public fun create_pool_weighted(
        arg0: vector<supra_framework::fungible_asset::FungibleAsset>,
        arg1: vector<u64>,
        arg2: u64
    ): (supra_framework::object::Object<atmos::liquidity_pool::Pool>, supra_framework::fungible_asset::FungibleAsset) {
        abort 0
    }

    public fun deconstruct_add_liquidity_simulate(
        arg0: &atmos::liquidity_pool::AddLiquiditySimulate
    ): (u64, vector<u64>) {
        abort 0
    }

    public fun deconstruct_liquidity_balances_simulate(
        arg0: &atmos::liquidity_pool::LiquidityBalancesSimulate
    ): (address, u64, vector<std::string::String>, vector<u64>) {
        abort 0
    }

    public fun deconstruct_pool_details_res(
        arg0: &atmos::liquidity_pool::PoolDetailsRes
    ): (u8, vector<supra_framework::object::Object<supra_framework::fungible_asset::Metadata>>, vector<u64>, u64, u64, bool) {
        abort 0
    }

    public fun deconstruct_remove_liquidity_simulate(
        arg0: &atmos::liquidity_pool::RemoveLiquiditySimulate
    ): vector<u64> {
        abort 0
    }

    public fun deconstruct_swap_simulate(
        arg0: &atmos::liquidity_pool::SwapSimulate
    ): (u64, u64, u64, u128, u128, u64, u64, u64, u64, u64) {
        abort 0
    }

    #[view]
    public fun get_lp_balances(
        arg0: address,
        arg1: u64,
        arg2: u64
    ): atmos::liquidity_pool::UserPoolBalancesPagigatedRes {
        abort 0
    }

    #[view]
    public fun get_pool_asset_metadata(
        arg0: supra_framework::object::Object<atmos::liquidity_pool::Pool>
    ): vector<supra_framework::object::Object<supra_framework::fungible_asset::Metadata>> {
        abort 0
    }

    #[view]
    public fun get_pool_details(
        arg0: supra_framework::object::Object<atmos::liquidity_pool::Pool>
    ): atmos::liquidity_pool::PoolDetailsRes {
        abort 0
    }

    #[view]
    public fun get_pools(): vector<address> {
        abort 0
    }

    #[view]
    public fun get_pools_map(): supra_framework::simple_map::SimpleMap<address, atmos::liquidity_pool::PoolResponse> {
        abort 0
    }

    #[view]
    public fun get_pools_map_paged(
        arg0: u64,
        arg1: u64,
        arg2: u64
    ): (supra_framework::simple_map::SimpleMap<address, atmos::liquidity_pool::PoolResponse>, std::option::Option<u64>, std::option::Option<u64>) {
        abort 0
    }

    #[view]
    public fun get_user_lp_balances(
        arg0: address,
        arg1: address
    ): atmos::liquidity_pool::LiquidityBalancesSimulate {
        abort 0
    }

    #[view]
    public fun get_user_lp_balances_multi(
        arg0: address,
        arg1: vector<address>
    ): vector<atmos::liquidity_pool::LiquidityBalancesSimulate> {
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
    public fun is_paused_pools(): bool {
        abort 0
    }

    #[view]
    public fun is_paused_pump(): bool {
        abort 0
    }

    #[view]
    public fun lp_seed_stable(
        arg0: vector<supra_framework::object::Object<supra_framework::fungible_asset::Metadata>>,
        arg1: u64
    ): vector<u8> {
        abort 0
    }

    #[view]
    public fun lp_seed_weighted(
        arg0: vector<supra_framework::object::Object<supra_framework::fungible_asset::Metadata>>,
        arg1: vector<u64>,
        arg2: u64
    ): vector<u8> {
        abort 0
    }

    #[view]
    public fun pool_amp_factor(
        arg0: supra_framework::object::Object<atmos::liquidity_pool::Pool>
    ): u64 {
        abort 0
    }

    #[view]
    public fun pool_assets_metadata(
        arg0: supra_framework::object::Object<atmos::liquidity_pool::Pool>
    ): vector<supra_framework::object::Object<supra_framework::fungible_asset::Metadata>> {
        abort 0
    }

    #[view]
    public fun pool_balances(
        arg0: supra_framework::object::Object<atmos::liquidity_pool::Pool>
    ): vector<u64> {
        abort 0
    }

    public fun pool_balances_normalized(
        arg0: supra_framework::object::Object<atmos::liquidity_pool::Pool>
    ): vector<u128> {
        abort 0
    }

    public fun pool_exists(
        arg0: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>
    ): bool {
        abort 0
    }

    public fun pool_invariant(
        arg0: supra_framework::object::Object<atmos::liquidity_pool::Pool>
    ): u256 {
        abort 0
    }

    #[view]
    public fun pool_is_stable(
        arg0: supra_framework::object::Object<atmos::liquidity_pool::Pool>
    ): bool {
        abort 0
    }

    #[view]
    public fun pool_is_weighted(
        arg0: supra_framework::object::Object<atmos::liquidity_pool::Pool>
    ): bool {
        abort 0
    }

    #[view]
    public fun pool_locked(
        arg0: supra_framework::object::Object<atmos::liquidity_pool::Pool>
    ): bool {
        abort 0
    }

    #[view]
    public fun pool_lp_token_metadata(
        arg0: supra_framework::object::Object<atmos::liquidity_pool::Pool>
    ): supra_framework::object::Object<supra_framework::fungible_asset::Metadata> {
        abort 0
    }

    #[view]
    public fun pool_lp_token_supply(
        arg0: supra_framework::object::Object<atmos::liquidity_pool::Pool>
    ): u64 {
        abort 0
    }

    #[view]
    public fun pool_precision_multipliers(
        arg0: supra_framework::object::Object<atmos::liquidity_pool::Pool>
    ): vector<u64> {
        abort 0
    }

    #[view]
    public fun pool_size(
        arg0: supra_framework::object::Object<atmos::liquidity_pool::Pool>
    ): u64 {
        abort 0
    }

    #[view]
    public fun pool_swap_fee_bps(
        arg0: supra_framework::object::Object<atmos::liquidity_pool::Pool>
    ): u64 {
        abort 0
    }

    #[view]
    public fun pool_type(
        arg0: supra_framework::object::Object<atmos::liquidity_pool::Pool>
    ): u8 {
        abort 0
    }

    #[view]
    public fun pool_weights(
        arg0: supra_framework::object::Object<atmos::liquidity_pool::Pool>
    ): vector<u64> {
        abort 0
    }

    #[view]
    public fun protocol_fee_ratio(): u64 {
        abort 0
    }

    public fun remove_liquidity(
        arg0: supra_framework::object::Object<atmos::liquidity_pool::Pool>,
        arg1: supra_framework::fungible_asset::FungibleAsset
    ): vector<supra_framework::fungible_asset::FungibleAsset> {
        abort 0
    }

    public fun set_pool_is_locked(
        arg0: &signer,
        arg1: supra_framework::object::Object<atmos::liquidity_pool::Pool>,
        arg2: bool
    ) {
        abort 0
    }

    public fun set_stable_pool_amp_factor_internal(
        arg0: &signer,
        arg1: supra_framework::object::Object<atmos::liquidity_pool::Pool>,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun set_swap_fee_protocol_allocation_bps(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    #[view]
    public fun simulate_add_liquidity_stable_pool(
        arg0: supra_framework::object::Object<atmos::liquidity_pool::Pool>,
        arg1: vector<address>,
        arg2: vector<u64>
    ): atmos::liquidity_pool::AddLiquiditySimulate {
        abort 0
    }

    #[view]
    public fun simulate_add_liquidity_weighted_pool(
        arg0: supra_framework::object::Object<atmos::liquidity_pool::Pool>,
        arg1: vector<address>,
        arg2: vector<u64>
    ): atmos::liquidity_pool::AddLiquiditySimulate {
        abort 0
    }

    #[view]
    public fun simulate_remove_liquidity(
        arg0: supra_framework::object::Object<atmos::liquidity_pool::Pool>,
        arg1: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg2: u64
    ): atmos::liquidity_pool::RemoveLiquiditySimulate {
        abort 0
    }

    public fun simulate_remove_liquidity_v2(
        arg0: address,
        arg1: u64
    ): (vector<u64>, vector<supra_framework::object::Object<supra_framework::fungible_asset::Metadata>>) {
        abort 0
    }

    #[view]
    public fun simulate_swap_exact_in_stable(
        arg0: supra_framework::object::Object<atmos::liquidity_pool::Pool>,
        arg1: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg2: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg3: u64,
        arg4: std::option::Option<address>
    ): atmos::liquidity_pool::SwapSimulate {
        abort 0
    }

    #[view]
    public fun simulate_swap_exact_in_weighted(
        arg0: supra_framework::object::Object<atmos::liquidity_pool::Pool>,
        arg1: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg2: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg3: u64,
        arg4: std::option::Option<address>
    ): atmos::liquidity_pool::SwapSimulate {
        abort 0
    }

    #[view]
    public fun simulate_swap_exact_out_stable(
        arg0: supra_framework::object::Object<atmos::liquidity_pool::Pool>,
        arg1: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg2: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg3: u64,
        arg4: std::option::Option<address>
    ): atmos::liquidity_pool::SwapSimulate {
        abort 0
    }

    #[view]
    public fun simulate_swap_exact_out_weighted(
        arg0: supra_framework::object::Object<atmos::liquidity_pool::Pool>,
        arg1: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg2: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg3: u64,
        arg4: std::option::Option<address>
    ): atmos::liquidity_pool::SwapSimulate {
        abort 0
    }

    public fun stable_pool_exists(
        arg0: vector<supra_framework::object::Object<supra_framework::fungible_asset::Metadata>>,
        arg1: u64
    ): bool {
        abort 0
    }

    public fun swap_exact_in_stable(
        arg0: &signer,
        arg1: supra_framework::object::Object<atmos::liquidity_pool::Pool>,
        arg2: supra_framework::fungible_asset::FungibleAsset,
        arg3: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>
    ): supra_framework::fungible_asset::FungibleAsset {
        abort 0
    }

    public fun swap_exact_in_weighted(
        arg0: &signer,
        arg1: supra_framework::object::Object<atmos::liquidity_pool::Pool>,
        arg2: supra_framework::fungible_asset::FungibleAsset,
        arg3: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>
    ): supra_framework::fungible_asset::FungibleAsset {
        abort 0
    }

    public fun swap_exact_out_stable(
        arg0: &signer,
        arg1: supra_framework::object::Object<atmos::liquidity_pool::Pool>,
        arg2: supra_framework::fungible_asset::FungibleAsset,
        arg3: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg4: u64
    ): (supra_framework::fungible_asset::FungibleAsset, supra_framework::fungible_asset::FungibleAsset) {
        abort 0
    }

    public fun swap_exact_out_weighted(
        arg0: &signer,
        arg1: supra_framework::object::Object<atmos::liquidity_pool::Pool>,
        arg2: supra_framework::fungible_asset::FungibleAsset,
        arg3: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg4: u64
    ): (supra_framework::fungible_asset::FungibleAsset, supra_framework::fungible_asset::FungibleAsset) {
        abort 0
    }

    public(friend) fun update_token_to_bonded(
        arg0: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>
    ) {
        abort 0
    }

    #[view]
    public fun validate_token_status_launchpad(
        arg0: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>
    ): bool {
        abort 0
    }

    #[view]
    public fun weighted_pool_exists(
        arg0: vector<supra_framework::object::Object<supra_framework::fungible_asset::Metadata>>,
        arg1: vector<u64>,
        arg2: u64
    ): bool {
        abort 0
    }

}
