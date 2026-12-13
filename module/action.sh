MODPATH="${0%/*}"
EGL=$(getprop persist.graphics.egl)
if [ "$EGL" = angle ]; then
  resetprop -pd persist.graphics.egl
else
  setprop persist.graphics.egl angle
fi
sh "$MODPATH/service.sh"
grep -oE '\[.*\]' "$MODPATH/module.prop"
