/// Interface extracted from Supra mainnet ABI for `0x93cc6143f53b3bea6aa8a95691fc7af8a505e22a4c7929f2188c7d21ecb7bb64::router`.
/// Signatures only; all function bodies abort. Not original upstream source.
module hellotrade::router {

    public fun add_from_amounts(arg0: &signer, arg1: supra_framework::object::Object<hellotrade::pool::Position>, arg2: u64, arg3: u64): (u128, u64, u64) {
        abort 0
    }

    public entry fun close_position(arg0: &signer, arg1: supra_framework::object::Object<hellotrade::pool::Position>, arg2: u64, arg3: u64, arg4: u64) {
        abort 0
    }

    public entry fun collect_fees(arg0: &signer, arg1: supra_framework::object::Object<hellotrade::pool::Position>) {
        abort 0
    }

    public entry fun create_pool_and_open_position(arg0: &signer, arg1: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>, arg2: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>, arg3: u64, arg4: u128, arg5: u32, arg6: u32, arg7: u64, arg8: u64, arg9: u64, arg10: u64, arg11: u64) {
        abort 0
    }

    public entry fun decrease_liquidity(arg0: &signer, arg1: supra_framework::object::Object<hellotrade::pool::Position>, arg2: u128, arg3: u64, arg4: u64, arg5: u64) {
        abort 0
    }

    #[view]
    public fun full_range_ticks(arg0: u32): (u32, u32) {
        abort 0
    }

    public entry fun increase_liquidity(arg0: &signer, arg1: supra_framework::object::Object<hellotrade::pool::Position>, arg2: u64, arg3: u64, arg4: u64, arg5: u64, arg6: u64) {
        abort 0
    }

    public fun object_address_of(arg0: supra_framework::object::Object<hellotrade::pool::Position>): address {
        abort 0
    }

    public entry fun open_position(arg0: &signer, arg1: address, arg2: u32, arg3: u32, arg4: u64, arg5: u64, arg6: u64, arg7: u64, arg8: u64) {
        abort 0
    }

    #[view]
    public fun quote_exact_in(arg0: vector<supra_framework::object::Object<supra_framework::fungible_asset::Metadata>>, arg1: vector<u64>, arg2: u64): u64 {
        abort 0
    }

    #[view]
    public fun quote_exact_out(arg0: vector<supra_framework::object::Object<supra_framework::fungible_asset::Metadata>>, arg1: vector<u64>, arg2: u64): u64 {
        abort 0
    }

    public fun required_input(arg0: &vector<supra_framework::object::Object<supra_framework::fungible_asset::Metadata>>, arg1: &vector<u64>, arg2: u64): vector<u64> {
        abort 0
    }

    #[view]
    public fun sqrt_price_from_amounts(arg0: u64, arg1: u64): u128 {
        abort 0
    }

    public fun sqrt_price_x64(arg0: u64, arg1: u64): u128 {
        abort 0
    }

    public entry fun swap_copy(arg0: &signer, arg1: address, arg2: vector<supra_framework::object::Object<supra_framework::fungible_asset::Metadata>>, arg3: vector<u64>, arg4: u64, arg5: u64, arg6: u64) {
        abort 0
    }

    public entry fun swap_exact_in(arg0: &signer, arg1: vector<supra_framework::object::Object<supra_framework::fungible_asset::Metadata>>, arg2: vector<u64>, arg3: u64, arg4: u64, arg5: u64) {
        abort 0
    }

    public entry fun swap_exact_out(arg0: &signer, arg1: vector<supra_framework::object::Object<supra_framework::fungible_asset::Metadata>>, arg2: vector<u64>, arg3: u64, arg4: u64, arg5: u64) {
        abort 0
    }

    public fun swap_path_exact_in(arg0: vector<supra_framework::object::Object<supra_framework::fungible_asset::Metadata>>, arg1: vector<u64>, arg2: supra_framework::fungible_asset::FungibleAsset): supra_framework::fungible_asset::FungibleAsset {
        abort 0
    }

    public fun tick_to_i32(arg0: u32): hellotrade::i32::I32 {
        abort 0
    }

}
