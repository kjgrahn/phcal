#include <orchis.h>

#include <operator.h>
#include <number.h>
#include <error.h>

namespace {

    using orchis::TC;

    void assert_op(unsigned a, unsigned b, char op,
		   unsigned ref)
    {
	std::vector<Number> v;
	v.emplace_back(a);
	v.emplace_back(b);
	Operator{op}.apply(v);
	orchis::assert_eq(v.size(), 1);
	orchis::assert_eq(v.front().val, ref);
    }

    void assert_op(unsigned n, char op,
		   unsigned ref)
    {
	std::vector<Number> v;
	v.emplace_back(n);
	Operator{op}.apply(v);
	orchis::assert_eq(v.size(), 1);
	orchis::assert_eq(v.front().val, ref);
    }

    template <class E>
    void assert_throws(const std::vector<unsigned> v, char op)
    {
	std::vector<Number> vv;
	for (auto n : v) vv.push_back({n});
	try {
	    Operator{op}.apply(vv);
	    orchis::fail("should throw");
	}
	catch (const E&) {
	}
    }
}

namespace op {

    namespace binary {

	void plus(TC)  { assert_op(10, 12, '+', 22); }
	void minus(TC) { assert_op(12,  9, '-', 3);
			 assert_op( 9, 12, '-', 0xfffffffd); }
	void mul(TC)   { assert_op(13, 12, '*', 156); }
	void div(TC)   { assert_op(14,  3, '/', 4); }
	void mod(TC)   { assert_op(14,  3, '%', 2); }

	void bitwise_and(TC) { assert_op(6, 3, '&', 2); }
	void bitwise_or(TC)  { assert_op(6, 3, '|', 7); }
	void bitwise_xor(TC) { assert_op(6, 3, '^', 5); }

	void shift_left(TC)  { assert_op(1, 10, '<', 1024); }
	void shift_right(TC) { assert_op(1501, 1, '>', 750); }

	void error(TC)
	{
	    assert_throws<StackShort>({},   '+');
	    assert_throws<StackShort>({13}, '+');

	    assert_throws<DivisionByZero>({1, 0}, '/');
	    assert_throws<DivisionByZero>({1, 0}, '%');
	}
    }

    namespace unary {

	void complement(TC) { assert_op(3, '!', 0xfffffffc);
			      assert_op(0xfffffffc, '!', 3); }

	void invert(TC)
	{
	    assert_op(0, '~', 0);

	    assert_op(0xffffffff, '~', 0x00000001);
	    assert_op(0x00000001, '~', 0xffffffff);

	    assert_op(0x00000400, '~', 0xfffffc00);
	    assert_op(0xfffffc00, '~', 0x00000400);
	}

	void error(TC)
	{
	    assert_throws<StackEmpty>({}, '~');
	}
    }

    namespace special {

	void clear(TC)
	{
	    std::vector<Number> v {0, 1, 2};
	    Operator{'c'}.apply(v);
	    orchis::assert_eq(v.size(), 0);
	}

	void dup(TC)
	{
	    std::vector<Number> v {0, 1, 2};
	    Operator{'d'}.apply(v);
	    orchis::assert_eq(v.size(), 4);
	    orchis::assert_eq(v.back().val, 2);
	}

	void swap(TC)
	{
	    std::vector<Number> v {0, 1, 2};
	    Operator{'r'}.apply(v);
	    orchis::assert_eq(v.size(), 3);
	    orchis::assert_eq(v[0].val, 0);
	    orchis::assert_eq(v[1].val, 2);
	    orchis::assert_eq(v[2].val, 1);
	}
    }

    namespace error {

	void bad(TC)
	{
	    assert_throws<BadOperator>({1, 0}, '?');
	}
    }
}
