#!/usr/bin/perl -w  # -*- perl -*-
#
# $Id: phcal.pl,v 1.4 2011-06-11 21:59:44 grahn Exp $
# $Name:  $
#
# Copyright (c) 2002 Jörgen Grahn <grahn+src@snipabacken.se>
# All rights reserved.
#
# phcal - simple RPN calculator, with hex and decimal display
# 

use strict;
use integer;

my @stack;

while(<>) {
    while(1) {
	# no stack needed
	#
	if(s/^(\s+)//) {		# whitespace
	    next;
	}
	elsif(s/^(\d+)//) {		# decimal positive integer
	    push @stack, $1;
	}
	elsif(s/^(0[Xx]|\$)([0-9A-Fa-f]+)//) { # hex integer
	    push @stack,  hex $2;
	}
	elsif(s/^[Cc]//) {		# clear stack
	    @stack = ();
	}
	# uses the top element
	#
	elsif(@stack > 0) {
	    if(s/^[Dd]//) {		# duplicate top
		my $a = pop @stack;
		push @stack, $a;
		push @stack, $a;
	    }
	    elsif(s/^~//) {		# 2's complement
		my $a = pop @stack;
		push @stack, -$a;
	    }
	    elsif(s/^!//) {		# bitwise negation
		my $a = pop @stack;
		push @stack, ~$a;
	    }
	    elsif(s/^>//) {		# right shift
		my $b = pop @stack;
		my $a = pop @stack;
		push @stack, $a >> $b;
	    }
	    elsif(s/^<//) {		# left shift
		my $b = pop @stack;
		my $a = pop @stack;
		push @stack, $a << $b;
	    }
	    elsif(s/^&//) {		# bitwise and
		my $b = pop @stack;
		my $a = pop @stack;
		push @stack, $a & $b;
	    }
	    elsif(s/^\|//) {		# bitwise or
		my $b = pop @stack;
		my $a = pop @stack;
		push @stack, $a | $b;
	    }
	    elsif(s/^\^//) {		# bitwise xor
		my $b = pop @stack;
		my $a = pop @stack;
		push @stack, $a ^ $b;
	    }
	    # uses the two top elements
	    #
	    elsif(@stack > 1) {
		if(s/^[Rr]//) {		# swap top
		    my $a = pop @stack;
		    my $b = pop @stack;
		    push @stack, $a;
		    push @stack, $b;
		}
		elsif(s/^\+//) {	# addition
		    my $b = pop @stack;
		    my $a = pop @stack;
		    push @stack, $a+$b;
		}
		elsif(s/^\-//) {	# subtraction
		    my $b = pop @stack;
		    my $a = pop @stack;
		    push @stack, $a-$b;
		}
		elsif(s/^\*//) {	# multiplication
		    my $b = pop @stack;
		    my $a = pop @stack;
		    push @stack, $a*$b;
		}
		elsif(s/^\///) {	# division
		    my $b = pop @stack;
		    my $a = pop @stack;
		    push @stack, $a/$b;
		}
		elsif(s/^%//) {		# modulo
		    my $b = pop @stack;
		    my $a = pop @stack;
		    push @stack, $a%$b;
		}
		else {
		    last;
		}
	    }
	    else {
		last;
	    }
	}
	else {
	    last;
	}
    }

    my $e;
    my $i = 0;

    foreach $e (@stack) {

	if($e<0) {
	    printf("%2d: \$%08lx %10lu -\$%08lx %ld\n", $i, $e, $e, -$e, $e);
	}
	else  {
	    printf("%2d: \$%08lx %10lu\n", $i, $e, $e);
	}
	
	$i++;
    }
}

exit 0;
