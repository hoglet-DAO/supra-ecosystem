/// Interface extracted from Supra mainnet ABI for `0x83e22cb3508f9fc8b7788be66a363b70b801764081565046c68ed92139b05f87::gateway`.
/// Signatures only (not original source); all function bodies abort.
module deri::gateway {

    struct AddBToken has drop, store {
        b_token: address,
        vault: address,
        oracle_id: supra_framework::string::String,
        collateral_factor: u256,
    }

    struct BTokenState has copy, drop, store {
        vault: address,
        oracle_id: supra_framework::string::String,
        collateral_factor: u256,
    }

    struct DTokenState has copy, drop, store {
        request_id: u256,
        b_token: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        b0_amount: deri::i256::I256,
        last_cumulative_pnl_on_engine: deri::i256::I256,
        liquidity: u256,
        cumulative_time: u256,
        last_cumulative_time_per_liquidity: u256,
        single_position: bool,
        last_request_i_chain_execution_fee: u256,
        cumulative_unused_i_chain_execution_fee: u256,
        current_operate_token: address,
    }

    struct Data has copy, drop, store {
        account: address,
        d_token_id: u256,
        b_token: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        cumulative_pnl_on_gateway: deri::i256::I256,
        vault: address,
        b0_amount: deri::i256::I256,
        last_cumulative_pnl_on_engine: deri::i256::I256,
        collateral_factor: u256,
        b_price: u256,
    }

    struct DelBToken has drop, store {
        b_token: address,
    }

    struct ExecutionFee has copy, drop, store {
        request_add_liquidity: u256,
        request_remove_liquidity: u256,
        request_remove_margin: u256,
        request_trade: u256,
        request_trade_and_remove_margin: u256,
    }

    struct FinishAddLiquidity has drop, store {
        request_id: u256,
        l_token_id: u256,
        liquidity: u256,
        total_liquidity: u256,
    }

    struct FinishAddMargin has drop, store {
        request_id: u256,
        p_token_id: u256,
        b_token: address,
        b_amount: u256,
    }

    struct FinishCollectProtocolFee has drop, store {
        amount: u256,
    }

    struct FinishLiquidate has drop, store {
        request_id: u256,
        p_token_id: u256,
        lp_pnl: supra_framework::string::String,
    }

    struct FinishRemoveLiquidity has drop, store {
        request_id: u256,
        l_token_id: u256,
        liquidity: u256,
        total_liquidity: u256,
        b_token: address,
        b_amount: u256,
    }

    struct FinishRemoveMargin has drop, store {
        request_id: u256,
        p_token_id: u256,
        b_token: address,
        b_amount: u256,
    }

    struct GatewayParam has key {
        vault0: address,
        token_b0: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        d_chain_event_signer: vector<u8>,
        b0_reserve_ratio: u256,
        liquidation_reward_cut_ratio: deri::i256::I256,
        min_liquidation_reward: deri::i256::I256,
        max_liquidation_reward: deri::i256::I256,
        protocol_fee_manager: address,
        liq_claim: address,
        gateway_stores: supra_framework::smart_table::SmartTable<supra_framework::object::Object<supra_framework::fungible_asset::Metadata>, deri::gateway::GatewayStore>,
    }

    struct GatewayState has copy, drop, store {
        cumulative_pnl_on_gateway: deri::i256::I256,
        liquidity_time: u256,
        total_liquidity: u256,
        cumulative_time_per_liquidity: deri::i256::I256,
        gateway_request_id: u256,
        d_chain_execution_fee_per_request: u256,
        total_i_chain_execution_fee: u256,
        cumulative_collected_protocol_fee: u256,
    }

    struct GatewayStorage has key {
        gateway_state: deri::gateway::GatewayState,
        b_token_states: supra_framework::smart_table::SmartTable<address, deri::gateway::BTokenState>,
        d_token_states: supra_framework::smart_table::SmartTable<u256, deri::gateway::DTokenState>,
        execution_fees: deri::gateway::ExecutionFee,
    }

    struct GatewayStore has drop, store {
        store: supra_framework::object::Object<supra_framework::fungible_asset::FungibleStore>,
        store_extend_ref: supra_framework::object::ExtendRef,
    }

    struct RequestLiquidate has drop, store {
        request_id: u256,
        p_token_id: u256,
        real_money_margin: u256,
        last_cumulative_pnl_on_engine: supra_framework::string::String,
        cumulative_pnl_on_gateway: supra_framework::string::String,
    }

    struct RequestRemoveMargin has drop, store {
        request_id: u256,
        p_token_id: u256,
        real_money_margin: u256,
        last_cumulative_pnl_on_engine: supra_framework::string::String,
        cumulative_pnl_on_gateway: supra_framework::string::String,
        b_amount: u256,
    }

    struct RequestTrade has drop, store {
        request_id: u256,
        p_token_id: u256,
        real_money_margin: u256,
        last_cumulative_pnl_on_engine: supra_framework::string::String,
        cumulative_pnl_on_gateway: supra_framework::string::String,
        symbol_id: vector<u8>,
        trade_params: vector<supra_framework::string::String>,
    }

    struct RequestTradeAndRemoveMargin has drop, store {
        request_id: u256,
        p_token_id: u256,
        real_money_margin: u256,
        last_cumulative_pnl_on_engine: supra_framework::string::String,
        cumulative_pnl_on_gateway: supra_framework::string::String,
        b_amount: u256,
        symbol_id: vector<u8>,
        trade_params: vector<supra_framework::string::String>,
    }

    struct RequestUpdateLiquidity has drop, store {
        request_id: u256,
        l_token_id: u256,
        liquidity: u256,
        last_cumulative_pnl_on_engine: supra_framework::string::String,
        cumulative_pnl_on_gateway: supra_framework::string::String,
        remove_b_amount: u256,
    }

    struct SetExecutionFee has drop, store {
        request_add_liquidity: u256,
        request_remove_liquidity: u256,
        request_remove_margin: u256,
        request_trade: u256,
        request_trade_and_remove_margin: u256,
    }

    struct UpdateBToken has drop, store {
        b_token: address,
    }

    public entry fun add_b_token(
        arg0: &signer,
        arg1: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg2: address,
        arg3: supra_framework::string::String,
        arg4: u256
    ) {
        abort 0
    }

    public entry fun add_b_token_coin<T0>(
        arg0: &signer,
        arg1: address,
        arg2: supra_framework::string::String,
        arg3: u256
    ) {
        abort 0
    }

    public entry fun claim_d_chain_execution_fee(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun claim_reward_liquidate(
        arg0: &signer,
        arg1: vector<u8>,
        arg2: vector<u8>
    ) {
        abort 0
    }

    public entry fun claim_reward_liquidate_coin<T0>(
        arg0: &signer,
        arg1: vector<u8>,
        arg2: vector<u8>
    ) {
        abort 0
    }

    public entry fun claim_unused_i_chain_execution_fee(
        arg0: u256,
        arg1: bool
    ) {
        abort 0
    }

    public entry fun create_vault(
        arg0: &signer,
        arg1: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>
    ) {
        abort 0
    }

    public entry fun create_vault_coin<T0>(
        arg0: &signer
    ) {
        abort 0
    }

    public entry fun del_b_token(
        arg0: &signer,
        arg1: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>
    ) {
        abort 0
    }

    public entry fun del_b_token_coin<T0>(
        arg0: &signer
    ) {
        abort 0
    }

    public fun eth_signed_message_hash(
        arg0: vector<u8>
    ): vector<u8> {
        abort 0
    }

    public fun extract_event_data(
        arg0: vector<u8>,
        arg1: u64
    ): vector<u8> {
        abort 0
    }

    public entry fun finish_collect_protocol_fee(
        arg0: &signer,
        arg1: vector<u8>,
        arg2: vector<u8>
    ) {
        abort 0
    }

    public entry fun finish_collect_protocol_fee_coin<T0>(
        arg0: &signer,
        arg1: vector<u8>,
        arg2: vector<u8>
    ) {
        abort 0
    }

    public entry fun finish_liquidate(
        arg0: &signer,
        arg1: vector<u8>,
        arg2: vector<u8>
    ) {
        abort 0
    }

    public entry fun finish_remove_margin(
        arg0: &signer,
        arg1: vector<u8>,
        arg2: vector<u8>
    ) {
        abort 0
    }

    public entry fun finish_remove_margin_coin<T0>(
        arg0: &signer,
        arg1: vector<u8>,
        arg2: vector<u8>
    ) {
        abort 0
    }

    public entry fun finish_update_liquidity(
        arg0: &signer,
        arg1: vector<u8>,
        arg2: vector<u8>
    ) {
        abort 0
    }

    public entry fun finish_update_liquidity_coin<T0>(
        arg0: &signer,
        arg1: vector<u8>,
        arg2: vector<u8>
    ) {
        abort 0
    }

    public entry fun fix_liquidation_reward_error_20250425(
        arg0: &signer
    ) {
        abort 0
    }

    #[view]
    public fun get_b_token_state(
        arg0: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>
    ): (address, supra_framework::string::String, u256) {
        abort 0
    }

    #[view]
    public fun get_cumulative_time(
        arg0: u256
    ): (u256, u256) {
        abort 0
    }

    #[view]
    public fun get_event_signer_address(
        arg0: vector<u8>,
        arg1: vector<u8>
    ): vector<u8> {
        abort 0
    }

    #[view]
    public fun get_execution_fee(
    ): vector<u256> {
        abort 0
    }

    #[view]
    public fun get_gateway_param(
    ): (address, supra_framework::object::Object<supra_framework::fungible_asset::Metadata>, vector<u8>, u256, supra_framework::string::String, supra_framework::string::String, supra_framework::string::String, address, address) {
        abort 0
    }

    #[view]
    public fun get_gateway_state(
    ): (supra_framework::string::String, u256, u256, supra_framework::string::String, u256, u256, u256, u256) {
        abort 0
    }

    #[view]
    public fun get_lp_state(
        arg0: u256
    ): (u256, supra_framework::object::Object<supra_framework::fungible_asset::Metadata>, u256, supra_framework::string::String, supra_framework::string::String, u256, u256, u256, u256, u256) {
        abort 0
    }

    #[view]
    public fun get_td_state(
        arg0: u256
    ): (u256, supra_framework::object::Object<supra_framework::fungible_asset::Metadata>, u256, supra_framework::string::String, supra_framework::string::String, bool, u256, u256) {
        abort 0
    }

    public entry fun initialize_with_coin<T0>(
        arg0: &signer
    ) {
        abort 0
    }

    public entry fun initialize_with_fa(
        arg0: &signer,
        arg1: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>
    ) {
        abort 0
    }

    public entry fun redeem_IOU(
        arg0: &signer,
        arg1: u256
    ) {
        abort 0
    }

    public entry fun request_add_liquidity(
        arg0: &signer,
        arg1: u256,
        arg2: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg3: u256
    ) {
        abort 0
    }

    public entry fun request_add_liquidity_coin<T0>(
        arg0: &signer,
        arg1: u256,
        arg2: u256
    ) {
        abort 0
    }

    public entry fun request_add_margin(
        arg0: &signer,
        arg1: u256,
        arg2: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg3: u256,
        arg4: bool
    ) {
        abort 0
    }

    public entry fun request_add_margin_and_trade(
        arg0: &signer,
        arg1: u256,
        arg2: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg3: u256,
        arg4: vector<u8>,
        arg5: vector<u256>,
        arg6: bool
    ) {
        abort 0
    }

    public entry fun request_add_margin_and_trade_coin<T0>(
        arg0: &signer,
        arg1: u256,
        arg2: u256,
        arg3: vector<u8>,
        arg4: vector<u256>,
        arg5: bool
    ) {
        abort 0
    }

    public entry fun request_add_margin_b0(
        arg0: &signer,
        arg1: u256,
        arg2: u256
    ) {
        abort 0
    }

    public entry fun request_add_margin_b0_coin<T0>(
        arg0: &signer,
        arg1: u256,
        arg2: u256
    ) {
        abort 0
    }

    public entry fun request_add_margin_coin<T0>(
        arg0: &signer,
        arg1: u256,
        arg2: u256,
        arg3: bool
    ) {
        abort 0
    }

    public entry fun request_liquidate(
        arg0: &signer,
        arg1: u256
    ) {
        abort 0
    }

    public entry fun request_remove_liquidity(
        arg0: &signer,
        arg1: u256,
        arg2: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg3: u256
    ) {
        abort 0
    }

    public entry fun request_remove_liquidity_coin<T0>(
        arg0: &signer,
        arg1: u256,
        arg2: u256
    ) {
        abort 0
    }

    public entry fun request_remove_margin(
        arg0: &signer,
        arg1: u256,
        arg2: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg3: u256
    ) {
        abort 0
    }

    public entry fun request_remove_margin_coin<T0>(
        arg0: &signer,
        arg1: u256,
        arg2: u256
    ) {
        abort 0
    }

    public entry fun request_trade(
        arg0: &signer,
        arg1: u256,
        arg2: vector<u8>,
        arg3: vector<u256>
    ) {
        abort 0
    }

    public entry fun request_trade_and_remove_margin(
        arg0: &signer,
        arg1: u256,
        arg2: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg3: u256,
        arg4: vector<u8>,
        arg5: vector<u256>
    ) {
        abort 0
    }

    public entry fun request_trade_and_remove_margin_coin<T0>(
        arg0: &signer,
        arg1: u256,
        arg2: u256,
        arg3: vector<u8>,
        arg4: vector<u256>
    ) {
        abort 0
    }

    public entry fun set_b_token_parameter(
        arg0: &signer,
        arg1: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg2: address,
        arg3: supra_framework::string::String,
        arg4: u256
    ) {
        abort 0
    }

    public entry fun set_b_token_parameter_coin<T0>(
        arg0: &signer,
        arg1: address,
        arg2: supra_framework::string::String,
        arg3: u256
    ) {
        abort 0
    }

    public entry fun set_d_chain_event_signer(
        arg0: &signer,
        arg1: vector<u8>
    ) {
        abort 0
    }

    public entry fun set_d_chain_execution_fee_per_request(
        arg0: &signer,
        arg1: u256
    ) {
        abort 0
    }

    public entry fun set_execution_fee(
        arg0: &signer,
        arg1: u256,
        arg2: u256,
        arg3: u256,
        arg4: u256,
        arg5: u256
    ) {
        abort 0
    }

    public entry fun sweep_vaults<T0>(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public fun vector_to_u256(
        arg0: vector<u8>
    ): u256 {
        abort 0
    }
}
