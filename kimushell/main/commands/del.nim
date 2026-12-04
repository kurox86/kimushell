import os

proc del*(name: string) =
    if tryRemoveFile(name):
        echo "Deleted correctly"
    else:
        echo "i was not able to delete it"
