#!/usr/bin/env bash

CONFIG_DIR="${CONFIG_DIR:-$HOME/.config/sketchybar}"
THEME="${POI_SKETCHYBAR_THEME:-$(cat "$CONFIG_DIR/current_theme" 2>/dev/null || echo machine)}"
source "$CONFIG_DIR/themes/$THEME.sh" 2>/dev/null || source "$CONFIG_DIR/themes/machine.sh"

MIC_ACTIVE="$(python3 - <<'EOF'
import ctypes
import ctypes.util


def fourcc(code):
    return int.from_bytes(code.encode("latin1"), "big")


class PropertyAddress(ctypes.Structure):
    _fields_ = [
        ("selector", ctypes.c_uint32),
        ("scope", ctypes.c_uint32),
        ("element", ctypes.c_uint32),
    ]


SYSTEM_OBJECT = 1
MASTER_ELEMENT = 0
GLOBAL_SCOPE = fourcc("glob")
INPUT_SCOPE = fourcc("inpt")
DEFAULT_INPUT = fourcc("dIn ")
DEVICES = fourcc("dev#")
STREAMS = fourcc("stm#")
RUNNING_SOMEWHERE = fourcc("gone")


def load_coreaudio():
    path = ctypes.util.find_library("CoreAudio")
    if not path:
        raise RuntimeError("CoreAudio not found")

    coreaudio = ctypes.CDLL(path)
    coreaudio.AudioObjectGetPropertyDataSize.argtypes = [
        ctypes.c_uint32,
        ctypes.POINTER(PropertyAddress),
        ctypes.c_uint32,
        ctypes.c_void_p,
        ctypes.POINTER(ctypes.c_uint32),
    ]
    coreaudio.AudioObjectGetPropertyDataSize.restype = ctypes.c_int32
    coreaudio.AudioObjectGetPropertyData.argtypes = [
        ctypes.c_uint32,
        ctypes.POINTER(PropertyAddress),
        ctypes.c_uint32,
        ctypes.c_void_p,
        ctypes.POINTER(ctypes.c_uint32),
        ctypes.c_void_p,
    ]
    coreaudio.AudioObjectGetPropertyData.restype = ctypes.c_int32
    return coreaudio


def read_uint32(coreaudio, object_id, selector, scope):
    value = ctypes.c_uint32(0)
    size = ctypes.c_uint32(ctypes.sizeof(value))
    address = PropertyAddress(selector, scope, MASTER_ELEMENT)
    error = coreaudio.AudioObjectGetPropertyData(
        object_id, ctypes.byref(address), 0, None, ctypes.byref(size), ctypes.byref(value)
    )
    return value.value if error == 0 else 0


def read_uint32_array(coreaudio, object_id, selector, scope):
    address = PropertyAddress(selector, scope, MASTER_ELEMENT)
    size = ctypes.c_uint32(0)
    error = coreaudio.AudioObjectGetPropertyDataSize(
        object_id, ctypes.byref(address), 0, None, ctypes.byref(size)
    )
    if error != 0 or size.value == 0:
        return []

    count = size.value // ctypes.sizeof(ctypes.c_uint32)
    values = (ctypes.c_uint32 * count)()
    mutable_size = ctypes.c_uint32(size.value)
    error = coreaudio.AudioObjectGetPropertyData(
        object_id, ctypes.byref(address), 0, None, ctypes.byref(mutable_size), values
    )
    return list(values) if error == 0 else []


try:
    coreaudio = load_coreaudio()
    devices = []

    default_input = read_uint32(coreaudio, SYSTEM_OBJECT, DEFAULT_INPUT, GLOBAL_SCOPE)
    if default_input:
        devices.append(default_input)

    for device_id in read_uint32_array(coreaudio, SYSTEM_OBJECT, DEVICES, GLOBAL_SCOPE):
        if device_id not in devices and read_uint32_array(coreaudio, device_id, STREAMS, INPUT_SCOPE):
            devices.append(device_id)

    print(1 if any(read_uint32(coreaudio, d, RUNNING_SOMEWHERE, GLOBAL_SCOPE) for d in devices) else 0)
except Exception:
    print(0)
EOF
)"

if [ "$MIC_ACTIVE" = "1" ]; then
  sketchybar --set "$NAME" \
    drawing=on \
    icon="󰍬" \
    icon.color="$DANGER" 
else
  sketchybar --set "$NAME" \
    drawing=on \
    icon="󰍬" \
    icon.color="$MUTED" 
fi
