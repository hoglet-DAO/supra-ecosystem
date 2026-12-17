/// Interface extracted from Supra mainnet ABI for `0xc7ce2262e340a8677529d509975f89305a71b03010c8865f8fc2d26c73b077f4::fee_distributor`.
/// Signatures only; all function bodies abort.
module dexlyn_tokenomics::fee_distributor {

    struct ChangeEmergencyReturnEvent has copy, drop, store {
        new_emergency_return: address,
    }

    struct CheckpointTokenEvent has copy, drop, store {
        time: u64,
        tokens: u64,
    }

    struct ClaimedEvent has copy, drop, store {
        recipient: address,
        token: address,
        amount: u64,
        claim_epoch: u64,
        max_epoch: u64,
    }

    struct FeeDistributor has key {
        start_time: u64,
        time_cursor: u64,
        time_cursor_of: supra_framework::smart_table::SmartTable<address, u64>,
        user_epoch_of: supra_framework::smart_table::SmartTable<address, u64>,
        last_token_time: u64,
        tokens_per_week: supra_framework::smart_table::SmartTable<u64, u64>,
        total_received: u64,
        token_last_balance: u64,
        ve_supply: supra_framework::smart_table::SmartTable<u64, u128>,
        admin: address,
        can_checkpoint_token: bool,
        emergency_return: address,
        is_killed: bool,
        extended_ref: supra_framework::object::ExtendRef,
    }

    struct Point has copy, drop {
        bias: dexlyn_tokenomics::i128::I128,
        slope: dexlyn_tokenomics::i128::I128,
        ts: u64,
        perpetual_lock_balance: u128,
    }

    struct RebaseAddedEvent has copy, drop, store {
        sender: address,
        amount: u64,
        ts: u64,
    }

    struct SetAdminEvent has copy, drop, store {
        old_admin: address,
        new_admin: address,
    }

    struct ToggleAllowCheckpointTokenEvent has copy, drop, store {
        toggle_flag: bool,
    }

    struct WeeklyClaim has copy, drop, store {
        token: address,
        week: u64,
        amount: u64,
    }

    struct WeeklyClaimedEvent has copy, drop, store {
        recipient: address,
        token: address,
        week: u64,
        amount: u64,
        ts: u64,
    }

    struct WithdrawFirstEpochEvent has copy, drop, store {
        admin: address,
        epoch: u64,
        amount: u64,
        recipient: address,
    }

    public entry fun change_emergency_return(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun checkpoint_token(
        arg0: &signer
    ) {
        abort 0
    }

    public entry fun checkpoint_total_supply() {
        abort 0
    }

    public entry fun claim(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun claim_many(
        arg0: &signer,
        arg1: vector<address>
    ) {
        abort 0
    }

    #[view]
    public fun claimable(
        arg0: address
    ): (u64, vector<dexlyn_tokenomics::fee_distributor::WeeklyClaim>) {
        abort 0
    }

    #[view]
    public fun claimable_many(
        arg0: vector<address>
    ): (u64, vector<vector<dexlyn_tokenomics::fee_distributor::WeeklyClaim>>) {
        abort 0
    }

    public entry fun fund(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public(friend) fun fund_with_rebase(
        arg0: &signer,
        arg1: &signer,
        arg2: u64
    ) {
        abort 0
    }

    #[view]
    public fun get_fee_distributor_address(): address {
        abort 0
    }

    #[view]
    public fun get_remaining_claim_calls(
        arg0: address
    ): u64 {
        abort 0
    }

    #[view]
    public fun get_tokens_per_week(
        arg0: u64
    ): u64 {
        abort 0
    }

    #[view]
    public fun get_ve_supply_at(
        arg0: u64
    ): u128 {
        abort 0
    }

    public entry fun kill_me(
        arg0: &signer
    ) {
        abort 0
    }

    public entry fun recover_balance_fa(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun recover_balance_legacy_coin<T0>(
        arg0: &signer
    ) {
        abort 0
    }

    public entry fun set_distributor_admin(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun toggle_allow_checkpoint_token(
        arg0: &signer
    ) {
        abort 0
    }

    #[view]
    public fun total_claimable(
        arg0: address,
        arg1: u64
    ): u64 {
        abort 0
    }

    public entry fun withdraw_first_epoch_rebase(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }
}
