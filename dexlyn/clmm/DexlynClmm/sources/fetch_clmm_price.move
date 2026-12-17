/// Interface extracted from Supra mainnet ABI for `0xc3a610069fa7545cf14e266e849954bf385aca957bb489b1dc069a4baa29b502::fetch_clmm_price`.
/// Signatures only; all function bodies abort.
module dexlyn_clmm::fetch_clmm_price {

    struct Price has drop {
        pool_address: address,
        asset_a_address: address,
        asset_b_address: address,
        value: u256,
        decimal: u16,
        timestamp: u64,
    }

    public fun calculate_power(
        arg0: u128,
        arg1: u16
    ): u256 {
        abort 0
    }

    public fun extract_price(
        arg0: &dexlyn_clmm::fetch_clmm_price::Price
    ): (address, address, address, u256, u16, u64) {
        abort 0
    }

    #[view]
    public fun get_price(
        arg0: address
    ): dexlyn_clmm::fetch_clmm_price::Price {
        abort 0
    }

    #[view]
    public fun get_prices(
        arg0: vector<address>
    ): vector<dexlyn_clmm::fetch_clmm_price::Price> {
        abort 0
    }
}
