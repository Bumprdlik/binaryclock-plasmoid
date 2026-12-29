#!/usr/bin/env bash
# Collects the texts from the code, updates the translations in po/ and compiles them into the package.
# Needs gettext. For a new language run: msginit -l xx -i po/*.pot -o po/xx.po
cd "$(dirname "$0")" || exit 1
domain=plasma_applet_io.github.bumprdlik.binaryclock
find package/contents -name '*.qml' -o -name '*.js' | LC_ALL=C sort | xargs xgettext --from-code=UTF-8 -L JavaScript \
    -ki18n:1 -ki18nc:1c,2 -ki18np:1,2 -ki18ncp:1c,2,3 --no-wrap --add-location=file --package-name=$domain -o "po/$domain.pot" || exit 1
# The date would change with every run
sed -i '/^"POT-Creation-Date:/d' "po/$domain.pot"
for po in po/*.po; do
    [ -e "$po" ] || continue
    lang=$(basename "$po" .po)
    msgmerge --quiet --update --backup=none --no-wrap --no-fuzzy-matching "$po" "po/$domain.pot" || exit 1
    mkdir -p "package/contents/locale/$lang/LC_MESSAGES"
    echo -n "$lang: "
    msgfmt --check-format --statistics -o "package/contents/locale/$lang/LC_MESSAGES/$domain.mo" "$po" || exit 1
done
