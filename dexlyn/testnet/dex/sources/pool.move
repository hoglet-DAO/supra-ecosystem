/// Interface extracted from Supra testnet ABI for `0x4496a672452b0bf5eff5e1616ebfaf7695e14b02a12ed211dd4f28ac38a5d54c::pool`.
/// Signatures only; all function bodies abort.
module dexlyn_swap::pool {

    struct AcceptRewardAuthEvent has drop, store {
        pool_address: address,
        rewarder_index: u8,
        authority: address,
        timestamp: u64,
    }

    struct AddLiquidityEvent has drop, store {
        pool_address: address,
        tick_lower: dexlyn_swap::i64::I64,
        tick_upper: dexlyn_swap::i64::I64,
        liquidity: u128,
        amount_a: u64,
        amount_b: u64,
        position_index: u64,
        timestamp: u64,
    }

    struct AddLiquidityReceipt {
        pool_address: address,
        amount_a: u64,
        amount_b: u64,
    }

    struct AssetSwapEvent has drop, store {
        atob: bool,
        pool_address: address,
        swap_from: address,
        partner: std::string::String,
        amount_in: u64,
        amount_out: u64,
        ref_amount: u64,
        fee_amount: u64,
        vault_a_amount: u64,
        vault_b_amount: u64,
        timestamp: u64,
        current_sqrt_price: u128,
        current_tick: dexlyn_swap::i64::I64,
    }

    struct CalculatedSwapResult has copy, drop, store {
        amount_in: u64,
        amount_out: u64,
        fee_amount: u64,
        fee_rate: u64,
        after_sqrt_price: u128,
        is_exceed: bool,
        step_results: vector<dexlyn_swap::pool::SwapStepResult>,
    }

    struct ClosePositionEvent has drop, store {
        user: address,
        pool: address,
        position_index: u64,
        timestamp: u64,
    }

    struct CollectFeeEvent has drop, store {
        position_index: u64,
        user: address,
        pool_address: address,
        amount_a: u64,
        amount_b: u64,
        timestamp: u64,
    }

    struct CollectProtocolFeeEvent has drop, store {
        pool_address: address,
        amount_a: u64,
        amount_b: u64,
        timestamp: u64,
    }

    struct CollectRewardEvent has drop, store {
        position_index: u64,
        user: address,
        pool_address: address,
        amount: u64,
        rewarder_index: u8,
        timestamp: u64,
    }

    struct FlashSwapReceipt {
        pool_address: address,
        a2b: bool,
        partner_name: std::string::String,
        pay_amount: u64,
        ref_fee_amount: u64,
    }

    struct NftDetails has copy, drop, store {
        pool_address: address,
        index: u64,
        tick_lower: u64,
        tick_upper: u64,
        liquidity: u128,
    }

    struct OpenPositionEvent has drop, store {
        user: address,
        pool: address,
        tick_lower: dexlyn_swap::i64::I64,
        tick_upper: dexlyn_swap::i64::I64,
        position_index: u64,
        timestamp: u64,
    }

    struct Pool has key {
        index: u64,
        collection_name: std::string::String,
        asset_a: u64,
        asset_b: u64,
        tick_spacing: u64,
        fee_rate: u64,
        liquidity: u128,
        current_sqrt_price: u128,
        current_tick_index: dexlyn_swap::i64::I64,
        fee_growth_global_a: u128,
        fee_growth_global_b: u128,
        fee_protocol_asset_a: u64,
        fee_protocol_asset_b: u64,
        tick_indexes: supra_framework::table::Table<u64, supra_framework::bit_vector::BitVector>,
        ticks: supra_framework::table::Table<dexlyn_swap::i64::I64, dexlyn_swap::pool::Tick>,
        rewarder_infos: vector<dexlyn_swap::pool::Rewarder>,
        rewarder_last_updated_time: u64,
        positions: supra_framework::table::Table<u64, dexlyn_swap::pool::Position>,
        position_index: u64,
        is_pause: bool,
        uri: std::string::String,
        signer_cap: supra_framework::account::SignerCapability,
        asset_a_addr: address,
        asset_b_addr: address,
    }

    struct Position has copy, drop, store {
        pool: address,
        index: u64,
        liquidity: u128,
        tick_lower_index: dexlyn_swap::i64::I64,
        tick_upper_index: dexlyn_swap::i64::I64,
        fee_growth_inside_a: u128,
        fee_owed_a: u64,
        fee_growth_inside_b: u128,
        fee_owed_b: u64,
        rewarder_infos: vector<dexlyn_swap::pool::PositionRewarder>,
    }

    struct PositionReward has drop {
        pool_address: address,
        position_id: u64,
        fee_a: u64,
        fee_b: u64,
    }

    struct PositionRewarder has copy, drop, store {
        growth_inside: u128,
        amount_owed: u64,
    }

    struct RemoveLiquidityEvent has drop, store {
        pool_address: address,
        tick_lower: dexlyn_swap::i64::I64,
        tick_upper: dexlyn_swap::i64::I64,
        liquidity: u128,
        amount_a: u64,
        amount_b: u64,
        position_index: u64,
        timestamp: u64,
    }

    struct Rewarder has copy, drop, store {
        asset_address: address,
        authority: address,
        pending_authority: address,
        emissions_per_second: u128,
        growth_global: u128,
    }

    struct SwapResult has copy, drop {
        amount_in: u64,
        amount_out: u64,
        fee_amount: u64,
        ref_fee_amount: u64,
    }

    struct SwapStepResult has copy, drop, store {
        current_sqrt_price: u128,
        target_sqrt_price: u128,
        current_liquidity: u128,
        amount_in: u64,
        amount_out: u64,
        fee_amount: u64,
        remainer_amount: u64,
    }

    struct Tick has copy, drop, store {
        index: dexlyn_swap::i64::I64,
        sqrt_price: u128,
        liquidity_net: dexlyn_swap::i128::I128,
        liquidity_gross: u128,
        fee_growth_outside_a: u128,
        fee_growth_outside_b: u128,
        rewarders_growth_outside: vector<u128>,
    }

    struct TransferRewardAuthEvent has drop, store {
        pool_address: address,
        rewarder_index: u8,
        old_authority: address,
        new_authority: address,
        timestamp: u64,
    }

    struct UpdateEmissionEvent has drop, store {
        pool_address: address,
        rewarder_index: u8,
        emissions_per_second: u128,
        timestamp: u64,
    }

    struct UpdateFeeRateEvent has drop, store {
        pool_address: address,
        old_fee_rate: u64,
        new_fee_rate: u64,
        timestamp: u64,
    }

    public fun accept_rewarder_authority(
        arg0: &signer,
        arg1: address,
        arg2: u8
    ) {
        abort 0
    }

    public fun add_liqudity_pay_amount(
        arg0: &dexlyn_swap::pool::AddLiquidityReceipt
    ): (u64, u64) {
        abort 0
    }

    public fun add_liquidity(
        arg0: address,
        arg1: u128,
        arg2: u64
    ): dexlyn_swap::pool::AddLiquidityReceipt {
        abort 0
    }

    public fun add_liquidity_fix_asset(
        arg0: address,
        arg1: u64,
        arg2: bool,
        arg3: u64
    ): dexlyn_swap::pool::AddLiquidityReceipt {
        abort 0
    }

    #[view]
    public fun calculate_positions_fees(
        arg0: address,
        arg1: vector<u64>
    ): vector<dexlyn_swap::pool::PositionReward> {
        abort 0
    }

    #[view]
    public fun calculate_swap_result(
        arg0: address,
        arg1: bool,
        arg2: bool,
        arg3: u64
    ): dexlyn_swap::pool::CalculatedSwapResult {
        abort 0
    }

    public fun check_position_authority(
        arg0: &signer,
        arg1: address,
        arg2: u64
    ) {
        abort 0
    }

    public fun checked_close_position(
        arg0: &signer,
        arg1: address,
        arg2: u64
    ): bool {
        abort 0
    }

    public fun collect_fee(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: bool
    ): (supra_framework::fungible_asset::FungibleAsset, supra_framework::fungible_asset::FungibleAsset) {
        abort 0
    }

    public fun collect_protocol_fee(
        arg0: &signer,
        arg1: address
    ): (supra_framework::fungible_asset::FungibleAsset, supra_framework::fungible_asset::FungibleAsset) {
        abort 0
    }

    public fun collect_rewarder(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: u8,
        arg4: bool,
        arg5: address
    ): supra_framework::fungible_asset::FungibleAsset {
        abort 0
    }

    public fun fetch_positions(
        arg0: address,
        arg1: u64,
        arg2: u64
    ): (u64, vector<dexlyn_swap::pool::Position>) {
        abort 0
    }

    public fun fetch_ticks(
        arg0: address,
        arg1: u64,
        arg2: u64,
        arg3: u64
    ): (u64, u64, vector<dexlyn_swap::pool::Tick>) {
        abort 0
    }

    public fun flash_swap(
        arg0: address,
        arg1: address,
        arg2: std::string::String,
        arg3: bool,
        arg4: bool,
        arg5: u64,
        arg6: u128
    ): (supra_framework::fungible_asset::FungibleAsset, supra_framework::fungible_asset::FungibleAsset, dexlyn_swap::pool::FlashSwapReceipt) {
        abort 0
    }

    #[view]
    public fun generate_token_addresses(
        arg0: address,
        arg1: vector<u64>
    ): vector<address> {
        abort 0
    }

    #[view]
    public fun get_pool_assets(
        arg0: address
    ): (address, address) {
        abort 0
    }

    #[view]
    public fun get_pool_index(
        arg0: address
    ): u64 {
        abort 0
    }

    #[view]
    public fun get_pool_liquidity(
        arg0: address
    ): u128 {
        abort 0
    }

    #[view]
    public fun get_position_tick_range(
        arg0: address,
        arg1: u64
    ): (dexlyn_swap::i64::I64, dexlyn_swap::i64::I64) {
        abort 0
    }

    public fun get_position_tick_range_by_pool(
        arg0: &dexlyn_swap::pool::Pool,
        arg1: u64
    ): (dexlyn_swap::i64::I64, dexlyn_swap::i64::I64) {
        abort 0
    }

    #[view]
    public fun get_positions(
        arg0: address,
        arg1: vector<u64>
    ): vector<dexlyn_swap::pool::Position> {
        abort 0
    }

    #[view]
    public fun get_rewarder_len(
        arg0: address
    ): u8 {
        abort 0
    }

    #[view]
    public fun get_tick_spacing(
        arg0: address
    ): u64 {
        abort 0
    }

    public fun initialize_rewarder(
        arg0: &signer,
        arg1: address,
        arg2: address,
        arg3: u64,
        arg4: address
    ) {
        abort 0
    }

    #[view]
    public fun is_pool_exists(
        arg0: vector<address>
    ): vector<bool> {
        abort 0
    }

    public(friend) fun new(
        arg0: &signer,
        arg1: u64,
        arg2: u128,
        arg3: u64,
        arg4: std::string::String,
        arg5: supra_framework::account::SignerCapability,
        arg6: address,
        arg7: address
    ): std::string::String {
        abort 0
    }

    public fun open_position(
        arg0: &signer,
        arg1: address,
        arg2: dexlyn_swap::i64::I64,
        arg3: dexlyn_swap::i64::I64
    ): u64 {
        abort 0
    }

    public fun pause(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public fun remove_liquidity(
        arg0: &signer,
        arg1: address,
        arg2: u128,
        arg3: u64
    ): (supra_framework::fungible_asset::FungibleAsset, supra_framework::fungible_asset::FungibleAsset) {
        abort 0
    }

    public fun repay_add_liquidity(
        arg0: supra_framework::fungible_asset::FungibleAsset,
        arg1: supra_framework::fungible_asset::FungibleAsset,
        arg2: dexlyn_swap::pool::AddLiquidityReceipt
    ) {
        abort 0
    }

    public fun repay_flash_swap(
        arg0: supra_framework::fungible_asset::FungibleAsset,
        arg1: supra_framework::fungible_asset::FungibleAsset,
        arg2: dexlyn_swap::pool::FlashSwapReceipt
    ) {
        abort 0
    }

    public fun reset_init_price(
        arg0: address,
        arg1: u128
    ) {
        abort 0
    }

    public fun reset_init_price_v2(
        arg0: &signer,
        arg1: address,
        arg2: u128
    ) {
        abort 0
    }

    public fun swap_pay_amount(
        arg0: &dexlyn_swap::pool::FlashSwapReceipt
    ): u64 {
        abort 0
    }

    #[view]
    public fun swap_routing(
        arg0: vector<address>,
        arg1: bool,
        arg2: bool,
        arg3: u64
    ): (address, dexlyn_swap::pool::CalculatedSwapResult) {
        abort 0
    }

    public fun transfer_rewarder_authority(
        arg0: &signer,
        arg1: address,
        arg2: u8,
        arg3: address
    ) {
        abort 0
    }

    public fun unpause(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public fun update_emission(
        arg0: &signer,
        arg1: address,
        arg2: u8,
        arg3: u128,
        arg4: address
    ) {
        abort 0
    }

    public fun update_fee_rate(
        arg0: &signer,
        arg1: address,
        arg2: u64
    ) {
        abort 0
    }

    public fun update_pool_uri(
        arg0: &signer,
        arg1: address,
        arg2: std::string::String
    ) {
        abort 0
    }

}
