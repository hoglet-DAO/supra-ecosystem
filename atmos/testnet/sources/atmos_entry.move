/// Interface extracted from Supra testnet ABI for `0x1dea3f2de13090f2c46a22bedb9cc06f5c2487b583039851ffe8012b0fff246c::atmos_entry`.
/// Signatures only; all function bodies abort.
module atmos::atmos_entry {

    public entry fun add_liquidity_stable_entry(
        arg0: &signer,
        arg1: supra_framework::object::Object<atmos::liquidity_pool::Pool>,
        arg2: vector<u64>,
        arg3: u64
    ) {
        abort 0
    }

    public entry fun add_liquidity_weighted_entry(
        arg0: &signer,
        arg1: supra_framework::object::Object<atmos::liquidity_pool::Pool>,
        arg2: vector<u64>,
        arg3: u64
    ) {
        abort 0
    }

    public entry fun create_pool_stable_entry(
        arg0: &signer,
        arg1: vector<supra_framework::object::Object<supra_framework::fungible_asset::Metadata>>,
        arg2: vector<u64>,
        arg3: u64,
        arg4: u64
    ) {
        abort 0
    }

    public entry fun create_pool_weighted_entry(
        arg0: &signer,
        arg1: vector<supra_framework::object::Object<supra_framework::fungible_asset::Metadata>>,
        arg2: vector<u64>,
        arg3: vector<u64>,
        arg4: u64
    ) {
        abort 0
    }

    public entry fun remove_liquidity_entry(
        arg0: &signer,
        arg1: supra_framework::object::Object<atmos::liquidity_pool::Pool>,
        arg2: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg3: u64,
        arg4: vector<u64>
    ) {
        abort 0
    }

    public entry fun set_stable_pool_amp_factor(
        arg0: &signer,
        arg1: supra_framework::object::Object<atmos::liquidity_pool::Pool>,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun set_swap_fee_protocol_allocation_bps(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun swap_exact_in_stable_entry(
        arg0: &signer,
        arg1: supra_framework::object::Object<atmos::liquidity_pool::Pool>,
        arg2: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg3: u64,
        arg4: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg5: u64
    ) {
        abort 0
    }

    public entry fun swap_exact_in_weighted_entry(
        arg0: &signer,
        arg1: supra_framework::object::Object<atmos::liquidity_pool::Pool>,
        arg2: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg3: u64,
        arg4: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg5: u64
    ) {
        abort 0
    }

    public entry fun swap_exact_out_stable_entry(
        arg0: &signer,
        arg1: supra_framework::object::Object<atmos::liquidity_pool::Pool>,
        arg2: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg3: u64,
        arg4: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg5: u64
    ) {
        abort 0
    }

    public entry fun swap_exact_out_weighted_entry(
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
