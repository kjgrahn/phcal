#ifndef PHCAL_OPERATOR_H
#define PHCAL_OPERATOR_H

#include <iosfwd>
#include <vector>

struct Number;

/**
 * The one-character operators which apply to the stack.
 */
struct Operator {
    char val = {};

    void apply(std::vector<Number>& v) const;
};

std::ostream& operator<< (std::ostream& os, const Operator& val);

#endif
