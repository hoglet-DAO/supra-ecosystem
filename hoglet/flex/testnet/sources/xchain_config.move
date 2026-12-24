/// Interface extracted from Supra testnet ABI for `0x75a0796a35ccfd2870308cef335f50da39466b5223264b6bbf7bdaec1e65d60c::xchain_config`.
/// Signatures only; all function bodies abort. Not original upstream source.
module hoglet_intents_xchain_flex::xchain_config {

    struct ActiveRouteUpdated has drop, store {
        evm_chain_id: u64,
        recorder: address,
    }

    struct AdminAccepted has drop, store {
        old_admin: address,
        new_admin: address,
    }

    struct AdminProposed has drop, store {
        current_admin: address,
        pending_admin: address,
    }

    struct FeeUpdated has drop, store {
        protocol_fee_bps: u64,
    }

    struct HypernovaChainIdUpdated has drop, store {
        hypernova_chain_id: u64,
    }

    struct PauseUpdated has drop, store {
        paused: bool,
    }

    struct ProofGraceUpdated has drop, store {
        proof_grace_secs: u64,
    }

    struct TreasuryUpdated has drop, store {
        treasury: address,
    }

    struct XChainConfig has copy, drop, store, key {
        admin: address,
        pending_admin: address,
        paused: bool,
        protocol_fee_bps: u64,
        treasury: address,
        proof_grace_secs: u64,
        active_evm_chain_id: u64,
        active_recorder: address,
        hypernova_chain_id: u64,
    }

    public entry fun accept_admin(
        arg0: &signer
    ) {
        abort 0
    }

    #[view]
    public fun active_route(): (u64, address) {
        abort 0
    }

    #[view]
    public fun admin(): address {
        abort 0
    }

    public fun assert_evm_address_word(
        arg0: address
    ) {
        abort 0
    }

    public fun assert_open_allowed() {
        abort 0
    }

    #[view]
    public fun get_config(): hoglet_intents_xchain_flex::xchain_config::XChainConfig {
        abort 0
    }

    #[view]
    public fun hypernova_chain_id(): u64 {
        abort 0
    }

    #[view]
    public fun is_paused(): bool {
        abort 0
    }

    #[view]
    public fun proof_grace_secs(): u64 {
        abort 0
    }

    public entry fun propose_admin(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    #[view]
    public fun protocol_fee_bps(): u64 {
        abort 0
    }

    public entry fun set_active_route(
        arg0: &signer,
        arg1: u64,
        arg2: address
    ) {
        abort 0
    }

    public entry fun set_hypernova_chain_id(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun set_paused(
        arg0: &signer,
        arg1: bool
    ) {
        abort 0
    }

    public entry fun set_proof_grace_secs(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun set_protocol_fee_bps(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun set_treasury(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    #[view]
    public fun treasury(): address {
        abort 0
    }

}
