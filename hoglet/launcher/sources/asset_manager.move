/// Interface extracted from Supra mainnet ABI for `0xd6a0e979c0a05fadc1e545e0a445beb4de2dd33405f985948e0ea4a2abd89885::asset_manager`.
/// Signatures only; all function bodies abort. Not original upstream source.
module hoglet_core::asset_manager {

    friend hoglet_core::hoglet_core;
    friend hoglet_core::migration;

    struct LST has key {
        fa_generator_extend_ref: supra_framework::object::ExtendRef,
        token_creation_nonce: u64,
    }

    struct ManagedFungibleAsset has key {
        mint_ref: supra_framework::option::Option<supra_framework::fungible_asset::MintRef>,
        burn_ref: supra_framework::option::Option<supra_framework::fungible_asset::BurnRef>,
        transfer_ref: supra_framework::option::Option<supra_framework::fungible_asset::TransferRef>,
        smart_token_cap: supra_framework::option::Option<0x195047fcb6bb4c2918ab5c61e08a777a575bc2f32116bfc40bbed49c04a13bf8::smart_token::SmartTokenCap>,
        minting_enabled: bool,
        burning_enabled: bool,
    }

    public(friend) fun burn(arg0: address, arg1: address, arg2: u64) {
        abort 0
    }

    public(friend) fun create_fa(arg0: supra_framework::string::String, arg1: supra_framework::string::String, arg2: u8, arg3: supra_framework::string::String, arg4: supra_framework::string::String, arg5: bool): (address) {
        abort 0
    }

    public(friend) fun destroy_burn_ref(arg0: address) {
        abort 0
    }

    public(friend) fun destroy_mint_ref(arg0: address) {
        abort 0
    }

    public(friend) fun destroy_transfer_ref(arg0: address) {
        abort 0
    }

    public(friend) fun disable_minting(arg0: address) {
        abort 0
    }

    public(friend) fun extract_mint_ref(arg0: address): (supra_framework::fungible_asset::MintRef) {
        abort 0
    }

    public(friend) fun extract_smart_token_cap(arg0: address): (supra_framework::option::Option<0x195047fcb6bb4c2918ab5c61e08a777a575bc2f32116bfc40bbed49c04a13bf8::smart_token::SmartTokenCap>) {
        abort 0
    }

    public(friend) fun extract_transfer_ref(arg0: address): (supra_framework::fungible_asset::TransferRef) {
        abort 0
    }

    #[view]
    public fun get_balance(arg0: address, arg1: address): (u64) {
        abort 0
    }

    #[view]
    public fun get_token_metadata(arg0: address): (supra_framework::string::String, supra_framework::string::String, u8, supra_framework::string::String, supra_framework::string::String) {
        abort 0
    }

    #[view]
    public fun get_total_supply(arg0: address): (u128) {
        abort 0
    }

    public fun is_account_registered(arg0: address, arg1: address): (bool) {
        abort 0
    }

    #[view]
    public fun is_minting_enabled(arg0: address): (bool) {
        abort 0
    }

    public(friend) fun mint(arg0: address, arg1: address, arg2: u64) {
        abort 0
    }

    public fun register(arg0: address, arg1: &signer) {
        abort 0
    }

}
