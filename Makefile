# Makefile for MH-E lisp code

# This file is part of XEmacs.

# XEmacs is free software; you can redistribute it and/or modify it
# under the terms of the GNU General Public License as published by the
# Free Software Foundation; either version 2, or (at your option) any
# later version.

# XEmacs is distributed in the hope that it will be useful, but WITHOUT
# ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or
# FITNESS FOR A PARTICULAR PURPOSE.  See the GNU General Public License
# for more details.

# You should have received a copy of the GNU General Public License
# along with XEmacs; see the file COPYING.  If not, write to
# the Free Software Foundation, Inc., 59 Temple Place - Suite 330,
# Boston, MA 02111-1307, USA.

VERSION = 1.35
AUTHOR_VERSION = 7.4.2
MAINTAINER = XEmacs Development Team <xemacs-beta@xemacs.org>
PACKAGE = mh-e
PKG_TYPE = regular
REQUIRES = gnus mail-lib xemacs-base rmail tm apel sh-script fsf-compat \
	xemacs-devel net-utils eterm os-utils ecrypto cedet-common speedbar
CATEGORY = standard

LISPFILES = \
        mh-alias.el \
        mh-comp.el \
        mh-customize.el \
        mh-e.el \
        mh-funcs.el \
        mh-mime.el \
        mh-pick.el \
        mh-inc.el \
        mh-index.el \
        mh-identity.el \
        mh-junk.el \
        mh-seq.el \
	mh-speed.el \
        mh-utils.el \
	mh-xemacs-compat.el \
	mh-xemacs-icons.el

ELCS = $(LISPFILES:.el=.elc)

EXTRA_SOURCES = ChangeLog.upstream COPYING MH-E-NEWS README \
	mh-loaddefs.el mh-unit.el mh-gnus.el

STANDARD_DOCS = t

include ../../XEmacs.rules
