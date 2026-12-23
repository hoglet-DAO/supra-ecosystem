/// Interface extracted from Supra testnet ABI for `0x7d9ce413dfde11c1cd75aa46f1b79864f0717dc0b99de086359b51e922fbf03d::blocked_user`.
/// Signatures only; all function bodies abort.
module dexlyn::blocked_user {

    struct BlockedUsers has key {
        users: vector<address>,
    }

    public fun is_blocked(
        arg0: address
    ) {
        abort 0
    }

    public entry fun register_blocked_user(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun remove_blocked_user(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

}
