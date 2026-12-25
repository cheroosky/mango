v=$1; anim=$2; ulimit -c 0; W=$PWD/out/$v-anim$anim; mkdir -p $W/rt; chmod 700 $W/rt
export XDG_RUNTIME_DIR=$W/rt HOME=$W WLR_BACKENDS=headless WLR_HEADLESS_OUTPUTS=2 WLR_LIBINPUT_NO_DEVICES=1 LIBGL_ALWAYS_SOFTWARE=1 WLR_RENDERER_ALLOW_SOFTWARE=1
cat > $W/c.conf <<C
border_px=12
border_radius=0
focus_color=0xff0000ff
border_color=0x0000ffff
root_color=0x000000ff
animations=$anim
layer_animations=0
warp_cursor=0
drag_warp_cursor=0
window_rule=is_floating:1,width:300,height:200,app_id:foot
C
B=$PWD/build-$v; LD_PRELOAD=$PWD/ci/shim.so $B/mango -c $W/c.conf >$W/log 2>&1 & M=$!
for i in $(seq 80); do s=$(ls $W/rt | grep -E '^wayland-[0-9]+$'); [ -n "$s" ] && break; sleep .1; done; export WAYLAND_DISPLAY=$s
[ -n "$s" ] && kill -0 $M || { echo "mango did not start"; tail -5 $W/log; exit 1; }
export MANGO_INSTANCE_SIGNATURE=$W/rt/mango-$M.sock; ls $W/rt
foot sh -c 'sleep 90' >$W/foot.log 2>&1 & F=$!; sleep 3
grim $W/1-start.png || { tail -5 $W/log; exit 1; }; $B/mmsg get all-clients > $W/info 2>&1
wlrctl pointer move -5000 -5000; wlrctl pointer move 640 360; sleep .5; $B/mmsg dispatch moveresize,curmove; sleep .3
for i in 1 2 3; do wlrctl pointer move 60 0; sleep .1; done; sleep 1; grim $W/2-drag-same-screen.png
for i in $(seq 12); do wlrctl pointer move 80 0; sleep .1; done; sleep 1.5; grim $W/3-drag-other-screen.png
kill -0 $M && echo "$v anim=$anim still running"; $B/mmsg get all-clients >> $W/info 2>&1; kill $F $M; wait 2>/dev/null
exit 0
