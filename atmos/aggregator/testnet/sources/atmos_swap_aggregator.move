/// Interface extracted from Supra testnet ABI for `0x1dea3f2de13090f2c46a22bedb9cc06f5c2487b583039851ffe8012b0fff246c::atmos_swap_aggregator`.
/// Signatures only; all function bodies abort.
module atmos::atmos_swap_aggregator {

    struct AggregatorSwapStepEvent has drop, store {
        dex_id: u8,
        pool_id: u64,
        src_coin_address: std::string::String,
        dst_coin_address: std::string::String,
        src_coin_amount: u64,
        dst_coin_amount: u64,
        timestamp_s: u64,
    }

    public(friend) fun execute_multi_path_exact_input_swap<T0, T1, T2, T3, T4, T5, T6, T7, T8, T9, T10, T11, T12, T13, T14, T15, T16, T17, T18, T19, T20, T21, T22, T23, T24, T25, T26, T27, T28, T29, T30, T31>(
        arg0: address,
        arg1: std::option::Option<supra_framework::coin::Coin<T0>>,
        arg2: std::option::Option<supra_framework::fungible_asset::FungibleAsset>,
        arg3: u8,
        arg4: vector<u8>,
        arg5: vector<vector<vector<u8>>>,
        arg6: vector<vector<vector<u64>>>,
        arg7: vector<vector<vector<bool>>>,
        arg8: vector<vector<u8>>,
        arg9: vector<vector<vector<address>>>,
        arg10: vector<vector<address>>,
        arg11: vector<vector<address>>,
        arg12: std::option::Option<vector<vector<vector<vector<vector<u8>>>>>>,
        arg13: vector<vector<vector<u64>>>,
        arg14: std::option::Option<vector<vector<vector<u8>>>>,
        arg15: address,
        arg16: vector<u64>,
        arg17: u64,
        arg18: u64,
        arg19: address
    ): (std::option::Option<supra_framework::coin::Coin<T31>>, std::option::Option<supra_framework::fungible_asset::FungibleAsset>) {
        abort 0
    }

    public(friend) fun execute_multi_path_exact_output_swap<T0, T1, T2, T3, T4, T5, T6, T7, T8, T9, T10, T11, T12, T13, T14, T15, T16, T17, T18, T19, T20, T21, T22, T23, T24, T25, T26, T27, T28, T29, T30, T31>(
        arg0: address,
        arg1: std::option::Option<supra_framework::coin::Coin<T0>>,
        arg2: std::option::Option<supra_framework::fungible_asset::FungibleAsset>,
        arg3: u8,
        arg4: vector<u8>,
        arg5: vector<vector<vector<u8>>>,
        arg6: vector<vector<vector<u64>>>,
        arg7: vector<vector<vector<bool>>>,
        arg8: vector<vector<u8>>,
        arg9: vector<vector<vector<address>>>,
        arg10: vector<vector<address>>,
        arg11: vector<vector<address>>,
        arg12: std::option::Option<vector<vector<vector<vector<vector<u8>>>>>>,
        arg13: vector<vector<vector<u64>>>,
        arg14: std::option::Option<vector<vector<vector<u8>>>>,
        arg15: address,
        arg16: vector<u64>,
        arg17: u64,
        arg18: u64,
        arg19: address
    ): (std::option::Option<supra_framework::coin::Coin<T0>>, std::option::Option<supra_framework::fungible_asset::FungibleAsset>, std::option::Option<supra_framework::coin::Coin<T31>>, std::option::Option<supra_framework::fungible_asset::FungibleAsset>) {
        abort 0
    }

}
