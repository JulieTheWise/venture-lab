#!/usr/bin/fish
cp dev/index.html build/
cp dev/pages/* build/pages/

set pages (echo "build/pages/"(ls build/pages* | grep -v pages))

for file in $pages
    sed -i -e (echo 's/<%header>/'(cat dev/src/snippets/header.html)'/g') $file
end