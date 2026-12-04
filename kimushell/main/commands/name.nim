import os

proc name*(old: string, new: string) =
    moveFile(old, new)
