#include <orchis.h>

#include <operator.h>
#include <number.h>
#include <error.h>

namespace {

    using orchis::TC;

    void assert_fmt(const std::string& s, Number val)
    {
	std::ostringstream oss;
	val.put(oss);
	orchis::assert_eq(oss.str(), s);
    }
}

namespace number::fmt {

    void positive(TC)
    {
	assert_fmt("$00000000          0", {});
	assert_fmt("$0000001a         26", {26});
	assert_fmt("$77359400 2000000000", {2000000000});
    }

    void negative(TC)
    {
	assert_fmt("$ffffffff 4294967295 -1",    {0xffffffff});
	assert_fmt("$ffffed99 4294962585 -4711", {0xffffed99});
    }
}
