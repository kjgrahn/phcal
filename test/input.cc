#include <input.h>

#include <orchis.h>

namespace input {

    namespace {

	using orchis::assert_true;
	using orchis::assert_false;
	using orchis::assert_eq;
	using orchis::TC;

	void assert_op(Line& line, char op)
	{
	    Token t;
	    assert_true(line.read(t));
	    assert_true(std::get_if<Operator>(&t));
	    assert_eq(std::get<Operator>(t).val, op);
	}

	void assert_number(Line& line, unsigned val)
	{
	    Token t;
	    assert_true(line.read(t));
	    assert_true(std::get_if<Number>(&t));
	    assert_eq(std::get<Number>(t).val, val);
	}

	void assert_end(Line& line)
	{
	    Token t;
	    assert_false(line.read(t));
	}
    }

    void empty(TC)
    {
	const std::string s {"  "};
	Line line {s};
	assert_end(line);
    }

    void simple(TC)
    {
	const std::string s {" xy "};
	Line line {s};
	assert_op(line, 'x');
	assert_op(line, 'y');
	assert_end(line);
    }

    void decimal(TC)
    {
	const std::string s {"10 +32 -54"};
	Line line {s};
	assert_number(line, 10);
	assert_op(line, '+');
	assert_number(line, 32);
	assert_op(line, '-');
	assert_number(line, 54);
	assert_end(line);
    }

    void hex(TC)
    {
	const std::string s {"$10 10 0xf ef $f"};
	Line line {s};
	assert_number(line, 0x10);
	assert_number(line, 10);
	assert_number(line, 0xf);
	assert_op(line, 'e');
	assert_op(line, 'f');
	assert_number(line, 0xf);
    }

    void mix(TC)
    {
	const std::string s {" ab  c de4711 f 1 "};
	Line line {s};
	assert_op(line, 'a');
	assert_op(line, 'b');
	assert_op(line, 'c');
	assert_op(line, 'd');
	assert_op(line, 'e');
	assert_number(line, 4711);
	assert_op(line, 'f');
	assert_number(line, 1);
	assert_end(line);
    }
}
