case "$1" in
    "1")
	wlsunset -g 0.95 -T 10000 -t 2800 ;;
    "2")
	wlsunset -g 0.93 -T 10000 -t 2400 ;;
    "3")
	wlsunset -g 0.90 -T 10000 -t 2125 ;;
    *)
	wlsunset -g 0.95 -T 10000 -t 2800 ;;
esac
