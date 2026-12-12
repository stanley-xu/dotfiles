function caff --description 'caffeinate for N minutes (default 60): caff [minutes] [caffeinate flags...]'
    set -l mins 60
    if set -q argv[1]
        set mins $argv[1]
        set -e argv[1]
    end
    if not string match -qr '^[0-9]+$' -- $mins
        echo "usage: caff [minutes] [caffeinate flags...]" >&2
        return 1
    end
    # -i: block idle sleep only; the display may still turn off
    caffeinate -i -t (math "$mins * 60") $argv
end
