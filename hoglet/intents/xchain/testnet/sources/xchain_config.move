/// Interface derived from the project testnet source for `hoglet_intents_xchain::xchain_config`.
/// Signatures only; all function bodies abort. Not original upstream source.
module hoglet_intents_xchain::xchain_config {

    struct XChainRoute has copy, drop, store {
        recorder: address,
        hypernova_chain_id: u64,
        verifier_id: u8,
        enabled: bool,
    }

    struct XChainConfig has key {
        admin: address,
        pending_admin: address,
        pauser: address,
        paused: bool,
        protocol_fee_bps: u64,
        treasury: address,
        proof_grace_secs: u64,
        lease_ttl_secs: u64,
        routes: supra_framework::table::Table<u64, XChainRoute>,
        verifier_to_chain: supra_framework::table::Table<u8, u64>,
    }

    struct AdminProposed has drop, store {
        current_admin: address, pending_admin: address,
    }

    struct AdminAccepted has drop, store {
        old_admin: address, new_admin: address,
    }

    struct PauserUpdated has drop, store {
        pauser: address,
    }

    struct PauseUpdated has drop, store {
        paused: bool,
    }

    struct FeeUpdated has drop, store {
        protocol_fee_bps: u64,
    }

    struct TreasuryUpdated has drop, store {
        treasury: address,
    }

    struct ProofGraceUpdated has drop, store {
        proof_grace_secs: u64,
    }

    struct RouteUpdated has drop, store {
        evm_chain_id: u64,
        recorder: address,
        hypernova_chain_id: u64,
        verifier_id: u8,
    }

    struct RouteEnabledUpdated has drop, store {
        evm_chain_id: u64, enabled: bool,
    }

    struct RouteRemoved has drop, store {
        evm_chain_id: u64, verifier_id: u8,
    }

    struct LeaseTtlUpdated has drop, store {
        lease_ttl_secs: u64,
    }

    public entry fun propose_admin(admin: &signer, new_admin: address) {
        abort 0
    }

    public entry fun accept_admin(new_admin: &signer) {
        abort 0
    }

    public entry fun set_pauser(admin: &signer, pauser: address) {
        abort 0
    }

    public entry fun set_paused(caller: &signer, paused: bool) {
        abort 0
    }

    public entry fun set_protocol_fee_bps(admin: &signer, fee_bps: u64) {
        abort 0
    }

    public entry fun set_treasury(admin: &signer, treasury: address) {
        abort 0
    }

    public entry fun set_proof_grace_secs(admin: &signer, grace_secs: u64) {
        abort 0
    }

    public entry fun set_route(admin: &signer, evm_chain_id: u64, recorder: address, hypernova_chain_id: u64, verifier_id: u8) {
        abort 0
    }

    public entry fun set_route_enabled(admin: &signer, evm_chain_id: u64, enabled: bool) {
        abort 0
    }

    public entry fun remove_route(admin: &signer, evm_chain_id: u64) {
        abort 0
    }

    public entry fun set_lease_ttl_secs(admin: &signer, lease_ttl_secs: u64) {
        abort 0
    }

    #[view]
    public fun get_config(): ( address, address, address, bool, u64, address, u64, u64 ) {
        abort 0
    }

    #[view]
    public fun admin(): address {
        abort 0
    }

    #[view]
    public fun pauser(): address {
        abort 0
    }

    #[view]
    public fun is_paused(): bool {
        abort 0
    }

    #[view]
    public fun route_of(evm_chain_id: u64): (address, u64, u8, bool) {
        abort 0
    }

    #[view]
    public fun is_route_enabled(evm_chain_id: u64): bool {
        abort 0
    }

    #[view]
    public fun verifier_ethereum_beacon(): u8 {
        abort 0
    }

    #[view]
    public fun chain_of_verifier(verifier_id: u8): u64 {
        abort 0
    }

    #[view]
    public fun proof_grace_secs(): u64 {
        abort 0
    }

    #[view]
    public fun protocol_fee_bps(): u64 {
        abort 0
    }

    #[view]
    public fun treasury(): address {
        abort 0
    }

    #[view]
    public fun lease_ttl_secs(): u64 {
        abort 0
    }

    public fun assert_open_allowed(evm_chain_id: u64) {
        abort 0
    }

    public fun assert_verifier_for_chain(evm_chain_id: u64, verifier_id: u8) {
        abort 0
    }

    public fun assert_admin(account: &signer) {
        abort 0
    }

    public fun assert_evm_address_word(addr: address) {
        abort 0
    }

}
