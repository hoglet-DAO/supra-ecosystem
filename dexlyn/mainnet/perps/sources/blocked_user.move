/// Interface extracted from Supra mainnet ABI for `0x215f242bec12c3d66b469668bc48b71e87fc1c7fd8e1764ac773423f0e2ba18b::blocked_user`.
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
