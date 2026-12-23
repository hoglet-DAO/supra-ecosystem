/// Interface extracted from Supra mainnet ABI for `0x944f432f645bc38929c1995a71ac02366bd86af8c6f75ab378efc147d776c2f1::v2_1_config`.
/// Signatures only; all function bodies abort.
module supra_names::v2_1_config {

    struct Config has key {
        enabled: bool,
        admin_address: address,
        fund_destination_address: address,
        max_number_of_seconds_registered: u64,
        max_domain_length: u64,
        min_domain_length: u64,
        tokendata_description: supra_framework::string::String,
        tokendata_url_prefix: supra_framework::string::String,
        domain_price_length_3: u64,
        domain_price_length_4: u64,
        domain_price_length_5: u64,
        domain_price_length_6_and_above: u64,
        subdomain_price: u64,
        reregistration_grace_sec: u64,
    }

    #[view]
    public fun admin_address(): address {
        abort 0
    }

    public fun assert_signer_is_admin(
        arg0: &signer
    ) {
        abort 0
    }

    public entry fun change_token_data_prefix(
        arg0: &signer
    ) {
        abort 0
    }

    #[view]
    public fun domain_collection_name(): supra_framework::string::String {
        abort 0
    }

    #[view]
    public fun domain_price_for_length(
        arg0: u64
    ): u64 {
        abort 0
    }

    #[view]
    public fun fund_destination_address(): address {
        abort 0
    }

    public(friend) fun initialize_config(
        arg0: &signer,
        arg1: address,
        arg2: address
    ) {
        abort 0
    }

    #[view]
    public fun is_enabled(): bool {
        abort 0
    }

    #[view]
    public fun max_domain_length(): u64 {
        abort 0
    }

    #[view]
    public fun max_number_of_seconds_registered(): u64 {
        abort 0
    }

    #[view]
    public fun min_domain_length(): u64 {
        abort 0
    }

    public fun octas(): u64 {
        abort 0
    }

    #[view]
    public fun reregistration_grace_sec(): u64 {
        abort 0
    }

    public entry fun set_admin_address(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun set_domain_price_for_length(
        arg0: &signer,
        arg1: u64,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun set_fund_destination_address(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun set_is_enabled(
        arg0: &signer,
        arg1: bool
    ) {
        abort 0
    }

    public entry fun set_max_domain_length(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun set_max_number_of_seconds_registered(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun set_min_domain_length(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun set_reregistration_grace_sec(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun set_subdomain_price(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun set_tokendata_description(
        arg0: &signer,
        arg1: supra_framework::string::String
    ) {
        abort 0
    }

    public entry fun set_tokendata_url_prefix(
        arg0: &signer,
        arg1: supra_framework::string::String
    ) {
        abort 0
    }

    public fun signer_is_admin(
        arg0: &signer
    ): bool {
        abort 0
    }

    #[view]
    public fun subdomain_collection_name(): supra_framework::string::String {
        abort 0
    }

    #[view]
    public fun subdomain_price(): u64 {
        abort 0
    }

    #[view]
    public fun tokendata_description(): supra_framework::string::String {
        abort 0
    }

    #[view]
    public fun tokendata_url_prefix(): supra_framework::string::String {
        abort 0
    }
}
