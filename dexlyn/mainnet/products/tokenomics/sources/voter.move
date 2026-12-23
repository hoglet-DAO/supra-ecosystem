/// Interface extracted from Supra mainnet ABI for `0xc7ce2262e340a8677529d509975f89305a71b03010c8865f8fc2d26c73b077f4::voter`.
/// Signatures only; all function bodies abort.
module dexlyn_tokenomics::voter {

    struct AbstainedEvent has drop, store {
        pool: address,
        gauge: address,
        user: address,
        token: address,
        weight: u128,
        timestamp: u64,
        epoch: u64,
    }

    struct BlacklistedEvent has drop, store {
        blacklister: address,
        pool: address,
    }

    struct DistributeRewardEvent has drop, store {
        sender: address,
        gauge: address,
        amount: u64,
        ecpoh: u64,
        timestamp: u64,
    }

    struct EditVotePenaltyEvent has drop, store {
        old_penalty: u64,
        new_penalty: u64,
    }

    struct GaugeCreatedEvent has drop, store {
        gauge: address,
        creator: address,
        external_bribe: address,
        pool: address,
        gauge_type: u8,
    }

    struct GaugeKilledEvent has drop, store {
        gauge: address,
    }

    struct GaugeRevivedEvent has drop, store {
        gauge: address,
    }

    struct NotifyRewardEvent has drop, store {
        sender: address,
        reward: address,
        amount: u64,
    }

    struct SetExternalBribeForEvent has drop, store {
        old_bribe: address,
        latest_bribe: address,
        gauge: address,
    }

    struct SetFeeTreasuryAddressEvent has drop, store {
        old_fee_treasury: address,
        new_fee_treasury: address,
    }

    struct SetVoteDelayEvent has drop, store {
        old_delay: u64,
        latest_delay: u64,
    }

    struct SetVoterAdminEvent has drop, store {
        old_admin: address,
        new_admin: address,
    }

    struct VEDXLYNPoolInfo has store {
        created_at: u64,
        end_at: u64,
        max_deposit_cap: u64,
    }

    struct VEDXLYNPools has key {
        pool_info: supra_framework::smart_table::SmartTable<address, dexlyn_tokenomics::voter::VEDXLYNPoolInfo>,
    }

    struct VotedEvent has drop, store {
        pool: address,
        gauge: address,
        user: address,
        token: address,
        weight: u128,
        timestamp: u64,
        epoch: u64,
    }

    struct Voter has key {
        voter_admin: address,
        fee_treasury: address,
        pools: supra_framework::smart_vector::SmartVector<address>,
        index: u64,
        vote_delay: u64,
        supply_index: supra_framework::smart_table::SmartTable<address, u64>,
        claimable: supra_framework::smart_table::SmartTable<address, u64>,
        gauges: supra_framework::smart_table::SmartTable<address, address>,
        gauges_distribution_timestamp: supra_framework::smart_table::SmartTable<address, u64>,
        pool_for_gauge: supra_framework::smart_table::SmartTable<address, address>,
        external_bribes: supra_framework::smart_table::SmartTable<address, address>,
        votes: supra_framework::smart_table::SmartTable<address, supra_framework::smart_table::SmartTable<address, u128>>,
        pool_vote: supra_framework::smart_table::SmartTable<address, supra_framework::smart_vector::SmartVector<address>>,
        weights_per_epoch: supra_framework::smart_table::SmartTable<u64, supra_framework::smart_table::SmartTable<address, u128>>,
        total_weights_per_epoch: supra_framework::smart_table::SmartTable<u64, u128>,
        last_voted: supra_framework::smart_table::SmartTable<address, u64>,
        is_gauge: supra_framework::smart_table::SmartTable<address, bool>,
        is_whitelisted: supra_framework::smart_table::SmartTable<address, bool>,
        is_alive: supra_framework::smart_table::SmartTable<address, bool>,
        extended_ref: supra_framework::object::ExtendRef,
        gauge_to_type: supra_framework::smart_table::SmartTable<address, u8>,
        dxlyn_coin_address: address,
        edit_vote_penalty: u64,
        last_killed_epoch: supra_framework::smart_table::SmartTable<address, u64>,
    }

    struct WhitelistedEvent has drop, store {
        whitelister: address,
        pool: address,
        gauge: address,
        gauge_type: u8,
        asset: supra_framework::string::String,
    }

    public entry fun blacklist(
        arg0: &signer,
        arg1: vector<address>
    ) {
        abort 0
    }

    public entry fun claim_bribe_for_token(
        arg0: &signer,
        arg1: address,
        arg2: vector<address>,
        arg3: vector<vector<address>>
    ) {
        abort 0
    }

    public entry fun claim_bribes(
        arg0: &signer,
        arg1: vector<address>,
        arg2: vector<vector<address>>
    ) {
        abort 0
    }

    public entry fun claim_bribes_for_address(
        arg0: address,
        arg1: vector<address>,
        arg2: vector<vector<address>>
    ) {
        abort 0
    }

    public entry fun claim_emission(
        arg0: &signer,
        arg1: vector<address>
    ) {
        abort 0
    }

    public entry fun claim_emission_v2(
        arg0: &signer,
        arg1: vector<address>,
        arg2: vector<vector<u64>>,
        arg3: vector<address>
    ) {
        abort 0
    }

    public entry fun create_gauge(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun create_gauges(
        arg0: &signer,
        arg1: vector<address>
    ) {
        abort 0
    }

    public entry fun distribute_all(
        arg0: &signer
    ) {
        abort 0
    }

    public entry fun distribute_gauges(
        arg0: &signer,
        arg1: vector<address>
    ) {
        abort 0
    }

    public entry fun distribute_range(
        arg0: &signer,
        arg1: u64,
        arg2: u64
    ) {
        abort 0
    }

    #[view]
    public fun earned_all_gauges(
        arg0: address,
        arg1: vector<address>,
        arg2: vector<address>,
        arg3: vector<address>
    ): (u64, u64, u64, vector<u64>, vector<u64>, vector<u64>) {
        abort 0
    }

    #[view]
    public fun earned_all_gauges_v2(
        arg0: address,
        arg1: vector<address>,
        arg2: vector<address>,
        arg3: vector<address>,
        arg4: vector<address>,
        arg5: vector<vector<u64>>
    ): (u64, u64, u64, u64, vector<u64>, vector<u64>, vector<u64>, vector<vector<u64>>) {
        abort 0
    }

    #[view]
    public fun epoch_timestamp(): u64 {
        abort 0
    }

    #[view]
    public fun estimated_emission_reward_for_pools(
        arg0: vector<address>
    ): vector<u64> {
        abort 0
    }

    #[view]
    public fun estimated_rebase(): u64 {
        abort 0
    }

    #[view]
    public fun estimated_rebase_for_tokens(
        arg0: vector<address>
    ): vector<u64> {
        abort 0
    }

    #[view]
    public fun get_claimable(
        arg0: address
    ): u64 {
        abort 0
    }

    #[view]
    public fun get_edit_vote_penalty(): u64 {
        abort 0
    }

    #[view]
    public fun get_external_bribe(
        arg0: address
    ): address {
        abort 0
    }

    #[view]
    public fun get_external_bribe_address(
        arg0: address
    ): address {
        abort 0
    }

    #[view]
    public fun get_fee_treasury(): address {
        abort 0
    }

    #[view]
    public fun get_gauge_distribution_timestamp(
        arg0: address
    ): u64 {
        abort 0
    }

    #[view]
    public fun get_gauge_for_pool(
        arg0: address
    ): address {
        abort 0
    }

    #[view]
    public fun get_last_voted(
        arg0: address
    ): u64 {
        abort 0
    }

    #[view]
    public fun get_pool_for_gauge(
        arg0: address
    ): address {
        abort 0
    }

    #[view]
    public fun get_supply_index(
        arg0: address
    ): u64 {
        abort 0
    }

    #[view]
    public fun get_voter_address(): address {
        abort 0
    }

    #[view]
    public fun get_votes(
        arg0: address,
        arg1: address
    ): u128 {
        abort 0
    }

    #[view]
    public fun is_gauge_alive(
        arg0: address
    ): bool {
        abort 0
    }

    #[view]
    public fun is_pool_in_pools(
        arg0: address
    ): bool {
        abort 0
    }

    #[view]
    public fun is_pool_whitelisted(
        arg0: address
    ): bool {
        abort 0
    }

    #[view]
    public fun is_voted_in_epoch(
        arg0: address
    ): bool {
        abort 0
    }

    public entry fun kill_gauge(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    #[view]
    public fun length(): u64 {
        abort 0
    }

    public entry fun poke(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    #[view]
    public fun pool_vote_length(
        arg0: address
    ): u64 {
        abort 0
    }

    public entry fun reset(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun reset_many(
        arg0: &signer,
        arg1: vector<address>
    ) {
        abort 0
    }

    public entry fun revive_gauge(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun set_edit_vote_penalty(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun set_external_bribe_for_gauge(
        arg0: &signer,
        arg1: address,
        arg2: address
    ) {
        abort 0
    }

    public entry fun set_fee_treasury(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun set_max_deposit_cap(
        arg0: &signer,
        arg1: address,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun set_voter_admin(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun set_voter_delay(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    #[view]
    public fun total_claimable_rewards(
        arg0: address,
        arg1: address,
        arg2: vector<address>,
        arg3: vector<address>,
        arg4: vector<address>,
        arg5: vector<address>,
        arg6: vector<address>
    ): (u64, u64, u64, u64, u64, vector<u64>, vector<u64>, vector<u64>, vector<vector<dexlyn_tokenomics::fee_distributor::WeeklyClaim>>, vector<vector<dexlyn_tokenomics::bribe::WeeklyPaidReward>>) {
        abort 0
    }

    #[view]
    public fun total_weight(): u128 {
        abort 0
    }

    #[view]
    public fun total_weight_at(
        arg0: u64
    ): u128 {
        abort 0
    }

    public entry fun update_period() {
        abort 0
    }

    public entry fun vote(
        arg0: &signer,
        arg1: address,
        arg2: vector<address>,
        arg3: vector<u128>
    ) {
        abort 0
    }

    #[view]
    public fun voted_pools(
        arg0: address
    ): vector<address> {
        abort 0
    }

    #[view]
    public fun weights(
        arg0: address
    ): u128 {
        abort 0
    }

    #[view]
    public fun weights_at(
        arg0: address,
        arg1: u64
    ): u128 {
        abort 0
    }

    public(friend) fun weights_per_epoch_internal(
        arg0: &supra_framework::smart_table::SmartTable<u64, supra_framework::smart_table::SmartTable<address, u128>>,
        arg1: u64,
        arg2: address
    ): u128 {
        abort 0
    }

    public entry fun whitelist_clmm_pool(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun whitelist_cpmm_pool<T0, T1, T2>(
        arg0: &signer
    ) {
        abort 0
    }

    public entry fun whitelist_perp_pool<T0>(
        arg0: &signer
    ) {
        abort 0
    }

    public entry fun whitelist_vedxlyn_pool(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: u64
    ) {
        abort 0
    }
}
