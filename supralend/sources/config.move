/// Interface extracted from Supra mainnet ABI for `0x34a7ba846d2fbcdb35e36e5c4f6bd3860cb44e615172180ba888fa76584c9439::config`.
/// Signatures only (not original source); all function bodies abort.
module supralend::config {

    struct PriceConfiguration has key {
        feeds: supra_framework::table::Table<u32, supralend::config::PriceStrategy>,
    }

    struct PriceStrategy has copy, drop, store {
        high: u128,
        low: u128,
        start_time: u64,
        end_time: u64,
    }

    #[view]
    public fun check_price_strategy(
        arg0: u32
    ): supralend::config::PriceStrategy {
        abort 0
    }

    #[view]
    public fun get_price(
        arg0: u32
    ): u64 {
        abort 0
    }

    public(friend) fun get_usd_price(
        arg0: u32
    ): u64 {
        abort 0
    }

    public entry fun init(
        arg0: &signer
    ) {
        abort 0
    }

    public entry fun set_high_low(
        arg0: u32
    ) {
        abort 0
    }
}
