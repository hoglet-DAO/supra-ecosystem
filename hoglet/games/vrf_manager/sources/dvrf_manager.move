/// Interface extracted from Supra mainnet ABI for `0x9b7f4fa1b080d2e7d58a25e42e462535f13d7d72884153726e47148dac9da246::dvrf_manager`.
/// Signatures only; all function bodies abort. Not original upstream source.
module game_addr::dvrf_manager {

    struct AdminTransferStarted has drop, store {
        current_admin: address,
        pending_admin: address,
    }

    struct AdminTransferred has drop, store {
        old_admin: address,
        new_admin: address,
    }

    struct ApprovedGames has key {
        approved: supra_framework::table::Table<game_addr::dvrf_manager::GameKey, bool>,
    }

    struct GameApprovalUpdated has drop, store {
        client_address: address,
        module_name: supra_framework::string::String,
        approved: bool,
    }

    struct GameKey has copy, drop, store {
        account: address,
        module_name: supra_framework::string::String,
    }

    struct GameOverrides has key {
        overrides: supra_framework::table::Table<game_addr::dvrf_manager::GameKey, game_addr::dvrf_manager::GameVrfOverride>,
    }

    struct GameVrfOverride has copy, drop, store {
        rng_count: u8,
        client_seed: u64,
        confirmations: u64,
        is_paused: bool,
    }

    struct GlobalConfigUpdated has drop, store {
        rng_count: u8,
        client_seed: u64,
        confirmations: u64,
        default_max_txn_fee: u64,
    }

    struct RegisteredClients has key {
        clients: vector<address>,
    }

    struct VRFGlobalConfig has key {
        admin: address,
        pending_admin: address,
        vrf_rng_count: u8,
        vrf_client_seed: u64,
        vrf_confirmations: u64,
        default_max_txn_fee: u64,
    }

    public entry fun accept_admin(arg0: &signer) {
        abort 0
    }

    public entry fun approve_game(arg0: &signer, arg1: address, arg2: supra_framework::string::String) {
        abort 0
    }

    #[view]
    public fun get_admin(): (address) {
        abort 0
    }

    #[view]
    public fun get_all_clients_health(): (vector<0x9672d46410f540b47d7e1f732640c776fa91ea1b909f871b9b2b7527b0ea90ae::deposit::ClientFundInfo>) {
        abort 0
    }

    #[view]
    public fun get_client_modules(arg0: address): (vector<0x9672d46410f540b47d7e1f732640c776fa91ea1b909f871b9b2b7527b0ea90ae::deposit::ClientModuleInfo>) {
        abort 0
    }

    #[view]
    public fun get_effective_vrf_config(arg0: address, arg1: supra_framework::string::String): (u8, u64, u64, bool) {
        abort 0
    }

    #[view]
    public fun get_global_config(): (address, u8, u64, u64, u64) {
        abort 0
    }

    #[view]
    public fun get_registered_clients(): (vector<address>) {
        abort 0
    }

    #[view]
    public fun get_subscription_health(arg0: address): (u64, u64, u64, bool, u64, u64) {
        abort 0
    }

    #[view]
    public fun is_game_approved(arg0: address, arg1: supra_framework::string::String): (bool) {
        abort 0
    }

    public fun register_game<T0>(arg0: &signer): (0x9672d46410f540b47d7e1f732640c776fa91ea1b909f871b9b2b7527b0ea90ae::deposit::SupraVRFPermit<T0>) {
        abort 0
    }

    public fun register_game_with_config<T0>(arg0: &signer, arg1: u8, arg2: u64, arg3: u64): (0x9672d46410f540b47d7e1f732640c776fa91ea1b909f871b9b2b7527b0ea90ae::deposit::SupraVRFPermit<T0>) {
        abort 0
    }

    public entry fun remove_game_override(arg0: &signer, arg1: address, arg2: supra_framework::string::String) {
        abort 0
    }

    public fun request_randomness<T0>(arg0: &0x9672d46410f540b47d7e1f732640c776fa91ea1b909f871b9b2b7527b0ea90ae::deposit::SupraVRFPermit<T0>, arg1: supra_framework::string::String): (u64) {
        abort 0
    }

    public fun request_randomness_custom<T0>(arg0: &0x9672d46410f540b47d7e1f732640c776fa91ea1b909f871b9b2b7527b0ea90ae::deposit::SupraVRFPermit<T0>, arg1: supra_framework::string::String, arg2: u8, arg3: u64): (u64) {
        abort 0
    }

    public entry fun revoke_game(arg0: &signer, arg1: address, arg2: supra_framework::string::String) {
        abort 0
    }

    public entry fun set_game_override(arg0: &signer, arg1: address, arg2: supra_framework::string::String, arg3: u8, arg4: u64, arg5: u64, arg6: bool) {
        abort 0
    }

    public entry fun transfer_admin(arg0: &signer, arg1: address) {
        abort 0
    }

    public entry fun update_global_config(arg0: &signer, arg1: u8, arg2: u64, arg3: u64, arg4: u64) {
        abort 0
    }

    public fun verify_supra_callback<T0>(arg0: u64, arg1: vector<u8>, arg2: vector<u8>, arg3: address, arg4: u8, arg5: u64): (vector<u256>) {
        abort 0
    }

}
