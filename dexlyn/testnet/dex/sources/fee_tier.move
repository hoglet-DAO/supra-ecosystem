/// Interface extracted from Supra testnet ABI for `0x4496a672452b0bf5eff5e1616ebfaf7695e14b02a12ed211dd4f28ac38a5d54c::fee_tier`.
/// Signatures only; all function bodies abort.
module dexlyn_swap::fee_tier {

    struct AddEvent has drop, store {
        tick_spacing: u64,
        fee_rate: u64,
        timestamp: u64,
    }

    struct DeleteEvent has drop, store {
        tick_spacing: u64,
        timestamp: u64,
    }

    struct FeeTier has copy, drop, store {
        tick_spacing: u64,
        fee_rate: u64,
    }

    struct FeeTiers has key {
        fee_tiers: supra_framework::simple_map::SimpleMap<u64, dexlyn_swap::fee_tier::FeeTier>,
    }

    struct UpdateEvent has drop, store {
        tick_spacing: u64,
        old_fee_rate: u64,
        new_fee_rate: u64,
        timestamp: u64,
    }

    public fun add_fee_tier(
        arg0: &signer,
        arg1: u64,
        arg2: u64
    ) {
        abort 0
    }

    public fun delete_fee_tier(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    #[view]
    public fun get_fee_rate(
        arg0: u64
    ): u64 {
        abort 0
    }

    public fun initialize(
        arg0: &signer
    ) {
        abort 0
    }

    #[view]
    public fun max_fee_rate(): u64 {
        abort 0
    }

    public fun update_fee_tier(
        arg0: &signer,
        arg1: u64,
        arg2: u64
    ) {
        abort 0
    }

}
