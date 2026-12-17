/// Interface extracted from Supra mainnet ABI for `0xc7ce2262e340a8677529d509975f89305a71b03010c8865f8fc2d26c73b077f4::bribe`.
/// Signatures only; all function bodies abort.
module dexlyn_tokenomics::bribe {

    struct Bribe has key {
        first_bribe_timestamp: u64,
        reward_data: supra_framework::smart_table::SmartTable<address, supra_framework::smart_table::SmartTable<u64, dexlyn_tokenomics::bribe::Reward>>,
        is_reward_token: supra_framework::smart_table::SmartTable<address, bool>,
        reward_tokens: vector<address>,
        voter: address,
        owner: address,
        user_reward_per_token_paid: supra_framework::smart_table::SmartTable<address, supra_framework::smart_table::SmartTable<address, u64>>,
        user_timestamp: supra_framework::smart_table::SmartTable<address, supra_framework::smart_table::SmartTable<address, u64>>,
        total_supply: supra_framework::smart_table::SmartTable<u64, u128>,
        balance: supra_framework::smart_table::SmartTable<address, supra_framework::smart_table::SmartTable<u64, u128>>,
        extended_ref: supra_framework::object::ExtendRef,
        gauge_address: address,
    }

    struct BribeSystem has key {
        owner: address,
        extended_ref: supra_framework::object::ExtendRef,
    }

    struct RecoveredEvent has drop, store {
        token: address,
        amount: u64,
    }

    struct Reward has drop, store {
        period_finish: u64,
        rewards_per_epoch: u64,
        last_update_time: u64,
    }

    struct RewardAddedEvent has drop, store {
        user: address,
        pool: address,
        reward_token: address,
        reward: u64,
        start_timestamp: u64,
        timestamp: u64,
        gauge: address,
    }

    struct RewardPaidEvent has drop, store {
        user: address,
        reward_token: address,
        reward: u64,
        pool: address,
        ts: u64,
    }

    struct RewardTokenAddedEvent has drop, store {
        reward_token: address,
        pool: address,
        gauge: address,
    }

    struct SetOwnerEvent has drop, store {
        old_owner: address,
        new_owner: address,
    }

    struct SetSystemOwnerEvent has drop, store {
        old_owner: address,
        new_owner: address,
    }

    struct SetVoterEvent has drop, store {
        old_voter: address,
        new_voter: address,
    }

    struct StakedEvent has drop, store {
        token_owner: address,
        token: address,
        amount: u128,
    }

    struct WeeklyPaidReward has copy, drop, store {
        user: address,
        reward_token: address,
        reward: u64,
        pool: address,
        gauge: address,
        week: u64,
        ts: u64,
    }

    struct WeeklyPaidRewardEvent has drop, store {
        user: address,
        reward_token: address,
        reward: u64,
        pool: address,
        gauge: address,
        week: u64,
        ts: u64,
    }

    struct WithdrawnEvent has drop, store {
        token_owner: address,
        token: address,
        amount: u128,
    }

    public entry fun add_reward_token(
        arg0: &signer,
        arg1: address,
        arg2: address
    ) {
        abort 0
    }

    public entry fun add_reward_tokens(
        arg0: &signer,
        arg1: address,
        arg2: vector<address>
    ) {
        abort 0
    }

    #[view]
    public fun balance_of(
        arg0: address,
        arg1: address
    ): u128 {
        abort 0
    }

    #[view]
    public fun balance_of_at(
        arg0: address,
        arg1: address,
        arg2: u64
    ): u128 {
        abort 0
    }

    #[view]
    public fun balance_of_owner(
        arg0: address,
        arg1: address
    ): u128 {
        abort 0
    }

    #[view]
    public fun balance_of_owner_at(
        arg0: address,
        arg1: address,
        arg2: u64
    ): u128 {
        abort 0
    }

    #[view]
    public fun check_and_get_bribe_address(
        arg0: address
    ): address {
        abort 0
    }

    public(friend) fun create_bribe(
        arg0: address,
        arg1: address,
        arg2: address
    ) {
        abort 0
    }

    public(friend) fun deposit(
        arg0: address,
        arg1: address,
        arg2: u128
    ) {
        abort 0
    }

    #[view]
    public fun earned(
        arg0: address,
        arg1: address,
        arg2: address
    ): (u64, vector<dexlyn_tokenomics::bribe::WeeklyPaidReward>) {
        abort 0
    }

    #[view]
    public fun earned_from_token(
        arg0: address,
        arg1: address,
        arg2: address
    ): (u64, vector<dexlyn_tokenomics::bribe::WeeklyPaidReward>) {
        abort 0
    }

    #[view]
    public fun earned_many(
        arg0: vector<address>,
        arg1: address,
        arg2: address
    ): (u64, vector<vector<dexlyn_tokenomics::bribe::WeeklyPaidReward>>) {
        abort 0
    }

    #[view]
    public fun earned_with_timestamp(
        arg0: address,
        arg1: address,
        arg2: address
    ): (u64, u64) {
        abort 0
    }

    public entry fun emergency_recover(
        arg0: &signer,
        arg1: address,
        arg2: address,
        arg3: u64
    ) {
        abort 0
    }

    #[view]
    public fun get_bribe_address(
        arg0: address
    ): address {
        abort 0
    }

    #[view]
    public fun get_bribe_system_address(): address {
        abort 0
    }

    #[view]
    public fun get_epoch_start(): u64 {
        abort 0
    }

    #[view]
    public fun get_next_epoch_start(): u64 {
        abort 0
    }

    #[view]
    public fun get_remaining_bribe_claim_calls(
        arg0: address,
        arg1: address,
        arg2: address
    ): u64 {
        abort 0
    }

    public entry fun get_reward(
        arg0: &signer,
        arg1: address,
        arg2: vector<address>
    ) {
        abort 0
    }

    public entry fun get_reward_for_address(
        arg0: &signer,
        arg1: address,
        arg2: address,
        arg3: vector<address>
    ) {
        abort 0
    }

    public entry fun get_reward_for_token_owner(
        arg0: &signer,
        arg1: address,
        arg2: address,
        arg3: vector<address>
    ) {
        abort 0
    }

    public(friend) fun initialize(
        arg0: &signer
    ) {
        abort 0
    }

    public entry fun notify_reward_amount(
        arg0: &signer,
        arg1: address,
        arg2: address,
        arg3: u64
    ) {
        abort 0
    }

    public entry fun recover_and_update_data(
        arg0: &signer,
        arg1: address,
        arg2: address,
        arg3: u64
    ) {
        abort 0
    }

    #[view]
    public fun reward_per_token(
        arg0: address,
        arg1: u64,
        arg2: address
    ): u256 {
        abort 0
    }

    #[view]
    public fun reward_token_list(
        arg0: address
    ): vector<address> {
        abort 0
    }

    #[view]
    public fun rewards_list_length(
        arg0: address
    ): u64 {
        abort 0
    }

    public entry fun set_bribe_sys_owner(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun set_owner(
        arg0: &signer,
        arg1: address,
        arg2: address
    ) {
        abort 0
    }

    public entry fun set_voter(
        arg0: &signer,
        arg1: address,
        arg2: address
    ) {
        abort 0
    }

    #[view]
    public fun total_supply(
        arg0: address
    ): u128 {
        abort 0
    }

    #[view]
    public fun total_supply_at(
        arg0: address,
        arg1: u64
    ): u128 {
        abort 0
    }

    public(friend) fun withdraw(
        arg0: address,
        arg1: address,
        arg2: u128
    ) {
        abort 0
    }
}
