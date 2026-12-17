/// Interface extracted from Supra mainnet ABI for `0x215f242bec12c3d66b469668bc48b71e87fc1c7fd8e1764ac773423f0e2ba18b::managed_trading`.
/// Signatures only; all function bodies abort.
module dexlyn::managed_trading {

    struct AdminCapabilityCandidate<phantom T0, phantom T1> has copy, drop, key {
        admin_cap_candidate: vector<address>,
        admin_caps: vector<dexlyn::trading::AdminCapability<T0, T1>>,
    }

    struct AdminCapabilityStore<phantom T0, phantom T1> has drop, key {
        admin_cap: dexlyn::trading::AdminCapability<T0, T1>,
    }

    struct ExecuteCapabilityCandidate<phantom T0, phantom T1> has copy, drop, key {
        execute_cap_candidate: vector<address>,
        execute_caps: vector<dexlyn::trading::ExecuteCapability<T0, T1>>,
    }

    struct ExecuteCapabilityCandidateV2<phantom T0> has copy, drop, key {
        execute_cap_candidate: vector<address>,
        execute_caps: vector<dexlyn::trading::ExecuteCapabilityV2<T0>>,
    }

    struct ExecuteCapabilityStore<phantom T0, phantom T1> has drop, key {
        execute_cap: dexlyn::trading::ExecuteCapability<T0, T1>,
    }

    struct ExecuteCapabilityStoreV2<phantom T0> has drop, key {
        execute_cap: dexlyn::trading::ExecuteCapabilityV2<T0>,
    }

    public entry fun burn_admin_cap<T0, T1>(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun burn_execute_cap<T0, T1>(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun cancel_order<T0, T1>(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun cancel_order_v3<T0, T1>(
        arg0: &signer,
        arg1: address,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun claim_admin_cap<T0, T1>(
        arg0: &signer
    ) {
        abort 0
    }

    public entry fun claim_executor_cap<T0, T1>(
        arg0: &signer
    ) {
        abort 0
    }

    public entry fun claim_executor_cap_v2<T0>(
        arg0: &signer
    ) {
        abort 0
    }

    public entry fun clean_admin_cap<T0, T1>(
        arg0: &signer
    ) {
        abort 0
    }

    public entry fun clean_execute_cap<T0, T1>(
        arg0: &signer
    ) {
        abort 0
    }

    public entry fun execute_exit_position<T0, T1>(
        arg0: &signer,
        arg1: address,
        arg2: bool,
        arg3: u64,
        arg4: vector<u8>
    ) {
        abort 0
    }

    public entry fun execute_exit_position_v2<T0, T1>(
        arg0: &signer,
        arg1: address,
        arg2: bool,
        arg3: u64,
        arg4: vector<u8>
    ) {
        abort 0
    }

    public entry fun execute_market_order_direct<T0, T1>(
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

    public entry fun execute_market_order_direct_v3<T0, T1>(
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

    public entry fun execute_order<T0, T1>(
        arg0: &signer,
        arg1: u64,
        arg2: u64,
        arg3: vector<u8>
    ) {
        abort 0
    }

    public entry fun execute_order_all<T0, T1>(
        arg0: &signer,
        arg1: u64,
        arg2: vector<u8>
    ) {
        abort 0
    }

    public entry fun execute_order_all_v2<T0, T1>(
        arg0: &signer,
        arg1: u64,
        arg2: vector<u8>
    ) {
        abort 0
    }

    public entry fun execute_order_self<T0, T1>(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun execute_order_v2<T0, T1>(
        arg0: &signer,
        arg1: u64,
        arg2: u64,
        arg3: vector<u8>
    ) {
        abort 0
    }

    public entry fun initialize<T0, T1>(
        arg0: &signer
    ) {
        abort 0
    }

    public entry fun initialize_module_v2<T0>(
        arg0: &signer
    ) {
        abort 0
    }

    public entry fun pause<T0, T1>(
        arg0: &signer
    ) {
        abort 0
    }

    public entry fun place_order<T0, T1>(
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

    public entry fun place_order_v3<T0, T1>(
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
        arg10: bool,
        arg11: address
    ) {
        abort 0
    }

    public entry fun restart<T0, T1>(
        arg0: &signer
    ) {
        abort 0
    }

    public entry fun set_address_admin_candidate<T0, T1>(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun set_address_executor_candidate<T0, T1>(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public fun set_address_executor_candidate_v2<T0>(
        arg0: &signer,
        arg1: address,
        arg2: &dexlyn::trading::CapabilityProvider
    ) {
        abort 0
    }

    public entry fun set_execute_time_limit<T0, T1>(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun set_execution_fee<T0, T1>(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun set_liquidate_threshold<T0, T1>(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun set_maker_fee<T0, T1>(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun set_market_depth_above<T0, T1>(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun set_market_depth_below<T0, T1>(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun set_max_funding_velocity<T0, T1>(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun set_max_interest<T0, T1>(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun set_max_leverage<T0, T1>(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun set_maximum_position_collateral<T0, T1>(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun set_maximum_profit<T0, T1>(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun set_min_leverage<T0, T1>(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun set_minimum_order_collateral<T0, T1>(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun set_minimum_position_collateral<T0, T1>(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun set_minimum_position_size<T0, T1>(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun set_param<T0, T1>(
        arg0: &signer,
        arg1: supra_framework::string::String,
        arg2: vector<u8>
    ) {
        abort 0
    }

    public entry fun set_rollover_fee_per_block<T0, T1>(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun set_skew_factor<T0, T1>(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun set_taker_fee<T0, T1>(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun update_position_tp_sl<T0, T1>(
        arg0: &signer,
        arg1: bool,
        arg2: u64,
        arg3: u64
    ) {
        abort 0
    }

    public entry fun update_position_tp_sl_v3<T0, T1>(
        arg0: &signer,
        arg1: address,
        arg2: bool,
        arg3: u64,
        arg4: u64
    ) {
        abort 0
    }
}
