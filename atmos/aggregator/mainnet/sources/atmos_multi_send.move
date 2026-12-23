/// Interface extracted from Supra mainnet ABI for `0x35be72e2c5b6b2bb8661127fb5bb242d65f3dc83f2c750adb750fd8cb6dfd4a8::atmos_multi_send`.
/// Signatures only; all function bodies abort.
module atmos_aggregator::atmos_multi_send {

    struct TransferEvent has copy, drop, store {
        sender: address,
        recipients: vector<address>,
        amounts: vector<u64>,
        coin: supra_framework::string::String,
    }

    public entry fun batch_transfer_assets<T0, T1, T2, T3, T4, T5, T6, T7, T8, T9>(
        arg0: &signer,
        arg1: vector<vector<address>>,
        arg2: vector<vector<u64>>,
        arg3: vector<supra_framework::object::Object<supra_framework::fungible_asset::Metadata>>,
        arg4: vector<vector<address>>,
        arg5: vector<vector<u64>>
    ) {
        abort 0
    }

    public entry fun batch_transfer_coins<T0>(
        arg0: &signer,
        arg1: vector<address>,
        arg2: vector<u64>
    ) {
        abort 0
    }

    public entry fun batch_transfer_fungible_asset(
        arg0: &signer,
        arg1: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg2: vector<address>,
        arg3: vector<u64>
    ) {
        abort 0
    }

    public fun batch_transfer_multiple_coins<T0, T1, T2, T3, T4, T5, T6, T7, T8, T9>(
        arg0: &signer,
        arg1: vector<vector<address>>,
        arg2: vector<vector<u64>>
    ) {
        abort 0
    }

    public entry fun batch_transfer_multiple_fas(
        arg0: &signer,
        arg1: vector<supra_framework::object::Object<supra_framework::fungible_asset::Metadata>>,
        arg2: vector<vector<address>>,
        arg3: vector<vector<u64>>
    ) {
        abort 0
    }
}
