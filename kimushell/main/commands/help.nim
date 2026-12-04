proc help*() =
    echo "you need help master?...these are the available commands"

    var commands = @["back", "every", "makef", "name", "takemt", "wp", "del", "maked", "move", "pup", "where"]
    for command in commands:
        echo " > " & command
