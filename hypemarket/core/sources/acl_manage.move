/// Interface extracted from Supra mainnet ABI for `0xbe08b388cc1a21ba8d8a514c1857369f4908d4b478bb8d66a369bfb9ca5a2da8::acl_manage`.
/// Signatures only (not original source); all function bodies abort.
module hypemarket_core::acl_manage {

    struct RoleAdminChanged has drop, store {
        role: supra_framework::string::String,
        previous_admin_role: supra_framework::string::String,
        new_admin_role: supra_framework::string::String,
    }

    struct RoleData has store {
        members: supra_framework::acl::ACL,
        admin_role: supra_framework::string::String,
    }

    struct RoleGranted has drop, store {
        role: supra_framework::string::String,
        account: address,
        sender: address,
    }

    struct RoleRevoked has drop, store {
        role: supra_framework::string::String,
        account: address,
        sender: address,
    }

    struct Roles has key {
        acl_instance: supra_framework::table::Table<supra_framework::string::String, hypemarket_core::acl_manage::RoleData>,
    }

    public entry fun add_default_admin(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun add_market_config_manager_admin(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    #[view]
    public fun default_admin_role(): supra_framework::string::String {
        abort 0
    }

    #[view]
    public fun get_market_config_manager_admin_role(): supra_framework::string::String {
        abort 0
    }

    #[view]
    public fun get_role_admin(
        arg0: supra_framework::string::String
    ): supra_framework::string::String {
        abort 0
    }

    public entry fun grant_role(
        arg0: &signer,
        arg1: supra_framework::string::String,
        arg2: address
    ) {
        abort 0
    }

    #[view]
    public fun has_role(
        arg0: supra_framework::string::String,
        arg1: address
    ): bool {
        abort 0
    }

    #[view]
    public fun is_default_admin(
        arg0: address
    ): bool {
        abort 0
    }

    #[view]
    public fun is_market_config_manager_admin(
        arg0: address
    ): bool {
        abort 0
    }

    public entry fun remove_market_config_manager_admin(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun renounce_default_admin(
        arg0: &signer
    ) {
        abort 0
    }

    public entry fun renounce_role(
        arg0: &signer,
        arg1: supra_framework::string::String
    ) {
        abort 0
    }

    public entry fun revoke_role(
        arg0: &signer,
        arg1: supra_framework::string::String,
        arg2: address
    ) {
        abort 0
    }

    public entry fun set_role_admin(
        arg0: &signer,
        arg1: supra_framework::string::String,
        arg2: supra_framework::string::String
    ) {
        abort 0
    }
}
