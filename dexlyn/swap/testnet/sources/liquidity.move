/// Interface extracted from Supra testnet ABI for `0x4496a672452b0bf5eff5e1616ebfaf7695e14b02a12ed211dd4f28ac38a5d54c::liquidity`.
/// Signatures only; all function bodies abort.
module dexlyn_swap::liquidity {

    public entry fun create_and_add_liquidity(
        arg0: &signer,
        arg1: u64,
        arg2: u128,
        arg3: std::string::String,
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
        arg3: std::string::String,
        arg4: u128,
        arg5: u64,
        arg6: u64,
        arg7: u64,
        arg8: u64,
        arg9: address
    ) {
        abort 0
    }

    public entry fun create_pool_coin_coin_and_add_liquidity<T0, T1>(
        arg0: &signer,
        arg1: u64,
        arg2: u128,
        arg3: std::string::String,
        arg4: u128,
        arg5: u64,
        arg6: u64,
        arg7: u64,
        arg8: u64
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
