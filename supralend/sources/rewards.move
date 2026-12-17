/// Interface extracted from Supra mainnet ABI for `0x34a7ba846d2fbcdb35e36e5c4f6bd3860cb44e615172180ba888fa76584c9439::rewards`.
/// Signatures only (not original source); all function bodies abort.
module supralend::rewards {

    struct ClaimRewardEvent has drop, store {
        account_address: address,
        coin_name: supra_framework::string::String,
        reward_name: supra_framework::string::String,
        amount: u64,
    }

    struct Pool has store {
        coin_name: supra_framework::string::String,
        stake_amount: u64,
        rewards_map: supra_framework::simple_map::SimpleMap<supra_framework::string::String, supralend::rewards::PoolRewards>,
    }

    struct PoolRewards has drop, store {
        reward_name: supra_framework::string::String,
        last_rewards_sec: u64,
        acc_rewards_per_share: u256,
        reward_rate_tiers: vector<supralend::rewards::RewardRateTier>,
    }

    struct PoolsMap has key {
        pools_map: supra_framework::simple_map::SimpleMap<supra_framework::string::String, supralend::rewards::Pool>,
    }

    struct Reward has drop, store {
        reward_name: supra_framework::string::String,
        epoch_start_sec: u64,
        epoch_end_sec: u64,
        total_amount: u64,
    }

    struct RewardCoinsMap has key {
        reward_coins_map: supra_framework::simple_map::SimpleMap<supra_framework::string::String, supra_framework::string::String>,
    }

    struct RewardRateTier has copy, drop, store {
        min_stake: u64,
        epoch_reward_per_sec: u64,
    }

    struct RewardsMap has key {
        rewards_map: supra_framework::simple_map::SimpleMap<supra_framework::string::String, supralend::rewards::Reward>,
    }

    struct UpdatePoolRewardsEvent has drop, store {
        coin_name: supra_framework::string::String,
        reward_name: supra_framework::string::String,
        epoch_start_sec: u64,
        epoch_end_sec: u64,
        total_amount: u64,
        min_stakes: u64,
        epoch_rewards_per_sec: u64,
    }

    struct UpdateRewardsEvent has drop, store {
        coin_name: supra_framework::string::String,
        reward_name: supra_framework::string::String,
        epoch_start_sec: u64,
        epoch_end_sec: u64,
        total_amount: u64,
        min_stakes: vector<u64>,
        epoch_rewards_per_sec: vector<u64>,
    }

    struct UserPools has store {
        coin_name: supra_framework::string::String,
        stake_amount: u64,
        rewards: supra_framework::simple_map::SimpleMap<supra_framework::string::String, supralend::rewards::UserRewards>,
    }

    struct UserPoolsMap has key {
        user_pools_map: supra_framework::simple_map::SimpleMap<supra_framework::string::String, supralend::rewards::UserPools>,
    }

    struct UserRewards has store {
        reward_name: supra_framework::string::String,
        last_acc_rewards_per_share: u256,
        reward_amount: u64,
    }

    public entry fun add_pool_reward(
        arg0: &signer,
        arg1: supra_framework::string::String,
        arg2: supra_framework::string::String,
        arg3: u64,
        arg4: u256,
        arg5: vector<u64>,
        arg6: vector<u64>
    ) {
        abort 0
    }

    public entry fun add_pool_rewards(
        arg0: &signer,
        arg1: supra_framework::string::String,
        arg2: supra_framework::string::String,
        arg3: u64,
        arg4: u256,
        arg5: u64,
        arg6: u64
    ) {
        abort 0
    }

    public entry fun batch_claim_reward<T0>(
        arg0: &signer,
        arg1: vector<supra_framework::string::String>,
        arg2: vector<supra_framework::string::String>
    ) {
        abort 0
    }

    public entry fun batch_claim_rewards<T0>(
        arg0: &signer,
        arg1: vector<supra_framework::string::String>,
        arg2: vector<supra_framework::string::String>
    ) {
        abort 0
    }

    #[view]
    public fun batch_get_user_rewards(
        arg0: address,
        arg1: supra_framework::string::String
    ): supra_framework::simple_map::SimpleMap<supra_framework::string::String, u64> {
        abort 0
    }

    public entry fun claim_reward<T0>(
        arg0: &signer,
        arg1: supra_framework::string::String,
        arg2: supra_framework::string::String
    ) {
        abort 0
    }

    public(friend) fun claim_rewards<T0>(
        arg0: &signer,
        arg1: supra_framework::string::String,
        arg2: supra_framework::string::String,
        arg3: u64
    ) {
        abort 0
    }

    public entry fun claim_rewards_poel(
        arg0: &signer
    ) {
        abort 0
    }

    public entry fun claim_user_reward<T0>(
        arg0: &signer,
        arg1: supra_framework::string::String,
        arg2: supra_framework::string::String
    ) {
        abort 0
    }

    public(friend) fun claim_user_rewards<T0>(
        arg0: &signer,
        arg1: supra_framework::string::String,
        arg2: supra_framework::string::String,
        arg3: u64,
        arg4: u64
    ) {
        abort 0
    }

    public entry fun create_pool(
        arg0: &signer,
        arg1: supra_framework::string::String
    ) {
        abort 0
    }

    public entry fun create_reward<T0>(
        arg0: &signer,
        arg1: supra_framework::string::String,
        arg2: u64,
        arg3: u64,
        arg4: u64
    ) {
        abort 0
    }

    #[view]
    public fun get_allocatable_rewards_poel(
        arg0: address,
        arg1: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>
    ): u64 {
        abort 0
    }

    #[view]
    public fun get_timestamp(): u64 {
        abort 0
    }

    #[view]
    public fun get_user_rewards(
        arg0: address,
        arg1: supra_framework::string::String,
        arg2: supra_framework::string::String
    ): u64 {
        abort 0
    }

    #[view]
    public fun get_user_rewards_poel(
        arg0: address
    ): 0xda20f7d0ec813c751926f06004a10bc6ee1eefc96798f6a1aa31447ee146f932::iAsset::UserRewardsInfo {
        abort 0
    }

    public entry fun set_reward_coins(
        arg0: &signer,
        arg1: supra_framework::string::String,
        arg2: supra_framework::string::String
    ) {
        abort 0
    }

    public(friend) fun stake(
        arg0: &signer,
        arg1: supra_framework::string::String,
        arg2: u64
    ) {
        abort 0
    }

    public(friend) fun unstake(
        arg0: address,
        arg1: supra_framework::string::String,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun update_pool_reward(
        arg0: &signer,
        arg1: supra_framework::string::String,
        arg2: supra_framework::string::String,
        arg3: u64,
        arg4: u256,
        arg5: vector<u64>,
        arg6: vector<u64>
    ) {
        abort 0
    }

    public entry fun update_pool_rewards<T0>(
        arg0: &signer,
        arg1: supra_framework::string::String,
        arg2: supra_framework::string::String,
        arg3: u64,
        arg4: u64,
        arg5: u64,
        arg6: u64,
        arg7: u64
    ) {
        abort 0
    }

    public entry fun update_reward<T0>(
        arg0: &signer,
        arg1: supra_framework::string::String,
        arg2: u64,
        arg3: u64,
        arg4: u64
    ) {
        abort 0
    }

    public entry fun update_rewards<T0>(
        arg0: &signer,
        arg1: supra_framework::string::String,
        arg2: supra_framework::string::String,
        arg3: u64,
        arg4: u64,
        arg5: u64,
        arg6: vector<u64>,
        arg7: vector<u64>
    ) {
        abort 0
    }

    public entry fun update_rewards_poel(
        arg0: &signer,
        arg1: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>
    ) {
        abort 0
    }

    public entry fun withdraw_rewards_poel(
        arg0: &signer
    ) {
        abort 0
    }
}
