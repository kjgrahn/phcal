#ifndef PHCAL_NUMBER_H
#define PHCAL_NUMBER_H

#include <iosfwd>

struct Number {
    unsigned val = {};

    Number() = default;
    Number(unsigned val) : val{val} {}
    explicit operator bool () const { return val; }
    std::ostream& put(std::ostream&) const;
};

#endif
