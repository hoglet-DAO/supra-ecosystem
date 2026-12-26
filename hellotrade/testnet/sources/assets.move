/// Interface extracted from Supra mainnet ABI for `0x93cc6143f53b3bea6aa8a95691fc7af8a505e22a4c7929f2188c7d21ecb7bb64::assets`.
/// Signatures only; all function bodies abort. Not original upstream source.
module hellotrade::assets {

    public fun balance(arg0: address, arg1: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>): u64 {
        abort 0
    }

    public fun give(arg0: address, arg1: supra_framework::fungible_asset::FungibleAsset) {
        abort 0
    }

    public fun is_supra(arg0: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>): bool {
        abort 0
    }

    public fun supra_fa_address(): address {
        abort 0
    }

    public fun take(arg0: &signer, arg1: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>, arg2: u64): supra_framework::fungible_asset::FungibleAsset {
        abort 0
    }

}
