# mh-e - The XEmacs Interface to the MH Mail System.
cmake_minimum_required(VERSION 3.16)

if(NOT DEFINED XEMACS_PKG_INSTALL_PREFIX)
  project(xemacs-pkg-mh-e VERSION 1.35 LANGUAGES NONE)
  list(APPEND CMAKE_MODULE_PATH "${CMAKE_CURRENT_SOURCE_DIR}/../../cmake")
  find_package(XEmacs REQUIRED)
  include(XEmacsPackage)
  set(XEMACS_PKG_INSTALL_PREFIX "share/xemacs/xemacs-packages")
  set(XEMACS_PKG_SOURCE_DIR_mh-e "${CMAKE_CURRENT_SOURCE_DIR}" CACHE INTERNAL "")
endif()

xemacs_add_package(
  NAME mh-e
  VERSION 1.35
  PKG_TYPE regular
  CATEGORY standard
  REQUIRES gnus mail-lib xemacs-base rmail tm apel sh-script fsf-compat
    xemacs-devel net-utils eterm os-utils ecrypto cedet-common speedbar
  MAINTAINER "XEmacs Development Team <xemacs-beta@xemacs.org>"
  AUTHOR_VERSION 7.4.2

  ELCS
    mh-alias.elc mh-comp.elc mh-customize.elc mh-e.elc
    mh-funcs.elc mh-mime.elc mh-pick.elc mh-inc.elc
    mh-index.elc mh-identity.elc mh-junk.elc mh-seq.elc
    mh-speed.elc mh-utils.elc mh-xemacs-compat.elc mh-xemacs-icons.elc

  EXTRA_SOURCES ChangeLog.upstream COPYING MH-E-NEWS README
    mh-loaddefs.el mh-unit.el mh-gnus.el

  STANDARD_DOCS
)
