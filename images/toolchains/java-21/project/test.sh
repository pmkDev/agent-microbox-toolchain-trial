#!/bin/sh
# Builds and tests this project offline.
set -eu
mkdir -p out
javac -Werror -Xlint:all -d out src/*.java
jar --create --file words.jar --main-class Words -C out .
test "$(echo 'a box in a box' | java -jar words.jar)" = 3
java -ea -cp out WordsTest
