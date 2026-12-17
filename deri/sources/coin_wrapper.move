/// Interface extracted from Supra mainnet ABI for `0x83e22cb3508f9fc8b7788be66a363b70b801764081565046c68ed92139b05f87::coin_wrapper`.
/// Signatures only (not original source); all function bodies abort.
module deri::coin_wrapper {

    struct FungibleAssetData has store {
        metadata: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        burn_ref: supra_framework::fungible_asset::BurnRef,
        mint_ref: supra_framework::fungible_asset::MintRef,
        transfer_ref: supra_framework::fungible_asset::TransferRef,
    }

    struct WrapperAccount has key {
        signer_cap: supra_framework::account::SignerCapability,
        coin_to_fungible_asset: supra_framework::smart_table::SmartTable<supra_framework::string::String, deri::coin_wrapper::FungibleAssetData>,
        fungible_asset_to_coin: supra_framework::smart_table::SmartTable<supra_framework::object::Object<supra_framework::fungible_asset::Metadata>, supra_framework::string::String>,
    }

    public(friend) fun create_fungible_asset<T0>(
    ): supra_framework::object::Object<supra_framework::fungible_asset::Metadata> {
        abort 0
    }

    public fun format_coin<T0>(
    ): supra_framework::string::String {
        abort 0
    }

    public fun format_fungible_asset(
        arg0: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>
    ): supra_framework::string::String {
        abort 0
    }

    #[view]
    public fun get_coin_type(
        arg0: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>
    ): supra_framework::string::String {
        abort 0
    }

    #[view]
    public fun get_original(
        arg0: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>
    ): supra_framework::string::String {
        abort 0
    }

    #[view]
    public fun get_wrapper<T0>(
    ): supra_framework::object::Object<supra_framework::fungible_asset::Metadata> {
        abort 0
    }

    #[view]
    public fun is_supported<T0>(
    ): bool {
        abort 0
    }

    #[view]
    public fun is_wrapper(
        arg0: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>
    ): bool {
        abort 0
    }

    public(friend) fun unwrap<T0>(
        arg0: supra_framework::fungible_asset::FungibleAsset
    ): supra_framework::coin::Coin<T0> {
        abort 0
    }

    public(friend) fun wrap<T0>(
        arg0: supra_framework::coin::Coin<T0>
    ): supra_framework::fungible_asset::FungibleAsset {
        abort 0
    }

    #[view]
    public fun wrapper_address(
    ): address {
        abort 0
    }
}
