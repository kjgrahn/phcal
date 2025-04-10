#include "stack.h"
#include "error.h"

#include <iostream>

void Stack::apply(const input::Token& t)
{
    std::visit([&] (auto t) { apply(t); }, t);
}

void Stack::apply(const Number& n)
{
    v.push_back(n);
}

void Stack::apply(const Operator& op)
{
    op.apply(v);
}

/**
 *  0: $ffffffff 4294967295
 *  1: $55555555 1431655765
 *  2: $1c71c71c  477218588
 *  3: $097b425e  159072862
 *  4: $0329161f   53024287
 *  5: $010db20a   17674762
 *  6: $0059e603    5891587
 *  7: $001df756    1963862
 *  8: $0009fd1c     654620
 *  9: $0003545e     218206
 * 10: $00011c1f      72735
 * 11: $00005eb5      24245
 * 12: $00001f91       8081
 * 13: $00000a85       2693
 * 14: $00000381        897
 */
std::ostream& Stack::put(std::ostream& os) const
{
    unsigned i = 0;
    for (const Number& n : v) {
	char buf[13];
	std::snprintf(buf, sizeof buf, "%2u: ", i);
	i++;
	n.put(os << buf) << '\n';
    }

    return os;
}
