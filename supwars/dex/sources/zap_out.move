/// Interface extracted from Supra mainnet ABI for `0xe30a26a598182ea2e7d8b984d261ecca63c595e1c0c8a9b5f8b51b7387ed4c48::zap_out`.
/// Signatures only; all function bodies abort.
module dex::zap_out {

    struct ZapOut has drop, store {
        who: address,
        pool: address,
        asset_out: address,
        lp: u64,
        kept: u64,
        sold: u64,
        got: u64,
        out: u64,
    }

    #[view]
    public fun max_impact_bps(): u64 {
        abort 0
    }

    public entry fun zap_out(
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
