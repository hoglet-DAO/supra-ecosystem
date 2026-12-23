/// Interface extracted from Supra testnet ABI for `0x4496a672452b0bf5eff5e1616ebfaf7695e14b02a12ed211dd4f28ac38a5d54c::acl`.
/// Signatures only; all function bodies abort.
module dexlyn_swap::acl {

    struct ACL has store {
        permissions: supra_framework::table::Table<address, u128>,
    }

    public fun add_role(
        arg0: &mut dexlyn_swap::acl::ACL,
        arg1: address,
        arg2: u8
    ) {
        abort 0
    }

    public fun has_role(
        arg0: &dexlyn_swap::acl::ACL,
        arg1: address,
        arg2: u8
    ): bool {
        abort 0
    }

    public fun new(): dexlyn_swap::acl::ACL {
        abort 0
    }

    public fun remove_role(
        arg0: &mut dexlyn_swap::acl::ACL,
        arg1: address,
        arg2: u8
    ) {
        abort 0
    }

    public fun set_roles(
        arg0: &mut dexlyn_swap::acl::ACL,
        arg1: address,
        arg2: u128
    ) {
        abort 0
    }

}
