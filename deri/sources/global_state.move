/// Interface extracted from Supra mainnet ABI for `0x83e22cb3508f9fc8b7788be66a363b70b801764081565046c68ed92139b05f87::global_state`.
/// Signatures only (not original source); all function bodies abort.
module deri::global_state {

    struct GlobalState has key {
        extend_ref: supra_framework::object::ExtendRef,
        admin: address,
        pending_admin: supra_framework::option::Option<address>,
    }

    public entry fun accept_admin(
        arg0: &signer
    ) {
        abort 0
    }

    public fun assert_is_admin(
        arg0: &signer
    ) {
        abort 0
    }

    #[view]
    public fun config_address(
    ): address {
        abort 0
    }

    public(friend) fun config_signer(
    ): signer {
        abort 0
    }

    public entry fun transfer_admin(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }
}
