/// Interface extracted from Supra mainnet ABI for `0xa4a4a31116e114bf3c4f4728914e6b43db73279a4421b0768993e07248fe2234::coin_utils`.
/// Signatures only; all function bodies abort.
module atmos_swap::coin_utils {

    struct AssetBalanceResponse {
        name: supra_framework::string::String,
        symbol: supra_framework::string::String,
        decimals: u8,
        coin_type_info: supra_framework::option::Option<supra_framework::type_info::TypeInfo>,
        fa_metadata: supra_framework::option::Option<supra_framework::object::Object<supra_framework::fungible_asset::Metadata>>,
        balance_coin: u64,
        balance_fa: u64,
    }

    struct CoinBalanceResponse {
        name: supra_framework::string::String,
        symbol: supra_framework::string::String,
        decimals: u8,
        coin_type_info: supra_framework::string::String,
        fa_metadata: supra_framework::option::Option<supra_framework::object::Object<supra_framework::fungible_asset::Metadata>>,
        balance_coin: u64,
        balance_fa: u64,
    }

    struct CoinDetailsResponse {
        name: supra_framework::string::String,
        symbol: supra_framework::string::String,
        decimals: u8,
        coin_type_info: supra_framework::string::String,
        fa_metadata: supra_framework::option::Option<supra_framework::object::Object<supra_framework::fungible_asset::Metadata>>,
    }

    struct PLACEHOLDER has key {
        dummy_field: bool,
    }

    public fun convert_coin_to_fa<T0>(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun convert_coin_to_fa_entry<T0>(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public fun deposit_refunds_as_coin<T0, T1, T2, T3>(
        arg0: address,
        arg1: vector<supra_framework::fungible_asset::FungibleAsset>
    ) {
        abort 0
    }

    public fun ensure_coin_fa_initializations<T0, T1, T2, T3, T4, T5>(
        arg0: vector<address>
    ) {
        abort 0
    }

    #[view]
    public fun format_fungible_asset(
        arg0: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>
    ): supra_framework::string::String {
        abort 0
    }

    #[view]
    public fun get_asset_balance<T0>(
        arg0: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg1: u64,
        arg2: address
    ): atmos_swap::coin_utils::CoinBalanceResponse {
        abort 0
    }

    #[view]
    public fun get_asset_balance_multi<T0, T1, T2, T3, T4, T5, T6, T7, T8, T9>(
        arg0: vector<address>,
        arg1: address,
        arg2: u64
    ): vector<atmos_swap::coin_utils::CoinBalanceResponse> {
        abort 0
    }

    #[view]
    public fun get_coin_detail<T0>(
        arg0: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg1: u64
    ): atmos_swap::coin_utils::CoinDetailsResponse {
        abort 0
    }

    #[view]
    public fun get_coin_details<T0>(
        arg0: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg1: u64
    ): atmos_swap::coin_utils::CoinDetailsResponse {
        abort 0
    }

    #[view]
    public fun get_coin_details_multi<T0, T1, T2, T3, T4, T5, T6, T7, T8, T9>(
        arg0: u64
    ): vector<atmos_swap::coin_utils::CoinDetailsResponse> {
        abort 0
    }

    #[view]
    public fun get_coin_fa_address<T0, T1, T2, T3, T4, T5>(): vector<address> {
        abort 0
    }

    #[view]
    public fun get_fa_balances_multi(
        arg0: vector<address>,
        arg1: address
    ): vector<atmos_swap::coin_utils::CoinBalanceResponse> {
        abort 0
    }

    #[view]
    public fun get_fa_details_multi(
        arg0: vector<address>
    ): vector<atmos_swap::coin_utils::CoinDetailsResponse> {
        abort 0
    }

    #[view]
    public fun get_original(
        arg0: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>
    ): supra_framework::string::String {
        abort 0
    }

    public fun unwrap<T0>(
        arg0: supra_framework::fungible_asset::FungibleAsset
    ): supra_framework::coin::Coin<T0> {
        abort 0
    }

    public fun withdraw_coin_as_fa<T0>(
        arg0: &signer,
        arg1: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg2: u64
    ): supra_framework::fungible_asset::FungibleAsset {
        abort 0
    }

    public fun withdraw_coin_as_fa_and_deposit<T0>(
        arg0: &signer,
        arg1: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg2: u64
    ) {
        abort 0
    }

    public fun withdraw_coins_as_fa<T0, T1, T2, T3, T4, T5>(
        arg0: &signer,
        arg1: vector<supra_framework::object::Object<supra_framework::fungible_asset::Metadata>>,
        arg2: vector<u64>
    ): vector<supra_framework::fungible_asset::FungibleAsset> {
        abort 0
    }

    public entry fun withdraw_deposit_fa_as_coin<T0>(
        arg0: &signer,
        arg1: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>
    ) {
        abort 0
    }
}
