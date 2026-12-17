/// Interface extracted from Supra mainnet ABI for `0xbe08b388cc1a21ba8d8a514c1857369f4908d4b478bb8d66a369bfb9ca5a2da8::market_events`.
/// Signatures only (not original source); all function bodies abort.
module hypemarket_core::market_events {

    struct BatchOutcomeTokensBought has drop, store {
        market: address,
        buyer: address,
        outcomes: vector<u8>,
        amounts: vector<u64>,
        total_cost: u64,
    }

    struct BatchOutcomeTokensSold has drop, store {
        market: address,
        seller: address,
        outcomes: vector<u8>,
        amounts: vector<u64>,
        total_received: u64,
    }

    struct CollateralRedeemed has drop, store {
        market: address,
        redeemer: address,
        amount: u64,
    }

    struct CreatorRefundSent has drop, store {
        market: address,
        creator: address,
        amount: u64,
    }

    struct CreatorSharesUnlocked has drop, store {
        market: address,
        creator: address,
    }

    struct MarketCancelledByOwner has drop, store {
        market: address,
        owner: address,
    }

    struct MarketClosed has drop, store {
        market: address,
        closer: address,
    }

    struct MarketMetadataUpdated has drop, store {
        market: address,
        metadata_uri: supra_framework::string::String,
    }

    struct MarketOutcomeMinted has drop, store {
        market: address,
        outcome_index: u8,
        amount: u64,
        cost: u64,
    }

    struct MarketPricesChanged has drop, store {
        market: address,
        prices: vector<u64>,
    }

    struct MarketResolved has drop, store {
        market: address,
        resolver: address,
        winning_outcome: u8,
        redeemable_amount_per_share: u64,
        notes: supra_framework::string::String,
    }

    struct MarketReviewed has drop, store {
        market: address,
        reviewer: address,
        decision: bool,
        extra_notes: supra_framework::string::String,
    }

    struct MarketStatusUpdated has drop, store {
        market: address,
        new_status: vector<u8>,
    }

    struct MarketVoided has drop, store {
        market: address,
        resolver: address,
        redeemable_amount_per_share: u64,
        notes: supra_framework::string::String,
    }

    struct OutcomeTokensBought has drop, store {
        market: address,
        buyer: address,
        outcome_index: u8,
        amount: u64,
        cost: u64,
    }

    struct OutcomeTokensSold has drop, store {
        market: address,
        seller: address,
        outcome_index: u8,
        amount: u64,
        received: u64,
    }

    struct ResolverFeeSent has drop, store {
        market: address,
        resolver: address,
        amount: u64,
    }

    struct SharesRebalanced has drop, store {
        market: address,
        creator: address,
        amounts_to_sell: vector<u64>,
        outcome_to_buy: u8,
        shares_to_buy: u64,
        dust: u64,
        actual_purchase_cost: u64,
        outcome_prices: vector<u64>,
    }

    struct UpdateRequestResponded has drop, store {
        market: address,
        responder: address,
        accept_update: bool,
        metadata_uri: supra_framework::string::String,
    }

    public(friend) fun emit_batch_outcome_tokens_bought(
        arg0: address,
        arg1: address,
        arg2: vector<u8>,
        arg3: vector<u64>,
        arg4: u64
    ) {
        abort 0
    }

    public(friend) fun emit_batch_outcome_tokens_sold(
        arg0: address,
        arg1: address,
        arg2: vector<u8>,
        arg3: vector<u64>,
        arg4: u64
    ) {
        abort 0
    }

    public(friend) fun emit_collateral_redeemed(
        arg0: address,
        arg1: address,
        arg2: u64
    ) {
        abort 0
    }

    public(friend) fun emit_creator_refund_sent(
        arg0: address,
        arg1: address,
        arg2: u64
    ) {
        abort 0
    }

    public(friend) fun emit_creator_shares_unlocked(
        arg0: address,
        arg1: address
    ) {
        abort 0
    }

    public(friend) fun emit_market_cancelled_by_owner(
        arg0: address,
        arg1: address
    ) {
        abort 0
    }

    public(friend) fun emit_market_closed(
        arg0: address,
        arg1: address
    ) {
        abort 0
    }

    public(friend) fun emit_market_metadata_updated(
        arg0: address,
        arg1: supra_framework::string::String
    ) {
        abort 0
    }

    public(friend) fun emit_market_outcome_minted(
        arg0: address,
        arg1: u8,
        arg2: u64,
        arg3: u64
    ) {
        abort 0
    }

    public(friend) fun emit_market_prices_changed(
        arg0: address,
        arg1: vector<u64>
    ) {
        abort 0
    }

    public(friend) fun emit_market_resolved(
        arg0: address,
        arg1: address,
        arg2: u8,
        arg3: u64,
        arg4: supra_framework::string::String
    ) {
        abort 0
    }

    public(friend) fun emit_market_reviewed(
        arg0: address,
        arg1: address,
        arg2: bool,
        arg3: supra_framework::string::String
    ) {
        abort 0
    }

    public(friend) fun emit_market_status_updated(
        arg0: address,
        arg1: vector<u8>
    ) {
        abort 0
    }

    public(friend) fun emit_market_voided(
        arg0: address,
        arg1: address,
        arg2: u64,
        arg3: supra_framework::string::String
    ) {
        abort 0
    }

    public(friend) fun emit_outcome_tokens_bought(
        arg0: address,
        arg1: address,
        arg2: u8,
        arg3: u64,
        arg4: u64
    ) {
        abort 0
    }

    public(friend) fun emit_outcome_tokens_sold(
        arg0: address,
        arg1: address,
        arg2: u8,
        arg3: u64,
        arg4: u64
    ) {
        abort 0
    }

    public(friend) fun emit_resolver_fee_sent(
        arg0: address,
        arg1: address,
        arg2: u64
    ) {
        abort 0
    }

    public(friend) fun emit_shares_rebalanced(
        arg0: address,
        arg1: address,
        arg2: vector<u64>,
        arg3: u8,
        arg4: u64,
        arg5: u64,
        arg6: u64,
        arg7: vector<u64>
    ) {
        abort 0
    }

    public(friend) fun emit_update_request_responded(
        arg0: address,
        arg1: address,
        arg2: bool,
        arg3: supra_framework::string::String
    ) {
        abort 0
    }
}
