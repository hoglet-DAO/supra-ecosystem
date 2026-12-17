/// Interface extracted from Supra mainnet ABI for `0xc7ce2262e340a8677529d509975f89305a71b03010c8865f8fc2d26c73b077f4::voting_escrow`.
/// Signatures only; all function bodies abort.
module dexlyn_tokenomics::voting_escrow {

    struct BurnNFTEvent has drop, store {
        token: address,
        ts: u64,
    }

    struct ChangeVoterEvent has drop, store {
        old_voter: address,
        new_voter: address,
    }

    struct CreateLockEvent has drop, store {
        provider: address,
        to: address,
        token: address,
        value: u64,
        locktime: u64,
        ts: u64,
        nft_name: supra_framework::string::String,
        is_perpetual_lock: bool,
    }

    struct ExtendLockupEvent has drop, store {
        provider: address,
        token: address,
        value: u64,
        locktime: u64,
        ts: u64,
        nft_name: supra_framework::string::String,
    }

    struct IncreaseAmountEvent has drop, store {
        provider: address,
        token: address,
        value: u64,
        locktime: u64,
        ts: u64,
        nft_name: supra_framework::string::String,
    }

    struct LockPerpetualEvent has drop, store {
        provider: address,
        token: address,
        value: u64,
        ts: u64,
        nft_name: supra_framework::string::String,
    }

    struct LockedBalance has copy, drop, store {
        amount: u64,
        end: u64,
        is_perpetual: bool,
    }

    struct MergeLockEvent has drop, store {
        provider: address,
        token: address,
        value: u64,
        locktime: u64,
        ts: u64,
        nft_name: supra_framework::string::String,
        burned_token: address,
    }

    struct Point has copy, drop, store {
        bias: dexlyn_tokenomics::i128::I128,
        slope: dexlyn_tokenomics::i128::I128,
        ts: u64,
        perpetual_lock_balance: u128,
    }

    struct SetAdminEvent has drop, store {
        old_admin: address,
        new_admin: address,
    }

    struct SplitLockEvent has drop, store {
        provider: address,
        token: address,
        value: u64,
        locktime: u64,
        ts: u64,
        nft_name: supra_framework::string::String,
        burned_token: address,
    }

    struct SupplyEvent has drop, store {
        prev_supply: u64,
        supply: u64,
    }

    struct TokenRef has key {
        burn_ref: 0x4::token::BurnRef,
        transfer_ref: supra_framework::object::TransferRef,
        mutator_ref: 0x4::token::MutatorRef,
        extend_ref: supra_framework::object::ExtendRef,
        property_mutator_ref: 0x4::property_map::MutatorRef,
    }

    struct UpdateMinLockValueEvent has drop, store {
        new_min_lock_value: u64,
    }

    struct VotingEscrow has key {
        locked: supra_framework::smart_table::SmartTable<address, dexlyn_tokenomics::voting_escrow::LockedBalance>,
        point_history: supra_framework::smart_table::SmartTable<u64, dexlyn_tokenomics::voting_escrow::Point>,
        user_point_history: supra_framework::smart_table::SmartTable<address, supra_framework::smart_table::SmartTable<u64, dexlyn_tokenomics::voting_escrow::Point>>,
        user_point_epoch: supra_framework::smart_table::SmartTable<address, u64>,
        slope_changes: supra_framework::smart_table::SmartTable<u64, dexlyn_tokenomics::i128::I128>,
        epoch: u64,
        supply: u64,
        admin: address,
        extended_ref: supra_framework::object::ExtendRef,
        voter: address,
        voted: supra_framework::smart_table::SmartTable<address, bool>,
        collection_extend_ref: supra_framework::object::ExtendRef,
        mutator_ref: 0x4::collection::MutatorRef,
        token_id: u64,
        perpetual_lock_balance: u128,
        escrow_type: supra_framework::smart_table::SmartTable<address, u8>,
        min_lock_value: u64,
    }

    struct WithdrawEvent has drop, store {
        provider: address,
        token: address,
        value: u64,
        ts: u64,
    }

    public(friend) fun abstain(
        arg0: address
    ) {
        abort 0
    }

    public fun assert_if_not_owner(
        arg0: address,
        arg1: address
    ) {
        abort 0
    }

    #[view]
    public fun balance_after_extend_time(
        arg0: address,
        arg1: u64
    ): u128 {
        abort 0
    }

    #[view]
    public fun balance_after_increase_amount(
        arg0: address,
        arg1: u64
    ): u128 {
        abort 0
    }

    #[view]
    public fun balance_after_merge(
        arg0: address,
        arg1: address
    ): (u128, u128) {
        abort 0
    }

    #[view]
    public fun balance_of(
        arg0: address,
        arg1: u64
    ): u128 {
        abort 0
    }

    public entry fun checkpoint() {
        abort 0
    }

    public(friend) fun create_lock(
        arg0: &signer,
        arg1: u64,
        arg2: u64
    ) {
        abort 0
    }

    public(friend) fun create_lock_for(
        arg0: &signer,
        arg1: u64,
        arg2: u64,
        arg3: address
    ) {
        abort 0
    }

    public(friend) fun create_perpetual_lock_for(
        arg0: &signer,
        arg1: address,
        arg2: u64
    ) {
        abort 0
    }

    public(friend) fun create_relock(
        arg0: &signer,
        arg1: address,
        arg2: u64
    ) {
        abort 0
    }

    #[view]
    public fun epoch(): u64 {
        abort 0
    }

    #[view]
    public fun get_current_token_id(): u64 {
        abort 0
    }

    #[view]
    public fun get_last_user_slope(
        arg0: address
    ): dexlyn_tokenomics::i128::I128 {
        abort 0
    }

    #[view]
    public fun get_min_lock_value(): u64 {
        abort 0
    }

    #[view]
    public fun get_voting_escrow_address(): address {
        abort 0
    }

    public(friend) fun increase_amount(
        arg0: &signer,
        arg1: address,
        arg2: u64
    ) {
        abort 0
    }

    public(friend) fun increase_unlock_time(
        arg0: &signer,
        arg1: address,
        arg2: u64
    ) {
        abort 0
    }

    #[view]
    public fun is_perpetual_lock(
        arg0: address
    ): bool {
        abort 0
    }

    #[view]
    public fun is_voter(
        arg0: address
    ): bool {
        abort 0
    }

    #[view]
    public fun lock_details(
        arg0: address
    ): (u64, u64, bool) {
        abort 0
    }

    public(friend) fun merge(
        arg0: &signer,
        arg1: address,
        arg2: address
    ) {
        abort 0
    }

    #[view]
    public fun perpetual_lock_balance(): u128 {
        abort 0
    }

    #[view]
    public fun point_history(
        arg0: u64
    ): (u128, u128, u64) {
        abort 0
    }

    public entry fun set_admin(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun set_voter(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public(friend) fun split(
        arg0: &signer,
        arg1: vector<u64>,
        arg2: address
    ) {
        abort 0
    }

    public fun supply_at(
        arg0: u64
    ): u128 {
        abort 0
    }

    #[view]
    public fun total_supply(
        arg0: u64
    ): u128 {
        abort 0
    }

    public entry fun update_min_lock_value(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    #[view]
    public fun user_point_epoch(
        arg0: address
    ): u64 {
        abort 0
    }

    #[view]
    public fun user_point_history(
        arg0: address,
        arg1: u64
    ): (u128, u128, u64, u128) {
        abort 0
    }

    #[view]
    public fun user_point_history_ts(
        arg0: address,
        arg1: u64
    ): u64 {
        abort 0
    }

    public(friend) fun voting(
        arg0: address
    ) {
        abort 0
    }

    public(friend) fun withdraw(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }
}
