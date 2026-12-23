/// Interface extracted from Supra testnet ABI for `0x1dea3f2de13090f2c46a22bedb9cc06f5c2487b583039851ffe8012b0fff246c::lp_factory`.
/// Signatures only; all function bodies abort.
module atmos::lp_factory {

    struct DispatchableFAConfig has key {
        withdraw_function: std::option::Option<supra_framework::function_info::FunctionInfo>,
        deposit_function: std::option::Option<supra_framework::function_info::FunctionInfo>,
        derived_balance_function: std::option::Option<supra_framework::function_info::FunctionInfo>,
    }

    struct UserBalances has key {
        balances: supra_framework::smart_table::SmartTable<address, supra_framework::smart_table::SmartTable<address, u64>>,
    }

    #[view]
    public fun get_user_balance(
        arg0: address,
        arg1: address
    ): u64 {
        abort 0
    }

    #[view]
    public fun get_user_balances(
        arg0: address
    ): supra_framework::simple_map::SimpleMap<address, u64> {
        abort 0
    }

    #[view]
    public fun get_user_balances_paged(
        arg0: address,
        arg1: u64,
        arg2: u64,
        arg3: u64
    ): (supra_framework::simple_map::SimpleMap<address, u64>, std::option::Option<u64>, std::option::Option<u64>) {
        abort 0
    }

    public(friend) fun initialize_lp_token(
        arg0: &supra_framework::object::ConstructorRef,
        arg1: std::string::String,
        arg2: std::string::String,
        arg3: vector<supra_framework::object::Object<supra_framework::fungible_asset::Metadata>>
    ) {
        abort 0
    }

    public fun on_deposit<T0: key>(
        arg0: supra_framework::object::Object<T0>,
        arg1: supra_framework::fungible_asset::FungibleAsset,
        arg2: &supra_framework::fungible_asset::TransferRef
    ) {
        abort 0
    }

    public fun on_withdraw<T0: key>(
        arg0: supra_framework::object::Object<T0>,
        arg1: u64,
        arg2: &supra_framework::fungible_asset::TransferRef
    ): supra_framework::fungible_asset::FungibleAsset {
        abort 0
    }

    public fun token_locker_rewards_override(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: bool,
        arg4: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>
    ) {
        abort 0
    }

}
