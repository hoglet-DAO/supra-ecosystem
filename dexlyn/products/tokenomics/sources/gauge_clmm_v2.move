/// Interface extracted from Supra mainnet ABI for `0xc7ce2262e340a8677529d509975f89305a71b03010c8865f8fc2d26c73b077f4::gauge_clmm_v2`.
/// Signatures only; all function bodies abort.
module dexlyn_tokenomics::gauge_clmm_v2 {

    struct GaugeClmmV2 has key {
        emergency: bool,
        reward_token: address,
        external_bribe: address,
        extend_ref: supra_framework::option::Option<supra_framework::object::ExtendRef>,
        pool: address,
        users_last_claim_time: supra_framework::smart_table::SmartTable<address, u64>,
    }

    struct RewardAddedEvent has drop, store {
        gauge_address: address,
        reward: u64,
        timestamp: u64,
    }

    public(friend) fun create_gauge(
        arg0: address,
        arg1: address
    ): address {
        abort 0
    }

    #[view]
    public fun earned(
        arg0: address,
        arg1: vector<u64>
    ): (u64, vector<u64>) {
        abort 0
    }

    #[view]
    public fun earned_many(
        arg0: address,
        arg1: vector<u64>
    ): vector<u64> {
        abort 0
    }

    #[view]
    public fun earned_many_v2(
        arg0: vector<address>,
        arg1: vector<vector<u64>>
    ): (u64, vector<vector<u64>>) {
        abort 0
    }

    public entry fun get_reward(
        arg0: &signer,
        arg1: address,
        arg2: vector<u64>
    ) {
        abort 0
    }

    public entry fun migrate_gauge(
        arg0: &signer,
        arg1: address,
        arg2: address
    ) {
        abort 0
    }

    public(friend) fun notify_reward_amount(
        arg0: &signer,
        arg1: address,
        arg2: u64
    ) {
        abort 0
    }
}
