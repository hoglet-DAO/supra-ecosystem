/// Interface extracted from Supra testnet ABI for `0x4496a672452b0bf5eff5e1616ebfaf7695e14b02a12ed211dd4f28ac38a5d54c::clmm_router`.
/// Signatures only; all function bodies abort.
module dexlyn_swap::clmm_router {

    public entry fun accept_partner_receiver(
        arg0: &signer,
        arg1: std::string::String
    ) {
        abort 0
    }

    public entry fun accept_protocol_authority(
        arg0: &signer
    ) {
        abort 0
    }

    public entry fun accept_rewarder_authority(
        arg0: &signer,
        arg1: address,
        arg2: u8
    ) {
        abort 0
    }

    public entry fun add_fee_tier(
        arg0: &signer,
        arg1: u64,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun add_liquidity(
        arg0: &signer,
        arg1: address,
        arg2: u128,
        arg3: u64,
        arg4: u64,
        arg5: u64,
        arg6: u64,
        arg7: bool,
        arg8: u64
    ) {
        abort 0
    }

    public entry fun add_liquidity_coin_asset<T0>(
        arg0: &signer,
        arg1: address,
        arg2: u128,
        arg3: u64,
        arg4: u64,
        arg5: u64,
        arg6: u64,
        arg7: bool,
        arg8: u64
    ) {
        abort 0
    }

    public entry fun add_liquidity_coin_coin<T0, T1>(
        arg0: &signer,
        arg1: address,
        arg2: u128,
        arg3: u64,
        arg4: u64,
        arg5: u64,
        arg6: u64,
        arg7: bool,
        arg8: u64
    ) {
        abort 0
    }

    public entry fun add_liquidity_fix_value(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: u64,
        arg4: bool,
        arg5: u64,
        arg6: u64,
        arg7: bool,
        arg8: u64
    ) {
        abort 0
    }

    public entry fun add_liquidity_fix_value_coin_asset<T0>(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: u64,
        arg4: bool,
        arg5: u64,
        arg6: u64,
        arg7: bool,
        arg8: u64
    ) {
        abort 0
    }

    public entry fun add_liquidity_fix_value_coin_coin<T0, T1>(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: u64,
        arg4: bool,
        arg5: u64,
        arg6: u64,
        arg7: bool,
        arg8: u64
    ) {
        abort 0
    }

    public entry fun add_role(
        arg0: &signer,
        arg1: address,
        arg2: u8
    ) {
        abort 0
    }

    public entry fun claim_ref_fee(
        arg0: &signer,
        arg1: std::string::String,
        arg2: address
    ) {
        abort 0
    }

    public entry fun close_position(
        arg0: &signer,
        arg1: address,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun collect_fee(
        arg0: &signer,
        arg1: address,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun collect_protocol_fee(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun collect_rewarder(
        arg0: &signer,
        arg1: address,
        arg2: u8,
        arg3: u64,
        arg4: address
    ) {
        abort 0
    }

    public entry fun create_partner(
        arg0: &signer,
        arg1: std::string::String,
        arg2: u64,
        arg3: address,
        arg4: u64,
        arg5: u64
    ) {
        abort 0
    }

    public entry fun create_pool(
        arg0: &signer,
        arg1: u64,
        arg2: u128,
        arg3: std::string::String,
        arg4: address,
        arg5: address
    ) {
        abort 0
    }

    public entry fun create_pool_coin_asset<T0>(
        arg0: &signer,
        arg1: u64,
        arg2: u128,
        arg3: std::string::String,
        arg4: address
    ) {
        abort 0
    }

    public entry fun create_pool_coin_coin<T0, T1>(
        arg0: &signer,
        arg1: u64,
        arg2: u128,
        arg3: std::string::String
    ) {
        abort 0
    }

    public entry fun delete_fee_tier(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun init_clmm_acl(
        arg0: &signer
    ) {
        abort 0
    }

    public entry fun initialize_rewarder(
        arg0: &signer,
        arg1: address,
        arg2: address,
        arg3: u64,
        arg4: address
    ) {
        abort 0
    }

    public entry fun pause(
        arg0: &signer
    ) {
        abort 0
    }

    public entry fun pause_pool(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun remove_liquidity(
        arg0: &signer,
        arg1: address,
        arg2: u128,
        arg3: u64,
        arg4: u64,
        arg5: u64,
        arg6: bool
    ) {
        abort 0
    }

    public entry fun remove_role(
        arg0: &signer,
        arg1: address,
        arg2: u8
    ) {
        abort 0
    }

    public entry fun swap(
        arg0: &signer,
        arg1: address,
        arg2: bool,
        arg3: bool,
        arg4: u64,
        arg5: u64,
        arg6: u128,
        arg7: std::string::String
    ) {
        abort 0
    }

    public entry fun swap_coin<T0>(
        arg0: &signer,
        arg1: address,
        arg2: bool,
        arg3: bool,
        arg4: u64,
        arg5: u64,
        arg6: u128,
        arg7: std::string::String
    ) {
        abort 0
    }

    public entry fun transfer_partner_receiver(
        arg0: &signer,
        arg1: std::string::String,
        arg2: address
    ) {
        abort 0
    }

    public entry fun transfer_protocol_authority(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun transfer_rewarder_authority(
        arg0: &signer,
        arg1: address,
        arg2: u8,
        arg3: address
    ) {
        abort 0
    }

    public entry fun unpause(
        arg0: &signer
    ) {
        abort 0
    }

    public entry fun unpause_pool(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun update_fee_rate(
        arg0: &signer,
        arg1: address,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun update_fee_tier(
        arg0: &signer,
        arg1: u64,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun update_partner_fee_rate(
        arg0: &signer,
        arg1: std::string::String,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun update_partner_time(
        arg0: &signer,
        arg1: std::string::String,
        arg2: u64,
        arg3: u64
    ) {
        abort 0
    }

    public entry fun update_pool_create_authority(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun update_pool_uri(
        arg0: &signer,
        arg1: address,
        arg2: std::string::String
    ) {
        abort 0
    }

    public entry fun update_protocol_fee_claim_authority(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun update_protocol_fee_rate(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun update_rewarder_emission(
        arg0: &signer,
        arg1: address,
        arg2: u8,
        arg3: u128,
        arg4: address
    ) {
        abort 0
    }

}
