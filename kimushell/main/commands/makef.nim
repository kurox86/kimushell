import os

proc make*(name: string) =
    if fileExists(name):
        echo "that file already exists..."
    else:
        let f = open(name, fmWrite)
        f.close()
