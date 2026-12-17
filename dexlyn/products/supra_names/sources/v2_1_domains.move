/// Interface extracted from Supra mainnet ABI for `0x944f432f645bc38929c1995a71ac02366bd86af8c6f75ab378efc147d776c2f1::v2_1_domains`.
/// Signatures only; all function bodies abort.
module supra_names::v2_1_domains {

    struct DomainObject has key {
        extend_ref: supra_framework::object::ExtendRef,
    }

    struct NameRecord has key {
        domain_name: supra_framework::string::String,
        expiration_time_sec: u64,
        target_address: supra_framework::option::Option<address>,
        transfer_ref: supra_framework::object::TransferRef,
        registration_time_sec: u64,
        extend_ref: supra_framework::object::ExtendRef,
    }

    struct ObjectGroup {
        dummy_field: bool,
    }

    struct RegisterNameEvent has drop, store {
        domain_name: supra_framework::string::String,
        subdomain_name: supra_framework::option::Option<supra_framework::string::String>,
        registration_fee_octas: u64,
        expiration_time_secs: u64,
    }

    struct RegisterNameEvents has key {
        register_name_events: supra_framework::event::EventHandle<supra_names::v2_1_domains::RegisterNameEvent>,
    }

    struct RenewNameEvent has drop, store {
        domain_name: supra_framework::string::String,
        subdomain_name: supra_framework::option::Option<supra_framework::string::String>,
        renewal_fee_octas: u64,
        expiration_time_secs: u64,
        target_address: supra_framework::option::Option<address>,
        is_primary_name: bool,
    }

    struct RenewNameEvents has key {
        renew_name_events: supra_framework::event::EventHandle<supra_names::v2_1_domains::RenewNameEvent>,
    }

    struct ReverseRecord has key {
        token_addr: supra_framework::option::Option<address>,
    }

    struct SetReverseLookupEvent has drop, store {
        account_addr: address,
        prev_domain_name: supra_framework::option::Option<supra_framework::string::String>,
        prev_subdomain_name: supra_framework::option::Option<supra_framework::string::String>,
        prev_expiration_time_secs: supra_framework::option::Option<u64>,
        curr_domain_name: supra_framework::option::Option<supra_framework::string::String>,
        curr_subdomain_name: supra_framework::option::Option<supra_framework::string::String>,
        curr_expiration_time_secs: supra_framework::option::Option<u64>,
    }

    struct SetReverseLookupEvents has key {
        set_reverse_lookup_events: supra_framework::event::EventHandle<supra_names::v2_1_domains::SetReverseLookupEvent>,
    }

    struct SetTargetAddressEvent has drop, store {
        domain_name: supra_framework::string::String,
        subdomain_name: supra_framework::option::Option<supra_framework::string::String>,
        expiration_time_secs: u64,
        new_address: supra_framework::option::Option<address>,
    }

    struct SetTargetAddressEvents has key {
        set_name_events: supra_framework::event::EventHandle<supra_names::v2_1_domains::SetTargetAddressEvent>,
    }

    struct SubdomainExt has key {
        subdomain_name: supra_framework::string::String,
        subdomain_expiration_policy: u8,
    }

    public fun clear_reverse_lookup(
        arg0: &signer
    ) {
        abort 0
    }

    public fun clear_target_address(
        arg0: &signer,
        arg1: supra_framework::option::Option<supra_framework::string::String>,
        arg2: supra_framework::string::String
    ) {
        abort 0
    }

    public entry fun force_clear_registration(
        arg0: &signer,
        arg1: supra_framework::string::String,
        arg2: supra_framework::option::Option<supra_framework::string::String>
    ) {
        abort 0
    }

    public entry fun force_create_or_seize_name(
        arg0: &signer,
        arg1: supra_framework::string::String,
        arg2: supra_framework::option::Option<supra_framework::string::String>,
        arg3: u64
    ) {
        abort 0
    }

    public entry fun force_set_name_expiration(
        arg0: &signer,
        arg1: supra_framework::string::String,
        arg2: supra_framework::option::Option<supra_framework::string::String>,
        arg3: u64
    ) {
        abort 0
    }

    public entry fun force_set_target_address(
        arg0: &signer,
        arg1: supra_framework::string::String,
        arg2: supra_framework::option::Option<supra_framework::string::String>,
        arg3: address
    ) {
        abort 0
    }

    public fun get_app_signer_addr(): address {
        abort 0
    }

    public fun get_expiration(
        arg0: supra_framework::string::String,
        arg1: supra_framework::option::Option<supra_framework::string::String>
    ): u64 {
        abort 0
    }

    public fun get_name_owner_addr(
        arg0: supra_framework::option::Option<supra_framework::string::String>,
        arg1: supra_framework::string::String
    ): supra_framework::option::Option<address> {
        abort 0
    }

    public fun get_name_props_from_token_addr(
        arg0: address
    ): (supra_framework::option::Option<supra_framework::string::String>, supra_framework::string::String) {
        abort 0
    }

    public fun get_reverse_lookup(
        arg0: address
    ): supra_framework::option::Option<address> {
        abort 0
    }

    public fun get_subdomain_renewal_policy(
        arg0: supra_framework::string::String,
        arg1: supra_framework::string::String
    ): u8 {
        abort 0
    }

    public fun get_target_address(
        arg0: supra_framework::string::String,
        arg1: supra_framework::option::Option<supra_framework::string::String>
    ): supra_framework::option::Option<address> {
        abort 0
    }

    public fun get_token_addr(
        arg0: supra_framework::string::String,
        arg1: supra_framework::option::Option<supra_framework::string::String>
    ): address {
        abort 0
    }

    public fun is_domain_in_renewal_window(
        arg0: supra_framework::string::String
    ): bool {
        abort 0
    }

    public fun is_name_expired(
        arg0: supra_framework::string::String,
        arg1: supra_framework::option::Option<supra_framework::string::String>
    ): bool {
        abort 0
    }

    public fun is_name_expired_past_grace(
        arg0: supra_framework::string::String,
        arg1: supra_framework::option::Option<supra_framework::string::String>
    ): bool {
        abort 0
    }

    public fun is_name_registerable(
        arg0: supra_framework::string::String,
        arg1: supra_framework::option::Option<supra_framework::string::String>
    ): bool {
        abort 0
    }

    public fun is_name_registered(
        arg0: supra_framework::string::String,
        arg1: supra_framework::option::Option<supra_framework::string::String>
    ): bool {
        abort 0
    }

    public fun is_time_expired(
        arg0: u64
    ): bool {
        abort 0
    }

    public fun is_token_owner(
        arg0: address,
        arg1: supra_framework::string::String,
        arg2: supra_framework::option::Option<supra_framework::string::String>
    ): bool {
        abort 0
    }

    public fun register_domain(
        arg0: &signer,
        arg1: &signer,
        arg2: supra_framework::string::String,
        arg3: u64
    ) {
        abort 0
    }

    public fun register_name_with_router(
        arg0: &signer,
        arg1: &signer,
        arg2: supra_framework::string::String,
        arg3: supra_framework::option::Option<supra_framework::string::String>,
        arg4: u64
    ) {
        abort 0
    }

    public fun register_subdomain(
        arg0: &signer,
        arg1: &signer,
        arg2: supra_framework::string::String,
        arg3: supra_framework::string::String,
        arg4: u64
    ) {
        abort 0
    }

    public fun renew_domain(
        arg0: &signer,
        arg1: supra_framework::string::String,
        arg2: u64
    ) {
        abort 0
    }

    public fun reverse_record_exists(
        arg0: address
    ): bool {
        abort 0
    }

    public entry fun set_reverse_lookup(
        arg0: &signer,
        arg1: supra_framework::option::Option<supra_framework::string::String>,
        arg2: supra_framework::string::String
    ) {
        abort 0
    }

    public fun set_subdomain_expiration(
        arg0: &signer,
        arg1: supra_framework::string::String,
        arg2: supra_framework::string::String,
        arg3: u64
    ) {
        abort 0
    }

    public fun set_subdomain_expiration_policy(
        arg0: &signer,
        arg1: supra_framework::string::String,
        arg2: supra_framework::string::String,
        arg3: u8
    ) {
        abort 0
    }

    public fun set_subdomain_transferability_as_domain_owner(
        arg0: &signer,
        arg1: &signer,
        arg2: supra_framework::string::String,
        arg3: supra_framework::string::String,
        arg4: bool
    ) {
        abort 0
    }

    public fun set_target_address(
        arg0: &signer,
        arg1: supra_framework::string::String,
        arg2: supra_framework::option::Option<supra_framework::string::String>,
        arg3: address
    ) {
        abort 0
    }

    public fun transfer_subdomain_owner(
        arg0: &signer,
        arg1: supra_framework::string::String,
        arg2: supra_framework::string::String,
        arg3: address,
        arg4: supra_framework::option::Option<address>
    ) {
        abort 0
    }
}
