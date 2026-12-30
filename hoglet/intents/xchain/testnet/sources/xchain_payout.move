/// Interface derived from the project testnet source for `hoglet_intents_xchain::xchain_payout`.
/// Signatures only; all function bodies abort. Not original upstream source.
module hoglet_intents_xchain::xchain_payout {

    public(friend) fun execute_fill( lease_id: u64, solver_source: address, maker: address, token_in: address, amount_in: u64, fee_bps: u64, treasury: address, fill_amount_in: u64, log_hash: vector<u8>, filled_before: u64, fee_charged_before: u64, ): (u64, u64, u64, u64, u64) {
        abort 0
    }

}
