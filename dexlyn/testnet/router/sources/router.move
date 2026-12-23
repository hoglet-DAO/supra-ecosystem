/// Interface extracted from Supra testnet ABI for `0x463e2645a747381d665df01cdd78e6b9b37d8f254655a744188d96f4babac79c::router`.
/// Signatures only; all function bodies abort.
module supra_names_router::router {

    struct RouterConfig has key {
        pending_admin_addr: std::option::Option<address>,
        admin_addr: address,
        signer_cap: supra_framework::account::SignerCapability,
    }

    struct TransferDomain has drop, store {
        domain_name: std::string::String,
        subdomain_name: std::option::Option<std::string::String>,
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
        arg1: std::string::String,
        arg2: std::option::Option<std::string::String>
    ) {
        abort 0
    }

    public entry fun domain_admin_set_subdomain_expiration(
        arg0: &signer,
        arg1: std::string::String,
        arg2: std::string::String,
        arg3: u64
    ) {
        abort 0
    }

    public entry fun domain_admin_set_subdomain_expiration_policy(
        arg0: &signer,
        arg1: std::string::String,
        arg2: std::string::String,
        arg3: u8
    ) {
        abort 0
    }

    public entry fun domain_admin_set_subdomain_transferability(
        arg0: &signer,
        arg1: std::string::String,
        arg2: std::string::String,
        arg3: bool
    ) {
        abort 0
    }

    public entry fun domain_admin_transfer_subdomain(
        arg0: &signer,
        arg1: std::string::String,
        arg2: std::string::String,
        arg3: address,
        arg4: std::option::Option<address>
    ) {
        abort 0
    }

    #[view]
    public fun get_admin_addr(): address {
        abort 0
    }

    #[view]
    public fun get_expiration(
        arg0: std::string::String,
        arg1: std::option::Option<std::string::String>
    ): u64 {
        abort 0
    }

    #[view]
    public fun get_name_by_obj_address(
        arg0: address
    ): (std::option::Option<std::string::String>, std::option::Option<std::string::String>) {
        abort 0
    }

    #[view]
    public fun get_owner_addr(
        arg0: std::string::String,
        arg1: std::option::Option<std::string::String>
    ): std::option::Option<address> {
        abort 0
    }

    #[view]
    public fun get_pending_admin_addr(): std::option::Option<address> {
        abort 0
    }

    #[view]
    public fun get_primary_name(
        arg0: address
    ): (std::option::Option<std::string::String>, std::option::Option<std::string::String>) {
        abort 0
    }

    #[view]
    public fun get_subdomain_expiration_policy(
        arg0: std::string::String,
        arg1: std::string::String
    ): u8 {
        abort 0
    }

    #[view]
    public fun get_target_addr(
        arg0: std::string::String,
        arg1: std::option::Option<std::string::String>
    ): std::option::Option<address> {
        abort 0
    }

    #[view]
    public fun is_name_owner(
        arg0: address,
        arg1: std::string::String,
        arg2: std::option::Option<std::string::String>
    ): bool {
        abort 0
    }

    #[view]
    public fun name_registered(
        arg0: std::string::String,
        arg1: std::option::Option<std::string::String>
    ): bool {
        abort 0
    }

    public entry fun register_domain(
        arg0: &signer,
        arg1: std::string::String,
        arg2: u64,
        arg3: std::option::Option<address>,
        arg4: std::option::Option<address>
    ) {
        abort 0
    }

    public entry fun register_subdomain(
        arg0: &signer,
        arg1: std::string::String,
        arg2: std::string::String,
        arg3: u64,
        arg4: u8,
        arg5: bool,
        arg6: std::option::Option<address>,
        arg7: std::option::Option<address>
    ) {
        abort 0
    }

    public entry fun renew_domain(
        arg0: &signer,
        arg1: std::string::String,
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
        arg1: std::string::String,
        arg2: std::option::Option<std::string::String>
    ) {
        abort 0
    }

    public entry fun set_target_addr(
        arg0: &signer,
        arg1: std::string::String,
        arg2: std::option::Option<std::string::String>,
        arg3: address
    ) {
        abort 0
    }

    #[view]
    public fun tokendata_url_by_name(
        arg0: std::string::String,
        arg1: std::option::Option<std::string::String>
    ): std::string::String {
        abort 0
    }

    public entry fun transfer_ownership(
        arg0: &signer,
        arg1: std::string::String,
        arg2: std::option::Option<std::string::String>,
        arg3: address
    ) {
        abort 0
    }

    public entry fun transfer_ownership_all_subdomains_under_domain(
        arg0: &signer,
        arg1: std::string::String,
        arg2: vector<std::string::String>,
        arg3: address
    ) {
        abort 0
    }

}
