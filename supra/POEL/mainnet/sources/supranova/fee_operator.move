/// Interface extracted from Supra mainnet ABI for `0xda20f7d0ec813c751926f06004a10bc6ee1eefc96798f6a1aa31447ee146f932::fee_operator`.
/// Signatures only; all function bodies abort.
module dfmm_framework::fee_operator {

    struct FeeConfig has copy, drop, store {
        enabled: bool,
        destination_native_token_decimals: u8,
        rg: u256,
        rm: u64,
        sm: u64,
        tier_micro_usdt: u128,
        tier_whale_usdt: u128,
        tier_micro_percentage: u64,
        tier_standard_percentage: u64,
        tier_whale_percentage: u64,
    }

    struct FeeConfigUpdatedEvent has drop, store {
        to_chain_id: u64,
        enabled: bool,
        destination_native_token_decimals: u8,
        relayer_gas_cost: u256,
        relayer_reward_margin: u64,
        service_margin: u64,
        tier_micro_usdt: u128,
        tier_whale_usdt: u128,
        tier_micro_percentage: u64,
        tier_standard_percentage: u64,
        tier_whale_percentage: u64,
    }

    struct FeeOperatorPausedStateEvent has drop, store {
        is_paused: bool,
    }

    struct FeeOperatorState has key {
        is_paused: bool,
        admin_address: address,
        fee_operator_signer_capability: supra_framework::account::SignerCapability,
        fee_configs: supra_framework::smart_table::SmartTable<u64, dfmm_framework::fee_operator::FeeConfig>,
    }

    public entry fun add_or_update_tb_fee_config(
        arg0: &signer,
        arg1: bool,
        arg2: u64,
        arg3: u8,
        arg4: u256,
        arg5: u64,
        arg6: u64,
        arg7: u128,
        arg8: u128,
        arg9: u64,
        arg10: u64,
        arg11: u64
    ) {
        abort 0
    }

    #[view]
    public fun compute_relayer_reward(
        arg0: u64,
        arg1: u256,
        arg2: u64
    ): u64 {
        abort 0
    }

    #[view]
    public fun denormalize_decimals(
        arg0: u64,
        arg1: u64
    ): u64 {
        abort 0
    }

    #[view]
    public fun expected_min_bridge_amount(
        arg0: u64,
        arg1: u32,
        arg2: u32,
        arg3: u8,
        arg4: bool,
        arg5: u64,
        arg6: u64
    ): u64 {
        abort 0
    }

    #[view]
    public fun generate_resource_address(): address {
        abort 0
    }

    #[view]
    public fun get_admin_address(): address {
        abort 0
    }

    #[view]
    public fun get_fee_config_for_chain_id(
        arg0: u64
    ): (bool, u8, u256, u64, u64, u128, u128, u64, u64, u64) {
        abort 0
    }

    #[view]
    public fun get_fee_details(
        arg0: u64,
        arg1: u64,
        arg2: u32,
        arg3: u32,
        arg4: u8,
        arg5: bool,
        arg6: u64,
        arg7: u64,
        arg8: u64
    ): (u64, u64, u64, u64) {
        abort 0
    }

    #[view]
    public fun is_fee_operator_paused(): bool {
        abort 0
    }

    #[view]
    public fun normalize_decimals(
        arg0: u64,
        arg1: u64
    ): u64 {
        abort 0
    }

    #[view]
    public fun pow_10(
        arg0: u8
    ): u128 {
        abort 0
    }

    public entry fun set_fee_operator_pause_state(
        arg0: &signer,
        arg1: bool
    ) {
        abort 0
    }

}
