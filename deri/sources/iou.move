/// Interface extracted from Supra mainnet ABI for `0x83e22cb3508f9fc8b7788be66a363b70b801764081565046c68ed92139b05f87::iou`.
/// Signatures only (not original source); all function bodies abort.
module deri::iou {

    struct ManagedFungibleAsset has key {
        mint_ref: supra_framework::fungible_asset::MintRef,
        transfer_ref: supra_framework::fungible_asset::TransferRef,
        burn_ref: supra_framework::fungible_asset::BurnRef,
    }

    public(friend) fun burn(
        arg0: address,
        arg1: u64
    ) {
        abort 0
    }

    #[view]
    public fun get_metadata(
    ): supra_framework::object::Object<supra_framework::fungible_asset::Metadata> {
        abort 0
    }

    public(friend) fun mint(
        arg0: address,
        arg1: u64
    ) {
        abort 0
    }
}
