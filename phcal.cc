/*
 * Copyright (c) 2025 Jörgen Grahn
 * All rights reserved.
 *
 */
#include <iostream>
#include <vector>
#include <algorithm>

#include <getopt.h>
#include <string.h>

#include "files...h"
#include "input.h"
#include "stack.h"
#include "error.h"

namespace {

    void phcal(std::ostream& os, Files&& files)
    {
	Stack stack;

	std::string s;
	while (files.getline(s)) {
	    input::Line line {s};

	    input::Token token;
	    while (line.read(token)) {
		stack.apply(token);
	    }

	    stack.put(os);
	}
    }
}

int main(int argc, char ** argv)
{
    const std::string prog = argv[0] ? argv[0] : "phcal";
    const std::string usage = "usage: "
	+ prog + " [file ...]\n"
	"       "
	+ prog + " --help\n"
	"       "
	+ prog + " --version";
    const char optstring[] = "";
    const struct option long_options[] = {
	{"version", 	 0, 0, 'v'},
	{"help",    	 0, 0, 'h'},
	{0, 0, 0, 0}
    };

    int ch;
    while((ch = getopt_long(argc, argv,
			    optstring, &long_options[0], 0)) != -1) {
	switch(ch) {
	case 'h':
	    std::cout << usage << '\n';
	    return 0;
	case 'v':
	    std::cout << "phcal 3.0\n"
		      << "Copyright (c) 1998--2025 Jörgen Grahn\n";
	    return 0;
	    break;
	case ':':
	case '?':
	    std::cerr << usage << '\n';
	    return 1;
	    break;
	default:
	    break;
	}
    }

    try {
	phcal(std::cout, {argv+optind, argv+argc});
    }
    catch (const FatalError& e) {
	std::cerr << "error: " << e << '\n';
	return 1;
    }

    return 0;
}
