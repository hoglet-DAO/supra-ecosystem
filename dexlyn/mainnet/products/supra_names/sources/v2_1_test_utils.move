/// Interface extracted from Supra mainnet ABI for `0x944f432f645bc38929c1995a71ac02366bd86af8c6f75ab378efc147d776c2f1::v2_1_test_utils`.
/// Signatures only; all function bodies abort.
module supra_names::v2_1_test_utils {

    struct ActualExpectedDebug<T0: drop> has copy, drop {
        actual: T0,
        expected: T0,
    }

    struct PrintDebug<T0: drop> has copy, drop {
        label: supra_framework::string::String,
        value: T0,
    }

    public fun print<T0: drop>(
        arg0: vector<u8>,
        arg1: T0
    ) {
        abort 0
    }

    public fun print_actual_expected<T0: drop>(
        arg0: vector<u8>,
        arg1: T0,
        arg2: T0,
        arg3: bool
    ) {
        abort 0
    }

    public fun print_trace<T0: drop>(
        arg0: vector<u8>,
        arg1: T0
    ) {
        abort 0
    }
}
