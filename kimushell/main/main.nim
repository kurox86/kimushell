import strutils
import osproc
import os
import commands/move
import commands/every
import commands/back
import commands/wp
import commands/where
import commands/takemt
import commands/name
import commands/makef
import commands/maked
import commands/pup
import commands/del
import commands/help
import commands/deldr
import commands/deld

while true:
    stdout.write("\u001b[94mkimu\e[0m> ")
    let input = stdin.readLine()
    let parts = input.splitWhitespace()

    if parts.len == 0:
        continue

    case parts[0]:
    of "deld":
        if parts.len < 1:
            echo "i need one arg at least .·´¯`(>▂<)´¯`·. "
        else:
            deld(parts[1])

    of "deldr":
        if parts.len < 1:
            echo "i need one arg at least .·´¯`(>▂<)´¯`·. "
        else:
            deldr(parts[1])
            
    of "help":
        help()
    of "del":
        if parts.len < 1:
            echo "i cannot delete something that does not exist you idiot"
        else:
            del(parts[1])
    of "makef":
        if parts.len < 1:
            echo "it needs a name you idiot..."
        else:
            make(parts[1])
            echo "created succesfully ^_^"

    of "maked":
        if parts.len < 1:
            echo "it needs a name you idiot..."
        else:
            maked(parts[1])
            echo "created succesfully ^_^"

    of "name":
        if parts.len <= 2:
            echo "i need two arguments you idiot"
        else:
            name(parts[1], parts[2])
            echo "renamed correctly hehehehe ^_^"
    of "every":
        every()
    of "move":
        if parts.len >= 2:
            move(parts[1], parts[2])
        else:
            echo "you need two arguments"

    of "takemt":
        if parts.len <= 1:
            echo "you must give 2 args master..."
        else:
            if parts[1].dirExists():
                takemt(parts[1])
            else:
                echo "that dir does not exit you idiot (* ￣︿￣)"
    of "pup":
        if parts.len <= 1:
            echo "i need a file ￣へ￣"
        else:
            if parts[1].fileExists:
                pup(parts[1])
    of "where":
        where()

    of "back":
        back()

    of "wp":
        wp()

    of "exit":
        echo "bye bye master ヾ(＾ ∇ ＾)."
        break

    else:
        echo "that is not a command you dummy...i'll run it on bash but don't forget about me...ok?"
        let process = startProcess(input, options = {poEvalCommand, poParentStreams})
        discard process.waitForExit()
        process.close()
