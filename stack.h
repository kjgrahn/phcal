#ifndef PHCAL_STACK_H
#define PHCAL_STACK_H

#include <iosfwd>
#include <vector>

#include "input.h"

/**
 * The stack of Numbers, and modifying it with additional input Tokens
 * (numbers and operators).
 */
class Stack {
public:
    void apply(const input::Token&);
    std::ostream& put(std::ostream&) const;

private:
    std::vector<Number> v;

    void apply(const Number&);
    void apply(const Operator&);
};

#endif
