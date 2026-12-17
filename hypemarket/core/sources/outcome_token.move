/// Interface extracted from Supra mainnet ABI for `0xbe08b388cc1a21ba8d8a514c1857369f4908d4b478bb8d66a369bfb9ca5a2da8::outcome_token`.
/// Signatures only (not original source); all function bodies abort.
module hypemarket_core::outcome_token {

    struct ManagedFungibleAsset has drop, key {
        mint_ref: supra_framework::fungible_asset::MintRef,
        transfer_ref: supra_framework::fungible_asset::TransferRef,
        burn_ref: supra_framework::fungible_asset::BurnRef,
    }

    public(friend) fun transfer(
        arg0: address,
        arg1: address,
        arg2: address,
        arg3: u64
    ) {
        abort 0
    }

    public(friend) fun burn_from(
        arg0: address,
        arg1: address,
        arg2: u64
    ) {
        abort 0
    }

    public(friend) fun mint_to(
        arg0: address,
        arg1: address,
        arg2: u64
    ) {
        abort 0
    }

    public(friend) fun supply(
        arg0: address
    ): u64 {
        abort 0
    }

    public(friend) fun balance_of(
        arg0: address,
        arg1: address
    ): u64 {
        abort 0
    }

    public(friend) fun create_token(
        arg0: &supra_framework::object::ConstructorRef,
        arg1: supra_framework::string::String,
        arg2: supra_framework::string::String,
        arg3: u8,
        arg4: supra_framework::string::String,
        arg5: supra_framework::string::String
    ) {
        abort 0
    }
}
