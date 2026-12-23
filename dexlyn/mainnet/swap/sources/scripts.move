/// Interface extracted from Supra mainnet ABI for `0x0dc694898dff98a1b0447e0992d0413e123ea80da1021d464a4fbaf0265870d8::scripts`.
/// Signatures only; all function bodies abort.
module dexlyn_swap::scripts {

    public entry fun add_liquidity<T0, T1, T2>(
        arg0: &signer,
        arg1: u64,
        arg2: u64,
        arg3: u64,
        arg4: u64
    ) {
        abort 0
    }

    public entry fun register_pool<T0, T1, T2>(
        arg0: &signer
    ) {
        abort 0
    }

    public entry fun register_pool_and_add_liquidity<T0, T1, T2>(
        arg0: &signer,
        arg1: u64,
        arg2: u64,
        arg3: u64,
        arg4: u64
    ) {
        abort 0
    }

    public entry fun remove_liquidity<T0, T1, T2>(
        arg0: &signer,
        arg1: u64,
        arg2: u64,
        arg3: u64
    ) {
        abort 0
    }

    public entry fun swap<T0, T1, T2>(
        arg0: &signer,
        arg1: u64,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun swap_into<T0, T1, T2>(
        arg0: &signer,
        arg1: u64,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun swap_unchecked<T0, T1, T2>(
        arg0: &signer,
        arg1: u64,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun withdraw_accrued_dao_fee<T0, T1, T2>(
        arg0: &signer
    ) {
        abort 0
    }

    public entry fun withdraw_dao_fee<T0, T1, T2>(
        arg0: &signer,
        arg1: u64,
        arg2: u64
    ) {
        abort 0
    }
}
