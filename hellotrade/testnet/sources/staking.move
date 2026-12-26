/// Interface extracted from Supra mainnet ABI for `0x93cc6143f53b3bea6aa8a95691fc7af8a505e22a4c7929f2188c7d21ecb7bb64::staking`.
/// Signatures only; all function bodies abort. Not original upstream source.
module hellotrade::staking {

    struct Funded has drop, store {
        pool: address,
        amount: u64,
        period_finish: u64,
    }

    struct PoolCreated has drop, store {
        pool: address,
        stake_token: address,
        reward_token: address,
        creator: address,
        reward: u64,
        period_finish: u64,
    }

    struct Registry has key {
        pools: vector<address>,
        by_token: supra_framework::smart_table::SmartTable<address, vector<address>>,
    }

    struct RewardPaid has drop, store {
        pool: address,
        user: address,
        amount: u64,
    }

    struct StakePool has key {
        stake_token: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        reward_token: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        creator: address,
        period_finish: u64,
        last_update: u64,
        rate: u256,
        reward_per_token: u256,
        total_staked: u64,
        accounted: u64,
        stake_store: supra_framework::object::Object<supra_framework::fungible_asset::FungibleStore>,
        extend_ref: supra_framework::object::ExtendRef,
        users: supra_framework::smart_table::SmartTable<address, hellotrade::staking::UserInfo>,
    }

    struct Staked has drop, store {
        pool: address,
        user: address,
        amount: u64,
    }

    struct UserInfo has copy, drop, store {
        staked: u64,
        paid: u256,
        rewards: u64,
    }

    struct Withdrawn has drop, store {
        pool: address,
        user: address,
        amount: u64,
    }

    public entry fun claim(arg0: &signer, arg1: address) {
        abort 0
    }

    public entry fun create_pool(arg0: &signer, arg1: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>, arg2: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>, arg3: u64, arg4: u64) {
        abort 0
    }

    public fun create_pool_from(arg0: address, arg1: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>, arg2: supra_framework::fungible_asset::FungibleAsset, arg3: u64): address {
        abort 0
    }

    #[view]
    public fun earned(arg0: address, arg1: address): u64 {
        abort 0
    }

    public entry fun fund(arg0: &signer, arg1: address, arg2: u64, arg3: u64) {
        abort 0
    }

    #[view]
    public fun pool_count(): u64 {
        abort 0
    }

    #[view]
    public fun pool_info(arg0: address): (address, address, address, u64, u256, u64) {
        abort 0
    }

    #[view]
    public fun pools_of(arg0: address): vector<address> {
        abort 0
    }

    public entry fun stake(arg0: &signer, arg1: address, arg2: u64) {
        abort 0
    }

    #[view]
    public fun staked(arg0: address, arg1: address): u64 {
        abort 0
    }

    public entry fun sync(arg0: address) {
        abort 0
    }

    #[view]
    public fun unsynced(arg0: address): u64 {
        abort 0
    }

    public entry fun withdraw(arg0: &signer, arg1: address, arg2: u64) {
        abort 0
    }

}
