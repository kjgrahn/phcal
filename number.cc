#include "number.h"

#include <iostream>

namespace {

    bool positive(unsigned n)
    {
	unsigned m = (n << 1) >> 1;
	return m==n;
    }

    unsigned twos_complement(unsigned n)
    {
	return ~n + 1;
    }
}

/**
 * $55555555 1431655765
 * $00000381        897
 * $ffffed99 4294962585 -4711
 */
std::ostream& Number::put(std::ostream& os) const
{
    char buf[33];

    if (positive(val)) {
	std::snprintf(buf, sizeof buf, "$%08x %10u",
		      val, val);
    }
    else {
	std::snprintf(buf, sizeof buf, "$%08x %10u -%u",
		      val, val,
		      twos_complement(val));
    }
	return os << buf;
}
