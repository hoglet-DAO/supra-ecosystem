/// Interface extracted from Supra mainnet ABI for `0x9672d46410f540b47d7e1f732640c776fa91ea1b909f871b9b2b7527b0ea90ae::free_node`.
/// Signatures only; all function bodies abort.
module supra_addr::free_node {

    struct ObjectController has key {
        transfer_ref: supra_framework::object::TransferRef,
        extend_ref: supra_framework::object::ExtendRef,
    }

    struct WhitelistFreeNode has key {
        free_nodes: supra_framework::table::Table<address, bool>,
    }

    public entry fun add_whitelist(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun add_whitelist_bulk(
        arg0: &signer,
        arg1: vector<address>
    ) {
        abort 0
    }

    #[view]
    public fun get_whitelist_object_address(): address {
        abort 0
    }

    #[view]
    public fun is_whitelisted(
        arg0: address,
        arg1: address
    ): bool {
        abort 0
    }

    public entry fun remove_whitelist(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun remove_whitelist_bulk(
        arg0: &signer,
        arg1: vector<address>
    ) {
        abort 0
    }

}
