/// Interface extracted from Supra mainnet ABI for `0xb4071d5e855b5cbe97d539ab330f978bd912db4c793de0de610025277bea231b::cycle`.
/// Signatures only; all function bodies abort.
module escrow::cycle {

    struct Cycled has drop, store {
        who: address,
        asset: address,
        hops: u64,
        amount_in: u64,
        amount_out: u64,
        profit: u64,
        time: u64,
    }

    #[view]
    public fun best_two_pool(
        arg0: address,
        arg1: address,
        arg2: address,
        arg3: address
    ): (u64, u64) {
        abort 0
    }

    #[view]
    public fun quote_weighted(
        arg0: vector<address>,
        arg1: vector<address>,
        arg2: u64
    ): (u64, u64) {
        abort 0
    }

    public entry fun run(
        arg0: &signer,
        arg1: vector<address>,
        arg2: vector<address>,
        arg3: u64,
        arg4: u64
    ) {
        abort 0
    }

    public entry fun run_supra(
        arg0: &signer,
        arg1: vector<address>,
        arg2: vector<address>,
        arg3: u64,
        arg4: u64
    ) {
        abort 0
    }

    #[view]
    public fun supra_asset(): address {
        abort 0
    }
}
