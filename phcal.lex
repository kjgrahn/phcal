%{
    static const char rcsid[] =
"$Id: phcal.lex,v 1.5 2002-03-02 18:44:34 grahn Exp $";

#include <stddef.h>
#include <stdlib.h>
#include <stdio.h>


typedef struct
{
    union
    {
	long sval;
	unsigned long usval;
    } u;
} Token;

#define T_SVAL(n)  (stack[(n)].u.sval)
#define T_USVAL(n) (stack[(n)].u.usval)

#define STACKSIZE (400)

static Token stack[STACKSIZE];
static int stacktop = 0;
static unsigned long tmp;

static void stackprint(void);

%}

%%

0x[0-9a-f]+ |
\$[0-9a-f]+ {

    if(yytext[0]=='$')
    {
	T_USVAL(stacktop) = strtoul(yytext+1, NULL, 16);
    }
    else /* "0x" */
    {
	T_USVAL(stacktop) = strtoul(yytext+2, NULL, 16);
    }	

    stacktop++;
}

[0-9]+ {

    T_USVAL(stacktop) = strtoul(yytext, NULL, 10);

    stacktop++;
}

\+ {

    if(stacktop>=2)
    {
	tmp = T_USVAL(stacktop-2) + T_USVAL(stacktop-1);
	T_USVAL(stacktop-2) = tmp;
	stacktop--;
    }
}

\- {

    if(stacktop>=2)
    {
	tmp = T_USVAL(stacktop-2) - T_USVAL(stacktop-1);
	T_USVAL(stacktop-2) = tmp;
	stacktop--;
    }
}

\* {

    if(stacktop>=2)
    {
	tmp = T_USVAL(stacktop-2) * T_USVAL(stacktop-1);
	T_USVAL(stacktop-2) = tmp;
	stacktop--;
    }
}

\/ {

    if(stacktop>=2 && T_USVAL(stacktop-1)!=0)
    {
	tmp = T_USVAL(stacktop-2) / T_USVAL(stacktop-1);
	T_USVAL(stacktop-2) = tmp;
	stacktop--;
    }
}

\% {

    if(stacktop>=2 && T_USVAL(stacktop-1)!=0)
    {
	tmp = T_USVAL(stacktop-2) % T_USVAL(stacktop-1);
	T_USVAL(stacktop-2) = tmp;
	stacktop--;
    }
}

~ {

    if(stacktop>=1)
    {
	T_SVAL(stacktop-1) = -T_SVAL(stacktop-1);
    }
}

\> {
    
    if(stacktop>=2)
    {
	tmp = T_USVAL(stacktop-2) >> T_USVAL(stacktop-1);
	T_USVAL(stacktop-2) = tmp;
	stacktop--;
    }
}

\< {
    
    if(stacktop>=2)
    {
	tmp = T_USVAL(stacktop-2) << T_USVAL(stacktop-1);
	T_USVAL(stacktop-2) = tmp;
	stacktop--;
    }
}

& {
    
    if(stacktop>=2)
    {
	tmp = T_USVAL(stacktop-2) & T_USVAL(stacktop-1);
	T_USVAL(stacktop-2) = tmp;
	stacktop--;
    }
}

\| {
    
    if(stacktop>=2)
    {
	tmp = T_USVAL(stacktop-2) | T_USVAL(stacktop-1);
	T_USVAL(stacktop-2) = tmp;
	stacktop--;
    }
}

\^ {
    
    if(stacktop>=2)
    {
	tmp = T_USVAL(stacktop-2) ^ T_USVAL(stacktop-1);
	T_USVAL(stacktop-2) = tmp;
	stacktop--;
    }
}

! {

    if(stacktop>=1)
    {
	T_USVAL(stacktop-1) = ~T_USVAL(stacktop-1);
    }
}

c  {
    
    stacktop = 0;
}

\n {

    stackprint();
}

.	;

%%


int main(int argc, char ** argv)
{
    yylex();

    return(0);
}


static void stackprint(void)
{
    int i;
    
    for(i=0; i<stacktop; i++)
    {
	if(stack[i].u.sval<0)
	{
	    printf("%2d: $%08lx %10lu  -$%08lx %ld\n",
		   i,
		   stack[i].u.usval,
		   stack[i].u.usval,
		   -stack[i].u.sval,
		   stack[i].u.sval
		);
	}
	else
	{
	    printf("%2d: $%08lx %10lu\n",
		   i,
		   stack[i].u.usval,
		   stack[i].u.usval);
	}
    }
}
