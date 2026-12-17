/// Interface extracted from Supra mainnet ABI for `0x83e6ebf0e08121734b117daf65677c77185e151114364f7c53bc2366f2c64a12::leobond`.
/// Signatures only (not original source); all function bodies abort.
module leoex::leobond {

    struct LeoConfig has key {
        admin: address,
        mint_ref: supra_framework::fungible_asset::MintRef,
        burn_ref: supra_framework::fungible_asset::BurnRef,
        transfer_ref: supra_framework::fungible_asset::TransferRef,
        leobond_metadata: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
    }

    struct MintEvent has drop, store {
        recipient: address,
        amount: u64,
    }

    public entry fun initialize(
        arg0: &signer
    ) {
        abort 0
    }

    public entry fun mint(
        arg0: &signer,
        arg1: u64,
        arg2: address
    ) {
        abort 0
    }
}
