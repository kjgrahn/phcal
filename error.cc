#include "error.h"

std::ostream& operator<< (std::ostream& os, const FatalError& val)
{
    return val.put(os);
}

std::ostream& BadOperator::put(std::ostream& os) const
{
    return os << "unknown operator " << op;
}

std::ostream& DivisionByZero::put(std::ostream& os) const
{
    return os << "division by zero";
}

std::ostream& StackEmpty::put(std::ostream& os) const
{
    return os << "operator " << op << ": stack empty";
}

std::ostream& StackShort::put(std::ostream& os) const
{
    return os << "operator " << op << ": too short stack";
}
