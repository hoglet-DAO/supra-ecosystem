/// Interface extracted from Supra mainnet ABI for `0xc7ce2262e340a8677529d509975f89305a71b03010c8865f8fc2d26c73b077f4::emission`.
/// Signatures only; all function bodies abort.
module dexlyn_tokenomics::emission {

    struct EmissionEvent has drop, store {
        epoch: u64,
        emission_amount: u64,
        total_emitted: u64,
        emission_rate: u64,
        timestamp: u64,
    }

    struct EmissionPausedEvent has drop, store {
        paused: bool,
        timestamp: u64,
    }

    struct EmissionRecord has copy, drop, store {
        emission_amount: u64,
        emission_rate: u64,
        timestamp: u64,
    }

    struct EmissionSchedule has key {
        initial_supply: u64,
        initial_rate_bps: u64,
        decay_rate_bps: u64,
        decay_start_epoch: u64,
        total_emitted: u64,
        emissions_by_epoch: supra_framework::smart_table::SmartTable<u64, dexlyn_tokenomics::emission::EmissionRecord>,
        epoch_counter: u64,
        created_at: u64,
        last_emission: u64,
        is_paused: bool,
        admin: address,
        extend_ref: supra_framework::object::ExtendRef,
    }

    struct EmissionScheduleUpdateEvent has drop, store {
        new_initial_rate_bps: u64,
        new_decay_rate_bps: u64,
        new_decay_start_epoch: u64,
    }

    struct SetAdminEvent has copy, drop, store {
        old_admin: address,
        new_admin: address,
    }

    public(friend) fun calculate_emission(
        arg0: u64,
        arg1: u64,
        arg2: u64,
        arg3: u64,
        arg4: u64,
        arg5: u64
    ): u64 {
        abort 0
    }

    public(friend) fun get_emission(
        arg0: u64
    ): u64 {
        abort 0
    }

    #[view]
    public fun get_emission_address(): address {
        abort 0
    }

    #[view]
    public fun get_emission_epoch_count(): u64 {
        abort 0
    }

    #[view]
    public fun get_emission_record(
        arg0: u64
    ): (u64, u64, u64) {
        abort 0
    }

    #[view]
    public fun get_emission_schedule(): (u64, u64, u64, u64, u64, u64, bool, u64) {
        abort 0
    }

    #[view]
    public fun get_pending_emissions(): u64 {
        abort 0
    }

    public(friend) fun initialized_emission(
        arg0: &signer
    ) {
        abort 0
    }

    public entry fun set_emission_admin(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun set_emission_pause(
        arg0: &signer,
        arg1: bool
    ) {
        abort 0
    }

    public entry fun set_emission_schedule(
        arg0: &signer,
        arg1: u64,
        arg2: u64,
        arg3: u64
    ) {
        abort 0
    }

    public(friend) fun weekly_emission(): u64 {
        abort 0
    }
}
