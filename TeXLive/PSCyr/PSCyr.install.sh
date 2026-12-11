#!/usr/bin/env bash

# 2026-12-12
# https://github.com/musinsky/config/blob/master/TeXLive/PSCyr/PSCyr.install.sh

# https://muke.saske.sk/wiki/TeXLive#PSCyr

command -v kpsewhich > /dev/null || {
  printf "'kpsewhich' command not found (TeX Live might not be installed)\n"
  exit 1
}

if [[ $EUID -eq 0 ]]; then
  printf "PSCyr installing as admin (system-wide, recommended)\n"
  INSTALL_MODE="admin"
else
  printf "Installing as regular user, recommended installation is as admin (system-wide)\n"
  read -r -p "Are you sure you want to install PSCyr for the current user only? [y/N] "
  if [[ $REPLY =~ ^[Yy]$ ]]; then
    printf "PSCyr installing as regular user\n"
    INSTALL_MODE="user"
  else
    printf "Aborted, try running as admin:\n sudo %s\n" "$0"
    exit 1
  fi
fi
readonly INSTALL_MODE

# Collection of PSCyr fonts (version 0.4d-beta9, 2004-10-15), Alexander Lebedev (2000-2004)
# curl --ftp-port - -O ftp://scon155.phys.msu.su/pub/russian/psfonts/0.4d-beta/PSCyr-0.4-beta9-tex.tar.gz
# curl --ftp-port - -O ftp://scon155.phys.msu.su/pub/russian/psfonts/0.4d-beta/PSCyr-0.4-beta9-type1.tar.gz
curl -fSsL -O https://raw.githubusercontent.com/musinsky/config/master/TeXLive/PSCyr/PSCyr-0.4-beta9-tex.tar.gz
curl -fSsL -O https://raw.githubusercontent.com/musinsky/config/master/TeXLive/PSCyr/PSCyr-0.4-beta9-type1.tar.gz
tar -xzf PSCyr-0.4-beta9-type1.tar.gz || exit 1
tar -xzf PSCyr-0.4-beta9-tex.tar.gz || exit 1

case $INSTALL_MODE in
  admin) INSTALL_DIR="$(kpsewhich -var-value=TEXMFLOCAL)" ;;   # /opt/texlive/texmf-local
  user)  INSTALL_DIR="$(kpsewhich -var-value=TEXMFHOME)" ;;    # $HOME/texmf
esac
printf "Installing dir: '%s'\n\n" "$INSTALL_DIR"

mkdir -p "$INSTALL_DIR"/fonts/{afm,tfm,type1,vf}/public/pscyr
mkdir -p "$INSTALL_DIR"/fonts/{enc,map}/dvips/pscyr
mkdir -p "$INSTALL_DIR"/fonts/map/dvipdfm/pscyr
mkdir -p "$INSTALL_DIR"/tex/latex/pscyr
mkdir -p "$INSTALL_DIR"/doc/fonts/pscyr

mv PSCyr/fonts/afm/public/pscyr/*   "$INSTALL_DIR"/fonts/afm/public/pscyr
mv PSCyr/fonts/tfm/public/pscyr/*   "$INSTALL_DIR"/fonts/tfm/public/pscyr
mv PSCyr/fonts/type1/public/pscyr/* "$INSTALL_DIR"/fonts/type1/public/pscyr
mv PSCyr/fonts/vf/public/pscyr/*    "$INSTALL_DIR"/fonts/vf/public/pscyr
mv PSCyr/dvips/pscyr/*.enc    "$INSTALL_DIR"/fonts/enc/dvips/pscyr
mv PSCyr/dvips/pscyr/*.map    "$INSTALL_DIR"/fonts/map/dvips/pscyr
mv PSCyr/dvipdfm/base/*.map   "$INSTALL_DIR"/fonts/map/dvipdfm/pscyr
mv PSCyr/tex/latex/pscyr/* "$INSTALL_DIR"/tex/latex/pscyr

# documentation
mv PSCyr/ChangeLog        "$INSTALL_DIR"/doc/fonts/pscyr
mv PSCyr/LICENSE          "$INSTALL_DIR"/doc/fonts/pscyr
mv PSCyr/manifest.txt     "$INSTALL_DIR"/doc/fonts/pscyr
mv PSCyr/doc/PROBLEMS     "$INSTALL_DIR"/doc/fonts/pscyr
mv PSCyr/doc/fonts-ex.tex "$INSTALL_DIR"/doc/fonts/pscyr
iconv -f KOI8-R -t UTF8 < PSCyr/doc/README.koi > "$INSTALL_DIR"/doc/fonts/pscyr/README.utf8

case $INSTALL_MODE in
  admin) mktexlsr                && updmap-sys  --force --enable Map=pscyr.map ;;
  user)  mktexlsr "$INSTALL_DIR" && updmap-user --force --enable Map=pscyr.map ;;
esac

rm -rf PSCyr PSCyr-0.4-beta9-tex.tar.gz PSCyr-0.4-beta9-type1.tar.gz

# mkdir PSCyr_test
# cp "$INSTALL_DIR"/doc/fonts/pscyr/fonts-ex.tex PSCyr_test/
# cd PSCyr_test || exit 1
# latex fonts-ex.tex
# dvips fonts-ex.dvi
# pdflatex fonts-ex.tex
# pdffonts fonts-ex.pdf
