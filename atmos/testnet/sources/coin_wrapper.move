/// Interface extracted from Supra testnet ABI for `0x1dea3f2de13090f2c46a22bedb9cc06f5c2487b583039851ffe8012b0fff246c::coin_wrapper`.
/// Signatures only; all function bodies abort.
module atmos::coin_wrapper {

    #[view]
    public fun format_fungible_asset(
        arg0: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>
    ): std::string::String {
        abort 0
    }

    #[view]
    public fun get_coin_type(
        arg0: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>
    ): std::string::String {
        abort 0
    }

    #[view]
    public fun get_original(
        arg0: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>
    ): std::string::String {
        abort 0
    }

    #[view]
    public fun get_wrap_address<T0>(): address {
        abort 0
    }

    #[view]
    public fun get_wrapper<T0>(): supra_framework::object::Object<supra_framework::fungible_asset::Metadata> {
        abort 0
    }

    #[view]
    public fun is_wrapper(
        arg0: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>
    ): bool {
        abort 0
    }

    public fun unwrap<T0>(
        arg0: supra_framework::fungible_asset::FungibleAsset
    ): supra_framework::coin::Coin<T0> {
        abort 0
    }

    public fun wrap<T0>(
        arg0: supra_framework::coin::Coin<T0>
    ): supra_framework::fungible_asset::FungibleAsset {
        abort 0
    }

    #[view]
    public fun wrapper_exists_coin(
        arg0: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>
    ): bool {
        abort 0
    }

}
