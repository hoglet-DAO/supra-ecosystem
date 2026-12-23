/// Interface extracted from Supra mainnet ABI for `0x0e2401cf34b8af8881c2ad64c431a273bf0399bb54922f7adbf30f9ca8ef5bd7::dexlyn_agg_swap`.
/// Signatures only; all function bodies abort.
module dexlyn_aggregator::dexlyn_agg_swap {

    struct AggregatedSwapSummary has drop, store {
        src_coin_address: supra_framework::string::String,
        dst_coin_address: supra_framework::string::String,
        src_coin_amount: u64,
        dst_coin_amount: u64,
        timestamp_s: u64,
        src_user: address,
        dst_user: address,
        swap_direction: u64,
        platform_address: address,
    }

    struct IntegratorRegistry has key {
        integrators: vector<address>,
    }

    public entry fun aggregated_swap_entry<T0, T1, T2, T3, T4, T5, T6, T7, T8, T9, T10, T11, T12, T13, T14, T15, T16, T17, T18, T19, T20, T21, T22, T23, T24, T25, T26, T27, T28, T29, T30, T31>(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: u8,
        arg4: vector<u8>,
        arg5: vector<vector<vector<u8>>>,
        arg6: vector<vector<vector<u64>>>,
        arg7: vector<vector<vector<bool>>>,
        arg8: vector<vector<u8>>,
        arg9: vector<vector<vector<address>>>,
        arg10: vector<vector<address>>,
        arg11: vector<vector<address>>,
        arg12: supra_framework::option::Option<vector<vector<vector<vector<vector<u8>>>>>>,
        arg13: vector<vector<vector<u64>>>,
        arg14: supra_framework::option::Option<vector<vector<vector<u8>>>>,
        arg15: address,
        arg16: vector<u64>,
        arg17: u64,
        arg18: u64,
        arg19: address
    ) {
        abort 0
    }

    public(friend) fun execute_swap_route<T0, T1, T2, T3, T4, T5, T6, T7, T8, T9, T10, T11, T12, T13, T14, T15, T16, T17, T18, T19, T20, T21, T22, T23, T24, T25, T26, T27, T28, T29, T30, T31>(
        arg0: &signer,
        arg1: address,
        arg2: supra_framework::option::Option<supra_framework::coin::Coin<T0>>,
        arg3: supra_framework::option::Option<supra_framework::fungible_asset::FungibleAsset>,
        arg4: u64,
        arg5: u8,
        arg6: vector<u8>,
        arg7: vector<vector<vector<u8>>>,
        arg8: vector<vector<vector<u64>>>,
        arg9: vector<vector<vector<bool>>>,
        arg10: vector<vector<u8>>,
        arg11: vector<vector<vector<address>>>,
        arg12: vector<vector<address>>,
        arg13: vector<vector<address>>,
        arg14: supra_framework::option::Option<vector<vector<vector<vector<vector<u8>>>>>>,
        arg15: vector<vector<vector<u64>>>,
        arg16: supra_framework::option::Option<vector<vector<vector<u8>>>>,
        arg17: address,
        arg18: vector<u64>,
        arg19: u64,
        arg20: u64,
        arg21: address
    ): (supra_framework::option::Option<supra_framework::coin::Coin<T0>>, supra_framework::option::Option<supra_framework::fungible_asset::FungibleAsset>, supra_framework::option::Option<supra_framework::coin::Coin<T31>>, supra_framework::option::Option<supra_framework::fungible_asset::FungibleAsset>) {
        abort 0
    }

    #[view]
    public fun is_registered_integrator(
        arg0: address
    ): bool {
        abort 0
    }

    public entry fun register_integrator(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun remove_integrator(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }
}
