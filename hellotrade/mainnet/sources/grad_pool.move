/// Interface extracted from Supra mainnet ABI for `0x93cc6143f53b3bea6aa8a95691fc7af8a505e22a4c7929f2188c7d21ecb7bb64::grad_pool`.
/// Signatures only; all function bodies abort. Not original upstream source.
module hellotrade::grad_pool {

    public fun open(arg0: &signer, arg1: supra_framework::fungible_asset::FungibleAsset, arg2: supra_framework::fungible_asset::FungibleAsset, arg3: u64): (address, supra_framework::object::Object<hellotrade::pool::Position>, supra_framework::fungible_asset::FungibleAsset, supra_framework::fungible_asset::FungibleAsset, u64, u64) {
        abort 0
    }

}
