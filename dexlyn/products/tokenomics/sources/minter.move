/// Interface extracted from Supra mainnet ABI for `0xc7ce2262e340a8677529d509975f89305a71b03010c8865f8fc2d26c73b077f4::minter`.
/// Signatures only; all function bodies abort.
module dexlyn_tokenomics::minter {

    struct MinterInfo has key {
        extend_ref: supra_framework::object::ExtendRef,
        period: u64,
        owner: address,
        is_initialized: bool,
    }

    struct SetOwnerEvent has drop, store {
        old_owner: address,
        new_owner: address,
    }

    #[view]
    public fun active_period(): u64 {
        abort 0
    }

    public(friend) fun calculate_rebase_gauge(): (u64, u64, signer, bool) {
        abort 0
    }

    public entry fun first_mint(
        arg0: &signer
    ) {
        abort 0
    }

    #[view]
    public fun get_minter_object_address(): address {
        abort 0
    }

    #[view]
    public fun get_next_emission(): u64 {
        abort 0
    }

    #[view]
    public fun get_previous_emission(): u64 {
        abort 0
    }

    public(friend) fun initialize(
        arg0: &signer
    ) {
        abort 0
    }

    public entry fun set_owner(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }
}
