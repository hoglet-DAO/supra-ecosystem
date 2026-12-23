/// Interface extracted from Supra mainnet ABI for `0xc3a610069fa7545cf14e266e849954bf385aca957bb489b1dc069a4baa29b502::fetcher`.
/// Signatures only; all function bodies abort.
module dexlyn_clmm::fetcher {

    struct FetchPositionsResult has key {
        index: u64,
        positions: vector<dexlyn_clmm::pool::Position>,
    }

    struct FetchTicksResult has key {
        index: u64,
        offset: u64,
        ticks: vector<dexlyn_clmm::pool::Tick>,
    }

    public fun fetch_ticks(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: u64,
        arg4: u64
    ) {
        abort 0
    }

    public fun fetche_positions(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: u64
    ) {
        abort 0
    }
}
