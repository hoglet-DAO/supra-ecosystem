/// Interface derived from the project mainnet source for `hoglet_intents_xchain::xchain_leases`.
/// Signatures only; all function bodies abort. Not original upstream source.
module hoglet_intents_xchain::xchain_leases {

    struct Lease has copy, drop, store {
        lease_id: u64,
        order_key: vector<u8>,
        owner: address,
        solver_source: address,
        evm_solver: address,
        token_in: address,
        amount_in: u64,
        min_amount_out: u256,
        fill_deadline: u64,
        settle_expires_at: u64,
        dest_chain_id: u64,
        verifier_id: u8,
        dest_recorder: address,
        hypernova_chain_id: u64,
        fee_bps: u64,
        treasury: address,
        status: u8,
    }

    struct LeaseState has key {
        leases: supra_framework::table::Table<u64, Lease>,
        next_lease_id: u64,
        used_logs: supra_framework::table::Table<vector<u8>, bool>,
    }

    struct XChainLeaseOpened has drop, store {
        lease_id: u64,
        order_key: vector<u8>,
        owner: address,
        solver_source: address,
        evm_solver: address,
        token_in: address,
        amount_in: u64,
        min_amount_out: u256,
        fill_deadline: u64,
        settle_expires_at: u64,
        dest_chain_id: u64,
        verifier_id: u8,
        dest_recorder: address,
        hypernova_chain_id: u64,
        fee_bps: u64,
        treasury: address,
    }

    struct XChainLeaseSettled has drop, store {
        lease_id: u64,
        order_key: vector<u8>,
    }

    struct XChainLeaseExpired has drop, store {
        lease_id: u64,
        order_key: vector<u8>,
    }

    #[view]
    public fun status_active(): u8 {
        abort 0
    }

    #[view]
    public fun status_settled(): u8 {
        abort 0
    }

    #[view]
    public fun status_expired(): u8 {
        abort 0
    }

    public(friend) fun open_lease( order_key: vector<u8>, dest_chain_id: u64, verifier_id: u8, owner: address, solver_source: address, evm_solver: address, token_in: address, amount_in: u64, min_amount_out: u256, fill_deadline: u64, proof_grace_secs: u64, dest_recorder: address, hypernova_chain_id: u64, fee_bps: u64, treasury: address, ): u64 {
        abort 0
    }

    public(friend) fun assert_log_unused(log_hash: vector<u8>) {
        abort 0
    }

    public(friend) fun mark_log_used(log_hash: vector<u8>) {
        abort 0
    }

    public(friend) fun mark_settled(lease_id: u64) {
        abort 0
    }

    public(friend) fun mark_expired(lease_id: u64) {
        abort 0
    }

    #[view]
    public fun get_lease(lease_id: u64): Lease {
        abort 0
    }

    #[view]
    public fun is_log_used(log_hash: vector<u8>): bool {
        abort 0
    }

    public fun lease_order_key(lease: &Lease): vector<u8> {
        abort 0
    }

    public fun lease_owner(lease: &Lease): address {
        abort 0
    }

    public fun lease_solver_source(lease: &Lease): address {
        abort 0
    }

    public fun lease_evm_solver(lease: &Lease): address {
        abort 0
    }

    public fun lease_token_in(lease: &Lease): address {
        abort 0
    }

    public fun lease_amount_in(lease: &Lease): u64 {
        abort 0
    }

    public fun lease_min_amount_out(lease: &Lease): u256 {
        abort 0
    }

    public fun lease_fill_deadline(lease: &Lease): u64 {
        abort 0
    }

    public fun lease_settle_expires_at(lease: &Lease): u64 {
        abort 0
    }

    public fun lease_dest_chain_id(lease: &Lease): u64 {
        abort 0
    }

    public fun lease_verifier_id(lease: &Lease): u8 {
        abort 0
    }

    public fun assert_verifier(lease: &Lease, verifier_id: u8) {
        abort 0
    }

    public fun lease_dest_recorder(lease: &Lease): address {
        abort 0
    }

    public fun lease_hypernova_chain_id(lease: &Lease): u64 {
        abort 0
    }

    public fun lease_fee_bps(lease: &Lease): u64 {
        abort 0
    }

    public fun lease_treasury(lease: &Lease): address {
        abort 0
    }

    public fun lease_status(lease: &Lease): u8 {
        abort 0
    }

    #[view]
    public fun lease_count(): u64 {
        abort 0
    }

}
