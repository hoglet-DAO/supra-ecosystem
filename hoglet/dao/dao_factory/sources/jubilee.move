/// Interface extracted from Supra mainnet ABI for `0xe7ebc7fa1e5d6ce8a102780dd22577a5f8bc9cdb9de7c9fb250176b017f25fcd::jubilee`.
/// Signatures only; all function bodies abort. Not original upstream source.
module dao_factory::jubilee {

    friend dao_factory::anchor;
    friend dao_factory::herald;
    friend dao_factory::petra;

    struct EpochAdvanced has drop, store {
        dao_address: address,
        pilgrim: u64,
        total_minted: u64,
        gauge_amount: u64,
        rebase_amount: u64,
    }

    struct MinterConfig has key {
        mint_ref: supra_framework::fungible_asset::MintRef,
        weekly_emission: u64,
        last_epoch: u64,
        decay_bps: u64,
        tail_emission: u64,
        gauge_split_bps: u64,
    }

    public entry fun advance_epoch(arg0: address) {
        abort 0
    }

    public fun assert_valid_emission_param(arg0: address, arg1: u64, arg2: u64) {
        abort 0
    }

    #[view]
    public fun get_gauge_split_bps(arg0: address): (u64) {
        abort 0
    }

    #[view]
    public fun get_last_epoch(arg0: address): (u64) {
        abort 0
    }

    #[view]
    public fun get_weekly_emission(arg0: address): (u64) {
        abort 0
    }

    #[view]
    public fun get_weekly_gauge_emission(arg0: address): (u64) {
        abort 0
    }

    public(friend) fun initialize(arg0: &signer, arg1: supra_framework::fungible_asset::MintRef, arg2: u64, arg3: u64, arg4: u64, arg5: u64) {
        abort 0
    }

    public(friend) fun sync_clock(arg0: address) {
        abort 0
    }

    public(friend) fun update_config(arg0: &signer, arg1: u64, arg2: u64) {
        abort 0
    }

}
