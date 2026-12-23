#!/bin/sh
cd "$(dirname "$0")/.." || exit 1
work=$(mktemp -d)
export DISPLAY=:${TEST_DISPLAY:-97} LC_ALL=C.UTF-8
Xvfb "$DISPLAY" -screen 0 800x400x24 >/dev/null 2>&1 &
server=$!
trap 'kill $server; rm -rf "$work"' EXIT
for i in $(seq 50); do xdpyinfo >/dev/null 2>&1 && break; sleep 0.1; done

cat > "$work/list" <<'LIST'
plain
تقرير أَحْمَد.pdf
المكتبة
إحمد
احمد
سنة ٢٠٠٤
ﺳﻼﻡ
LIST
failed=0

pick() {
	about=$1 want=$2 typed=$3 keys=$4 more=$5 last=$6
	shift 6
	./dmenu "$@" < "$work/list" > "$work/out" 2> "$work/err" &
	menu=$!
	for i in $(seq 50); do xdotool search --class dmenu >/dev/null 2>&1 && break; sleep 0.1; done
	sleep 0.3
	xdotool key shift
	xdotool type --delay 50 "$typed"
	[ -n "$keys" ] && xdotool key --delay 50 $keys
	[ -n "$more" ] && xdotool type --delay 50 "$more"
	xdotool key --delay 50 $last
	for i in $(seq 30); do kill -0 $menu 2>/dev/null || break; sleep 0.1; done
	kill $menu 2>/dev/null
	got=$(cat "$work/out")
	if [ "$got" = "$want" ]; then
		echo "ok: $about"
	else
		echo "FAILED: $about: wanted $want, got $got"
		cat "$work/err"
		failed=1
	fi
}

pick "plain English" plain pla "" "" Return -l 7
pick "ه finds ة, printed as it was" المكتبة المكتبه "" "" Return -l 7
pick "the exact spelling is first" احمد احمد "" "" Return -l 7
pick "then other spellings" إحمد احمد Down "" Return -l 7
pick "then names that contain it" "تقرير أَحْمَد.pdf" احمد "Down Down" "" Return -l 7
pick "western digits find Arabic ones" "سنة ٢٠٠٤" 2004 "" "" Return -l 7
pick "old joined letters are found" "ﺳﻼﻡ" سلام "" "" Return -l 7
pick "the right arrow goes back in Arabic" سلام سلم Right ا shift+Return -l 7
pick "on one line it chooses the next item" إحمد احمد Right "" Return
exit $failed
