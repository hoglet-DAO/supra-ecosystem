// SPDX-License-Identifier: MIT
// Solido Protocol (SOLID genesis airdrop) - Interface for airdrop at 0xdccd...6faf4
module PROTO::airdrop {
    use std::signer;
    use std::vector;
    use std::string::String;
    use std::option::Option;
    use aptos_std::type_info::TypeInfo;
    use aptos_std::table::Table;
    use supra_framework::object::Object;
    use supra_framework::fungible_asset::{Metadata, FungibleAsset};
    use supra_framework::coin::{Coin, MintCapability, BurnCapability, FreezeCapability};
    use supra_framework::account;

    struct Airdrop has key {
        merkle_root: vector<u8>,
        total_claimed: u64,
        total_allocation: u64,
        end_time: u64,
        max_recipient: u64,
        claims: vector<bool>,
    }

    struct AirdropEndedEvent has drop, store {
        total_claimed: u64,
        remaining_tokens: u64,
    }

    struct AirdropInitEvent has drop, store {
        total_allocation: u64,
        max_recipient: u64,
        end_time: u64,
        merkle_root: vector<u8>,
    }

    struct ClaimEvent has drop, store {
        claimant: address,
        amount: u64,
        index: u64,
    }

    struct EmergencyWithdrawEvent has drop, store {
        to: address,
        amount: u64,
    }

    struct FundEvent has drop, store {
        amount: u64,
    }

    struct MerkleRootUpdateEvent has drop, store {
        old_root: vector<u8>,
        new_root: vector<u8>,
    }

    struct Treasury has key {
        coins: supra_framework::coin::Coin<supra_framework::supra_coin::SupraCoin>,
    }

    #[view]
    public fun check_eligibility(arg0: address, arg1: u64, arg2: u64, arg3: vector<vector<u8>>): bool {
        abort 0
    }

    public entry fun claim(arg0: &signer, arg1: u64, arg2: u64, arg3: vector<vector<u8>>) {
        abort 0
    }

    public entry fun clear_airdrop(arg0: &signer) {
        abort 0
    }

    public entry fun emergency_withdraw(arg0: &signer, arg1: address) {
        abort 0
    }

    public entry fun end_airdrop(arg0: &signer) {
        abort 0
    }

    public entry fun fund_airdrop(arg0: &signer, arg1: u64) {
        abort 0
    }

    #[view]
    public fun get_airdrop_info(): (vector<u8>, u64, u64, u64, u64, u64) {
        abort 0
    }

    #[view]
    public fun get_merkle_root(): vector<u8> {
        abort 0
    }

    #[view]
    public fun get_remaining_balance(): u64 {
        abort 0
    }

    #[view]
    public fun get_time_remaining(): u64 {
        abort 0
    }

    #[view]
    public fun get_total_claims(): u64 {
        abort 0
    }

    public entry fun initialize_airdrop(arg0: &signer, arg1: u64, arg2: vector<u8>, arg3: u64, arg4: u64) {
        abort 0
    }

    #[view]
    public fun is_airdrop_active(): bool {
        abort 0
    }

    #[view]
    public fun is_airdrop_initialized(): bool {
        abort 0
    }

    #[view]
    public fun is_claimed(arg0: u64): bool {
        abort 0
    }

    public entry fun update_merkle_root(arg0: &signer, arg1: vector<u8>) {
        abort 0
    }

}
