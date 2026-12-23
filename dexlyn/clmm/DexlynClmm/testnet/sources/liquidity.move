/// Interface extracted from Supra mainnet ABI for `0xc3a610069fa7545cf14e266e849954bf385aca957bb489b1dc069a4baa29b502::liquidity`.
/// Signatures only; all function bodies abort.
module dexlyn_clmm::liquidity {

    public entry fun create_and_add_liquidity(
        arg0: &signer,
        arg1: u64,
        arg2: u128,
        arg3: supra_framework::string::String,
        arg4: u128,
        arg5: u64,
        arg6: u64,
        arg7: u64,
        arg8: u64,
        arg9: address,
        arg10: address
    ) {
        abort 0
    }

    public entry fun create_pool_coin_asset_and_add_liquidity<T0>(
        arg0: &signer,
        arg1: u64,
        arg2: u128,
        arg3: supra_framework::string::String,
        arg4: u128,
        arg5: u64,
        arg6: u64,
        arg7: u64,
        arg8: u64,
        arg9: address,
        arg10: address
    ) {
        abort 0
    }

    public entry fun create_pool_coin_coin_and_add_liquidity<T0, T1>(
        arg0: &signer,
        arg1: u64,
        arg2: u128,
        arg3: supra_framework::string::String,
        arg4: u128,
        arg5: u64,
        arg6: u64,
        arg7: u64,
        arg8: u64,
        arg9: address,
        arg10: address
    ) {
        abort 0
    }

    public entry fun remove_all_liquidity(
        arg0: &signer,
        arg1: address,
        arg2: u128,
        arg3: u64,
        arg4: u64,
        arg5: u64,
        arg6: bool,
        arg7: address
    ) {
        abort 0
    }

    public entry fun remove_all_liquidity_for_three(
        arg0: &signer,
        arg1: address,
        arg2: u128,
        arg3: u64,
        arg4: u64,
        arg5: u64,
        arg6: bool,
        arg7: address,
        arg8: address,
        arg9: address
    ) {
        abort 0
    }

    public entry fun remove_all_liquidity_for_two(
        arg0: &signer,
        arg1: address,
        arg2: u128,
        arg3: u64,
        arg4: u64,
        arg5: u64,
        arg6: bool,
        arg7: address,
        arg8: address
    ) {
        abort 0
    }
}
