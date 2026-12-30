/// Interface derived from the project mainnet source for `hoglet_intents_xchain::xchain_recorder_bond`.
/// Signatures only; all function bodies abort. Not original upstream source.
module hoglet_intents_xchain::xchain_recorder_bond {

    struct RecorderBond has copy, drop, store {
        operator: address,
        token: address,
        amount: u64,
        unlock_at: u64,
        pending_slashes: u64,
    }

    struct PendingRecorderSlash has store {
        operator: address,
        evm_recorder: address,
        recipient: address,
        amount: u64,
        evidence_hash: vector<u8>,
        execute_after: u64,
    }

    struct RecorderBondRegistry has key {
        bond_vault_addr: address,
        bond_vault_cap: supra_framework::account::SignerCapability,
        bond_token: address,
        min_bond: u64,
        unbond_cooldown_secs: u64,
        slash_dispute_window_secs: u64,
        slasher: address,
        recorders: supra_framework::table::Table<address, address>,
        bonds: supra_framework::table::Table<address, RecorderBond>,
        pending_slashes: supra_framework::table::Table<u64, PendingRecorderSlash>,
        next_slash_id: u64,
        total_bonded: u64,
        pending_count: u64,
    }

    struct RecorderBondConfigUpdated has drop, store {
        bond_token: address,
        min_bond: u64,
        unbond_cooldown_secs: u64,
        slash_dispute_window_secs: u64,
    }

    struct RecorderSlasherUpdated has drop, store {
        slasher: address,
    }

    struct RecorderOperatorUpdated has drop, store {
        evm_recorder: address, operator: address,
    }

    struct RecorderBondDeposited has drop, store {
        operator: address,
        evm_recorder: address,
        token: address,
        amount: u64,
        total_bond: u64,
    }

    struct RecorderBondUnbondRequested has drop, store {
        operator: address,
        evm_recorder: address,
        amount: u64,
        unlock_at: u64,
    }

    struct RecorderBondUnbondCompleted has drop, store {
        operator: address,
        evm_recorder: address,
        token: address,
        amount: u64,
    }

    struct RecorderSlashProposed has drop, store {
        slash_id: u64,
        operator: address,
        evm_recorder: address,
        amount: u64,
        recipient: address,
        execute_after: u64,
    }

    struct RecorderSlashCancelled has drop, store {
        slash_id: u64,
        operator: address,
        evm_recorder: address,
        amount: u64,
    }

    struct RecorderSlashExecuted has drop, store {
        slash_id: u64,
        operator: address,
        evm_recorder: address,
        amount: u64,
        recipient: address,
    }

    public entry fun set_recorder_bond_config(admin: &signer, bond_token: address, min_bond: u64, unbond_cooldown_secs: u64, slash_dispute_window_secs: u64) {
        abort 0
    }

    public entry fun set_recorder_slasher(admin: &signer, slasher: address) {
        abort 0
    }

    public entry fun set_recorder_operator(admin: &signer, evm_recorder: address, operator: address) {
        abort 0
    }

    public entry fun register_recorder(operator: &signer, evm_recorder: address) {
        abort 0
    }

    public entry fun deposit_bond(operator: &signer, evm_recorder: address, amount: u64) {
        abort 0
    }

    public entry fun request_unbond(operator: &signer, evm_recorder: address) {
        abort 0
    }

    public entry fun complete_unbond(operator: &signer, evm_recorder: address) {
        abort 0
    }

    public entry fun propose_slash(slasher: &signer, evm_recorder: address, amount: u64, recipient: address, evidence_hash: vector<u8>) {
        abort 0
    }

    public entry fun cancel_slash(admin: &signer, slash_id: u64) {
        abort 0
    }

    public entry fun execute_slash(slash_id: u64) {
        abort 0
    }

    public fun is_recorder_bonded(evm_recorder: address): bool {
        abort 0
    }

    public fun assert_any_recorder_bonded(allowed_recorders: &vector<address>) {
        abort 0
    }

    public fun assert_recorder_bonded(evm_recorder: address) {
        abort 0
    }

    #[view]
    public fun bond_config(): (address, u64, u64, u64) {
        abort 0
    }

    #[view]
    public fun slasher(): address {
        abort 0
    }

    #[view]
    public fun operator_of(evm_recorder: address): address {
        abort 0
    }

    #[view]
    public fun get_bond(evm_recorder: address): (address, u64, u64, u64) {
        abort 0
    }

    #[view]
    public fun total_bonded(): u64 {
        abort 0
    }

    #[view]
    public fun bond_vault_balance(): u64 {
        abort 0
    }

}
