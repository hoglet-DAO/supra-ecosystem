/// Interface extracted from Supra mainnet ABI for `0xf4cf86556f77895cb364845b8d439b32c1ae2dda87ada2ab64553949f232246f::lp_staking`.
/// Signatures only; all function bodies abort.
module lp_staking::lp_staking {

    struct RewardsAdded has drop, store {
        user_address: address,
        slot_address: address,
        amount: u64,
        users: vector<address>,
        rewards: vector<u64>,
    }

    struct SlotConfig<phantom T0> has key {
        start_time: u64,
        lockin_duration: u64,
        maturity_time: u64,
        rewards_available: u64,
        max_deposit_limit: u64,
        min_deposit_per_txn: u64,
        total_deposit: u64,
        current_deposit: u64,
        slot_signer_cap: supra_framework::account::SignerCapability,
        user_fund: supra_framework::table::Table<address, lp_staking::lp_staking::UserFunds>,
        deposit_count: u64,
    }

    struct SlotCreated has drop, store {
        creator_address: address,
        slot_address: address,
        slot_seed: vector<u8>,
        max_deposit: u64,
        min_deposit_per_txn: u64,
        start_time: u64,
        lockin_duration: u64,
        coin_type: supra_framework::string::String,
    }

    struct SlotDetails<phantom T0> has copy, drop {
        start_time: u64,
        lockin_duration: u64,
        maturity_time: u64,
        rewards_available: u64,
        max_deposit_limit: u64,
        min_deposit_per_txn: u64,
        total_deposit: u64,
        current_deposit: u64,
    }

    struct UserClaimedEvent has drop, store {
        user_address: address,
        slot_address: address,
        deposits: u64,
        reward: u64,
        withdraw_time: u64,
    }

    struct UserDepositEvent has drop, store {
        deposit_id: u64,
        user_address: address,
        slot_address: address,
        deposit_amount: u64,
        deposit_time: u64,
        maturity_time: u64,
    }

    struct UserFunds has copy, drop, store {
        deposits: u64,
        rewards: u64,
    }

    #[view]
    public fun calculate_power(
        arg0: u128,
        arg1: u16
    ): u256 {
        abort 0
    }

    public entry fun claim<T0>(
        arg0: address,
        arg1: address
    ) {
        abort 0
    }

    public entry fun create_slot<T0>(
        arg0: &signer,
        arg1: u64,
        arg2: u64,
        arg3: u64,
        arg4: u64,
        arg5: vector<u8>
    ) {
        abort 0
    }

    public entry fun fund_rewards<T0>(
        arg0: &signer,
        arg1: address,
        arg2: vector<address>,
        arg3: vector<u64>
    ) {
        abort 0
    }

    #[view]
    public fun is_exist<T0>(
        arg0: address
    ): bool {
        abort 0
    }

    public entry fun lockin<T0>(
        arg0: &signer,
        arg1: address,
        arg2: u64
    ) {
        abort 0
    }

    #[view]
    public fun slot_deposits<T0>(
        arg0: vector<address>
    ): vector<u64> {
        abort 0
    }

    #[view]
    public fun slot_details<T0>(
        arg0: address
    ): lp_staking::lp_staking::SlotDetails<T0> {
        abort 0
    }

    public fun slot_details_destructured<T0>(
        arg0: lp_staking::lp_staking::SlotDetails<T0>
    ): (u64, u64, u64, u64, u64, u64, u64, u64) {
        abort 0
    }

    #[view]
    public fun user_deposits<T0>(
        arg0: address,
        arg1: vector<address>
    ): vector<u64> {
        abort 0
    }

    #[view]
    public fun user_rewards<T0>(
        arg0: address,
        arg1: vector<address>
    ): vector<u64> {
        abort 0
    }
}
