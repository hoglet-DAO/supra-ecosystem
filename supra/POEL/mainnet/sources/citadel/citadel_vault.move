/// Interface extracted from Supra mainnet ABI for `0xda20f7d0ec813c751926f06004a10bc6ee1eefc96798f6a1aa31447ee146f932::citadel_vault`.
/// Signatures only; all function bodies abort.
module dfmm_framework::citadel_vault {

    struct ClientRemoved has drop, store {
        client_addresses: vector<address>,
    }

    struct ClientWhitelisted has drop, store {
        client_addresses: vector<address>,
    }

    struct ExcessRewardWithdraw has drop, store {
        user_address: address,
        slot_address: address,
        withdraw_amount: u64,
    }

    struct PrematureClaim has drop, store {
        user_address: address,
        withdrawal_address: address,
        slot_address: address,
        deposits: u64,
        reward: u64,
        withdraw_time: u64,
    }

    struct RewardsAdded has drop, store {
        user_address: address,
        slot_address: address,
        amount: u64,
    }

    struct SlotConfig<phantom T0> has key {
        admin: address,
        start_time: u64,
        slot_deposit_duration: u64,
        lockin_duration: u64,
        return_percentage: u64,
        maturity_time: u64,
        rewards_available: u64,
        max_deposit_limit: u64,
        min_deposit_per_txn: u64,
        total_deposit: u64,
        current_deposit: u64,
        slot_signer_cap: supra_framework::account::SignerCapability,
        whitelist_addresses: vector<address>,
        user_deposits: supra_framework::table::Table<address, u64>,
    }

    struct SlotCreated has drop, store {
        creator_address: address,
        slot_address: address,
        slot_seed: vector<u8>,
        max_deposit: u64,
        min_deposit_per_txn: u64,
        start_time: u64,
        end_time: u64,
        return_percentage: u64,
        coin_type: supra_framework::string::String,
    }

    struct SlotDetails<phantom T0> has copy, drop {
        admin: address,
        start_time: u64,
        slot_deposit_duration: u64,
        lockin_duration: u64,
        return_percentage: u64,
        maturity_time: u64,
        rewards_available: u64,
        max_deposit_limit: u64,
        min_deposit_per_txn: u64,
        total_deposit: u64,
        current_deposit: u64,
        whitelist_addresses: vector<address>,
    }

    struct UserClaimed has drop, store {
        user_address: address,
        slot_address: address,
        deposits: u64,
        reward: u64,
        withdraw_time: u64,
    }

    struct UserDeposit has drop, store {
        user_address: address,
        slot_address: address,
        deposit_amount: u64,
        deposit_time: u64,
        maturity_time: u64,
    }

    public entry fun add_whitelist_address<T0>(
        arg0: &signer,
        arg1: address,
        arg2: vector<address>
    ) {
        abort 0
    }

    #[view]
    public fun calculate_power(
        arg0: u128,
        arg1: u16
    ): u256 {
        abort 0
    }

    public fun calculate_reward(
        arg0: u64,
        arg1: u64
    ): u64 {
        abort 0
    }

    public entry fun claim<T0>(
        arg0: &signer,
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
        arg5: u64,
        arg6: u64,
        arg7: vector<u8>
    ) {
        abort 0
    }

    public fun destructure_slot_details<T0>(
        arg0: &dfmm_framework::citadel_vault::SlotDetails<T0>
    ): (address, u64, u64, u64, u64, u64, u64, u64, u64, u64, u64, vector<address>) {
        abort 0
    }

    public entry fun fund_reward<T0>(
        arg0: &signer,
        arg1: address,
        arg2: u64
    ) {
        abort 0
    }

    #[view]
    public fun get_reward_percent_decimals(): u64 {
        abort 0
    }

    #[view]
    public fun get_whitelist_addresses<T0>(
        arg0: address
    ): vector<address> {
        abort 0
    }

    #[view]
    public fun is_exist<T0>(
        arg0: address
    ): bool {
        abort 0
    }

    #[view]
    public fun is_slot_admin<T0>(
        arg0: address,
        arg1: address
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

    public entry fun premature_claim<T0>(
        arg0: &signer,
        arg1: address,
        arg2: address,
        arg3: u64
    ) {
        abort 0
    }

    public entry fun remove_whitelist_address<T0>(
        arg0: &signer,
        arg1: address,
        arg2: vector<address>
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
    ): dfmm_framework::citadel_vault::SlotDetails<T0> {
        abort 0
    }

    public fun slot_details_destructured<T0>(
        arg0: dfmm_framework::citadel_vault::SlotDetails<T0>
    ): (address, u64, u64, u64, u64, u64, u64, u64, u64, u64, u64, vector<address>) {
        abort 0
    }

    #[view]
    public fun user_deposits<T0>(
        arg0: address,
        arg1: vector<address>
    ): vector<u64> {
        abort 0
    }

    public fun validate_token_amount<T0>(
        arg0: u64
    ) {
        abort 0
    }

    public entry fun withdraw_reward<T0>(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

}
