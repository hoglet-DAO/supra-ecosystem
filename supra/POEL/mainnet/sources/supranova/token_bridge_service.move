/// Interface extracted from Supra mainnet ABI for `0xda20f7d0ec813c751926f06004a10bc6ee1eefc96798f6a1aa31447ee146f932::token_bridge_service`.
/// Signatures only; all function bodies abort.
module dfmm_framework::token_bridge_service {

    struct ChainConfig has copy, drop, store {
        is_inbound_active: bool,
        is_outbound_active: bool,
        max_token_decimals: u8,
        s_value_feed_pair_index_of_dest_native_to_usdt: u32,
        authorized_bridge: vector<u8>,
    }

    struct ChainConfigSetEvent has drop, store {
        is_inbound_active: bool,
        is_outbound_active: bool,
        max_token_decimals: u8,
        s_value_feed_pair_index_of_dest_native_to_usdt: u32,
        chain_id: u64,
        authorized_bridge: vector<u8>,
    }

    struct ExecutionEvent has drop, store {
        log_index: u64,
        message_id: vector<u8>,
        extracted_log_hash: vector<u8>,
    }

    struct ExtractedMessageDataEvent has drop, store {
        verification_strategy_type: u8,
        safety_level: u8,
        amount: u64,
        bridge_service_fee: u64,
        relayer_reward: u64,
        dest_chain_id: u8,
        dest_block_height: u64,
        dest_timestamp: u64,
        dest_token_addr: address,
        source_chain_id: u64,
        message_id: vector<u8>,
        source_token_bridge_addr: vector<u8>,
        sender_addr: vector<u8>,
        source_token_addr: vector<u8>,
        payload: vector<u8>,
        recipient_addr: vector<u8>,
    }

    struct InboundReleaseInfo has copy, drop, store {
        is_registered: bool,
        fa_address: address,
    }

    struct InboundReleaseInfoSetEvent has drop, store {
        is_registered: bool,
        fa_address: address,
        source_token_address: vector<u8>,
    }

    struct MinterCapClaimedEvent has drop, store {
        admin_addr: address,
        origin_chain_id: u64,
        origin_token_addr: vector<u8>,
        wrapped_token_addr: address,
        claimer_addr: address,
    }

    struct NoType {
        dummy_field: bool,
    }

    struct OutboundTokenInfo has copy, drop, store {
        is_registered: bool,
        is_fixed_fee: bool,
        unwrappable: bool,
        token_decimals: u8,
        s_value_feed_pair_index_of_bridge_asset_to_usdt: u32,
        origin_chain_id: u64,
        fixed_service_fee: u64,
        fixed_relayer_reward: u64,
        decimal_rate: u64,
        destination_token_address: vector<u8>,
    }

    struct OutboundTokenInfoSetEvent has drop, store {
        is_registered: bool,
        is_fixed_fee: bool,
        unwrappable: bool,
        token_address: address,
        token_decimals: u8,
        s_value_feed_pair_index_of_bridge_asset_to_usdt: u32,
        origin_chain_id: u64,
        fixed_service_fee: u64,
        fixed_relayer_reward: u64,
        decimal_rate: u64,
        chain_id: u64,
        destination_token_address: vector<u8>,
    }

    struct SafetyLevelUpdatedEvent has drop, store {
        new_safety_level: u8,
    }

    struct SourceBridgeInfo has copy, drop, store {
        bridge_address: vector<u8>,
        chain_id: u64,
    }

    struct SourceTokenBridgeInfo has store {
        chain_id: u64,
        bridge_addr: vector<u8>,
    }

    struct SourceTokenBridgeRegisterEvent has drop, store {
        source_chain_id: u64,
        source_token_bridge_addr: vector<u8>,
    }

    struct SourceTokenBridgeUnRegisterEvent has drop, store {
        source_chain_id: u64,
        source_token_bridge_addr: vector<u8>,
    }

    struct TokenBridgePauseEvent has drop, store {
        is_paused: bool,
    }

    struct TokenBridgeRegistry has key {
        chain_configs: supra_framework::smart_table::SmartTable<u64, dfmm_framework::token_bridge_service::ChainConfig>,
        outbound_tokens: supra_framework::smart_table::SmartTable<dfmm_framework::token_bridge_service::TokenKey, dfmm_framework::token_bridge_service::OutboundTokenInfo>,
        inbound_release_tokens: supra_framework::smart_table::SmartTable<vector<u8>, dfmm_framework::token_bridge_service::InboundReleaseInfo>,
    }

    struct TokenBridgeState has key {
        safety_level: u8,
        verification_strategy_type: u8,
        is_paused: bool,
        admin_addr: address,
        bridge_signer_capability: supra_framework::account::SignerCapability,
        source_bridge_info: dfmm_framework::token_bridge_service::SourceTokenBridgeInfo,
        processed_event_hashes: supra_framework::smart_table::SmartTable<vector<u8>, bool>,
    }

    struct TokenKey has copy, drop, store {
        chain_id: u64,
        token_address: address,
    }

    struct TokenLockEvent has drop, store {
        amount_locked: u64,
        token_address: address,
        lock_address: address,
    }

    struct VerificationInfo has copy, drop, store {
        verification_strategy_type: u8,
        safety_level: u8,
    }

    struct VerificationStrategyUpdatedEvent has drop, store {
        verification_strategy_type: u8,
    }

    struct WithdrawCollectedFeeEvent has drop, store {
        deposit_account: address,
        amount: u64,
        wrapped_token_addr: address,
    }

    struct WrappedTokenLimit has copy, drop, store {
        min: u64,
        max: u64,
    }

    struct WrappedTokenLimitRegistry has key {
        limits: supra_framework::smart_table::SmartTable<dfmm_framework::token_bridge_service::TokenKey, dfmm_framework::token_bridge_service::WrappedTokenLimit>,
    }

    struct WrappedTokenLimitSetEvent has drop, store {
        token_address: address,
        chain_id: u64,
        min: u64,
        max: u64,
    }

    #[view]
    public fun balance_view(
        arg0: vector<u8>,
        arg1: u64,
        arg2: address
    ): u64 {
        abort 0
    }

    public entry fun claim_minter_capability(
        arg0: &signer,
        arg1: u64,
        arg2: vector<u8>
    ) {
        abort 0
    }

    public entry fun execute_finality(
        arg0: &signer,
        arg1: u64,
        arg2: u64,
        arg3: vector<u8>,
        arg4: vector<u8>,
        arg5: vector<u8>,
        arg6: u64,
        arg7: u64,
        arg8: vector<u8>,
        arg9: vector<u8>,
        arg10: vector<u8>,
        arg11: vector<vector<u8>>,
        arg12: vector<bool>,
        arg13: vector<u8>,
        arg14: u64,
        arg15: bool,
        arg16: u64,
        arg17: vector<vector<u8>>,
        arg18: vector<vector<u8>>,
        arg19: vector<u8>,
        arg20: vector<vector<u8>>,
        arg21: u64,
        arg22: u64,
        arg23: u64,
        arg24: vector<u8>,
        arg25: vector<u8>,
        arg26: vector<u8>,
        arg27: u64,
        arg28: vector<vector<u8>>,
        arg29: u64,
        arg30: vector<vector<u8>>,
        arg31: vector<u8>,
        arg32: vector<u8>,
        arg33: u64,
        arg34: vector<u8>,
        arg35: u64,
        arg36: vector<u8>,
        arg37: vector<u8>,
        arg38: u64
    ) {
        abort 0
    }

    public entry fun execute_optimistic_or_safe(
        arg0: &signer,
        arg1: u64,
        arg2: u64,
        arg3: vector<u8>,
        arg4: vector<u8>,
        arg5: vector<u8>,
        arg6: vector<bool>,
        arg7: vector<u8>,
        arg8: u64,
        arg9: bool,
        arg10: u64,
        arg11: vector<vector<u8>>,
        arg12: vector<vector<u8>>,
        arg13: vector<u8>,
        arg14: vector<vector<u8>>,
        arg15: u64,
        arg16: u64,
        arg17: u64,
        arg18: vector<u8>,
        arg19: vector<u8>,
        arg20: vector<u8>,
        arg21: u64,
        arg22: vector<vector<u8>>,
        arg23: u64,
        arg24: vector<vector<u8>>,
        arg25: vector<u8>,
        arg26: vector<u8>,
        arg27: u64,
        arg28: vector<u8>,
        arg29: u64,
        arg30: vector<u8>,
        arg31: vector<u8>,
        arg32: u64
    ) {
        abort 0
    }

    #[view]
    public fun generate_token_bridge_address(): address {
        abort 0
    }

    #[view]
    public fun get_admin_address(): address {
        abort 0
    }

    #[view]
    public fun get_chain_config(
        arg0: u64
    ): dfmm_framework::token_bridge_service::ChainConfig {
        abort 0
    }

    #[view]
    public fun get_fee_for_amount(
        arg0: u64,
        arg1: u64,
        arg2: address
    ): (u64, u64, u64, u64) {
        abort 0
    }

    #[view]
    public fun get_inbound_release_token_info(
        arg0: vector<u8>
    ): (bool, address) {
        abort 0
    }

    #[view]
    public fun get_outbound_token_info(
        arg0: address,
        arg1: u64
    ): (bool, u64, bool, u32, u8, u64, u64, u64, vector<u8>, bool) {
        abort 0
    }

    #[view]
    public fun get_source_token_bridge_info(): dfmm_framework::token_bridge_service::SourceBridgeInfo {
        abort 0
    }

    #[view]
    public fun get_total_collected_fees(
        arg0: vector<u8>,
        arg1: u64
    ): u64 {
        abort 0
    }

    #[view]
    public fun get_total_collected_fees_v2(
        arg0: address
    ): u64 {
        abort 0
    }

    #[view]
    public fun get_verification_method_and_safety_level(): dfmm_framework::token_bridge_service::VerificationInfo {
        abort 0
    }

    #[view]
    public fun get_wrapped_token_limit(
        arg0: address,
        arg1: u64
    ): dfmm_framework::token_bridge_service::WrappedTokenLimit {
        abort 0
    }

    #[view]
    public fun get_wrapped_token_metadata_and_address(
        arg0: u64,
        arg1: vector<u8>
    ): (supra_framework::object::Object<supra_framework::fungible_asset::Metadata>, address, vector<u8>) {
        abort 0
    }

    #[view]
    public fun has_executed_event_hash(
        arg0: vector<u8>
    ): bool {
        abort 0
    }

    public entry fun init_bridge_registry(
        arg0: &signer
    ) {
        abort 0
    }

    public entry fun init_wrapped_token_limit_registry(
        arg0: &signer
    ) {
        abort 0
    }

    #[view]
    public fun is_token_bridge_paused(): bool {
        abort 0
    }

    public entry fun register_or_update_chain_config(
        arg0: &signer,
        arg1: u64,
        arg2: vector<u8>,
        arg3: u8,
        arg4: u32,
        arg5: bool,
        arg6: bool
    ) {
        abort 0
    }

    public entry fun register_or_update_inbound_release_token(
        arg0: &signer,
        arg1: vector<u8>,
        arg2: bool,
        arg3: address
    ) {
        abort 0
    }

    public entry fun register_or_update_outbound_token(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: bool,
        arg4: u64,
        arg5: bool,
        arg6: u64,
        arg7: u64,
        arg8: u32,
        arg9: vector<u8>,
        arg10: bool
    ) {
        abort 0
    }

    public entry fun register_source_token_bridge(
        arg0: &signer,
        arg1: vector<u8>,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun send_tokens<T0>(
        arg0: &signer,
        arg1: u64,
        arg2: address,
        arg3: bool,
        arg4: u64,
        arg5: vector<u8>,
        arg6: vector<u8>
    ) {
        abort 0
    }

    public entry fun set_token_bridge_pause_state(
        arg0: &signer,
        arg1: bool
    ) {
        abort 0
    }

    public entry fun set_wrapped_token_limit(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: u64,
        arg4: u64
    ) {
        abort 0
    }

    public entry fun unregister_source_token_bridge(
        arg0: &signer
    ) {
        abort 0
    }

    public entry fun update_verification_strategy_type(
        arg0: &signer,
        arg1: u8,
        arg2: u8
    ) {
        abort 0
    }

    public entry fun withdraw_collected_fee(
        arg0: &signer,
        arg1: vector<u8>,
        arg2: u64,
        arg3: u64
    ) {
        abort 0
    }

    public entry fun withdraw_collected_fee_v2(
        arg0: &signer,
        arg1: address,
        arg2: u64
    ) {
        abort 0
    }

}
