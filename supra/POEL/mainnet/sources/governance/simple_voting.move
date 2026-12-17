/// Interface extracted from Supra mainnet ABI for `0xda20f7d0ec813c751926f06004a10bc6ee1eefc96798f6a1aa31447ee146f932::simple_voting`.
/// Signatures only; all function bodies abort.
module dfmm_framework::simple_voting {

    struct MinVotesUpdated has drop, store {
        proposal_id: u64,
        new_min_votes: u128,
    }

    struct ObjectController has key {
        transfer_ref: supra_framework::object::TransferRef,
        extend_ref: supra_framework::object::ExtendRef,
    }

    struct Proposal has store {
        proposer: address,
        start_time: u64,
        end_time: u64,
        vote_records: supra_framework::smart_table::SmartTable<address, dfmm_framework::simple_voting::VoterMetadata>,
        metadata: vector<u8>,
        min_votes: u128,
        total_votes: u128,
        votes: supra_framework::smart_table::SmartTable<u8, u128>,
        num_options: u8,
        status: u8,
    }

    struct ProposalCreated has drop, store {
        proposal_id: u64,
        proposer: address,
        start_time: u64,
        end_time: u64,
        eligible_voters: vector<address>,
        voter_weights: vector<u64>,
        max_options: u8,
        min_votes: u128,
        total_possible_votes: u128,
        metadata: vector<u8>,
    }

    struct ProposalDeleted has drop, store {
        proposal_id: u64,
    }

    struct ProposalResolved has drop, store {
        proposal_id: u64,
        resolver: address,
        final_status: u8,
        win_option: u8,
        options_voted: vector<u8>,
        vote_count: vector<u128>,
        total_votes: u128,
        resolution_time: u64,
    }

    struct ProposalView has copy, drop {
        id: u64,
        proposer: address,
        start_time: u64,
        end_time: u64,
        metadata: vector<u8>,
        min_votes: u128,
        num_options: u8,
        total_votes: u128,
        status: u8,
    }

    struct VoteCast has drop, store {
        proposal_id: u64,
        voter: address,
        vote: u8,
        weight: u64,
        previous_vote: u8,
    }

    struct VoterMetadata has copy, drop, store {
        voter_weightage: u64,
        vote: u8,
    }

    struct VotersAdded has drop, store {
        proposal_id: u64,
        eligible_voters: vector<address>,
        voter_weights: vector<u64>,
    }

    struct VotersRemoved has drop, store {
        proposal_id: u64,
        removed_voters: vector<address>,
    }

    struct VotingSystem has key {
        proposals: supra_framework::smart_table::SmartTable<u64, dfmm_framework::simple_voting::Proposal>,
        next_proposal_id: u64,
    }

    public entry fun add_voters(
        arg0: &signer,
        arg1: u64,
        arg2: vector<address>,
        arg3: vector<u64>
    ) {
        abort 0
    }

    #[view]
    public fun can_vote(
        arg0: u64,
        arg1: address
    ): bool {
        abort 0
    }

    public entry fun create_proposal(
        arg0: &signer,
        arg1: u64,
        arg2: u64,
        arg3: vector<address>,
        arg4: vector<u64>,
        arg5: vector<u8>,
        arg6: u128,
        arg7: u8
    ) {
        abort 0
    }

    public entry fun delete_proposal(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    #[view]
    public fun get_next_proposal_id(): u64 {
        abort 0
    }

    #[view]
    public fun get_proposal_details(
        arg0: u64
    ): dfmm_framework::simple_voting::ProposalView {
        abort 0
    }

    #[view]
    public fun get_proposal_details_destuctured(
        arg0: u64
    ): (u64, address, u64, u64, vector<u8>, u128, u128, u8, u8) {
        abort 0
    }

    #[view]
    public fun get_proposal_metadata(
        arg0: u64
    ): vector<u8> {
        abort 0
    }

    #[view]
    public fun get_proposal_status(
        arg0: u64
    ): u8 {
        abort 0
    }

    #[view]
    public fun get_proposal_vote_count(
        arg0: u64
    ): (vector<u64>, vector<u128>) {
        abort 0
    }

    #[view]
    public fun get_proposer(
        arg0: u64
    ): address {
        abort 0
    }

    #[view]
    public fun get_total_proposals(): u64 {
        abort 0
    }

    #[view]
    public fun get_voter_details(
        arg0: u64,
        arg1: address
    ): (bool, u8, u64) {
        abort 0
    }

    #[view]
    public fun get_voting_period(
        arg0: u64
    ): (u64, u64) {
        abort 0
    }

    #[view]
    public fun get_voting_system_object_address(): address {
        abort 0
    }

    #[view]
    public fun is_voting_active(
        arg0: u64
    ): bool {
        abort 0
    }

    public entry fun remove_voters(
        arg0: &signer,
        arg1: u64,
        arg2: vector<address>
    ) {
        abort 0
    }

    public entry fun resolve_proposal(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun update_min_votes_of_a_proposal(
        arg0: &signer,
        arg1: u64,
        arg2: u128
    ) {
        abort 0
    }

    public entry fun vote(
        arg0: &signer,
        arg1: u64,
        arg2: u8
    ) {
        abort 0
    }

}
