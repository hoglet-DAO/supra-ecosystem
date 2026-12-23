/// Interface extracted from Supra mainnet ABI for `0xc7ce2262e340a8677529d509975f89305a71b03010c8865f8fc2d26c73b077f4::voting_escrow_router`.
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
