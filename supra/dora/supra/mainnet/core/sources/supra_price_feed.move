/// Interface extracted from Supra mainnet ABI for `0xe3948c9e3a24c51c4006ef2acc44606055117d021158f320062df099c4a94150::supra_price_feed`.
/// Signatures only; all function bodies abort.
module supra_oracle::supra_price_feed {

    struct Price has copy, drop {
        pair: u32,
        value: u128,
        decimal: u16,
        timestamp: u64,
        round: u64,
    }

    public fun extract_price(
        arg0: &supra_oracle::supra_price_feed::Price
    ): (u32, u128, u16, u64, u64) {
        abort 0
    }

    #[view]
    public fun get_derived_price(
        arg0: u32,
        arg1: u32,
        arg2: u8
    ): (u128, u16, u64, u8) {
        abort 0
    }

    #[view]
    public fun get_price(
        arg0: u32
    ): (u128, u16, u64, u64) {
        abort 0
    }

    #[view]
    public fun get_prices(
        arg0: vector<u32>
    ): vector<supra_oracle::supra_price_feed::Price> {
        abort 0
    }

}
