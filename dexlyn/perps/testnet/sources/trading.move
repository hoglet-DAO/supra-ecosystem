/// Interface extracted from Supra testnet ABI for `0x7d9ce413dfde11c1cd75aa46f1b79864f0717dc0b99de086359b51e922fbf03d::trading`.
/// Signatures only; all function bodies abort.
module dexlyn::trading {

    struct AdminCapability<phantom T0, phantom T1> has copy, drop, store {
        dummy_field: bool,
    }

    struct CancelOrderEvent has copy, drop, store {
        uid: u64,
        event_type: u64,
        pair_type: supra_framework::type_info::TypeInfo,
        collateral_type: supra_framework::type_info::TypeInfo,
        user: address,
        order_id: u64,
        size_delta: u64,
        collateral_delta: u64,
        price: u64,
        is_long: bool,
        is_increase: bool,
        is_market: bool,
        timestamp: u64,
        id: u64,
    }

    struct CapabilityProvider has copy, drop, store {
        dummy_field: bool,
    }

    struct ExecuteCapability<phantom T0, phantom T1> has copy, drop, store {
        dummy_field: bool,
    }

    struct ExecuteCapabilityV2<phantom T0> has copy, drop, store {
        dummy_field: bool,
    }

    struct MaxFundingVelocityUpdate has drop, store {
        pair_type: supra_framework::type_info::TypeInfo,
        collateral_type: supra_framework::type_info::TypeInfo,
        new_max_funding_velocity: u64,
        old_max_funding_velocity: u64,
        timestamp: u64,
    }

    struct Order has copy, store {
        uid: u64,
        user: address,
        size_delta: u64,
        collateral_delta: u64,
        price: u64,
        is_long: bool,
        is_increase: bool,
        is_market: bool,
        can_execute_above_price: bool,
        stop_loss_trigger_price: u64,
        take_profit_trigger_price: u64,
        created_timestamp: u64,
    }

    struct OrderKey has copy, drop, store {
        pair_type: supra_framework::type_info::TypeInfo,
        collateral_type: supra_framework::type_info::TypeInfo,
        order_id: u64,
    }

    struct PairInfo<phantom T0, phantom T1> has key {
        paused: bool,
        min_leverage: u64,
        max_leverage: u64,
        maker_fee: u64,
        taker_fee: u64,
        rollover_fee_per_timestamp: u64,
        skew_factor: u64,
        max_funding_velocity: u64,
        max_open_interest: u64,
        market_depth_above: u64,
        market_depth_below: u64,
        execute_time_limit: u64,
        liquidate_threshold: u64,
        maximum_profit: u64,
        minimum_order_collateral: u64,
        minimum_position_collateral: u64,
        minimum_position_size: u64,
        maximum_position_collateral: u64,
        execution_fee: u64,
    }

    struct PairInfoV2<phantom T0, phantom T1> has key {
        params: supra_framework::simple_map::SimpleMap<std::string::String, vector<u8>>,
    }

    struct PairState<phantom T0, phantom T1> has key {
        next_order_id: u64,
        long_open_interest: u64,
        short_open_interest: u64,
        funding_rate: u64,
        funding_rate_positive: bool,
        acc_funding_fee_per_size: u64,
        acc_funding_fee_per_size_positive: bool,
        acc_rollover_fee_per_collateral: u64,
        last_accrue_timestamp: u64,
        orders: supra_framework::table::Table<u64, dexlyn::trading::Order>,
        long_positions: supra_framework::table::Table<address, dexlyn::trading::Position>,
        short_positions: supra_framework::table::Table<address, dexlyn::trading::Position>,
    }

    struct PlaceOrderEvent has copy, drop, store {
        uid: u64,
        pair_type: supra_framework::type_info::TypeInfo,
        collateral_type: supra_framework::type_info::TypeInfo,
        user: address,
        order_id: u64,
        size_delta: u64,
        collateral_delta: u64,
        price: u64,
        is_long: bool,
        is_increase: bool,
        is_market: bool,
        timestamp: u64,
        id: u64,
    }

    struct Position has store {
        uid: u64,
        size: u64,
        collateral: u64,
        avg_price: u64,
        last_execute_timestamp: u64,
        acc_rollover_fee_per_collateral: u64,
        acc_funding_fee_per_size: u64,
        acc_funding_fee_per_size_positive: bool,
        stop_loss_trigger_price: u64,
        take_profit_trigger_price: u64,
    }

    struct PositionAuthorityEvent has copy, drop, store {
        id: u64,
        uid: u64,
        order_id: u64,
        suprans: std::option::Option<std::string::String>,
        size_delta: u64,
        event_type: u64,
        pair_type: supra_framework::type_info::TypeInfo,
        collateral_type: supra_framework::type_info::TypeInfo,
        user: address,
        timestamp: u64,
    }

    struct PositionEvent has copy, drop, store {
        uid: u64,
        event_type: u64,
        pair_type: supra_framework::type_info::TypeInfo,
        collateral_type: supra_framework::type_info::TypeInfo,
        user: address,
        order_id: u64,
        is_long: bool,
        price: u64,
        original_size: u64,
        size_delta: u64,
        original_collateral: u64,
        collateral_delta: u64,
        is_increase: bool,
        is_partial: bool,
        pnl_without_fee: u64,
        is_profit: bool,
        entry_exit_fee: u64,
        funding_fee: u64,
        is_funding_fee_profit: bool,
        rollover_fee: u64,
        long_open_interest: u64,
        short_open_interest: u64,
        take_profit_trigger_price: u64,
        stop_loss_trigger_price: u64,
        timestamp: u64,
        effective_size: u64,
        effective_collateral: u64,
        avg_price: u64,
        acc_rollover_fee_per_collateral: u64,
        acc_funding_fee_per_size: u64,
        acc_funding_fee_per_size_positive: bool,
        id: u64,
    }

    struct SkewFactorUpdate has drop, store {
        pair_type: supra_framework::type_info::TypeInfo,
        collateral_type: supra_framework::type_info::TypeInfo,
        new_skew_factor: u64,
        old_skew_factor: u64,
        timestamp: u64,
    }

    struct TradingEvents has key {
        uid_sequence: u64,
        place_order_index: u64,
        position_index: u64,
        tp_sl_index: u64,
        cancel_order_index: u64,
    }

    struct UpdateTPSLEvent has drop, store {
        uid: u64,
        pair_type: supra_framework::type_info::TypeInfo,
        collateral_type: supra_framework::type_info::TypeInfo,
        user: address,
        is_long: bool,
        take_profit_trigger_price: u64,
        stop_loss_trigger_price: u64,
        timestamp: u64,
        id: u64,
    }

    struct UserPositionKey has copy, drop, store {
        pair_type: supra_framework::type_info::TypeInfo,
        collateral_type: supra_framework::type_info::TypeInfo,
        is_long: bool,
    }

    struct UserStates has key {
        order_keys: vector<dexlyn::trading::OrderKey>,
        user_position_keys: vector<dexlyn::trading::UserPositionKey>,
    }

    public fun cancel_order<T0, T1>(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public fun cancel_order_v3<T0, T1>(
        arg0: &signer,
        arg1: address,
        arg2: u64
    ) {
        abort 0
    }

    public fun execute_exit_position<T0, T1>(
        arg0: &signer,
        arg1: address,
        arg2: bool,
        arg3: u64,
        arg4: vector<u8>,
        arg5: &dexlyn::trading::ExecuteCapability<T0, T1>
    ) {
        abort 0
    }

    public fun execute_exit_position_v2<T0, T1>(
        arg0: &signer,
        arg1: address,
        arg2: bool,
        arg3: u64,
        arg4: vector<u8>,
        arg5: &dexlyn::trading::ExecuteCapabilityV2<T1>
    ) {
        abort 0
    }

    public fun execute_market_order_direct<T0, T1>(
        arg0: &signer,
        arg1: u64,
        arg2: u64,
        arg3: u64,
        arg4: bool,
        arg5: bool,
        arg6: u64,
        arg7: u64,
        arg8: bool,
        arg9: u64,
        arg10: vector<u8>
    ) {
        abort 0
    }

    public fun execute_market_order_direct_v3<T0, T1>(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: u64,
        arg4: u64,
        arg5: bool,
        arg6: bool,
        arg7: u64,
        arg8: u64,
        arg9: bool,
        arg10: u64,
        arg11: vector<u8>
    ) {
        abort 0
    }

    public fun execute_order<T0, T1>(
        arg0: &signer,
        arg1: u64,
        arg2: u64,
        arg3: vector<u8>,
        arg4: &dexlyn::trading::ExecuteCapability<T0, T1>
    ) {
        abort 0
    }

    public fun execute_order_all<T0, T1>(
        arg0: &signer,
        arg1: u64,
        arg2: vector<u8>,
        arg3: &dexlyn::trading::ExecuteCapability<T0, T1>
    ) {
        abort 0
    }

    public fun execute_order_all_v2<T0, T1>(
        arg0: &signer,
        arg1: u64,
        arg2: vector<u8>,
        arg3: &dexlyn::trading::ExecuteCapabilityV2<T1>
    ) {
        abort 0
    }

    public fun execute_order_self<T0, T1>(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public fun execute_order_v2<T0, T1>(
        arg0: &signer,
        arg1: u64,
        arg2: u64,
        arg3: vector<u8>,
        arg4: &dexlyn::trading::ExecuteCapabilityV2<T1>
    ) {
        abort 0
    }

    public fun generate_admin_cap<T0, T1>(
        arg0: &signer,
        arg1: &dexlyn::trading::AdminCapability<T0, T1>
    ): dexlyn::trading::AdminCapability<T0, T1> {
        abort 0
    }

    public fun generate_capability_provider(
        arg0: &signer
    ): dexlyn::trading::CapabilityProvider {
        abort 0
    }

    public fun generate_execute_cap<T0, T1>(
        arg0: &signer,
        arg1: &dexlyn::trading::AdminCapability<T0, T1>
    ): dexlyn::trading::ExecuteCapability<T0, T1> {
        abort 0
    }

    public fun generate_execute_cap_v2<T0>(
        arg0: &signer,
        arg1: &dexlyn::trading::CapabilityProvider
    ): dexlyn::trading::ExecuteCapabilityV2<T0> {
        abort 0
    }

    public fun get_params_u64_value<T0, T1>(
        arg0: vector<u8>,
        arg1: u64
    ): u64 {
        abort 0
    }

    public fun initialize<T0, T1>(
        arg0: &signer
    ): (dexlyn::trading::ExecuteCapability<T0, T1>, dexlyn::trading::AdminCapability<T0, T1>) {
        abort 0
    }

    public fun initialize_user_if_needed(
        arg0: &signer
    ) {
        abort 0
    }

    public fun initialize_v2<T0, T1>(
        arg0: &signer
    ) {
        abort 0
    }

    public fun pause<T0, T1>(
        arg0: &dexlyn::trading::AdminCapability<T0, T1>
    ) {
        abort 0
    }

    public fun place_order<T0, T1>(
        arg0: &signer,
        arg1: u64,
        arg2: u64,
        arg3: u64,
        arg4: bool,
        arg5: bool,
        arg6: bool,
        arg7: u64,
        arg8: u64,
        arg9: bool
    ) {
        abort 0
    }

    public fun place_order_v3<T0, T1>(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: u64,
        arg4: u64,
        arg5: bool,
        arg6: bool,
        arg7: bool,
        arg8: u64,
        arg9: u64,
        arg10: bool
    ) {
        abort 0
    }

    public fun restart<T0, T1>(
        arg0: &dexlyn::trading::AdminCapability<T0, T1>
    ) {
        abort 0
    }

    public fun set_execute_time_limit<T0, T1>(
        arg0: u64,
        arg1: &dexlyn::trading::AdminCapability<T0, T1>
    ) {
        abort 0
    }

    public fun set_execution_fee<T0, T1>(
        arg0: u64,
        arg1: &dexlyn::trading::AdminCapability<T0, T1>
    ) {
        abort 0
    }

    public fun set_liquidate_threshold<T0, T1>(
        arg0: u64,
        arg1: &dexlyn::trading::AdminCapability<T0, T1>
    ) {
        abort 0
    }

    public fun set_maker_fee<T0, T1>(
        arg0: u64,
        arg1: &dexlyn::trading::AdminCapability<T0, T1>
    ) {
        abort 0
    }

    public fun set_market_depth_above<T0, T1>(
        arg0: u64,
        arg1: &dexlyn::trading::AdminCapability<T0, T1>
    ) {
        abort 0
    }

    public fun set_market_depth_below<T0, T1>(
        arg0: u64,
        arg1: &dexlyn::trading::AdminCapability<T0, T1>
    ) {
        abort 0
    }

    public fun set_max_funding_velocity<T0, T1>(
        arg0: u64,
        arg1: &dexlyn::trading::AdminCapability<T0, T1>
    ) {
        abort 0
    }

    public fun set_max_interest<T0, T1>(
        arg0: u64,
        arg1: &dexlyn::trading::AdminCapability<T0, T1>
    ) {
        abort 0
    }

    public fun set_max_leverage<T0, T1>(
        arg0: u64,
        arg1: &dexlyn::trading::AdminCapability<T0, T1>
    ) {
        abort 0
    }

    public fun set_maximum_position_collateral<T0, T1>(
        arg0: u64,
        arg1: &dexlyn::trading::AdminCapability<T0, T1>
    ) {
        abort 0
    }

    public fun set_maximum_profit<T0, T1>(
        arg0: u64,
        arg1: &dexlyn::trading::AdminCapability<T0, T1>
    ) {
        abort 0
    }

    public fun set_min_leverage<T0, T1>(
        arg0: u64,
        arg1: &dexlyn::trading::AdminCapability<T0, T1>
    ) {
        abort 0
    }

    public fun set_minimum_order_collateral<T0, T1>(
        arg0: u64,
        arg1: &dexlyn::trading::AdminCapability<T0, T1>
    ) {
        abort 0
    }

    public fun set_minimum_position_collateral<T0, T1>(
        arg0: u64,
        arg1: &dexlyn::trading::AdminCapability<T0, T1>
    ) {
        abort 0
    }

    public fun set_minimum_position_size<T0, T1>(
        arg0: u64,
        arg1: &dexlyn::trading::AdminCapability<T0, T1>
    ) {
        abort 0
    }

    public fun set_param<T0, T1>(
        arg0: std::string::String,
        arg1: vector<u8>,
        arg2: &dexlyn::trading::AdminCapability<T0, T1>
    ) {
        abort 0
    }

    public fun set_rollover_fee_per_block<T0, T1>(
        arg0: u64,
        arg1: &dexlyn::trading::AdminCapability<T0, T1>
    ) {
        abort 0
    }

    public fun set_skew_factor<T0, T1>(
        arg0: u64,
        arg1: &dexlyn::trading::AdminCapability<T0, T1>
    ) {
        abort 0
    }

    public fun set_taker_fee<T0, T1>(
        arg0: u64,
        arg1: &dexlyn::trading::AdminCapability<T0, T1>
    ) {
        abort 0
    }

    public fun update_position_tp_sl<T0, T1>(
        arg0: &signer,
        arg1: bool,
        arg2: u64,
        arg3: u64
    ) {
        abort 0
    }

    public fun update_position_tp_sl_v3<T0, T1>(
        arg0: &signer,
        arg1: address,
        arg2: bool,
        arg3: u64,
        arg4: u64
    ) {
        abort 0
    }

}
