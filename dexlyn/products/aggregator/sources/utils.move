/// Interface extracted from Supra mainnet ABI for `0x0e2401cf34b8af8881c2ad64c431a273bf0399bb54922f7adbf30f9ca8ef5bd7::utils`.
/// Signatures only; all function bodies abort.
module dexlyn_aggregator::utils {

    struct SolidoVaultState has copy, drop, store {
        solid_total_assets: u64,
        solid_total_shares: u64,
        flow_total_assets: u64,
        flow_total_shares: u64,
        grow_total_assets: u64,
        grow_total_shares: u64,
    }

    public(friend) fun check_and_deposit_fa_to_address_opt(
        arg0: address,
        arg1: supra_framework::option::Option<supra_framework::fungible_asset::FungibleAsset>
    ) {
        abort 0
    }

    public(friend) fun check_and_deposit_to_address_opt<T0>(
        arg0: address,
        arg1: supra_framework::option::Option<supra_framework::coin::Coin<T0>>
    ) {
        abort 0
    }

    public(friend) fun primary_fungible_store_deposit_helper(
        arg0: address,
        arg1: supra_framework::fungible_asset::FungibleAsset
    ) {
        abort 0
    }

    public(friend) fun primary_fungible_store_withdraw_helper<T0: key>(
        arg0: &signer,
        arg1: supra_framework::object::Object<T0>,
        arg2: u64
    ): supra_framework::fungible_asset::FungibleAsset {
        abort 0
    }

    #[view]
    public fun solido_vault_states<T0, T1>(): dexlyn_aggregator::utils::SolidoVaultState {
        abort 0
    }
}
