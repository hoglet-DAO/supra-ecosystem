/// Interface extracted from Supra mainnet ABI for `0x83e22cb3508f9fc8b7788be66a363b70b801764081565046c68ed92139b05f87::ltoken`.
/// Signatures only (not original source); all function bodies abort.
module deri::ltoken {

    struct CollectionConfig has key {
        creator: supra_framework::object::ExtendRef,
        mutator_ref: 0x4::collection::MutatorRef,
        total_minted: u256,
        base_token_id: u256,
    }

    struct LToken has key {
        burn_ref: 0x4::token::BurnRef,
    }

    struct LTokenBurned has drop, store {
        nft: supra_framework::object::Object<deri::ltoken::LToken>,
        from: address,
    }

    struct LTokenMinted has drop, store {
        nft: supra_framework::object::Object<deri::ltoken::LToken>,
        to: address,
    }

    public(friend) fun burn(
        arg0: u256
    ) {
        abort 0
    }

    #[view]
    public fun collection_address(
    ): address {
        abort 0
    }

    #[view]
    public fun get_token_address(
        arg0: u256
    ): address {
        abort 0
    }

    public(friend) fun mint(
        arg0: address
    ): u256 {
        abort 0
    }

    #[view]
    public fun owner(
        arg0: u256
    ): address {
        abort 0
    }

    #[view]
    public fun total_minted(
    ): u256 {
        abort 0
    }
}
