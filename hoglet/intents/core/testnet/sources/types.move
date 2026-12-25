/// Interface extracted from Supra testnet ABI for `0xc555f2820d96eec426c4155352711fb9668c7cb8ec68ec053eeb337cb1decb2f::types`.
/// Signatures only; all function bodies abort. Not original upstream source.
module hoglet_intents::types {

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

    struct IntentDomain has copy, drop, store {
        domain_tag: vector<u8>,
        chain_id: u8,
        verifying_contract: address,
    }

    struct IntentEnvelope has copy, drop, store {
        domain: hoglet_intents::types::IntentDomain,
        intent: hoglet_intents::types::Intent,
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

    struct NonceCancelled has drop, store {
        maker: address,
        nonce: u64,
    }

    struct SolverBondDeposited has drop, store {
        solver: address,
        token: address,
        amount: u64,
        total_bond: u64,
    }

    struct SolverUnbondCompleted has drop, store {
        solver: address,
        token: address,
        amount: u64,
    }

    struct SolverUnbondRequested has drop, store {
        solver: address,
        amount: u64,
        unlock_at: u64,
    }

    struct TwapEnvelope has copy, drop, store {
        domain: hoglet_intents::types::IntentDomain,
        twap: hoglet_intents::types::TwapIntent,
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

    public fun amount_in(arg0: &hoglet_intents::types::Intent): u64 {
        abort 0
    }

    public fun bps_denominator(): u128 {
        abort 0
    }

    public fun compute_slice_min_out(arg0: &hoglet_intents::types::Intent, arg1: u64, arg2: u64): u64 {
        abort 0
    }

    public fun current_domain(): hoglet_intents::types::IntentDomain {
        abort 0
    }

    public fun current_required_total_out(arg0: &hoglet_intents::types::Intent, arg1: u64): u64 {
        abort 0
    }

    public fun current_twap_domain(): hoglet_intents::types::IntentDomain {
        abort 0
    }

    public fun deadline(arg0: &hoglet_intents::types::Intent): u64 {
        abort 0
    }

    public fun default_flash_loan_fee_bps(): u64 {
        abort 0
    }

    public fun domain_tag(): vector<u8> {
        abort 0
    }

    public fun e_account_not_found(): u64 {
        abort 0
    }

    public fun e_delivery_delta_mismatch(): u64 {
        abort 0
    }

    public fun e_dispatchable_withdraw_forbidden(): u64 {
        abort 0
    }

    public fun e_empty_route(): u64 {
        abort 0
    }

    public fun e_empty_splits(): u64 {
        abort 0
    }

    public fun e_expired(): u64 {
        abort 0
    }

    public fun e_fee_exceeds_output(): u64 {
        abort 0
    }

    public fun e_fee_too_high(): u64 {
        abort 0
    }

    public fun e_fill_too_small(): u64 {
        abort 0
    }

    public fun e_flash_loan_disabled(): u64 {
        abort 0
    }

    public fun e_flash_loan_reentrancy(): u64 {
        abort 0
    }

    public fun e_hash_mismatch(): u64 {
        abort 0
    }

    public fun e_hog_match_mismatch(): u64 {
        abort 0
    }

    public fun e_hog_ring_mismatch(): u64 {
        abort 0
    }

    public fun e_identical_tokens(): u64 {
        abort 0
    }

    public fun e_input_metadata_mismatch(): u64 {
        abort 0
    }

    public fun e_insufficient_bond(): u64 {
        abort 0
    }

    public fun e_insufficient_vault_balance(): u64 {
        abort 0
    }

    public fun e_internal_wrapper_forbidden(): u64 {
        abort 0
    }

    public fun e_invalid_duration(): u64 {
        abort 0
    }

    public fun e_invalid_dutch_bounds(): u64 {
        abort 0
    }

    public fun e_invalid_fill_amount(): u64 {
        abort 0
    }

    public fun e_invalid_flash_repayment(): u64 {
        abort 0
    }

    public fun e_invalid_min_fill_bps(): u64 {
        abort 0
    }

    public fun e_invalid_public_key(): u64 {
        abort 0
    }

    public fun e_invalid_ring_batch(): u64 {
        abort 0
    }

    public fun e_invalid_ring_size(): u64 {
        abort 0
    }

    public fun e_invalid_signature(): u64 {
        abort 0
    }

    public fun e_invalid_twap_params(): u64 {
        abort 0
    }

    public fun e_nonce_already_used(): u64 {
        abort 0
    }

    public fun e_not_admin(): u64 {
        abort 0
    }

    public fun e_not_expired(): u64 {
        abort 0
    }

    public fun e_not_order_maker(): u64 {
        abort 0
    }

    public fun e_not_pending_admin(): u64 {
        abort 0
    }

    public fun e_not_started(): u64 {
        abort 0
    }

    public fun e_order_not_active(): u64 {
        abort 0
    }

    public fun e_order_not_found(): u64 {
        abort 0
    }

    public fun e_output_metadata_mismatch(): u64 {
        abort 0
    }

    public fun e_overfill(): u64 {
        abort 0
    }

    public fun e_paused(): u64 {
        abort 0
    }

    public fun e_route_arrays_mismatch(): u64 {
        abort 0
    }

    public fun e_slippage_exceeded(): u64 {
        abort 0
    }

    public fun e_solver_not_allowed(): u64 {
        abort 0
    }

    public fun e_surplus_bps_too_high(): u64 {
        abort 0
    }

    public fun e_timestamp_overflow(): u64 {
        abort 0
    }

    public fun e_twap_completed(): u64 {
        abort 0
    }

    public fun e_twap_not_ready(): u64 {
        abort 0
    }

    public fun e_unbond_not_ready(): u64 {
        abort 0
    }

    public fun e_unbond_pending(): u64 {
        abort 0
    }

    public fun e_unwrap_not_supra(): u64 {
        abort 0
    }

    public fun e_vault_delta_mismatch(): u64 {
        abort 0
    }

    public fun e_vault_insolvent(): u64 {
        abort 0
    }

    public fun e_zero_address(): u64 {
        abort 0
    }

    public fun e_zero_amount(): u64 {
        abort 0
    }

    public fun emit_flash_loan_executed(arg0: address, arg1: u64, arg2: u64, arg3: u64, arg4: u64) {
        abort 0
    }

    public fun emit_flash_loan_fees_collected(arg0: address, arg1: address, arg2: u64) {
        abort 0
    }

    public fun emit_intent_settled(arg0: vector<u8>, arg1: address, arg2: address, arg3: address, arg4: address, arg5: address, arg6: u64, arg7: u64, arg8: u64, arg9: u64, arg10: u64, arg11: u64, arg12: u64, arg13: u8) {
        abort 0
    }

    public fun emit_nonce_cancelled(arg0: address, arg1: u64) {
        abort 0
    }

    public fun emit_solver_bond_deposited(arg0: address, arg1: address, arg2: u64, arg3: u64) {
        abort 0
    }

    public fun emit_solver_unbond_completed(arg0: address, arg1: address, arg2: u64) {
        abort 0
    }

    public fun emit_solver_unbond_requested(arg0: address, arg1: u64, arg2: u64) {
        abort 0
    }

    public fun emit_twap_part_settled(arg0: vector<u8>, arg1: address, arg2: address, arg3: address, arg4: address, arg5: address, arg6: u16, arg7: u16, arg8: u64, arg9: u64, arg10: u64) {
        abort 0
    }

    public fun emit_vault_deposited(arg0: address, arg1: address, arg2: u64, arg3: u64) {
        abort 0
    }

    public fun emit_vault_withdrawn(arg0: address, arg1: address, arg2: u64, arg3: u64) {
        abort 0
    }

    public fun integrator_fee_bps(arg0: &hoglet_intents::types::Intent): u64 {
        abort 0
    }

    public fun integrator_recipient(arg0: &hoglet_intents::types::Intent): address {
        abort 0
    }

    public fun maker(arg0: &hoglet_intents::types::Intent): address {
        abort 0
    }

    public fun max_flash_loan_fee_bps(): u64 {
        abort 0
    }

    public fun max_integrator_fee_bps(): u64 {
        abort 0
    }

    public fun max_protocol_fee_bps(): u64 {
        abort 0
    }

    public fun max_surplus_solver_bps(): u64 {
        abort 0
    }

    public fun max_twap_parts(): u16 {
        abort 0
    }

    public fun min_amount_out(arg0: &hoglet_intents::types::Intent): u64 {
        abort 0
    }

    public fun min_fill_bps(arg0: &hoglet_intents::types::Intent): u16 {
        abort 0
    }

    public fun mode_agg_single(): u8 {
        abort 0
    }

    public fun mode_agg_split(): u8 {
        abort 0
    }

    public fun mode_composable(): u8 {
        abort 0
    }

    public fun mode_direct(): u8 {
        abort 0
    }

    public fun mode_hog_batch(): u8 {
        abort 0
    }

    public fun mode_hog_match(): u8 {
        abort 0
    }

    public fun mode_hog_ring(): u8 {
        abort 0
    }

    public fun mode_limit_order(): u8 {
        abort 0
    }

    public fun new_envelope(arg0: hoglet_intents::types::IntentDomain, arg1: hoglet_intents::types::Intent): hoglet_intents::types::IntentEnvelope {
        abort 0
    }

    public fun new_intent(arg0: address, arg1: address, arg2: address, arg3: address, arg4: u64, arg5: u64, arg6: u64, arg7: u64, arg8: u64, arg9: u64, arg10: u16, arg11: u64, arg12: address, arg13: bool): hoglet_intents::types::Intent {
        abort 0
    }

    public fun new_twap_envelope(arg0: hoglet_intents::types::IntentDomain, arg1: hoglet_intents::types::TwapIntent): hoglet_intents::types::TwapEnvelope {
        abort 0
    }

    public fun new_twap_intent(arg0: address, arg1: address, arg2: address, arg3: address, arg4: u64, arg5: u64, arg6: u16, arg7: u64, arg8: u64, arg9: u64, arg10: u64, arg11: u64, arg12: address, arg13: bool): hoglet_intents::types::TwapIntent {
        abort 0
    }

    public fun nonce(arg0: &hoglet_intents::types::Intent): u64 {
        abort 0
    }

    public fun recipient(arg0: &hoglet_intents::types::Intent): address {
        abort 0
    }

    public fun start_amount_out(arg0: &hoglet_intents::types::Intent): u64 {
        abort 0
    }

    public fun start_time(arg0: &hoglet_intents::types::Intent): u64 {
        abort 0
    }

    public fun token_in(arg0: &hoglet_intents::types::Intent): address {
        abort 0
    }

    public fun token_out(arg0: &hoglet_intents::types::Intent): address {
        abort 0
    }

    public fun twap_amount_per_part(arg0: &hoglet_intents::types::TwapIntent): u64 {
        abort 0
    }

    public fun twap_deadline(arg0: &hoglet_intents::types::TwapIntent): u64 {
        abort 0
    }

    public fun twap_domain_tag(): vector<u8> {
        abort 0
    }

    public fun twap_integrator_fee_bps(arg0: &hoglet_intents::types::TwapIntent): u64 {
        abort 0
    }

    public fun twap_integrator_recipient(arg0: &hoglet_intents::types::TwapIntent): address {
        abort 0
    }

    public fun twap_interval_secs(arg0: &hoglet_intents::types::TwapIntent): u64 {
        abort 0
    }

    public fun twap_maker(arg0: &hoglet_intents::types::TwapIntent): address {
        abort 0
    }

    public fun twap_min_out_per_part(arg0: &hoglet_intents::types::TwapIntent): u64 {
        abort 0
    }

    public fun twap_nonce(arg0: &hoglet_intents::types::TwapIntent): u64 {
        abort 0
    }

    public fun twap_recipient(arg0: &hoglet_intents::types::TwapIntent): address {
        abort 0
    }

    public fun twap_start_time(arg0: &hoglet_intents::types::TwapIntent): u64 {
        abort 0
    }

    public fun twap_token_in(arg0: &hoglet_intents::types::TwapIntent): address {
        abort 0
    }

    public fun twap_token_out(arg0: &hoglet_intents::types::TwapIntent): address {
        abort 0
    }

    public fun twap_total_parts(arg0: &hoglet_intents::types::TwapIntent): u16 {
        abort 0
    }

    public fun twap_unwrap_supra_out(arg0: &hoglet_intents::types::TwapIntent): bool {
        abort 0
    }

    public fun unwrap_supra_out(arg0: &hoglet_intents::types::Intent): bool {
        abort 0
    }

}
