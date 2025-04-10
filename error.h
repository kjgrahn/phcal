#ifndef PHCAL_ERROR_H
#define PHCAL_ERROR_H

#include <iostream>
#include "operator.h"

class FatalError : public std::exception {
public:
    virtual std::ostream& put(std::ostream&) const = 0;
};

std::ostream& operator<< (std::ostream& os, const FatalError& val);

struct BadOperator : public FatalError {
    explicit BadOperator(Operator op) : op{op} {}
    const Operator op;
    std::ostream& put(std::ostream&) const override;
};

struct DivisionByZero : public FatalError {
    std::ostream& put(std::ostream&) const override;
};

struct StackEmpty : public FatalError {
    explicit StackEmpty(Operator op) : op{op} {}
    const Operator op;
    std::ostream& put(std::ostream&) const override;
};

struct StackShort : public FatalError {
    explicit StackShort(Operator op) : op{op} {}
    const Operator op;
    std::ostream& put(std::ostream&) const override;
};

#endif
