/// Interface extracted from Supra mainnet ABI for `0xda20f7d0ec813c751926f06004a10bc6ee1eefc96798f6a1aa31447ee146f932::hypernova_core_from_supra`.
/// Signatures only; all function bodies abort.
module dfmm_framework::hypernova_core_from_supra {

    struct HNFeeConfig has copy, drop, store {
        enabled: bool,
        committee_updater_margin: u64,
        verifier_margin: u64,
        traffic_per_epoch: u64,
        committee_updater_reward: u64,
        verification_fee: u64,
        committee_updater_gas_cost: u256,
    }

    struct HypernovaCoreFromSupraPauseEvent has drop, store {
        is_paused: bool,
    }

    struct HypernovaCoreFromSupraState has key {
        is_paused: bool,
        message_id: u256,
        admin_address: address,
        hypernova_core_from_supra_signer_capability: supra_framework::account::SignerCapability,
        network_fee_configs: supra_framework::smart_table::SmartTable<u64, dfmm_framework::hypernova_core_from_supra::HNFeeConfig>,
    }

    struct MessagePostedEvent has drop, store {
        caller: address,
        message_id: u256,
        to_chain_id: u64,
        message_data: vector<u8>,
    }

    struct NetworkHNFeeConfigUpdatedEvent has drop, store {
        chain_id: u64,
        enabled: bool,
        committee_updater_margin: u64,
        verifier_margin: u64,
        traffic_per_epoch: u64,
        committee_updater_reward: u64,
        verification_fee: u64,
        committee_updater_gas_cost: u256,
    }

    public entry fun add_or_update_hypernova_config(
        arg0: &signer,
        arg1: bool,
        arg2: u64,
        arg3: u256,
        arg4: u64,
        arg5: u64,
        arg6: u64
    ) {
        abort 0
    }

    #[view]
    public fun compute_committee_updater_reward(
        arg0: u256,
        arg1: u64
    ): u64 {
        abort 0
    }

    #[view]
    public fun compute_verification_fee(
        arg0: u64,
        arg1: u64,
        arg2: u64
    ): u64 {
        abort 0
    }

    #[view]
    public fun generate_resource_address(): address {
        abort 0
    }

    #[view]
    public fun get_admin_address(): address {
        abort 0
    }

    #[view]
    public fun get_hn_fee_config_for_chain_id(
        arg0: u64
    ): (bool, u64, u64, u64, u64, u64, u256) {
        abort 0
    }

    #[view]
    public fun get_next_message_id(): u256 {
        abort 0
    }

    #[view]
    public fun get_verification_fee(
        arg0: u64
    ): u64 {
        abort 0
    }

    #[view]
    public fun is_chain_enabled(
        arg0: u64
    ): bool {
        abort 0
    }

    #[view]
    public fun is_hypernova_core_from_supra_paused(): bool {
        abort 0
    }

    #[view]
    public fun is_valid_margin(
        arg0: u64
    ): bool {
        abort 0
    }

    public fun post_message(
        arg0: &signer,
        arg1: vector<u8>,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun set_hypernova_core_from_supra_pause_state(
        arg0: &signer,
        arg1: bool
    ) {
        abort 0
    }

}
