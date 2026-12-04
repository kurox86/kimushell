import os

proc every* () =
    for entry in walkDir(getCurrentDir()):
        echo entry.path

        if entry.kind == pcDir:
            echo "\e[34m[DIR]\e[0m"

        elif entry.kind == pcFile:
            echo "\e[32m[FILE]\e[0m"
