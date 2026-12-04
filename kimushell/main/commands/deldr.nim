import os

proc deldr*(name: string) =
    if dirExists(name):
        removeDir(name, true)
    else:
        echo "i cannot delete it for it does not exist..."
