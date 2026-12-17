/// Interface extracted from Supra mainnet ABI for `0xe3948c9e3a24c51c4006ef2acc44606055117d021158f320062df099c4a94150::price_aggregator`.
/// Signatures only; all function bodies abort.
module supra_oracle::price_aggregator {

    struct AggregatorController has key {
        transfer_ref: supra_framework::object::TransferRef,
        extend_ref: supra_framework::object::ExtendRef,
    }

    #[view]
    public(friend) fun get_price(
        arg0: u32
    ): (u128, u16, u64, u64) {
        abort 0
    }

    public(friend) fun is_pair_available(
        arg0: u32
    ): bool {
        abort 0
    }

}
