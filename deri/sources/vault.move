/// Interface extracted from Supra mainnet ABI for `0x83e22cb3508f9fc8b7788be66a363b70b801764081565046c68ed92139b05f87::vault`.
/// Signatures only (not original source); all function bodies abort.
module deri::vault {

    struct Vault has key {
        st_amounts: supra_framework::smart_table::SmartTable<u256, u256>,
        st_total_amount: u256,
        transfer_total_asset_amount: u256,
        asset: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        extend_ref: supra_framework::object::ExtendRef,
    }

    struct VaultCreated has drop, store {
        vault: supra_framework::object::Object<deri::vault::Vault>,
        asset: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
    }

    #[view]
    public fun asset(
        arg0: supra_framework::object::Object<deri::vault::Vault>
    ): supra_framework::object::Object<supra_framework::fungible_asset::Metadata> {
        abort 0
    }

    public(friend) fun create_vault(
        arg0: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>
    ): supra_framework::object::Object<deri::vault::Vault> {
        abort 0
    }

    public(friend) fun deposit(
        arg0: supra_framework::object::Object<deri::vault::Vault>,
        arg1: u256,
        arg2: supra_framework::fungible_asset::FungibleAsset
    ): u256 {
        abort 0
    }

    #[view]
    public fun get_balance(
        arg0: supra_framework::object::Object<deri::vault::Vault>,
        arg1: u256
    ): u256 {
        abort 0
    }

    public(friend) fun redeem(
        arg0: supra_framework::object::Object<deri::vault::Vault>,
        arg1: u256,
        arg2: u256
    ): supra_framework::fungible_asset::FungibleAsset {
        abort 0
    }

    #[view]
    public fun st_amounts(
        arg0: supra_framework::object::Object<deri::vault::Vault>,
        arg1: u256
    ): u256 {
        abort 0
    }

    #[view]
    public fun st_total_amount(
        arg0: supra_framework::object::Object<deri::vault::Vault>
    ): u256 {
        abort 0
    }

    public(friend) fun sweep(
        arg0: supra_framework::object::Object<deri::vault::Vault>
    ): supra_framework::fungible_asset::FungibleAsset {
        abort 0
    }

    #[view]
    public fun transfer_total_asset_amount(
        arg0: supra_framework::object::Object<deri::vault::Vault>
    ): u256 {
        abort 0
    }
}
