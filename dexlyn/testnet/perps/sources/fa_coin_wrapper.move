/// Interface extracted from Supra testnet ABI for `0x7d9ce413dfde11c1cd75aa46f1b79864f0717dc0b99de086359b51e922fbf03d::fa_coin_wrapper`.
/// Signatures only; all function bodies abort.
module dexlyn::fa_coin_wrapper {

    struct WrapperDataUSDC has store, key {
        mint_cap: supra_framework::coin::MintCapability<dexlyn::wrapped_coin::WUSDC>,
        burn_cap: supra_framework::coin::BurnCapability<dexlyn::wrapped_coin::WUSDC>,
        resource_signer_cap: supra_framework::account::SignerCapability,
        fa_metadata: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        total_wrapped: u128,
    }

    struct WrapperDataUSDT has store, key {
        mint_cap: supra_framework::coin::MintCapability<dexlyn::wrapped_coin::WUSDT>,
        burn_cap: supra_framework::coin::BurnCapability<dexlyn::wrapped_coin::WUSDT>,
        resource_signer_cap: supra_framework::account::SignerCapability,
        fa_metadata: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        total_wrapped: u128,
    }

    public entry fun deposit(
        arg0: &signer,
        arg1: address,
        arg2: u64
    ) {
        abort 0
    }

    #[view]
    public fun get_resource_account_address(
        arg0: address
    ): address {
        abort 0
    }

    #[view]
    public fun get_total_wrapped(
        arg0: address
    ): u128 {
        abort 0
    }

    #[view]
    public fun get_wrapped_balance(
        arg0: address,
        arg1: address
    ): u64 {
        abort 0
    }

    #[view]
    public fun is_fa_registered(
        arg0: address
    ): bool {
        abort 0
    }

    public entry fun register_fa(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun withdraw(
        arg0: &signer,
        arg1: address,
        arg2: u64
    ) {
        abort 0
    }

}
