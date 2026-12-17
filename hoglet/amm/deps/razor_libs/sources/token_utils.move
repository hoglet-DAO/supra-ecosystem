/// Interface extracted from Supra mainnet ABI for `0x3045d27b5fada1e30897a741fb184e48ef0bff3717aea23918ebc1e5c7153083::token_utils`.
/// Signatures only; all function bodies abort. Not original upstream source.
module razor_libs::token_utils {

    public fun create_token_store(arg0: &signer, arg1: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>): (supra_framework::object::Object<supra_framework::fungible_asset::FungibleStore>) {
        abort 0
    }

    public fun ensure_account_token_store<T0: key>(arg0: address, arg1: supra_framework::object::Object<T0>): (supra_framework::object::Object<supra_framework::fungible_asset::FungibleStore>) {
        abort 0
    }

}
