/// Interface extracted from Supra mainnet ABI for `0xe30a26a598182ea2e7d8b984d261ecca63c595e1c0c8a9b5f8b51b7387ed4c48::fix_and_add`.
/// Signatures only; all function bodies abort.
module dex::fix_and_add {

    struct FixAndAdd has drop, store {
        who: address,
        pool: address,
        asset_in: address,
        sold: u64,
        bought: u64,
        ra: u64,
        rb: u64,
        added_a: u64,
        added_b: u64,
        back_a: u64,
        back_b: u64,
        lp: u64,
    }

    #[view]
    public fun coin_entry(): bool {
        abort 0
    }

    public entry fun fix_and_add(
        arg0: &signer,
        arg1: address,
        arg2: address,
        arg3: u64,
        arg4: u64,
        arg5: u64,
        arg6: u64,
        arg7: u64,
        arg8: u64,
        arg9: u64,
        arg10: u64,
        arg11: u64,
        arg12: u64
    ) {
        abort 0
    }

    public entry fun fix_and_add_coin<T0>(
        arg0: &signer,
        arg1: address,
        arg2: address,
        arg3: u64,
        arg4: u64,
        arg5: u64,
        arg6: u64,
        arg7: u64,
        arg8: u64,
        arg9: u64,
        arg10: u64,
        arg11: u64,
        arg12: u64
    ) {
        abort 0
    }

    #[view]
    public fun max_tol_bps(): u64 {
        abort 0
    }

    public fun on_target(
        arg0: u64,
        arg1: u64,
        arg2: u64,
        arg3: u64,
        arg4: u64
    ): bool {
        abort 0
    }

    public fun sized(
        arg0: bool,
        arg1: u64,
        arg2: u64,
        arg3: u64,
        arg4: u64,
        arg5: u64
    ): (u64, u64) {
        abort 0
    }
}
