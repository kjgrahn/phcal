#ifndef PHCAL_INPUT_H
#define PHCAL_INPUT_H

#include <string>

#include <variant>
#include <iosfwd>

#include "operator.h"
#include "number.h"

namespace input {

    using Token = std::variant<Operator, Number>;

    /**
     * A user input line, which is whitespace and 0 or more tokens.
     * For example, "2 2 1*+\n".
     *
     */
    class Line {
    public:
	explicit Line(const std::string& s);

	bool read(Token& token);

    private:
	const char* a;
	const char* const b;
    };
}

#endif
