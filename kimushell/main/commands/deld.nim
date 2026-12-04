import os

proc deld*(name: string) =
    if dirExists(name):
        var empty = true

        for item in walkDir(name):
            empty = false
            break

        if empty:
            removeDir(name)
            echo "directory removed"
        else:
            echo "directory is not empty..."
    else:
        echo "directory does not exist..."
