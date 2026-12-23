/// Interface extracted from Supra testnet ABI for `0x1dea3f2de13090f2c46a22bedb9cc06f5c2487b583039851ffe8012b0fff246c::acl_controller`.
/// Signatures only; all function bodies abort.
module atmos::acl_controller {

    struct ACL has store {
        permissions: supra_framework::table::Table<address, u128>,
    }

    public(friend) fun add_role(
        arg0: &mut atmos::acl_controller::ACL,
        arg1: address,
        arg2: u8
    ) {
        abort 0
    }

    public(friend) fun has_role(
        arg0: &atmos::acl_controller::ACL,
        arg1: address,
        arg2: u8
    ): bool {
        abort 0
    }

    public(friend) fun new(): atmos::acl_controller::ACL {
        abort 0
    }

    public(friend) fun remove_role(
        arg0: &mut atmos::acl_controller::ACL,
        arg1: address,
        arg2: u8
    ) {
        abort 0
    }

    public(friend) fun set_roles(
        arg0: &mut atmos::acl_controller::ACL,
        arg1: address,
        arg2: u128
    ) {
        abort 0
    }

}
