/// Interface extracted from Supra mainnet ABI for `0xf2855c3b749042c34c1b427535d6c6e26047cebc5e91d9e992e04ccbbc586f61::arb`.
/// Signatures only; all function bodies abort.
module floor::arb {

    struct FloorArbed has drop, store {
        id: u64,
        who: address,
        supra_in: u64,
        tokens: u64,
        supra_out: u64,
        profit: u64,
        time: u64,
    }

    struct Opportunity has copy, drop {
        id: u64,
        supra_in: u64,
        profit: u64,
    }

    public entry fun floor_arb(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: u64,
        arg4: u64
    ) {
        abort 0
    }

    public entry fun floor_arb_best(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: u64,
        arg4: u64
    ) {
        abort 0
    }

    #[view]
    public fun floor_arb_opportunity(
        arg0: address,
        arg1: u64
    ): (u64, u64) {
        abort 0
    }

    #[view]
    public fun floor_arb_scan(
        arg0: address,
        arg1: u64,
        arg2: u64
    ): vector<floor::arb::Opportunity> {
        abort 0
    }

    public fun opportunity(
        arg0: &floor::arb::Opportunity
    ): (u64, u64, u64) {
        abort 0
    }

    #[view]
    public fun prices(
        arg0: address,
        arg1: u64
    ): (u128, u128) {
        abort 0
    }

    #[view]
    public fun quote_floor_arb(
        arg0: address,
        arg1: u64,
        arg2: u64
    ): (u64, u64, u64) {
        abort 0
    }
}
