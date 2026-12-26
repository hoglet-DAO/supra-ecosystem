/// Interface extracted from Supra mainnet ABI for `0x93cc6143f53b3bea6aa8a95691fc7af8a505e22a4c7929f2188c7d21ecb7bb64::lp_farm`.
/// Signatures only; all function bodies abort. Not original upstream source.
module hellotrade::lp_farm {

    struct Deposit has copy, drop, store {
        owner: address,
        liquidity: u128,
        paid: u256,
        rewards: u64,
    }

    struct Deposited has drop, store {
        farm: address,
        position: address,
        owner: address,
        liquidity: u128,
    }

    struct Farm has key {
        pool: address,
        reward_token: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        creator: address,
        period_finish: u64,
        last_update: u64,
        rate: u256,
        reward_per_liquidity: u256,
        total_liquidity: u128,
        extend_ref: supra_framework::object::ExtendRef,
        deposits: supra_framework::smart_table::SmartTable<address, hellotrade::lp_farm::Deposit>,
    }

    struct FarmCreated has drop, store {
        farm: address,
        pool: address,
        reward_token: address,
        creator: address,
        reward: u64,
        period_finish: u64,
    }

    struct Funded has drop, store {
        farm: address,
        amount: u64,
        period_finish: u64,
    }

    struct Registry has key {
        farms: supra_framework::smart_vector::SmartVector<address>,
        by_pool: supra_framework::smart_table::SmartTable<address, supra_framework::smart_vector::SmartVector<address>>,
        by_owner: supra_framework::smart_table::SmartTable<address, vector<address>>,
        farm_of: supra_framework::smart_table::SmartTable<address, address>,
    }

    struct RewardPaid has drop, store {
        farm: address,
        position: address,
        owner: address,
        amount: u64,
    }

    struct Withdrawn has drop, store {
        farm: address,
        position: address,
        owner: address,
    }

    public entry fun claim(arg0: &signer, arg1: supra_framework::object::Object<hellotrade::pool::Position>) {
        abort 0
    }

    public entry fun collect_fees(arg0: &signer, arg1: supra_framework::object::Object<hellotrade::pool::Position>) {
        abort 0
    }

    public entry fun create_farm(arg0: &signer, arg1: address, arg2: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>, arg3: u64, arg4: u64) {
        abort 0
    }

    public fun create_farm_from(arg0: address, arg1: address, arg2: supra_framework::fungible_asset::FungibleAsset, arg3: u64): address {
        abort 0
    }

    public entry fun deposit(arg0: &signer, arg1: address, arg2: supra_framework::object::Object<hellotrade::pool::Position>) {
        abort 0
    }

    #[view]
    public fun deposit_info(arg0: address): (address, address, u128) {
        abort 0
    }

    #[view]
    public fun deposits_of(arg0: address): vector<address> {
        abort 0
    }

    #[view]
    public fun earned(arg0: address): u64 {
        abort 0
    }

    #[view]
    public fun farm_count(): u64 {
        abort 0
    }

    #[view]
    public fun farm_count_of_pool(arg0: address): u64 {
        abort 0
    }

    #[view]
    public fun farm_info(arg0: address): (address, address, address, u128, u256, u64) {
        abort 0
    }

    #[view]
    public fun farms(arg0: u64, arg1: u64): vector<address> {
        abort 0
    }

    #[view]
    public fun farms_of_pool(arg0: address, arg1: u64, arg2: u64): vector<address> {
        abort 0
    }

    public entry fun fund(arg0: &signer, arg1: address, arg2: u64, arg3: u64) {
        abort 0
    }

    public entry fun withdraw(arg0: &signer, arg1: supra_framework::object::Object<hellotrade::pool::Position>) {
        abort 0
    }

}
