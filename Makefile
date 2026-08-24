#
# Makefile for memtester by Charles Cazabon.
#
# Copyright (C) 1999 Simon Kirby.
# Copyright (C) 1999-2020 Charles Cazabon.
# Licensed under the GNU General Public License version 2.  See the file
# COPYING for details.
#

# You don't need to edit these; change the contents of the conf-cc and conf-ld
# files if you need to change the compile/link commands.  See the README for
# more information.

SOURCES		= memtester.c tests.c
OBJECTS		= $(SOURCES:.c=.o)
HEADERS		= memtester.h

#
# Targets
#
all: memtester

clean:
	rm -f memtester $(TARGETS) $(OBJECTS) core

memtester: $(OBJECTS)
	$(CC) $(LDFLAGS) -o $@ memtester.o tests.o
