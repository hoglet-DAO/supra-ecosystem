/// Interface extracted from Supra mainnet ABI for `0xc7ce2262e340a8677529d509975f89305a71b03010c8865f8fc2d26c73b077f4::gauge_perp`.
/// Signatures only; all function bodies abort.
module dexlyn_tokenomics::gauge_perp {

    struct DepositEvent has drop, store {
        user: address,
        amount: u64,
        gauge: address,
        coin: address,
        timestamp: u64,
        coin_type: supra_framework::string::String,
    }

    struct EmergencyDeactivatedEvent has drop, store {
        gauge: address,
        timestamp: u64,
    }

    struct EmergencyModeChangedEvent has drop, store {
        gauge: address,
        mode: u8,
        timestamp: u64,
    }

    struct GaugePerp has key {
        emergency: bool,
        reward_token: address,
        distribution: address,
        external_bribe: address,
        duration: u64,
        period_finish: u64,
        reward_rate: u256,
        last_update_time: u64,
        reward_per_token_stored: u256,
        user_reward_per_token_paid: supra_framework::smart_table::SmartTable<address, u256>,
        rewards: supra_framework::smart_table::SmartTable<address, u64>,
        total_supply: u64,
        balances: supra_framework::smart_table::SmartTable<address, u64>,
        extend_ref: supra_framework::object::ExtendRef,
        coin: address,
    }

    struct GaugePerpSystem has key {
        owner: address,
        extend_ref: supra_framework::object::ExtendRef,
    }

    struct HarvestEvent has drop, store {
        coin: address,
        gauge: address,
        user: address,
        reward: u64,
        timestamp: u64,
    }

    struct RewardAddedEvent has drop, store {
        gauge_address: address,
        reward: u64,
        timestamp: u64,
    }

    struct UsersLastClaimTime has key {
        users_last_claim_time: supra_framework::smart_table::SmartTable<address, u64>,
    }

    struct WithdrawEvent has drop, store {
        user: address,
        amount: u64,
        gauge: address,
        coin: address,
        timestamp: u64,
        coin_type: supra_framework::string::String,
    }

    #[view]
    public fun balance_of(
        arg0: address,
        arg1: address
    ): u64 {
        abort 0
    }

    #[view]
    public fun check_and_get_gauge_address(
        arg0: address
    ): address {
        abort 0
    }

    public(friend) fun create_gauge(
        arg0: address,
        arg1: address,
        arg2: address
    ): address {
        abort 0
    }

    public entry fun deposit<T0>(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    #[view]
    public fun earned(
        arg0: address,
        arg1: address
    ): u64 {
        abort 0
    }

    #[view]
    public fun earned_many(
        arg0: vector<address>,
        arg1: address
    ): (u64, vector<u64>) {
        abort 0
    }

    public entry fun emergency_withdraw_amount<T0>(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    #[view]
    public fun get_dxlp_coin_address<T0>(): address {
        abort 0
    }

    #[view]
    public fun get_gauge_address(
        arg0: address
    ): address {
        abort 0
    }

    #[view]
    public fun get_gauge_system_address(): address {
        abort 0
    }

    public entry fun get_reward(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun get_reward_distribution(
        arg0: &signer,
        arg1: address,
        arg2: address
    ) {
        abort 0
    }

    public(friend) fun initialize(
        arg0: &signer
    ) {
        abort 0
    }

    #[view]
    public fun is_time_to_claim(
        arg0: address,
        arg1: address
    ): (bool, u64) {
        abort 0
    }

    #[view]
    public fun last_time_reward_applicable(
        arg0: address
    ): u64 {
        abort 0
    }

    public(friend) fun notify_reward_amount(
        arg0: &signer,
        arg1: address,
        arg2: u64
    ) {
        abort 0
    }

    #[view]
    public fun period_finish(
        arg0: address
    ): u64 {
        abort 0
    }

    #[view]
    public fun reward_for_duration(
        arg0: address
    ): u64 {
        abort 0
    }

    #[view]
    public fun reward_per_token(
        arg0: address
    ): u256 {
        abort 0
    }

    public entry fun set_distribution(
        arg0: &signer,
        arg1: address,
        arg2: address
    ) {
        abort 0
    }

    #[view]
    public fun total_supply(
        arg0: address
    ): u64 {
        abort 0
    }

    public entry fun update_emergency_mode(
        arg0: &signer,
        arg1: address,
        arg2: bool
    ) {
        abort 0
    }

    public entry fun withdraw<T0>(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }
}
