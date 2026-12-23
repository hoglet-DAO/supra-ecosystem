/// Interface extracted from Supra mainnet ABI for `0xa3c60b7998220c4de4dc0871cf9935efdb5b4748ff38a3ae055018f26791df68::vedxlyn_voting`.
/// Signatures only; all function bodies abort.
module vedxlyn_voting::vedxlyn_voting {

    struct AuthorityTransferEvent has drop, store {
        old_authority: address,
        new_authority: address,
        timestamp: u64,
    }

    struct MinVotesUpdated has drop, store {
        proposal_id: u64,
        new_min_votes_bps: u128,
    }

    struct ObjectController has key {
        transfer_ref: supra_framework::object::TransferRef,
        extend_ref: supra_framework::object::ExtendRef,
    }

    struct Proposal has store {
        proposer: address,
        start_time: u64,
        end_time: u64,
        vote_records: supra_framework::smart_table::SmartTable<address, vedxlyn_voting::vedxlyn_voting::VoterMetadata>,
        metadata: vector<u8>,
        min_votes_bps: u128,
        total_votes: u128,
        num_options: u8,
        status: u8,
        total_voting_power: u128,
        vote_gathered: supra_framework::smart_table::SmartTable<u8, u128>,
    }

    struct ProposalCreated has drop, store {
        proposal_id: u64,
        proposer: address,
        start_time: u64,
        end_time: u64,
        max_options: u8,
        min_votes_bps: u128,
        total_voting_power: u128,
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
        min_votes_bps: u128,
        num_options: u8,
        total_votes: u128,
        status: u8,
        total_voting_power: u128,
    }

    struct VoteCast has drop, store {
        proposal_id: u64,
        voter: address,
        vote: u8,
        weight: u128,
        nfts: vector<address>,
    }

    struct VoterMetadata has copy, drop, store {
        nft: address,
        voter_weightage: u128,
        vote: u8,
    }

    struct VotingSystem has key {
        admin: address,
        proposals: supra_framework::smart_table::SmartTable<u64, vedxlyn_voting::vedxlyn_voting::Proposal>,
        next_proposal_id: u64,
    }

    public entry fun create_proposal(
        arg0: &signer,
        arg1: u64,
        arg2: u64,
        arg3: vector<u8>,
        arg4: u128,
        arg5: u8
    ) {
        abort 0
    }

    public entry fun delete_proposal(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public fun destruct_proposal_view(
        arg0: vedxlyn_voting::vedxlyn_voting::ProposalView
    ): (u64, address, u64, u64, vector<u8>, u128, u128, u8, u8, u128) {
        abort 0
    }

    #[view]
    public fun get_next_proposal_id(): u64 {
        abort 0
    }

    #[view]
    public fun get_nft_vote_details(
        arg0: u64,
        arg1: address
    ): (bool, u8, u128) {
        abort 0
    }

    #[view]
    public fun get_proposal_details(
        arg0: u64
    ): vedxlyn_voting::vedxlyn_voting::ProposalView {
        abort 0
    }

    #[view]
    public fun get_proposal_details_destuctured(
        arg0: u64
    ): (u64, address, u64, u64, vector<u8>, u128, u128, u8, u8, u128) {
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
    public fun get_proposals(
        arg0: u64,
        arg1: u64
    ): vector<vedxlyn_voting::vedxlyn_voting::ProposalView> {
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

    public entry fun resolve_proposal(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun transfer_authority(
        arg0: &signer,
        arg1: address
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
        arg2: u8,
        arg3: vector<address>
    ) {
        abort 0
    }
}
