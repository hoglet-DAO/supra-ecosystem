/// Interface extracted from Supra mainnet ABI for `0x944f432f645bc38929c1995a71ac02366bd86af8c6f75ab378efc147d776c2f1::v2_1_price_model`.
/// Signatures only; all function bodies abort.
module supra_names::v2_1_price_model {

    #[view]
    public fun price_for_domain(
        arg0: u64,
        arg1: u64
    ): u64 {
        abort 0
    }

    #[view]
    public fun price_for_subdomain(
        arg0: u64
    ): u64 {
        abort 0
    }
}
