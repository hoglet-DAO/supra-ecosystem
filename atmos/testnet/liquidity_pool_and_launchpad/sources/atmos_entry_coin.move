/// Interface extracted from Supra testnet ABI for `0x1dea3f2de13090f2c46a22bedb9cc06f5c2487b583039851ffe8012b0fff246c::atmos_entry_coin`.
/// Signatures only; all function bodies abort.
module atmos::atmos_entry_coin {

    struct Placeholder {
        dummy_field: bool,
    }

    public entry fun add_liquidity_stable<T0, T1, T2, T3, T4, T5>(
        arg0: &signer,
        arg1: supra_framework::object::Object<atmos::liquidity_pool::Pool>,
        arg2: vector<u64>,
        arg3: u64
    ) {
        abort 0
    }

    public entry fun add_liquidity_weighted<T0, T1, T2, T3>(
        arg0: &signer,
        arg1: supra_framework::object::Object<atmos::liquidity_pool::Pool>,
        arg2: vector<u64>,
        arg3: u64
    ) {
        abort 0
    }

    public entry fun create_pool_stable<T0, T1, T2, T3, T4, T5>(
        arg0: &signer,
        arg1: vector<address>,
        arg2: vector<u64>,
        arg3: u64,
        arg4: u64
    ) {
        abort 0
    }

    public entry fun create_pool_weighted<T0, T1, T2, T3>(
        arg0: &signer,
        arg1: vector<address>,
        arg2: vector<u64>,
        arg3: vector<u64>,
        arg4: u64
    ) {
        abort 0
    }

    public entry fun remove_liquidity_entry<T0, T1, T2, T3>(
        arg0: &signer,
        arg1: supra_framework::object::Object<atmos::liquidity_pool::Pool>,
        arg2: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg3: u64,
        arg4: vector<u64>
    ) {
        abort 0
    }

    public entry fun swap_exact_in_stable<T0, T1>(
        arg0: &signer,
        arg1: supra_framework::object::Object<atmos::liquidity_pool::Pool>,
        arg2: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg3: u64,
        arg4: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg5: u64
    ) {
        abort 0
    }

    public entry fun swap_exact_in_weighted<T0, T1>(
        arg0: &signer,
        arg1: supra_framework::object::Object<atmos::liquidity_pool::Pool>,
        arg2: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg3: u64,
        arg4: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg5: u64
    ) {
        abort 0
    }

    public entry fun swap_exact_out_stable<T0, T1>(
        arg0: &signer,
        arg1: supra_framework::object::Object<atmos::liquidity_pool::Pool>,
        arg2: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg3: u64,
        arg4: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg5: u64
    ) {
        abort 0
    }

    public entry fun swap_exact_out_weighted<T0, T1>(
        arg0: &signer,
        arg1: supra_framework::object::Object<atmos::liquidity_pool::Pool>,
        arg2: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg3: u64,
        arg4: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg5: u64
    ) {
        abort 0
    }

}
