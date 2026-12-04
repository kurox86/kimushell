
import os

proc pup* (name: string) =
     if not fileExists(name):
        echo "that file does not exist you idiot"
     else:
         for line in lines(name):
             echo line
