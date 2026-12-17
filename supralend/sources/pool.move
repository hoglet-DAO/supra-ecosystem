/// Interface extracted from Supra mainnet ABI for `0x34a7ba846d2fbcdb35e36e5c4f6bd3860cb44e615172180ba888fa76584c9439::pool`.
/// Signatures only (not original source); all function bodies abort.
module supralend::pool {

    struct AccruedMap has drop, store {
        lend_positon: supra_framework::simple_map::SimpleMap<supra_framework::string::String, u64>,
        borrow_position: supra_framework::simple_map::SimpleMap<supra_framework::string::String, u64>,
    }

    struct Borrow has copy, drop, store {
        coin_name: supra_framework::string::String,
        borrow_amount: u64,
        interest_accumulated: u64,
        last_interest_rate_index: supralend::fixed_point64::FixedPoint64,
    }

    struct BorrowEvent has drop, store {
        signer_address: address,
        position_id: u64,
        amount: u64,
        coin_name: supra_framework::string::String,
    }

    struct CoinsMap has key {
        coins_map: supra_framework::simple_map::SimpleMap<supra_framework::string::String, supra_framework::string::String>,
    }

    struct DoubleSlopeIRM has drop, store {
        base_borrow_rate: u64,
        borrow_multiplier: u64,
        jump_multiplier: u64,
        jump_utilization: u64,
    }

    struct EfficiencyMode has drop, store {
        id: u64,
        collateral_factor: u64,
        liquidation_factor: u64,
        liquidation_bonus: u64,
    }

    struct EfficiencyModeMap has key {
        efficiency_mode_map: supra_framework::simple_map::SimpleMap<u64, supralend::pool::EfficiencyMode>,
    }

    struct FlashLoan<phantom T0> {
        signer_address: address,
        loan_amount: u64,
        coin_name: supra_framework::string::String,
    }

    struct FlashLoanEvent has drop, store {
        signer_address: address,
        loan_amount: u64,
        coin_name: supra_framework::string::String,
    }

    struct FlashLoanFA {
        signer_address: address,
        loan_amount: u64,
        coin_name: supra_framework::string::String,
    }

    struct FlashLoanFee has key {
        flash_loan_fee: u64,
    }

    struct IRMMap has key {
        irm_map: supra_framework::simple_map::SimpleMap<supra_framework::string::String, supralend::pool::DoubleSlopeIRM>,
    }

    struct LendEvent has drop, store {
        signer_address: address,
        position_id: u64,
        amount: u64,
        coin_name: supra_framework::string::String,
    }

    struct LiquidationEvent has drop, store {
        liquidator_address: address,
        borrower_address: address,
        liquidator_position_id: u64,
        borrower_position_id: u64,
        borrow_coin: supra_framework::string::String,
        collateral_coin: supra_framework::string::String,
        liquidator_lend_shares: u64,
        borrower_lend_shares: u64,
        repay_amount: u64,
    }

    struct PoolConfig has copy, drop, store {
        is_paused: bool,
        supra_identifier: u32,
        asset_type: u64,
        decimals: u64,
        collateral_factor: u64,
        max_lend: u64,
        max_borrow: u64,
        total_lend: u64,
        total_shares: u64,
        total_borrow: u64,
        total_reserve: u64,
        efficiency_mode: u64,
        interest_fee: u64,
        interest_rate_last_updated: u64,
        last_interest_rate_index: supralend::fixed_point64::FixedPoint64,
        liquidation_factor: u64,
        repay_factor: u64,
        liquidation_bonus: u64,
        liquidation_fee: u64,
    }

    struct PoolConfigsMap has copy, key {
        pool_configs_map: supra_framework::simple_map::SimpleMap<supra_framework::string::String, supralend::pool::PoolConfig>,
    }

    struct RepayEvent has drop, store {
        signer_address: address,
        position_id: u64,
        amount: u64,
        coin_name: supra_framework::string::String,
    }

    struct UserEfficiencyModeMap has key {
        user_efficiency_mode_map: supra_framework::simple_map::SimpleMap<u64, u64>,
    }

    struct UserPosition has copy, drop, store {
        position_name: supra_framework::string::String,
        lend_positions: supra_framework::simple_map::SimpleMap<supra_framework::string::String, u64>,
        borrow_positions: supra_framework::simple_map::SimpleMap<supra_framework::string::String, supralend::pool::Borrow>,
    }

    struct UserPositionsMap has copy, key {
        user_position_ids: vector<u64>,
        positions_map: supra_framework::simple_map::SimpleMap<u64, supralend::pool::UserPosition>,
    }

    struct WithdrawEvent has drop, store {
        signer_address: address,
        position_id: u64,
        amount: u64,
        coin_name: supra_framework::string::String,
    }

    public entry fun add_efficiency_mode(
        arg0: &signer,
        arg1: u64,
        arg2: u64,
        arg3: u64,
        arg4: u64
    ) {
        abort 0
    }

    public fun address_to_string(
        arg0: address
    ): supra_framework::string::String {
        abort 0
    }

    public entry fun batch_claim_rewards<T0>(
        arg0: &signer,
        arg1: vector<supra_framework::string::String>,
        arg2: vector<supra_framework::string::String>
    ) {
        abort 0
    }

    public entry fun batch_claim_rewards_1<T0, T1>(
        arg0: &signer,
        arg1: vector<supra_framework::string::String>,
        arg2: vector<supra_framework::string::String>,
        arg3: vector<supra_framework::string::String>,
        arg4: vector<supra_framework::string::String>
    ) {
        abort 0
    }

    #[view]
    public fun batch_interest_rates(
        arg0: vector<supra_framework::string::String>
    ): vector<vector<u64>> {
        abort 0
    }

    #[view]
    public fun batch_pool_details(
        arg0: vector<supra_framework::string::String>
    ): vector<vector<u64>> {
        abort 0
    }

    public entry fun borrow<T0>(
        arg0: &signer,
        arg1: u64,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun borrow_fa(
        arg0: &signer,
        arg1: u64,
        arg2: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg3: u64
    ) {
        abort 0
    }

    #[view]
    public fun borrow_pool_view(): supralend::pool::PoolConfigsMap {
        abort 0
    }

    #[view]
    public fun borrow_rate(
        arg0: supra_framework::string::String
    ): supralend::fixed_point64::FixedPoint64 {
        abort 0
    }

    public entry fun change_pool_borrow_cap(
        arg0: &signer,
        arg1: supra_framework::string::String,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun change_pool_caps(
        arg0: &signer,
        arg1: supra_framework::string::String,
        arg2: u64,
        arg3: u64
    ) {
        abort 0
    }

    public entry fun change_pool_efficiency_mode<T0>(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun change_pool_lend_cap(
        arg0: &signer,
        arg1: supra_framework::string::String,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun change_pool_supra_identifier(
        arg0: &signer,
        arg1: supra_framework::string::String,
        arg2: u32
    ) {
        abort 0
    }

    public entry fun change_position_name<T0>(
        arg0: &signer,
        arg1: u64,
        arg2: supra_framework::string::String
    ) {
        abort 0
    }

    public entry fun claim_rewards<T0>(
        arg0: &signer,
        arg1: supra_framework::string::String,
        arg2: supra_framework::string::String
    ) {
        abort 0
    }

    #[view]
    public fun coins_to_shares(
        arg0: supra_framework::string::String,
        arg1: u64
    ): u64 {
        abort 0
    }

    public(friend) fun create_new_position(
        arg0: &signer,
        arg1: supra_framework::string::String
    ): u64 {
        abort 0
    }

    public entry fun create_pool<T0>(
        arg0: &signer,
        arg1: u64,
        arg2: u64,
        arg3: u64,
        arg4: u64,
        arg5: u64,
        arg6: u64,
        arg7: u64,
        arg8: u64,
        arg9: u64,
        arg10: u64,
        arg11: u64,
        arg12: u64,
        arg13: u64,
        arg14: u64,
        arg15: u64,
        arg16: u32
    ) {
        abort 0
    }

    public entry fun create_pool_fa(
        arg0: &signer,
        arg1: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg2: u64,
        arg3: u64,
        arg4: u64,
        arg5: u64,
        arg6: u64,
        arg7: u64,
        arg8: u64,
        arg9: u64,
        arg10: u64,
        arg11: u64,
        arg12: u64,
        arg13: u64,
        arg14: u64,
        arg15: u64,
        arg16: u64,
        arg17: u32
    ) {
        abort 0
    }

    public entry fun create_pool_fa_new(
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
        arg10: u64,
        arg11: u64,
        arg12: u64,
        arg13: u64,
        arg14: u64,
        arg15: u64,
        arg16: u64,
        arg17: u32
    ) {
        abort 0
    }

    public entry fun disable_user_efficiency_mode(
        arg0: &signer,
        arg1: u64,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun enable_user_efficiency_mode(
        arg0: &signer,
        arg1: u64,
        arg2: u64
    ) {
        abort 0
    }

    #[view]
    public fun exchange_rate(
        arg0: supra_framework::string::String
    ): (u64, u64) {
        abort 0
    }

    #[view]
    public fun get_accrued_user_interest(
        arg0: address,
        arg1: u64
    ): supralend::pool::AccruedMap {
        abort 0
    }

    #[view]
    public fun get_interest_rates(
        arg0: supra_framework::string::String
    ): (u64, u64) {
        abort 0
    }

    #[view]
    public fun get_liquidation_shares(
        arg0: supra_framework::string::String,
        arg1: supra_framework::string::String,
        arg2: u64
    ): u64 {
        abort 0
    }

    #[view]
    public fun get_pool_asset_type(
        arg0: supra_framework::string::String
    ): u64 {
        abort 0
    }

    #[view]
    public fun get_user_points(
        arg0: address
    ): (u64, u64) {
        abort 0
    }

    public fun initiate_flash_loan<T0>(
        arg0: &signer,
        arg1: u64
    ): supralend::pool::FlashLoan<T0> {
        abort 0
    }

    public fun initiate_flash_loan_fa(
        arg0: &signer,
        arg1: u64,
        arg2: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>
    ): supralend::pool::FlashLoanFA {
        abort 0
    }

    public(friend) fun initiate_flash_loan_fa_internal(
        arg0: &signer,
        arg1: u64,
        arg2: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>
    ): supralend::pool::FlashLoanFA {
        abort 0
    }

    public(friend) fun initiate_flash_loan_internal<T0>(
        arg0: &signer,
        arg1: u64
    ): supralend::pool::FlashLoan<T0> {
        abort 0
    }

    public entry fun lend<T0>(
        arg0: &signer,
        arg1: u64,
        arg2: u64,
        arg3: bool
    ) {
        abort 0
    }

    public entry fun lend_fa(
        arg0: &signer,
        arg1: u64,
        arg2: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg3: bool,
        arg4: u64
    ) {
        abort 0
    }

    public entry fun lend_fa_addr(
        arg0: &signer,
        arg1: u64,
        arg2: address,
        arg3: bool,
        arg4: u64
    ) {
        abort 0
    }

    #[view]
    public fun lend_rate(
        arg0: supra_framework::string::String
    ): supralend::fixed_point64::FixedPoint64 {
        abort 0
    }

    public entry fun liquidate<T0>(
        arg0: &signer,
        arg1: u64,
        arg2: bool,
        arg3: address,
        arg4: supra_framework::string::String,
        arg5: u64,
        arg6: u64
    ) {
        abort 0
    }

    public entry fun liquidate_fa(
        arg0: &signer,
        arg1: u64,
        arg2: bool,
        arg3: address,
        arg4: supra_framework::string::String,
        arg5: supra_framework::string::String,
        arg6: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg7: u64,
        arg8: u64
    ) {
        abort 0
    }

    public entry fun liquidate_fa_addr(
        arg0: &signer,
        arg1: u64,
        arg2: bool,
        arg3: address,
        arg4: supra_framework::string::String,
        arg5: supra_framework::string::String,
        arg6: address,
        arg7: u64,
        arg8: u64
    ) {
        abort 0
    }

    public fun liquidate_helper<T0>(
        arg0: &signer,
        arg1: u64,
        arg2: bool,
        arg3: address,
        arg4: supra_framework::string::String,
        arg5: u64,
        arg6: u64
    ): (u64, u64) {
        abort 0
    }

    public fun liquidate_helper_fa(
        arg0: &signer,
        arg1: u64,
        arg2: bool,
        arg3: address,
        arg4: supra_framework::string::String,
        arg5: supra_framework::string::String,
        arg6: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg7: u64,
        arg8: u64
    ): (u64, u64) {
        abort 0
    }

    #[view]
    public fun pool_details(
        arg0: supra_framework::string::String
    ): (u64, u64, u64) {
        abort 0
    }

    public entry fun repay<T0>(
        arg0: &signer,
        arg1: u64,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun repay_fa(
        arg0: &signer,
        arg1: u64,
        arg2: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg3: u64
    ) {
        abort 0
    }

    public entry fun set_coin_mapping(
        arg0: &signer,
        arg1: supra_framework::string::String,
        arg2: supra_framework::string::String
    ) {
        abort 0
    }

    public entry fun set_flash_loan_fee(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    #[view]
    public fun shares_to_coins(
        arg0: supra_framework::string::String,
        arg1: u64
    ): u64 {
        abort 0
    }

    public fun terminate_flash_loan<T0>(
        arg0: &signer,
        arg1: supralend::pool::FlashLoan<T0>
    ) {
        abort 0
    }

    public fun terminate_flash_loan_fa(
        arg0: &signer,
        arg1: supralend::pool::FlashLoanFA,
        arg2: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>
    ) {
        abort 0
    }

    public entry fun toggle_pause(
        arg0: &signer,
        arg1: supra_framework::string::String
    ) {
        abort 0
    }

    #[view]
    public fun total_lend_for_coin(
        arg0: address,
        arg1: supra_framework::string::String
    ): u64 {
        abort 0
    }

    public entry fun update_pool<T0>(
        arg0: &signer,
        arg1: bool,
        arg2: u64,
        arg3: u64,
        arg4: u64,
        arg5: u64,
        arg6: u64,
        arg7: u64,
        arg8: u64,
        arg9: u64,
        arg10: u64,
        arg11: u64,
        arg12: u64,
        arg13: u64,
        arg14: u64,
        arg15: u32
    ) {
        abort 0
    }

    public entry fun update_pool_irm<T0>(
        arg0: &signer,
        arg1: u64,
        arg2: u64,
        arg3: u64,
        arg4: u64
    ) {
        abort 0
    }

    public entry fun update_pool_irm_fa(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: u64,
        arg4: u64,
        arg5: u64
    ) {
        abort 0
    }

    #[view]
    public fun user_borrow_position(
        arg0: address,
        arg1: u64,
        arg2: supra_framework::string::String
    ): (u64, u64) {
        abort 0
    }

    #[view]
    public fun user_lend_position(
        arg0: address,
        arg1: u64,
        arg2: supra_framework::string::String
    ): u64 {
        abort 0
    }

    #[view]
    public fun user_position_details(
        arg0: address,
        arg1: u64
    ): supralend::pool::UserPosition {
        abort 0
    }

    #[view]
    public fun user_position_display(
        arg0: address,
        arg1: u64
    ): supralend::pool::UserPosition {
        abort 0
    }

    #[view]
    public fun user_position_ids(
        arg0: address
    ): vector<u64> {
        abort 0
    }

    #[view]
    public fun user_positions_map(
        arg0: address
    ): supralend::pool::UserPositionsMap {
        abort 0
    }

    #[view]
    public fun utilization(
        arg0: supra_framework::string::String
    ): supralend::fixed_point64::FixedPoint64 {
        abort 0
    }

    public entry fun withdraw<T0>(
        arg0: &signer,
        arg1: u64,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun withdraw_fa(
        arg0: &signer,
        arg1: u64,
        arg2: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg3: u64
    ) {
        abort 0
    }

    public entry fun withdraw_total_reserve<T0>(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun withdraw_total_reserve_fa(
        arg0: &signer,
        arg1: supra_framework::string::String,
        arg2: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg3: u64
    ) {
        abort 0
    }
}
