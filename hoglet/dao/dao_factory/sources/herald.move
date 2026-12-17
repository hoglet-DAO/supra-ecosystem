/// Interface extracted from Supra mainnet ABI for `0xe7ebc7fa1e5d6ce8a102780dd22577a5f8bc9cdb9de7c9fb250176b017f25fcd::herald`.
/// Signatures only; all function bodies abort. Not original upstream source.
module dao_factory::herald {

    friend dao_factory::petra;

    struct HeraldState has key {
        latest_proposals: supra_framework::smart_table::SmartTable<address, u64>,
    }

    struct ProposalCreated has drop, store {
        dao_address: address,
        proposal_id: u64,
        proposer: address,
        title: supra_framework::string::String,
        proposal_type: u8,
        start_time: u64,
        end_time: u64,
        action_target_address: address,
        action_asset_address: address,
        action_recipient: address,
        action_amount: u64,
        action_config_key: u64,
        action_config_value: u64,
        description_hash: vector<u8>,
        execution_hash: vector<u8>,
        args_commitment: vector<u8>,
    }

    public(friend) fun initialize(arg0: &signer) {
        abort 0
    }

    public entry fun propose_script(arg0: &signer, arg1: address, arg2: address, arg3: supra_framework::string::String, arg4: vector<u8>, arg5: u64, arg6: vector<u8>) {
        abort 0
    }

    public entry fun propose_standard(arg0: &signer, arg1: address, arg2: address, arg3: supra_framework::string::String, arg4: vector<u8>, arg5: u8, arg6: vector<u8>, arg7: address, arg8: u64, arg9: u8, arg10: u64, arg11: address, arg12: address, arg13: address) {
        abort 0
    }

}
