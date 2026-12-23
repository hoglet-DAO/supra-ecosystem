/// Interface extracted from Supra testnet ABI for `0x1dea3f2de13090f2c46a22bedb9cc06f5c2487b583039851ffe8012b0fff246c::profile_utils`.
/// Signatures only; all function bodies abort.
module atmos::profile_utils {

    public(friend) fun calculate_level_from_xp(
        arg0: u64
    ): u64 {
        abort 0
    }

    public(friend) fun calculate_season_from_timestamp(
        arg0: u64
    ): u64 {
        abort 0
    }

    public(friend) fun date_to_timestamp(
        arg0: u64,
        arg1: u64,
        arg2: u64
    ): u64 {
        abort 0
    }

    public(friend) fun days_in_month(
        arg0: u64,
        arg1: u64
    ): u64 {
        abort 0
    }

    public(friend) fun generate_profile_pic_url(
        arg0: address
    ): std::string::String {
        abort 0
    }

    public(friend) fun generate_username(
        arg0: address,
        arg1: u64
    ): std::string::String {
        abort 0
    }

    #[view]
    public fun get_current_season(): u64 {
        abort 0
    }

    #[view]
    public fun get_detailed_season_info(
        arg0: u64
    ): (u64, u64, u64, u64, u64, u64, u64) {
        abort 0
    }

    public(friend) fun get_season_end_timestamp(
        arg0: u64
    ): u64 {
        abort 0
    }

    #[view]
    public fun get_season_info(): (u64, u64, u64) {
        abort 0
    }

    public(friend) fun get_season_start_timestamp(
        arg0: u64
    ): u64 {
        abort 0
    }

    #[view]
    public fun get_time_elapsed_in_current_season(): u64 {
        abort 0
    }

    #[view]
    public fun get_time_remaining_in_current_season(): u64 {
        abort 0
    }

    public(friend) fun get_total_xp_for_level(
        arg0: u64
    ): u64 {
        abort 0
    }

    public(friend) fun is_timestamp_in_season(
        arg0: u64,
        arg1: u64
    ): bool {
        abort 0
    }

    public(friend) fun timestamp_to_date(
        arg0: u64
    ): (u64, u64, u64) {
        abort 0
    }

    public(friend) fun u8_to_hex_string(
        arg0: u8
    ): std::string::String {
        abort 0
    }

}
