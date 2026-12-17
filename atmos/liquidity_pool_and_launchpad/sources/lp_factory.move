/// Interface extracted from Supra mainnet ABI for `0xa4a4a31116e114bf3c4f4728914e6b43db73279a4421b0768993e07248fe2234::lp_factory`.
/// Signatures only; all function bodies abort.
module atmos_swap::lp_factory {

    struct DispatchableFAConfig has key {
        withdraw_function: supra_framework::option::Option<supra_framework::function_info::FunctionInfo>,
        deposit_function: supra_framework::option::Option<supra_framework::function_info::FunctionInfo>,
        derived_balance_function: supra_framework::option::Option<supra_framework::function_info::FunctionInfo>,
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
    ): (supra_framework::simple_map::SimpleMap<address, u64>, supra_framework::option::Option<u64>, supra_framework::option::Option<u64>) {
        abort 0
    }

    public fun harvest_pool_rewards_override(
        arg0: &signer,
        arg1: address,
        arg2: address,
        arg3: u64,
        arg4: bool,
        arg5: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>
    ) {
        abort 0
    }

    public fun harvest_rewards_override(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: bool,
        arg4: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>
    ) {
        abort 0
    }

    public(friend) fun initialize_lp_token(
        arg0: &supra_framework::object::ConstructorRef,
        arg1: supra_framework::string::String,
        arg2: supra_framework::string::String,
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

    public(friend) fun update_user_balance(
        arg0: address,
        arg1: address,
        arg2: u64,
        arg3: bool
    ) {
        abort 0
    }
}
