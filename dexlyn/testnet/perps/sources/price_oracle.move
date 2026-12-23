/// Interface extracted from Supra testnet ABI for `0x7d9ce413dfde11c1cd75aa46f1b79864f0717dc0b99de086359b51e922fbf03d::price_oracle`.
/// Signatures only; all function bodies abort.
module dexlyn::price_oracle {

    struct AptVault has key {
        coin_store: supra_framework::coin::Coin<supra_framework::supra_coin::SupraCoin>,
    }

    struct CapabilityProvider has copy, drop, store {
        dummy_field: bool,
    }

    struct DataRecord<phantom T0> has drop, key {
        value: u64,
        updated_at: u64,
        proof_bytes: vector<u8>,
    }

    struct PriceOracleConfig<phantom T0> has drop, key {
        max_price_update_delay: u64,
        spread_basis_points_if_update_delay: u64,
        max_deviation_basis_points: u64,
        switchboard_oracle_address: address,
        is_spread_enabled: bool,
        update_supra_enabled: bool,
        supra_price_identifier: u32,
        allowed_update: vector<address>,
    }

    struct UpdateCapability has drop, key {
        dummy_field: bool,
    }

    struct UpdateCapabilityCandidate has drop, key {
        candidates: vector<address>,
    }

    public fun claim_allowed_update(
        arg0: &signer
    ) {
        abort 0
    }

    public fun deposit_apt(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public fun generate_capability_provider(
        arg0: &signer
    ): dexlyn::price_oracle::CapabilityProvider {
        abort 0
    }

    public fun initialize_module(
        arg0: &signer
    ) {
        abort 0
    }

    public fun read<T0>(
        arg0: bool
    ): u64 {
        abort 0
    }

    public fun register_allowed_update<T0>(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public fun register_allowed_update_v2(
        arg0: &signer,
        arg1: address,
        arg2: &dexlyn::price_oracle::CapabilityProvider
    ) {
        abort 0
    }

    public fun register_oracle<T0>(
        arg0: &signer
    ) {
        abort 0
    }

    public fun remove_allowed_update<T0>(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public fun set_is_spread_enabled<T0>(
        arg0: &signer,
        arg1: bool
    ) {
        abort 0
    }

    public fun set_max_deviation_basis_points<T0>(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public fun set_max_price_update_delay<T0>(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public fun set_spread_basis_points_if_update_delay<T0>(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public fun set_supra_price_identifier<T0>(
        arg0: &signer,
        arg1: u32
    ) {
        abort 0
    }

    public fun set_switchboard_oracle_address<T0>(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public fun set_update_supra_enabled<T0>(
        arg0: &signer,
        arg1: bool
    ) {
        abort 0
    }

    public fun update<T0>(
        arg0: &signer,
        arg1: u64,
        arg2: vector<u8>
    ) {
        abort 0
    }

    public fun update_unrestricted<T0>(
        arg0: &signer,
        arg1: u64,
        arg2: vector<u8>
    ) {
        abort 0
    }

}
