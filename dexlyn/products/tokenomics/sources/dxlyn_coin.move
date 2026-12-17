/// Interface extracted from Supra mainnet ABI for `0xc7ce2262e340a8677529d509975f89305a71b03010c8865f8fc2d26c73b077f4::dxlyn_coin`.
/// Signatures only; all function bodies abort.
module dexlyn_tokenomics::dxlyn_coin {

    struct CoinCaps has key {
        mint_cap: supra_framework::coin::MintCapability<dexlyn_tokenomics::dxlyn_coin::DXLYN>,
        burn_cap: supra_framework::coin::BurnCapability<dexlyn_tokenomics::dxlyn_coin::DXLYN>,
        freeze_cap: supra_framework::coin::FreezeCapability<dexlyn_tokenomics::dxlyn_coin::DXLYN>,
    }

    struct DXLYN {
        dummy_field: bool,
    }

    struct DxlynInfo has key {
        extend_ref: supra_framework::object::ExtendRef,
        owner: address,
        paused: bool,
    }

    struct FundWithdrawalEvent has drop, store {
        owner: address,
        to: address,
        amount: u64,
        withdraw_type: u8,
    }

    struct InitialSupply has key {
        ecosystem_grant: supra_framework::coin::Coin<dexlyn_tokenomics::dxlyn_coin::DXLYN>,
        protocol_airdrop: supra_framework::coin::Coin<dexlyn_tokenomics::dxlyn_coin::DXLYN>,
        private_round: supra_framework::coin::Coin<dexlyn_tokenomics::dxlyn_coin::DXLYN>,
        public_round: supra_framework::coin::Coin<dexlyn_tokenomics::dxlyn_coin::DXLYN>,
        genesis_liquidity: supra_framework::coin::Coin<dexlyn_tokenomics::dxlyn_coin::DXLYN>,
        team: supra_framework::coin::Coin<dexlyn_tokenomics::dxlyn_coin::DXLYN>,
        foundation: supra_framework::coin::Coin<dexlyn_tokenomics::dxlyn_coin::DXLYN>,
        community_airdrop: supra_framework::coin::Coin<dexlyn_tokenomics::dxlyn_coin::DXLYN>,
    }

    struct PauseEvent has drop, store {
        dummy_field: bool,
    }

    struct SetOwnerEvent has drop, store {
        old_owner: address,
        new_owner: address,
    }

    struct UnPauseEvent has drop, store {
        dummy_field: bool,
    }

    #[view]
    public fun balance_of(
        arg0: address
    ): u64 {
        abort 0
    }

    public entry fun bluk_fa_transfer(
        arg0: &signer,
        arg1: vector<address>,
        arg2: vector<u64>
    ) {
        abort 0
    }

    public entry fun burn_from(
        arg0: &signer,
        arg1: address,
        arg2: u64
    ) {
        abort 0
    }

    #[view]
    public fun get_dxlyn_asset_address(): address {
        abort 0
    }

    #[view]
    public fun get_dxlyn_asset_metadata(): supra_framework::object::Object<supra_framework::fungible_asset::Metadata> {
        abort 0
    }

    #[view]
    public fun get_dxlyn_object_address(): address {
        abort 0
    }

    public entry fun migrate_to_fungible_asset(
        arg0: &signer
    ) {
        abort 0
    }

    public(friend) fun mint(
        arg0: address,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun pause(
        arg0: &signer
    ) {
        abort 0
    }

    public entry fun set_coin_owner(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun snapshot(
        arg0: &signer,
        arg1: vector<address>
    ) {
        abort 0
    }

    #[view]
    public fun total_supply(): u128 {
        abort 0
    }

    public entry fun transfer(
        arg0: &signer,
        arg1: address,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun unpause(
        arg0: &signer
    ) {
        abort 0
    }

    public entry fun withdraw_community_airdrop_fund(
        arg0: &signer,
        arg1: address,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun withdraw_ecosystem_grant_fund(
        arg0: &signer,
        arg1: address,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun withdraw_foundation_fund(
        arg0: &signer,
        arg1: address,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun withdraw_genesis_liquidity_fund(
        arg0: &signer,
        arg1: address,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun withdraw_private_round_fund(
        arg0: &signer,
        arg1: address,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun withdraw_protocol_airdrop_fund(
        arg0: &signer,
        arg1: address,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun withdraw_public_round_fund(
        arg0: &signer,
        arg1: address,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun withdraw_team_fund(
        arg0: &signer,
        arg1: address,
        arg2: u64
    ) {
        abort 0
    }
}
