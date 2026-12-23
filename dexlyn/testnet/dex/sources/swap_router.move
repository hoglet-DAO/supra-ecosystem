/// Interface extracted from Supra testnet ABI for `0x4496a672452b0bf5eff5e1616ebfaf7695e14b02a12ed211dd4f28ac38a5d54c::swap_router`.
/// Signatures only; all function bodies abort.
module dexlyn_swap::swap_router {

    public fun exact_input(
        arg0: supra_framework::fungible_asset::FungibleAsset,
        arg1: supra_framework::fungible_asset::FungibleAsset,
        arg2: address,
        arg3: address,
        arg4: bool,
        arg5: u64,
        arg6: std::string::String
    ): supra_framework::fungible_asset::FungibleAsset {
        abort 0
    }

    public fun exact_input_for_router_one(
        arg0: &signer,
        arg1: vector<bool>,
        arg2: vector<address>,
        arg3: u64,
        arg4: u64,
        arg5: std::string::String,
        arg6: address,
        arg7: address
    ) {
        abort 0
    }

    public fun exact_input_for_router_three(
        arg0: &signer,
        arg1: vector<bool>,
        arg2: vector<address>,
        arg3: u64,
        arg4: u64,
        arg5: std::string::String,
        arg6: address,
        arg7: address,
        arg8: address,
        arg9: address
    ) {
        abort 0
    }

    public fun exact_input_for_router_two(
        arg0: &signer,
        arg1: vector<bool>,
        arg2: vector<address>,
        arg3: u64,
        arg4: u64,
        arg5: std::string::String,
        arg6: address,
        arg7: address,
        arg8: address
    ) {
        abort 0
    }

    public fun exact_input_internal(
        arg0: supra_framework::fungible_asset::FungibleAsset,
        arg1: supra_framework::fungible_asset::FungibleAsset,
        arg2: address,
        arg3: address,
        arg4: bool,
        arg5: u64,
        arg6: std::string::String
    ): (supra_framework::fungible_asset::FungibleAsset, supra_framework::fungible_asset::FungibleAsset) {
        abort 0
    }

    public fun exact_output(
        arg0: address,
        arg1: address,
        arg2: bool,
        arg3: u64,
        arg4: std::string::String
    ): (supra_framework::fungible_asset::FungibleAsset, supra_framework::fungible_asset::FungibleAsset, std::option::Option<dexlyn_swap::pool::FlashSwapReceipt>, std::option::Option<dexlyn_swap::pool::FlashSwapReceipt>) {
        abort 0
    }

    public fun exact_output_for_router_one(
        arg0: &signer,
        arg1: vector<bool>,
        arg2: vector<address>,
        arg3: u64,
        arg4: u64,
        arg5: std::string::String,
        arg6: address,
        arg7: address
    ) {
        abort 0
    }

    public fun exact_output_for_router_three(
        arg0: &signer,
        arg1: vector<bool>,
        arg2: vector<address>,
        arg3: u64,
        arg4: u64,
        arg5: std::string::String,
        arg6: address,
        arg7: address,
        arg8: address,
        arg9: address
    ) {
        abort 0
    }

    public fun exact_output_for_router_two(
        arg0: &signer,
        arg1: vector<bool>,
        arg2: vector<address>,
        arg3: u64,
        arg4: u64,
        arg5: std::string::String,
        arg6: address,
        arg7: address,
        arg8: address
    ) {
        abort 0
    }

    public fun exact_output_internal(
        arg0: address,
        arg1: address,
        arg2: bool,
        arg3: u64,
        arg4: std::string::String
    ): (supra_framework::fungible_asset::FungibleAsset, supra_framework::fungible_asset::FungibleAsset, dexlyn_swap::pool::FlashSwapReceipt) {
        abort 0
    }

}
