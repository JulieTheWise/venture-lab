#!/usr/bin/fish
# To run perodically use
#
# while true 
# 	find src | entr -d ./compile.fish
# end


rm -r build

mkdir build

tailwindcss -i src/private/input.css -o build/output.css

cp src/public/** build/

set pages (ls build/**.html)

set snippets (cd src/snippets && ls **)
cd ../..
for snippet in $snippets
	for page in $pages
		echo $snippet $page
		sed -i -e "/<%$snippet>/{ r src/snippets/$snippet" -e "d }" $page
	end
end
