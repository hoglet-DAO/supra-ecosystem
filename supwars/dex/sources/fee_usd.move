/// Interface extracted from Supra mainnet ABI for `0xe30a26a598182ea2e7d8b984d261ecca63c595e1c0c8a9b5f8b51b7387ed4c48::fee_usd`.
/// Signatures only; all function bodies abort.
module dex::fee_usd {

    struct FeeUsd has key {
        cents: u64,
    }

    public fun cents(): u64 {
        abort 0
    }

    public(friend) fun set(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }
}
