	#Try eval command
	/cpu/!b2
	efactor 17380

:2
p
i---
h

	#Try eval option
	s/.* *cpu */factor 17380; echo "&"/e

:3
p
g
i---

	h
	#Try eval option with print
	s/.* *cpu.*/factor 17380/ep
	g


:4
p
i---

$!d

#Do some more tests
s/.*/Doing some more tests -----------------------/p
s/.*/factor 17380/ep
i---
s/.*/factor 17380/pe
i---
s/.*/factor 17380/
h
e
p
g
i---
s/^/echo /ep
i---
s/^fubar$/echo wozthis/e
