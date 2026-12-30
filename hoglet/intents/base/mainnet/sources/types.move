/// Interface derived from the project mainnet source for `hoglet_intents::types`.
/// Signatures only; all function bodies abort. Not original upstream source.
module hoglet_intents::types {

    struct IntentDomain has copy, drop, store {
        domain_tag: vector<u8>,
        chain_id: u8,
        verifying_contract: address,
    }

    struct Intent has copy, drop, store {
        maker: address,
        recipient: address,
        token_in: address,
        token_out: address,
        amount_in: u64,
        start_amount_out: u64,
        min_amount_out: u64,
        nonce: u64,
        start_time: u64,
        deadline: u64,
        min_fill_bps: u16,
        integrator_fee_bps: u64,
        integrator_recipient: address,
        unwrap_supra_out: bool,
    }

    struct IntentEnvelope has copy, drop, store {
        domain: IntentDomain,
        intent: Intent,
    }

    struct TwapIntent has copy, drop, store {
        maker: address,
        recipient: address,
        token_in: address,
        token_out: address,
        amount_per_part: u64,
        min_out_per_part: u64,
        total_parts: u16,
        interval_secs: u64,
        start_time: u64,
        deadline: u64,
        nonce: u64,
        integrator_fee_bps: u64,
        integrator_recipient: address,
        unwrap_supra_out: bool,
    }

    struct TwapEnvelope has copy, drop, store {
        domain: IntentDomain,
        twap: TwapIntent,
    }

    struct VaultDeposited has drop, store {
        user: address,
        token: address,
        amount: u64,
        new_balance: u64,
    }

    struct VaultWithdrawn has drop, store {
        user: address,
        token: address,
        amount: u64,
        new_balance: u64,
    }

    struct NonceCancelled has drop, store {
        maker: address,
        nonce: u64,
    }

    struct FlashLoanExecuted has drop, store {
        token: address,
        amount_requested: u64,
        principal_outflow: u64,
        actual_repaid: u64,
        fee_amount: u64,
    }

    struct FlashLoanFeesCollected has drop, store {
        token: address,
        recipient: address,
        amount: u64,
    }

    struct IntentSettled has drop, store {
        intent_hash: vector<u8>,
        maker: address,
        recipient: address,
        solver: address,
        token_in: address,
        token_out: address,
        fill_amount_in: u64,
        remaining_amount_in: u64,
        amount_out_net: u64,
        required_min_out: u64,
        protocol_fee: u64,
        integrator_fee: u64,
        solver_surplus: u64,
        mode: u8,
    }

    struct TwapPartSettled has drop, store {
        twap_hash: vector<u8>,
        maker: address,
        recipient: address,
        solver: address,
        token_in: address,
        token_out: address,
        part_index: u16,
        total_parts: u16,
        amount_in: u64,
        amount_out_net: u64,
        next_valid_time: u64,
    }

    struct SolverBondDeposited has drop, store {
        solver: address,
        token: address,
        amount: u64,
        total_bond: u64,
    }

    struct SolverUnbondRequested has drop, store {
        solver: address,
        amount: u64,
        unlock_at: u64,
    }

    struct SolverUnbondCompleted has drop, store {
        solver: address,
        token: address,
        amount: u64,
    }

    public fun current_domain(verifying_contract: address): IntentDomain {
        abort 0
    }

    public fun current_twap_domain(verifying_contract: address): IntentDomain {
        abort 0
    }

    public fun new_intent(maker: address, recipient: address, token_in: address, token_out: address, amount_in: u64, start_amount_out: u64, min_amount_out: u64, nonce: u64, start_time: u64, deadline: u64, min_fill_bps: u16, integrator_fee_bps: u64, integrator_recipient: address, unwrap_supra_out: bool): Intent {
        abort 0
    }

    public fun new_envelope(domain: IntentDomain, intent: Intent): IntentEnvelope {
        abort 0
    }

    public fun new_twap_intent(maker: address, recipient: address, token_in: address, token_out: address, amount_per_part: u64, min_out_per_part: u64, total_parts: u16, interval_secs: u64, start_time: u64, deadline: u64, nonce: u64, integrator_fee_bps: u64, integrator_recipient: address, unwrap_supra_out: bool): TwapIntent {
        abort 0
    }

    public fun new_twap_envelope(domain: IntentDomain, twap: TwapIntent): TwapEnvelope {
        abort 0
    }

    public fun current_required_total_out(intent: &Intent, now_secs: u64): u64 {
        abort 0
    }

    public fun compute_slice_min_out(intent: &Intent, fill_amount_in: u64, now_secs: u64): u64 {
        abort 0
    }

    public fun maker(intent: &Intent): address {
        abort 0
    }

    public fun recipient(intent: &Intent): address {
        abort 0
    }

    public fun token_in(intent: &Intent): address {
        abort 0
    }

    public fun token_out(intent: &Intent): address {
        abort 0
    }

    public fun amount_in(intent: &Intent): u64 {
        abort 0
    }

    public fun start_amount_out(intent: &Intent): u64 {
        abort 0
    }

    public fun min_amount_out(intent: &Intent): u64 {
        abort 0
    }

    public fun nonce(intent: &Intent): u64 {
        abort 0
    }

    public fun start_time(intent: &Intent): u64 {
        abort 0
    }

    public fun deadline(intent: &Intent): u64 {
        abort 0
    }

    public fun min_fill_bps(intent: &Intent): u16 {
        abort 0
    }

    public fun integrator_fee_bps(intent: &Intent): u64 {
        abort 0
    }

    public fun integrator_recipient(intent: &Intent): address {
        abort 0
    }

    public fun unwrap_supra_out(intent: &Intent): bool {
        abort 0
    }

    public fun twap_maker(t: &TwapIntent): address {
        abort 0
    }

    public fun twap_recipient(t: &TwapIntent): address {
        abort 0
    }

    public fun twap_token_in(t: &TwapIntent): address {
        abort 0
    }

    public fun twap_token_out(t: &TwapIntent): address {
        abort 0
    }

    public fun twap_amount_per_part(t: &TwapIntent): u64 {
        abort 0
    }

    public fun twap_min_out_per_part(t: &TwapIntent): u64 {
        abort 0
    }

    public fun twap_total_parts(t: &TwapIntent): u16 {
        abort 0
    }

    public fun twap_interval_secs(t: &TwapIntent): u64 {
        abort 0
    }

    public fun twap_start_time(t: &TwapIntent): u64 {
        abort 0
    }

    public fun twap_deadline(t: &TwapIntent): u64 {
        abort 0
    }

    public fun twap_nonce(t: &TwapIntent): u64 {
        abort 0
    }

    public fun twap_integrator_fee_bps(t: &TwapIntent): u64 {
        abort 0
    }

    public fun twap_integrator_recipient(t: &TwapIntent): address {
        abort 0
    }

    public fun twap_unwrap_supra_out(t: &TwapIntent): bool {
        abort 0
    }

    public fun domain_tag(): vector<u8> {
        abort 0
    }

    public fun twap_domain_tag(): vector<u8> {
        abort 0
    }

    public fun bps_denominator(): u128 {
        abort 0
    }

    public fun max_protocol_fee_bps(): u64 {
        abort 0
    }

    public fun max_integrator_fee_bps(): u64 {
        abort 0
    }

    public fun max_surplus_solver_bps(): u64 {
        abort 0
    }

    public fun max_flash_loan_fee_bps(): u64 {
        abort 0
    }

    public fun default_flash_loan_fee_bps(): u64 {
        abort 0
    }

    public fun max_twap_parts(): u16 {
        abort 0
    }

    public fun mode_direct(): u8 {
        abort 0
    }

    public fun mode_agg_single(): u8 {
        abort 0
    }

    public fun mode_agg_split(): u8 {
        abort 0
    }

    public fun mode_hog_match(): u8 {
        abort 0
    }

    public fun mode_composable(): u8 {
        abort 0
    }

    public fun mode_hog_ring(): u8 {
        abort 0
    }

    public fun mode_hog_batch(): u8 {
        abort 0
    }

    public fun mode_limit_order(): u8 {
        abort 0
    }

    public fun e_not_admin(): u64 {
        abort 0
    }

    public fun e_not_pending_admin(): u64 {
        abort 0
    }

    public fun e_zero_address(): u64 {
        abort 0
    }

    public fun e_paused(): u64 {
        abort 0
    }

    public fun e_fee_too_high(): u64 {
        abort 0
    }

    public fun e_surplus_bps_too_high(): u64 {
        abort 0
    }

    public fun e_solver_not_allowed(): u64 {
        abort 0
    }

    public fun e_zero_amount(): u64 {
        abort 0
    }

    public fun e_internal_wrapper_forbidden(): u64 {
        abort 0
    }

    public fun e_insufficient_vault_balance(): u64 {
        abort 0
    }

    public fun e_nonce_already_used(): u64 {
        abort 0
    }

    public fun e_expired(): u64 {
        abort 0
    }

    public fun e_identical_tokens(): u64 {
        abort 0
    }

    public fun e_account_not_found(): u64 {
        abort 0
    }

    public fun e_invalid_public_key(): u64 {
        abort 0
    }

    public fun e_invalid_signature(): u64 {
        abort 0
    }

    public fun e_slippage_exceeded(): u64 {
        abort 0
    }

    public fun e_output_metadata_mismatch(): u64 {
        abort 0
    }

    public fun e_unwrap_not_supra(): u64 {
        abort 0
    }

    public fun e_route_arrays_mismatch(): u64 {
        abort 0
    }

    public fun e_empty_route(): u64 {
        abort 0
    }

    public fun e_empty_splits(): u64 {
        abort 0
    }

    public fun e_delivery_delta_mismatch(): u64 {
        abort 0
    }

    public fun e_fee_exceeds_output(): u64 {
        abort 0
    }

    public fun e_flash_loan_disabled(): u64 {
        abort 0
    }

    public fun e_flash_loan_reentrancy(): u64 {
        abort 0
    }

    public fun e_invalid_flash_repayment(): u64 {
        abort 0
    }

    public fun e_vault_insolvent(): u64 {
        abort 0
    }

    public fun e_not_started(): u64 {
        abort 0
    }

    public fun e_invalid_dutch_bounds(): u64 {
        abort 0
    }

    public fun e_invalid_min_fill_bps(): u64 {
        abort 0
    }

    public fun e_fill_too_small(): u64 {
        abort 0
    }

    public fun e_overfill(): u64 {
        abort 0
    }

    public fun e_hog_match_mismatch(): u64 {
        abort 0
    }

    public fun e_invalid_twap_params(): u64 {
        abort 0
    }

    public fun e_twap_not_ready(): u64 {
        abort 0
    }

    public fun e_twap_completed(): u64 {
        abort 0
    }

    public fun e_unbond_pending(): u64 {
        abort 0
    }

    public fun e_unbond_not_ready(): u64 {
        abort 0
    }

    public fun e_insufficient_bond(): u64 {
        abort 0
    }

    public fun e_hash_mismatch(): u64 {
        abort 0
    }

    public fun e_hog_ring_mismatch(): u64 {
        abort 0
    }

    public fun e_invalid_ring_batch(): u64 {
        abort 0
    }

    public fun e_invalid_ring_size(): u64 {
        abort 0
    }

    public fun e_order_not_found(): u64 {
        abort 0
    }

    public fun e_order_not_active(): u64 {
        abort 0
    }

    public fun e_not_order_maker(): u64 {
        abort 0
    }

    public fun e_invalid_duration(): u64 {
        abort 0
    }

    public fun e_input_metadata_mismatch(): u64 {
        abort 0
    }

    public fun e_vault_delta_mismatch(): u64 {
        abort 0
    }

    public fun e_invalid_fill_amount(): u64 {
        abort 0
    }

    public fun e_not_expired(): u64 {
        abort 0
    }

    public fun e_dispatchable_withdraw_forbidden(): u64 {
        abort 0
    }

    public fun e_timestamp_overflow(): u64 {
        abort 0
    }

    public fun e_invalid_unbond_cooldown(): u64 {
        abort 0
    }

    public fun e_not_pauser(): u64 {
        abort 0
    }

    public fun e_invalid_slash_window(): u64 {
        abort 0
    }

    public fun e_not_slasher(): u64 {
        abort 0
    }

    public fun e_invalid_slash(): u64 {
        abort 0
    }

    public fun e_slash_not_found(): u64 {
        abort 0
    }

    public fun e_slash_not_ready(): u64 {
        abort 0
    }

    public fun e_slash_pending(): u64 {
        abort 0
    }

    public fun emit_vault_deposited(user: address, token: address, amount: u64, new_balance: u64) {
        abort 0
    }

    public fun emit_vault_withdrawn(user: address, token: address, amount: u64, new_balance: u64) {
        abort 0
    }

    public fun emit_nonce_cancelled(maker: address, nonce: u64) {
        abort 0
    }

    public fun emit_flash_loan_executed(token: address, amount_requested: u64, principal_outflow: u64, actual_repaid: u64, fee_amount: u64) {
        abort 0
    }

    public fun emit_flash_loan_fees_collected(token: address, recipient: address, amount: u64) {
        abort 0
    }

    public fun emit_intent_settled(intent_hash: vector<u8>, maker: address, recipient: address, solver: address, token_in: address, token_out: address, fill_amount_in: u64, remaining_amount_in: u64, amount_out_net: u64, required_min_out: u64, protocol_fee: u64, integrator_fee: u64, solver_surplus: u64, mode: u8) {
        abort 0
    }

    public fun emit_twap_part_settled(twap_hash: vector<u8>, maker: address, recipient: address, solver: address, token_in: address, token_out: address, part_index: u16, total_parts: u16, amount_in: u64, amount_out_net: u64, next_valid_time: u64) {
        abort 0
    }

    public fun emit_solver_bond_deposited(solver: address, token: address, amount: u64, total_bond: u64) {
        abort 0
    }

    public fun emit_solver_unbond_requested(solver: address, amount: u64, unlock_at: u64) {
        abort 0
    }

    public fun emit_solver_unbond_completed(solver: address, token: address, amount: u64) {
        abort 0
    }

}
