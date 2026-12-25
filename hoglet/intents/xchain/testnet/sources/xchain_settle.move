/// Interface derived from the project testnet source for `hoglet_intents_xchain::xchain_settle`.
/// Signatures only; all function bodies abort. Not original upstream source.
module hoglet_intents_xchain::xchain_settle {

    public entry fun settle_from_evm(presenter: &signer, recent_block_slot: u64, recent_block_proposer_index: u64, recent_block_parent_root: vector<u8>, recent_block_state_root: vector<u8>, recent_block_body_root: vector<u8>, recent_block_slot_finalized: u64, recent_block_proposer_index_finalized: u64, recent_block_parent_root_finalized: vector<u8>, recent_block_state_root_finalized: vector<u8>, recent_block_body_root_finalized: vector<u8>, recent_block_finality_branch: vector<vector<u8>>, recent_block_sync_committee_bits: vector<bool>, recent_block_sync_committee_signature: vector<u8>, recent_block_signature_slot: u64, is_historical: bool, block_root_proof: vector<vector<u8>>, historical_block_root_proof: vector<vector<u8>>, historical_block_summary_root: vector<u8>, historical_block_summary_root_proof: vector<vector<u8>>, historical_block_summary_root_gindex: u64, slot: u64, proposer_index: u64, parent_root: vector<u8>, state_root: vector<u8>, body_root: vector<u8>, tx_index: u64, execution_block_hash_proof: vector<vector<u8>>, execution_header_rlp: vector<u8>, receipt_proof: vector<vector<u8>>, msg_id: vector<u8>, source_chain_id: u64, source_hn_address: address, destination_chain_id: u64, destination_hn_address: address, log_hash: vector<u8>, log_index: u64, verification_method_external: u8) {
        abort 0
    }

}
