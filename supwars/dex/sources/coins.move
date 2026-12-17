/// Interface extracted from Supra mainnet ABI for `0xe30a26a598182ea2e7d8b984d261ecca63c595e1c0c8a9b5f8b51b7387ed4c48::coins`.
/// Signatures only; all function bodies abort.
module dex::coins {

    public entry fun add_liquidity<T0>(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: u64,
        arg4: u64,
        arg5: u64,
        arg6: u64
    ) {
        abort 0
    }

    public entry fun add_liquidity2<T0, T1>(
        arg0: &signer,
        arg1: u64,
        arg2: u64,
        arg3: u64,
        arg4: u64,
        arg5: u64
    ) {
        abort 0
    }

    public entry fun add_liquidity2_v2<T0, T1>(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: u64,
        arg4: u64,
        arg5: u64,
        arg6: u64
    ) {
        abort 0
    }

    public entry fun add_liquidity_v2<T0>(
        arg0: &signer,
        arg1: address,
        arg2: address,
        arg3: u64,
        arg4: u64,
        arg5: u64,
        arg6: u64,
        arg7: u64
    ) {
        abort 0
    }

    #[view]
    public fun asset_of<T0>(): supra_framework::option::Option<address> {
        abort 0
    }

    #[view]
    public fun balance<T0>(
        arg0: address
    ): u64 {
        abort 0
    }

    #[view]
    public fun coin_of(
        arg0: address
    ): (bool, address, supra_framework::string::String, supra_framework::string::String) {
        abort 0
    }

    public entry fun create_pool<T0>(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: u64,
        arg4: u64,
        arg5: u64
    ) {
        abort 0
    }

    public entry fun create_pool2<T0, T1>(
        arg0: &signer,
        arg1: u64,
        arg2: u64,
        arg3: u64,
        arg4: u64
    ) {
        abort 0
    }

    public entry fun create_stable_pool<T0>(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: u64,
        arg4: u64,
        arg5: u64
    ) {
        abort 0
    }

    public entry fun create_stable_pool2<T0, T1>(
        arg0: &signer,
        arg1: u64,
        arg2: u64,
        arg3: u64,
        arg4: u64
    ) {
        abort 0
    }

    #[view]
    public fun forms<T0>(
        arg0: address
    ): (u64, u64) {
        abort 0
    }

    public entry fun remove_liquidity2_to_coin<T0, T1>(
        arg0: &signer,
        arg1: u64,
        arg2: u64,
        arg3: u64,
        arg4: u64
    ) {
        abort 0
    }

    public entry fun remove_liquidity2_to_coin_v2<T0, T1>(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: u64,
        arg4: u64,
        arg5: u64
    ) {
        abort 0
    }

    public entry fun remove_liquidity_to_coin<T0>(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: u64,
        arg4: u64,
        arg5: u64
    ) {
        abort 0
    }

    public entry fun remove_liquidity_to_coin_v2<T0>(
        arg0: &signer,
        arg1: address,
        arg2: address,
        arg3: u64,
        arg4: u64,
        arg5: u64,
        arg6: u64
    ) {
        abort 0
    }

    public entry fun swap_coin_exact_in_to_coin<T0, T1>(
        arg0: &signer,
        arg1: u64,
        arg2: u64,
        arg3: u64
    ) {
        abort 0
    }

    public entry fun swap_coin_exact_in_to_coin_v2<T0, T1>(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: u64,
        arg4: u64
    ) {
        abort 0
    }

    public entry fun swap_coin_exact_out_to_coin<T0, T1>(
        arg0: &signer,
        arg1: u64,
        arg2: u64,
        arg3: u64
    ) {
        abort 0
    }

    public entry fun swap_coin_exact_out_to_coin_v2<T0, T1>(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: u64,
        arg4: u64
    ) {
        abort 0
    }

    public entry fun swap_coin_path_exact_in_to_coin<T0, T1>(
        arg0: &signer,
        arg1: vector<address>,
        arg2: u64,
        arg3: u64,
        arg4: u64
    ) {
        abort 0
    }

    public entry fun swap_coin_path_exact_in_to_coin_v2<T0, T1>(
        arg0: &signer,
        arg1: vector<address>,
        arg2: vector<address>,
        arg3: u64,
        arg4: u64,
        arg5: u64
    ) {
        abort 0
    }

    public entry fun swap_coin_path_exact_in_to_coin_with_fee<T0, T1>(
        arg0: &signer,
        arg1: vector<address>,
        arg2: u64,
        arg3: u64,
        arg4: u64,
        arg5: address,
        arg6: u64
    ) {
        abort 0
    }

    public entry fun swap_coin_path_exact_in_to_coin_with_fee_v2<T0, T1>(
        arg0: &signer,
        arg1: vector<address>,
        arg2: vector<address>,
        arg3: u64,
        arg4: u64,
        arg5: u64,
        arg6: address,
        arg7: u64
    ) {
        abort 0
    }

    public entry fun swap_coin_path_exact_out_to_coin<T0, T1>(
        arg0: &signer,
        arg1: vector<address>,
        arg2: u64,
        arg3: u64,
        arg4: u64
    ) {
        abort 0
    }

    public entry fun swap_coin_path_exact_out_to_coin_v2<T0, T1>(
        arg0: &signer,
        arg1: vector<address>,
        arg2: vector<address>,
        arg3: u64,
        arg4: u64,
        arg5: u64
    ) {
        abort 0
    }

    public entry fun swap_exact_in<T0>(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: u64,
        arg4: u64
    ) {
        abort 0
    }

    public entry fun swap_exact_in_to_coin<T0>(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: u64,
        arg4: u64
    ) {
        abort 0
    }

    public entry fun swap_exact_in_to_coin_v2<T0>(
        arg0: &signer,
        arg1: address,
        arg2: address,
        arg3: u64,
        arg4: u64,
        arg5: u64
    ) {
        abort 0
    }

    public entry fun swap_exact_in_v2<T0>(
        arg0: &signer,
        arg1: address,
        arg2: address,
        arg3: u64,
        arg4: u64,
        arg5: u64
    ) {
        abort 0
    }

    public entry fun swap_exact_out<T0>(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: u64,
        arg4: u64
    ) {
        abort 0
    }

    public entry fun swap_exact_out_to_coin<T0>(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: u64,
        arg4: u64
    ) {
        abort 0
    }

    public entry fun swap_exact_out_to_coin_v2<T0>(
        arg0: &signer,
        arg1: address,
        arg2: address,
        arg3: u64,
        arg4: u64,
        arg5: u64
    ) {
        abort 0
    }

    public entry fun swap_exact_out_v2<T0>(
        arg0: &signer,
        arg1: address,
        arg2: address,
        arg3: u64,
        arg4: u64,
        arg5: u64
    ) {
        abort 0
    }

    public entry fun swap_path_exact_in<T0>(
        arg0: &signer,
        arg1: vector<address>,
        arg2: u64,
        arg3: u64,
        arg4: u64
    ) {
        abort 0
    }

    public entry fun swap_path_exact_in_to_coin<T0>(
        arg0: &signer,
        arg1: vector<address>,
        arg2: u64,
        arg3: u64,
        arg4: u64
    ) {
        abort 0
    }

    public entry fun swap_path_exact_in_to_coin_v2<T0>(
        arg0: &signer,
        arg1: vector<address>,
        arg2: vector<address>,
        arg3: u64,
        arg4: u64,
        arg5: u64
    ) {
        abort 0
    }

    public entry fun swap_path_exact_in_to_coin_with_fee<T0>(
        arg0: &signer,
        arg1: vector<address>,
        arg2: u64,
        arg3: u64,
        arg4: u64,
        arg5: address,
        arg6: u64
    ) {
        abort 0
    }

    public entry fun swap_path_exact_in_to_coin_with_fee_v2<T0>(
        arg0: &signer,
        arg1: vector<address>,
        arg2: vector<address>,
        arg3: u64,
        arg4: u64,
        arg5: u64,
        arg6: address,
        arg7: u64
    ) {
        abort 0
    }

    public entry fun swap_path_exact_in_v2<T0>(
        arg0: &signer,
        arg1: vector<address>,
        arg2: vector<address>,
        arg3: u64,
        arg4: u64,
        arg5: u64
    ) {
        abort 0
    }

    public entry fun swap_path_exact_in_with_fee<T0>(
        arg0: &signer,
        arg1: vector<address>,
        arg2: u64,
        arg3: u64,
        arg4: u64,
        arg5: address,
        arg6: u64
    ) {
        abort 0
    }

    public entry fun swap_path_exact_in_with_fee_v2<T0>(
        arg0: &signer,
        arg1: vector<address>,
        arg2: vector<address>,
        arg3: u64,
        arg4: u64,
        arg5: u64,
        arg6: address,
        arg7: u64
    ) {
        abort 0
    }

    public entry fun swap_path_exact_out<T0>(
        arg0: &signer,
        arg1: vector<address>,
        arg2: u64,
        arg3: u64,
        arg4: u64
    ) {
        abort 0
    }

    public entry fun swap_path_exact_out_to_coin<T0>(
        arg0: &signer,
        arg1: vector<address>,
        arg2: u64,
        arg3: u64,
        arg4: u64
    ) {
        abort 0
    }

    public entry fun swap_path_exact_out_to_coin_v2<T0>(
        arg0: &signer,
        arg1: vector<address>,
        arg2: vector<address>,
        arg3: u64,
        arg4: u64,
        arg5: u64
    ) {
        abort 0
    }

    public entry fun swap_path_exact_out_to_coin_with_fee<T0>(
        arg0: &signer,
        arg1: vector<address>,
        arg2: u64,
        arg3: u64,
        arg4: u64,
        arg5: address,
        arg6: u64
    ) {
        abort 0
    }

    public entry fun swap_path_exact_out_to_coin_with_fee_v2<T0>(
        arg0: &signer,
        arg1: vector<address>,
        arg2: vector<address>,
        arg3: u64,
        arg4: u64,
        arg5: u64,
        arg6: address,
        arg7: u64
    ) {
        abort 0
    }

    public entry fun swap_path_exact_out_v2<T0>(
        arg0: &signer,
        arg1: vector<address>,
        arg2: vector<address>,
        arg3: u64,
        arg4: u64,
        arg5: u64
    ) {
        abort 0
    }

    public entry fun swap_split_exact_in_to_coin<T0>(
        arg0: &signer,
        arg1: vector<vector<address>>,
        arg2: vector<u64>,
        arg3: u64,
        arg4: u64
    ) {
        abort 0
    }

    public entry fun swap_split_exact_in_to_coin_v2<T0>(
        arg0: &signer,
        arg1: vector<vector<address>>,
        arg2: vector<vector<address>>,
        arg3: vector<u64>,
        arg4: u64,
        arg5: u64
    ) {
        abort 0
    }

    public entry fun swap_split_exact_in_to_coin_with_fee<T0>(
        arg0: &signer,
        arg1: vector<vector<address>>,
        arg2: vector<u64>,
        arg3: u64,
        arg4: u64,
        arg5: address,
        arg6: u64
    ) {
        abort 0
    }

    public entry fun swap_split_exact_in_to_coin_with_fee_v2<T0>(
        arg0: &signer,
        arg1: vector<vector<address>>,
        arg2: vector<vector<address>>,
        arg3: vector<u64>,
        arg4: u64,
        arg5: u64,
        arg6: address,
        arg7: u64
    ) {
        abort 0
    }

    public entry fun to_coin<T0>(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun zap_in<T0>(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: u64,
        arg4: u64
    ) {
        abort 0
    }

    public entry fun zap_in_v2<T0>(
        arg0: &signer,
        arg1: address,
        arg2: address,
        arg3: u64,
        arg4: u64,
        arg5: u64
    ) {
        abort 0
    }
}
