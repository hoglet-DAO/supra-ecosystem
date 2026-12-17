/// Interface extracted from Supra mainnet ABI for `0x3bedc37a136971b4f2517ce51abea93a68bff9220d076d54f1f20a5d57c8344c::router`.
/// Signatures only; all function bodies abort.
module dexlyn_bridge_core::router {

    struct EnrollRemoteRouterEvent has drop, store {
        domain: u32,
        router: vector<u8>,
    }

    struct OwnershipTransferStarted has drop, store {
        previous_owner: address,
        new_owner: address,
    }

    struct OwnershipTransferred has drop, store {
        previous_owner: address,
        new_owner: address,
    }

    struct RouterCap<phantom T0> has store {
        dummy_field: bool,
    }

    struct RouterRegistry has key {
        package_map: supra_framework::simple_map::SimpleMap<address, vector<u8>>,
        router_state_map: supra_framework::simple_map::SimpleMap<supra_framework::type_info::TypeInfo, dexlyn_bridge_core::router::RouterState>,
        local_domain: u32,
    }

    struct RouterState has store {
        owner_address: address,
        pending_owner_address: address,
        routers: supra_framework::simple_map::SimpleMap<u32, vector<u8>>,
    }

    public entry fun accept_ownership<T0>(
        arg0: &signer
    ) {
        abort 0
    }

    public fun assert_router_should_be_enrolled<T0>(
        arg0: u32,
        arg1: vector<u8>
    ) {
        abort 0
    }

    public entry fun enroll_remote_router<T0>(
        arg0: &signer,
        arg1: u32,
        arg2: vector<u8>
    ) {
        abort 0
    }

    public entry fun enroll_remote_routers<T0>(
        arg0: &signer,
        arg1: vector<u32>,
        arg2: vector<vector<u8>>
    ) {
        abort 0
    }

    #[view]
    public fun fetch_module_name(
        arg0: address
    ): vector<u8> {
        abort 0
    }

    #[view]
    public fun get_domains<T0>(): vector<u32> {
        abort 0
    }

    #[view]
    public fun get_owner_address<T0>(): address {
        abort 0
    }

    #[view]
    public fun get_pending_owner_address<T0>(): address {
        abort 0
    }

    #[view]
    public fun get_routers<T0>(): vector<vector<u8>> {
        abort 0
    }

    public fun init<T0>(
        arg0: &signer
    ): dexlyn_bridge_core::router::RouterCap<T0> {
        abort 0
    }

    public fun module_name<T0>(): vector<u8> {
        abort 0
    }

    public fun must_have_remote_router<T0>(
        arg0: u32
    ): vector<u8> {
        abort 0
    }

    public entry fun transfer_ownership<T0>(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public fun type_address<T0>(): address {
        abort 0
    }
}
