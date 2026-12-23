/// Interface extracted from Supra mainnet ABI for `0x41aa7e05da1d6f014a59247d06c1832fc4437964b8d21e1f8df7a464f06ea920::router`.
/// Signatures only; all function bodies abort.
module supra_names_router::router {

    struct RouterConfig has key {
        pending_admin_addr: supra_framework::option::Option<address>,
        admin_addr: address,
        signer_cap: supra_framework::account::SignerCapability,
    }

    struct TransferDomain has drop, store {
        domain_name: supra_framework::string::String,
        subdomain_name: supra_framework::option::Option<supra_framework::string::String>,
        from_address: address,
        to_address: address,
        transfer_timestamp: u64,
    }

    public entry fun accept_pending_admin(
        arg0: &signer
    ) {
        abort 0
    }

    public entry fun clear_primary_name(
        arg0: &signer
    ) {
        abort 0
    }

    public entry fun clear_target_addr(
        arg0: &signer,
        arg1: supra_framework::string::String,
        arg2: supra_framework::option::Option<supra_framework::string::String>
    ) {
        abort 0
    }

    public entry fun domain_admin_set_subdomain_expiration(
        arg0: &signer,
        arg1: supra_framework::string::String,
        arg2: supra_framework::string::String,
        arg3: u64
    ) {
        abort 0
    }

    public entry fun domain_admin_set_subdomain_expiration_policy(
        arg0: &signer,
        arg1: supra_framework::string::String,
        arg2: supra_framework::string::String,
        arg3: u8
    ) {
        abort 0
    }

    public entry fun domain_admin_set_subdomain_transferability(
        arg0: &signer,
        arg1: supra_framework::string::String,
        arg2: supra_framework::string::String,
        arg3: bool
    ) {
        abort 0
    }

    public entry fun domain_admin_transfer_subdomain(
        arg0: &signer,
        arg1: supra_framework::string::String,
        arg2: supra_framework::string::String,
        arg3: address,
        arg4: supra_framework::option::Option<address>
    ) {
        abort 0
    }

    #[view]
    public fun get_admin_addr(): address {
        abort 0
    }

    #[view]
    public fun get_expiration(
        arg0: supra_framework::string::String,
        arg1: supra_framework::option::Option<supra_framework::string::String>
    ): u64 {
        abort 0
    }

    #[view]
    public fun get_name_by_obj_address(
        arg0: address
    ): (supra_framework::option::Option<supra_framework::string::String>, supra_framework::option::Option<supra_framework::string::String>) {
        abort 0
    }

    #[view]
    public fun get_owner_addr(
        arg0: supra_framework::string::String,
        arg1: supra_framework::option::Option<supra_framework::string::String>
    ): supra_framework::option::Option<address> {
        abort 0
    }

    #[view]
    public fun get_pending_admin_addr(): supra_framework::option::Option<address> {
        abort 0
    }

    #[view]
    public fun get_primary_name(
        arg0: address
    ): (supra_framework::option::Option<supra_framework::string::String>, supra_framework::option::Option<supra_framework::string::String>) {
        abort 0
    }

    #[view]
    public fun get_subdomain_expiration_policy(
        arg0: supra_framework::string::String,
        arg1: supra_framework::string::String
    ): u8 {
        abort 0
    }

    #[view]
    public fun get_target_addr(
        arg0: supra_framework::string::String,
        arg1: supra_framework::option::Option<supra_framework::string::String>
    ): supra_framework::option::Option<address> {
        abort 0
    }

    #[view]
    public fun is_name_owner(
        arg0: address,
        arg1: supra_framework::string::String,
        arg2: supra_framework::option::Option<supra_framework::string::String>
    ): bool {
        abort 0
    }

    #[view]
    public fun name_registered(
        arg0: supra_framework::string::String,
        arg1: supra_framework::option::Option<supra_framework::string::String>
    ): bool {
        abort 0
    }

    public entry fun register_domain(
        arg0: &signer,
        arg1: supra_framework::string::String,
        arg2: u64,
        arg3: supra_framework::option::Option<address>,
        arg4: supra_framework::option::Option<address>
    ) {
        abort 0
    }

    public entry fun register_subdomain(
        arg0: &signer,
        arg1: supra_framework::string::String,
        arg2: supra_framework::string::String,
        arg3: u64,
        arg4: u8,
        arg5: bool,
        arg6: supra_framework::option::Option<address>,
        arg7: supra_framework::option::Option<address>
    ) {
        abort 0
    }

    public entry fun renew_domain(
        arg0: &signer,
        arg1: supra_framework::string::String,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun set_pending_admin(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun set_primary_name(
        arg0: &signer,
        arg1: supra_framework::string::String,
        arg2: supra_framework::option::Option<supra_framework::string::String>
    ) {
        abort 0
    }

    public entry fun set_target_addr(
        arg0: &signer,
        arg1: supra_framework::string::String,
        arg2: supra_framework::option::Option<supra_framework::string::String>,
        arg3: address
    ) {
        abort 0
    }

    #[view]
    public fun tokendata_url_by_name(
        arg0: supra_framework::string::String,
        arg1: supra_framework::option::Option<supra_framework::string::String>
    ): supra_framework::string::String {
        abort 0
    }

    public entry fun transfer_ownership(
        arg0: &signer,
        arg1: supra_framework::string::String,
        arg2: supra_framework::option::Option<supra_framework::string::String>,
        arg3: address
    ) {
        abort 0
    }

    public entry fun transfer_ownership_all_subdomains_under_domain(
        arg0: &signer,
        arg1: supra_framework::string::String,
        arg2: vector<supra_framework::string::String>,
        arg3: address
    ) {
        abort 0
    }
}
