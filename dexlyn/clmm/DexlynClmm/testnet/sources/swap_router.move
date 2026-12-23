/// Interface extracted from Supra mainnet ABI for `0xc3a610069fa7545cf14e266e849954bf385aca957bb489b1dc069a4baa29b502::swap_router`.
/// Signatures only; all function bodies abort.
module dexlyn_clmm::swap_router {

    public fun exact_input(
        arg0: supra_framework::fungible_asset::FungibleAsset,
        arg1: supra_framework::fungible_asset::FungibleAsset,
        arg2: address,
        arg3: address,
        arg4: bool,
        arg5: u64,
        arg6: supra_framework::string::String
    ): supra_framework::fungible_asset::FungibleAsset {
        abort 0
    }

    public fun exact_input_for_router_one(
        arg0: &signer,
        arg1: vector<bool>,
        arg2: vector<address>,
        arg3: u64,
        arg4: u64,
        arg5: supra_framework::string::String,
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
        arg5: supra_framework::string::String,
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
        arg5: supra_framework::string::String,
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
        arg6: supra_framework::string::String
    ): (supra_framework::fungible_asset::FungibleAsset, supra_framework::fungible_asset::FungibleAsset) {
        abort 0
    }

    public fun exact_output(
        arg0: address,
        arg1: address,
        arg2: bool,
        arg3: u64,
        arg4: supra_framework::string::String
    ): (supra_framework::fungible_asset::FungibleAsset, supra_framework::fungible_asset::FungibleAsset, supra_framework::option::Option<dexlyn_clmm::pool::FlashSwapReceipt>, supra_framework::option::Option<dexlyn_clmm::pool::FlashSwapReceipt>) {
        abort 0
    }

    public fun exact_output_for_router_one(
        arg0: &signer,
        arg1: vector<bool>,
        arg2: vector<address>,
        arg3: u64,
        arg4: u64,
        arg5: supra_framework::string::String,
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
        arg5: supra_framework::string::String,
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
        arg5: supra_framework::string::String,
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
        arg4: supra_framework::string::String
    ): (supra_framework::fungible_asset::FungibleAsset, supra_framework::fungible_asset::FungibleAsset, dexlyn_clmm::pool::FlashSwapReceipt) {
        abort 0
    }
}
