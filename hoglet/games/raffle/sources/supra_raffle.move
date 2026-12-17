/// Interface extracted from Supra mainnet ABI for `0x6cd510b1f4cf2000024fad523a820aa65504ff3fefe7d9a4b0d812557ccbe7c3::supra_raffle`.
/// Signatures only; all function bodies abort. Not original upstream source.
module raffle::supra_raffle {

    struct PendingRaffle has drop, store {
        creator: address,
        participants: vector<address>,
        prize: raffle::supra_raffle::RaffleAsset,
        creation_time: u64,
    }

    struct RaffleAsset has copy, drop, store {
        asset_type: u8,
        amount: u64,
        object_address: supra_framework::option::Option<address>,
        v1_token_id: supra_framework::option::Option<0x3::token::TokenId>,
    }

    struct RaffleClient has store {
        dummy_field: bool,
    }

    struct RaffleCompletedEvent has drop, store {
        nonce: u64,
        winner: address,
        amount: u64,
        random_number: u256,
        participants_count: u64,
    }

    struct RaffleConfig has key {
        admin: address,
        pending_admin: address,
        fee_recipient: address,
        creation_fee: u64,
        max_participants: u64,
    }

    struct RaffleCreatedEvent has drop, store {
        nonce: u64,
        creator: address,
        count: u64,
    }

    struct RaffleRefundedEvent has drop, store {
        nonce: u64,
        creator: address,
        amount: u64,
    }

    struct RaffleResult has copy, drop, store {
        nonce: u64,
        creator: address,
        winner: address,
        prize_amount: u64,
        asset_type: u8,
        completed_at: u64,
        random_number: u256,
        participants_count: u64,
    }

    struct RaffleState has key {
        treasury_cap: supra_framework::account::SignerCapability,
        vrf_permit: 0x9672d46410f540b47d7e1f732640c776fa91ea1b909f871b9b2b7527b0ea90ae::deposit::SupraVRFPermit<raffle::supra_raffle::RaffleClient>,
        pending_raffles: supra_framework::table::Table<u64, raffle::supra_raffle::PendingRaffle>,
        completed_raffles: supra_framework::table::Table<u64, raffle::supra_raffle::RaffleResult>,
        creator_nonces: supra_framework::table::Table<address, vector<u64>>,
        claimable_v1_prizes: supra_framework::table::Table<address, vector<0x3::token::TokenId>>,
        raffle_created_events: supra_framework::event::EventHandle<raffle::supra_raffle::RaffleCreatedEvent>,
        raffle_completed_events: supra_framework::event::EventHandle<raffle::supra_raffle::RaffleCompletedEvent>,
        raffle_refunded_events: supra_framework::event::EventHandle<raffle::supra_raffle::RaffleRefundedEvent>,
        v1_claimed_events: supra_framework::event::EventHandle<raffle::supra_raffle::V1ClaimedEvent>,
    }

    struct RaffleStatusView has copy, drop, store {
        status: u8,
        creator: address,
        winner: supra_framework::option::Option<address>,
        prize_amount: u64,
        asset_type: u8,
        participants_count: u64,
        nonce: u64,
        random_number: supra_framework::option::Option<u256>,
        completed_at: u64,
    }

    struct V1ClaimedEvent has drop, store {
        winner: address,
        token_id: 0x3::token::TokenId,
    }

    public entry fun accept_admin(arg0: &signer) {
        abort 0
    }

    public entry fun claim_v1_prizes(arg0: &signer) {
        abort 0
    }

    public entry fun create_coin_raffle<T0>(arg0: &signer, arg1: vector<address>, arg2: u64) {
        abort 0
    }

    public entry fun create_fa_raffle(arg0: &signer, arg1: vector<address>, arg2: address, arg3: u64) {
        abort 0
    }

    public entry fun create_nft_v1_raffle(arg0: &signer, arg1: vector<address>, arg2: address, arg3: supra_framework::string::String, arg4: supra_framework::string::String, arg5: u64) {
        abort 0
    }

    public entry fun create_nft_v2_raffle(arg0: &signer, arg1: vector<address>, arg2: address) {
        abort 0
    }

    public entry fun fulfill_randomness(arg0: u64, arg1: vector<u8>, arg2: vector<u8>, arg3: address, arg4: u8, arg5: u64) {
        abort 0
    }

    #[view]
    public fun get_claimable_v1_prizes(arg0: address): (vector<0x3::token::TokenId>) {
        abort 0
    }

    #[view]
    public fun get_creation_fee(): (u64) {
        abort 0
    }

    #[view]
    public fun get_creator_nonces(arg0: address): (vector<u64>) {
        abort 0
    }

    #[view]
    public fun get_last_pending_nonce(arg0: address): (supra_framework::option::Option<u64>) {
        abort 0
    }

    #[view]
    public fun get_raffle_config(): (u64, address, address, u64) {
        abort 0
    }

    #[view]
    public fun get_raffle_status(arg0: u64): (raffle::supra_raffle::RaffleStatusView) {
        abort 0
    }

    #[view]
    public fun get_treasury_address(): (address) {
        abort 0
    }

    public entry fun recover_stuck_asset(arg0: &signer, arg1: u64) {
        abort 0
    }

    public entry fun set_max_participants(arg0: &signer, arg1: u64) {
        abort 0
    }

    public entry fun set_raffle_config(arg0: &signer, arg1: u64, arg2: address) {
        abort 0
    }

    public entry fun transfer_admin(arg0: &signer, arg1: address) {
        abort 0
    }

}
