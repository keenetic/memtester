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
VERSION		= `git describe --tag | sed -e 's/-g/-/'`
VERSION_HDR = memtester_version.h

#
# Targets
#
all: memtester

clean:
	rm -f memtester $(TARGETS) $(OBJECTS) $(VERSION_HDR) core

memtester: $(OBJECTS)
	$(CC) $(LDFLAGS) -o $@ memtester.o tests.o

memtester.c: $(VERSION_HDR)

$(VERSION_HDR):
	@echo "#ifndef __MEMTESTER_VERSION_H__"             > $(VERSION_HDR)
	@echo "#define __MEMTESTER_VERSION_H__"            >> $(VERSION_HDR)
	@echo "#define MEMTESTER_VERSION \""$(VERSION)"\"" >> $(VERSION_HDR)
	@echo "#endif /* __MEMTESTER_VERSION_H__ */"       >> $(VERSION_HDR)
