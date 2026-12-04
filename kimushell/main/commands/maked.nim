import os

proc maked*(name: string) =
    if dirExists(name):
        echo "that dir already exists dumbass"
    else:
        createDir(name)
