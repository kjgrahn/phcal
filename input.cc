#include "input.h"

#include <cctype>
#include <algorithm>

using input::Line;

Line::Line(const std::string& s)
    : a {s.data()},
      b {a + s.size()}
{}

namespace {

    template <class It>
    void eat_ws(It& a, const It b)
    {
	auto isspace = [] (unsigned ch) { return std::isspace(ch); };
	while (a!=b && isspace(*a)) a++;
    }

    /* If [a, b) begins with a strtoul(16) hexadecimal number
     * introduced by "$" or "0x", consume it. There should be no
     * whitespace at the start.
     */
    template <class It>
    bool eat_hex(Number& val, It& a, const It b)
    {
	auto isxdigit = [] (unsigned ch) { return std::isxdigit(ch); };
	const auto len = std::distance(a, b);
	if (len > 1 && a[0]=='$' && isxdigit(a[1])) {
	    a++;
	}
	else if (len > 2 && a[0]=='0' && a[1]=='x' && isxdigit(a[2])) {
	    a++;
	    a++;
	}
	else {
	    return false;
	}

	char* end;
	unsigned n = strtoul(a, &end, 16);
	a = end;
	a = std::min(a, b);
	val = {n};
	return true;
    }

    /* If [a, b) begins with a strtoul(10) number, consume it. There
     * should be no whitespace at the start. Note that "0xff" starts
     * with the decimal number 0.
     */
    template <class It>
    bool eat_decimal(Number& val, It& a, const It b)
    {
	auto isdigit = [] (unsigned ch) { return std::isdigit(ch); };
	if (a==b || !isdigit(*a)) return false;

	char* end;
	unsigned n = strtoul(a, &end, 10);
	a = end;
	a = std::min(a, b);
	val = {n};
	return true;
    }
}

/**
 * Read the next token, or return false if we ran out.
 */
bool Line::read(Token& token)
{
    Number n;

    eat_ws(a, b);

    if (eat_hex(n, a, b)) {
	token = n;
	return true;
    }

    if (eat_decimal(n, a, b)) {
	token = n;
	return true;
    }

    if (a!=b) {
	token = Operator {*a++};
	return true;
    }

    return false;
}
