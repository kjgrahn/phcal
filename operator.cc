#include "operator.h"

#include "number.h"
#include "error.h"

#include <iostream>

namespace {

    template <class T>
    T pop(std::vector<T>& v)
    {
	T val = v.back();
	v.pop_back();
	return val;
    }

    template <class T>
    void push(std::vector<T>& v, const T& val)
    {
	v.push_back(val);
    }

    Number apply(char op, Number a, Number b)
    {
	switch (op) {
	case '+': return a.val + b.val;
	case '-': return a.val - b.val;
	case '*': return a.val * b.val;

	case '/': {
	    if (!b) throw DivisionByZero {};
	    return a.val / b.val;
	}
	case '%': {
	    if (!b) throw DivisionByZero {};
	    return a.val % b.val;
	}

	case '&': return a.val & b.val;
	case '|': return a.val | b.val;
	case '^': return a.val ^ b.val;
	case '<': return a.val << b.val;
	case '>': return a.val >> b.val;
	}

	return {};
    }

    Number twos_complement(Number n)
    {
	return {~n.val + 1};
    }

    Number apply(char op, Number n)
    {
	switch (op) {
	case '!': {
	    return ~n.val;
	}
	case '~': {
	    return twos_complement(n);
	}}

	return {};
    }
}

void Operator::apply(std::vector<Number>& v) const
{
    switch (val) {

    case '+':
    case '-':
    case '*':
    case '/':
    case '%':
    case '&':
    case '|':
    case '^':
    case '<':
    case '>': {
	if (v.size() < 2) throw StackShort {*this};
	Number b = pop(v);
	Number a = pop(v);
	push(v, ::apply(val, a, b));
	break;
    }
    case '~':
    case '!': {
	if (v.empty()) throw StackEmpty {*this};
	Number a = pop(v);
	push(v, ::apply(val, a));
	break;
    }
    case 'c': {
	v.clear();
	break;
    }
    case 'd': {
	if (v.empty()) throw StackEmpty {*this};
	v.push_back(v.back());
	break;
    }
    case 'r': {
	const auto n = v.size();
	if (n < 2) throw StackShort {*this};
	auto& a = v[n-1];
	auto& b = v[n-2];
	std::swap(a, b);
	break;
    }
    default:
	throw BadOperator {*this};
    }
}

std::ostream& operator<< (std::ostream& os, const Operator& val)
{
    return os.put(val.val);
}
