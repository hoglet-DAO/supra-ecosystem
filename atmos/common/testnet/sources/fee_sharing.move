/// Interface extracted from Supra testnet ABI for `0x1dea3f2de13090f2c46a22bedb9cc06f5c2487b583039851ffe8012b0fff246c::fee_sharing`.
/// Signatures only; all function bodies abort.
module atmos::fee_sharing {

    struct IntegratorConfig has copy, drop, store {
        integrator_share: u64,
        platform_share: u64,
        active: bool,
        last_updated: u64,
    }

    struct RefereeContribution has store {
        referee: address,
        coin_contributions: supra_framework::smart_table::SmartTable<std::string::String, u256>,
        last_contribution_time: u64,
    }

    struct ReferralCodeRegistrationEvent has drop, store {
        user: address,
        referral_code: std::string::String,
        timestamp: u64,
    }

    struct ReferralConfig has copy, drop, store {
        referrer_share: u64,
        platform_share: u64,
        referee_discount: u64,
        active: bool,
        last_updated: u64,
    }

    struct ReferralIntegratorState has store, key {
        integrators: supra_framework::smart_table::SmartTable<address, atmos::fee_sharing::IntegratorConfig>,
        global_referral_config: atmos::fee_sharing::ReferralConfig,
        referrer_configs: supra_framework::smart_table::SmartTable<address, atmos::fee_sharing::ReferralConfig>,
        referral_relationships: supra_framework::smart_table::SmartTable<address, atmos::fee_sharing::ReferralRelationships>,
        referral_code_to_address: supra_framework::smart_table::SmartTable<std::string::String, address>,
        address_to_referral_code: supra_framework::smart_table::SmartTable<address, std::string::String>,
        referrer_contributions: supra_framework::smart_table::SmartTable<address, supra_framework::smart_table::SmartTable<address, atmos::fee_sharing::RefereeContribution>>,
        source_configs: supra_framework::smart_table::SmartTable<u8, atmos::fee_sharing::SourceConfig>,
    }

    struct ReferralRelationships has store, key {
        referrer: address,
        referrals: supra_framework::smart_vector::SmartVector<address>,
        referred_at: u64,
        referral_count: u64,
        referral_code_used: std::string::String,
    }

    struct SourceConfig has copy, drop, store {
        is_integrator_active: bool,
        is_referral_active: bool,
        last_updated: u64,
    }

    struct UserFeeDiscountConfig has store, key {
        rebate_percentage: u64,
        expires_at: u64,
        activated_at: u64,
    }

    public entry fun add_integrator(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: u64
    ) {
        abort 0
    }

    public fun add_or_update_fee_discount_config(
        arg0: &signer,
        arg1: &signer,
        arg2: u64,
        arg3: u64,
        arg4: u64
    ) {
        abort 0
    }

    public entry fun add_or_update_source_config(
        arg0: &signer,
        arg1: u8,
        arg2: bool,
        arg3: bool
    ) {
        abort 0
    }

    #[view]
    public fun get_address_from_code(
        arg0: std::string::String
    ): address {
        abort 0
    }

    #[view]
    public fun get_code_from_address(
        arg0: address
    ): std::string::String {
        abort 0
    }

    #[view]
    public fun get_current_fee_discount(
        arg0: address
    ): u64 {
        abort 0
    }

    public fun get_integrator_config(
        arg0: address
    ): (u64, u64, bool) {
        abort 0
    }

    #[view]
    public fun get_integrator_config_view(
        arg0: address
    ): (u64, u64, bool, u64) {
        abort 0
    }

    #[view]
    public fun get_referee_contribution(
        arg0: address,
        arg1: address,
        arg2: std::string::String
    ): u256 {
        abort 0
    }

    #[view]
    public fun get_referral_config(
        arg0: address
    ): (u64, u64, u64, bool) {
        abort 0
    }

    #[view]
    public fun get_referral_stats(
        arg0: address
    ): (address, u64, u64, std::string::String) {
        abort 0
    }

    #[view]
    public fun get_referrals(
        arg0: address
    ): vector<address> {
        abort 0
    }

    #[view]
    public fun get_referrals_paged(
        arg0: address,
        arg1: u64,
        arg2: u64
    ): (vector<address>, u64, bool) {
        abort 0
    }

    public fun get_referrer(
        arg0: address
    ): address {
        abort 0
    }

    #[view]
    public fun get_referrer_config_view(
        arg0: address
    ): (u64, u64, u64, bool, u64) {
        abort 0
    }

    #[view]
    public fun get_source_id_aggregator(): u8 {
        abort 0
    }

    #[view]
    public fun get_source_id_dex(): u8 {
        abort 0
    }

    #[view]
    public fun get_source_id_profile(): u8 {
        abort 0
    }

    #[view]
    public fun get_source_id_pump(): u8 {
        abort 0
    }

    public fun is_integrator_active(
        arg0: address,
        arg1: u8
    ): bool {
        abort 0
    }

    public fun is_referral_active(
        arg0: u8
    ): bool {
        abort 0
    }

    entry fun register_custom_referral_code(
        arg0: &signer,
        arg1: address,
        arg2: std::string::String
    ) {
        abort 0
    }

    public entry fun register_referral(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun register_referral_by_code(
        arg0: &signer,
        arg1: std::string::String
    ) {
        abort 0
    }

    public entry fun register_referral_code_entry(
        arg0: &signer
    ) {
        abort 0
    }

    public entry fun set_global_referral_config(
        arg0: &signer,
        arg1: u64,
        arg2: u64,
        arg3: u64,
        arg4: bool
    ) {
        abort 0
    }

    public entry fun set_referrer_config(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: u64,
        arg4: u64,
        arg5: bool
    ) {
        abort 0
    }

    public fun source_exists(
        arg0: u8
    ): bool {
        abort 0
    }

    public entry fun update_integrator(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: u64,
        arg4: bool
    ) {
        abort 0
    }

    public(friend) fun update_referee_contribution(
        arg0: address,
        arg1: address,
        arg2: u64,
        arg3: std::string::String
    ) {
        abort 0
    }

}
