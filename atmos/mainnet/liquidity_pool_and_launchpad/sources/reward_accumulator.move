/// Interface extracted from Supra mainnet ABI for `0xa4a4a31116e114bf3c4f4728914e6b43db73279a4421b0768993e07248fe2234::reward_accumulator`.
/// Signatures only; all function bodies abort.
module atmos_swap::reward_accumulator {

    struct PoolAccumulator has drop, store, key {
        pool_address: address,
        value_per_share: atmos_swap::fixed_point64::FixedPoint64,
        total_rewards: u64,
        withdrawn_rewards: u64,
        total_shares: u128,
        last_update_time: u64,
    }

    struct PoolRewardsUpdatedEvent has drop, store {
        new_rewards: u64,
        total_rewards: u64,
        value_per_share: atmos_swap::fixed_point64::FixedPoint64,
        timestamp: u64,
    }

    struct UserAccumulator has drop, store, key {
        user_address: address,
        share_token_balance: u64,
        last_value_per_share: atmos_swap::fixed_point64::FixedPoint64,
        total_rewards: u64,
        paid_rewards: u64,
        pending_rewards: u64,
        last_update_time: u64,
    }

    struct UserRewardsUpdatedEvent has drop, store {
        user: address,
        new_rewards: u64,
        total_rewards: u64,
        pending_rewards: u64,
        timestamp: u64,
    }

    public(friend) fun calculate_pending_rewards(
        arg0: &atmos_swap::reward_accumulator::PoolAccumulator,
        arg1: &atmos_swap::reward_accumulator::UserAccumulator
    ): u64 {
        abort 0
    }

    public(friend) fun get_claimable_rewards(
        arg0: &atmos_swap::reward_accumulator::PoolAccumulator,
        arg1: &atmos_swap::reward_accumulator::UserAccumulator,
        arg2: u64
    ): u64 {
        abort 0
    }

    public(friend) fun get_pool_info(
        arg0: &atmos_swap::reward_accumulator::PoolAccumulator
    ): (u128, u64, u64, atmos_swap::fixed_point64::FixedPoint64) {
        abort 0
    }

    public(friend) fun get_user_info(
        arg0: &atmos_swap::reward_accumulator::UserAccumulator
    ): (u64, u64, u64, u64) {
        abort 0
    }

    public(friend) fun get_user_last_value_per_share(
        arg0: &atmos_swap::reward_accumulator::UserAccumulator
    ): atmos_swap::fixed_point64::FixedPoint64 {
        abort 0
    }

    public(friend) fun initialize_pool_rewards(
        arg0: &mut atmos_swap::reward_accumulator::PoolAccumulator,
        arg1: u64,
        arg2: u64,
        arg3: u128,
        arg4: u64
    ) {
        abort 0
    }

    public(friend) fun mark_rewards_claimed(
        arg0: &mut atmos_swap::reward_accumulator::PoolAccumulator,
        arg1: &mut atmos_swap::reward_accumulator::UserAccumulator,
        arg2: u64
    ) {
        abort 0
    }

    public(friend) fun new_pool_accumulator(
        arg0: address
    ): atmos_swap::reward_accumulator::PoolAccumulator {
        abort 0
    }

    public(friend) fun new_user_accumulator(
        arg0: address
    ): atmos_swap::reward_accumulator::UserAccumulator {
        abort 0
    }

    public(friend) fun process_user_claim(
        arg0: &mut atmos_swap::reward_accumulator::PoolAccumulator,
        arg1: &mut atmos_swap::reward_accumulator::UserAccumulator,
        arg2: u64
    ): u64 {
        abort 0
    }

    public(friend) fun update_pool_poel_rewards(
        arg0: &mut atmos_swap::reward_accumulator::PoolAccumulator,
        arg1: u64,
        arg2: u64,
        arg3: u64,
        arg4: u64,
        arg5: u64,
        arg6: u64
    ) {
        abort 0
    }

    public(friend) fun update_pool_withdrawn_rewards(
        arg0: &mut atmos_swap::reward_accumulator::PoolAccumulator,
        arg1: u64
    ) {
        abort 0
    }

    public(friend) fun update_user_position_with_timestamp(
        arg0: &mut atmos_swap::reward_accumulator::PoolAccumulator,
        arg1: &mut atmos_swap::reward_accumulator::UserAccumulator,
        arg2: u64,
        arg3: bool,
        arg4: u64
    ): u64 {
        abort 0
    }
}
