/// Interface extracted from Supra testnet ABI for `0x4496a672452b0bf5eff5e1616ebfaf7695e14b02a12ed211dd4f28ac38a5d54c::fetcher`.
/// Signatures only; all function bodies abort.
module dexlyn_swap::fetcher {

    struct FetchPositionsResult has key {
        index: u64,
        positions: vector<dexlyn_swap::pool::Position>,
    }

    struct FetchTicksResult has key {
        index: u64,
        offset: u64,
        ticks: vector<dexlyn_swap::pool::Tick>,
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
