/// Interface extracted from Supra testnet ABI for `0xe69f78dfe45eb243153c215cf214557b14424e543b570b25140daed185b0eb7f::voting_escrow_router`.
/// Signatures only; all function bodies abort.
module dexlyn_tokenomics::voting_escrow_router {

    public entry fun create_lock(
        arg0: &signer,
        arg1: u64,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun create_lock_for(
        arg0: &signer,
        arg1: u64,
        arg2: u64,
        arg3: address
    ) {
        abort 0
    }

    public entry fun create_perpetual_lock_for(
        arg0: &signer,
        arg1: address,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun create_relock(
        arg0: &signer,
        arg1: address,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun increase_amount(
        arg0: &signer,
        arg1: address,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun increase_unlock_time(
        arg0: &signer,
        arg1: address,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun merge(
        arg0: &signer,
        arg1: address,
        arg2: address
    ) {
        abort 0
    }

    public entry fun split(
        arg0: &signer,
        arg1: vector<u64>,
        arg2: address
    ) {
        abort 0
    }

    public entry fun withdraw(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

}
