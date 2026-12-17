/// Interface extracted from Supra mainnet ABI for `0xfd566b048d7ea241ebd4d28a3d60a9eaaaa29a718dfff52f2ff4ca8581363b85::gamev1`.
/// Signatures only (not original source); all function bodies abort.
module crystara::gamev1 {

    struct Element has drop, store {
        element_name: supra_framework::string::String,
        element_rarity: supra_framework::string::String,
        stake_tier_weights: vector<crystara::gamev1::StakeTierWeight>,
    }

    struct ElementSelectedEvent has drop, store {
        selected_element: supra_framework::string::String,
        seed: u256,
        stake_amount: u64,
        timestamp: u64,
    }

    struct ElementsSetEvent has drop, store {
        element_names: vector<supra_framework::string::String>,
        rarities: vector<supra_framework::string::String>,
        timestamp: u64,
    }

    struct Evolution has drop, store {
        name: supra_framework::string::String,
        tier: u8,
        base_element_name: supra_framework::string::String,
        evolution_cost_supra: u64,
        evolution_cost_streak_time: u64,
        evolution_cost_points: u64,
        evolution_uri: supra_framework::string::String,
    }

    struct EvolutionAddedEvent has drop, store {
        evolution_name: supra_framework::string::String,
        tier: u8,
        base_element_name: supra_framework::string::String,
        timestamp: u64,
    }

    struct GameController has key {
        game_controller_address: address,
        game_controller_signer_cap: supra_framework::account::SignerCapability,
    }

    struct Setup has key {
        element_keys: vector<supra_framework::string::String>,
        elements: supra_framework::table::Table<supra_framework::string::String, crystara::gamev1::Element>,
        evolution_keys: vector<supra_framework::string::String>,
        evolutions: supra_framework::table::Table<supra_framework::string::String, crystara::gamev1::Evolution>,
    }

    struct StakeTierWeight has copy, drop, store {
        min_stake_amount: u64,
        weight: u64,
    }

    public entry fun add_evolution(
        arg0: &signer,
        arg1: supra_framework::string::String,
        arg2: u8,
        arg3: supra_framework::string::String,
        arg4: u64,
        arg5: u64,
        arg6: u64,
        arg7: supra_framework::string::String
    ) {
        abort 0
    }

    #[view]
    public fun get_all_element_names(
    ): vector<supra_framework::string::String> {
        abort 0
    }

    #[view]
    public fun get_all_elements_and_evolutions_data(
    ): (vector<supra_framework::string::String>, vector<supra_framework::string::String>, vector<vector<u64>>, vector<vector<u64>>, vector<supra_framework::string::String>, vector<u8>, vector<supra_framework::string::String>, vector<u64>, vector<u64>, vector<u64>, vector<supra_framework::string::String>) {
        abort 0
    }

    #[view]
    public fun get_all_evolution_names(
    ): vector<supra_framework::string::String> {
        abort 0
    }

    #[view]
    public fun get_element_info(
        arg0: supra_framework::string::String
    ): (supra_framework::string::String, vector<u64>, vector<u64>) {
        abort 0
    }

    #[view]
    public fun get_evolution_cost(
        arg0: supra_framework::string::String,
        arg1: u8
    ): (u64, u64, u64, bool) {
        abort 0
    }

    #[view]
    public fun get_evolution_info(
        arg0: supra_framework::string::String
    ): (u8, supra_framework::string::String, u64, u64, u64, supra_framework::string::String) {
        abort 0
    }

    #[view]
    public fun get_evolution_name_by_element_and_tier(
        arg0: supra_framework::string::String,
        arg1: u8
    ): supra_framework::string::String {
        abort 0
    }

    #[view]
    public fun get_evolution_tier(
        arg0: supra_framework::string::String,
        arg1: u64,
        arg2: u64,
        arg3: u64
    ): (u8, supra_framework::string::String, supra_framework::string::String) {
        abort 0
    }

    #[view]
    public fun get_evolution_tier_for_element(
        arg0: supra_framework::string::String,
        arg1: u64
    ): u8 {
        abort 0
    }

    #[view]
    public fun get_evolution_upgrade_fee(
        arg0: supra_framework::string::String,
        arg1: u8
    ): u64 {
        abort 0
    }

    #[view]
    public fun get_evolution_uri_by_element(
        arg0: supra_framework::string::String,
        arg1: u8
    ): supra_framework::string::String {
        abort 0
    }

    #[view]
    public fun preview_element_selection(
        arg0: u256,
        arg1: u64
    ): supra_framework::string::String {
        abort 0
    }

    public(friend) fun select_element_by_seed_and_stake(
        arg0: u256,
        arg1: u64
    ): supra_framework::string::String {
        abort 0
    }

    public entry fun set_elements(
        arg0: &signer,
        arg1: vector<supra_framework::string::String>,
        arg2: vector<supra_framework::string::String>,
        arg3: vector<vector<u64>>,
        arg4: vector<vector<u64>>
    ) {
        abort 0
    }

    public entry fun setup_elements_and_evolutions(
        arg0: &signer,
        arg1: vector<supra_framework::string::String>,
        arg2: vector<supra_framework::string::String>,
        arg3: vector<vector<u64>>,
        arg4: vector<vector<u64>>,
        arg5: vector<supra_framework::string::String>,
        arg6: vector<u8>,
        arg7: vector<supra_framework::string::String>,
        arg8: vector<u64>,
        arg9: vector<u64>,
        arg10: vector<u64>,
        arg11: vector<supra_framework::string::String>
    ) {
        abort 0
    }

    public entry fun setup_initial_elements(
        arg0: &signer
    ) {
        abort 0
    }

    public fun to_roman(
        arg0: u8
    ): supra_framework::string::String {
        abort 0
    }
}
