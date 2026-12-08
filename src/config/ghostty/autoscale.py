#!/usr/bin/env python3
"""Auto-scale and manually adjust Ghostty font-size via user.conf + SIGUSR2."""

import fcntl
import os
import re
import signal
import struct
import sys
import termios

USER_CONF = os.path.expanduser("~/.config/ghostty/user.conf")
MIN_PT = 7
MAX_PT = 26
BASE_PX_PER_PT_X = 77.0  # 846px / 11pt at default 100x34 window
BASE_PX_PER_PT_Y = 60.0  # 660px / 11pt at default 100x34 window
HYSTERESIS = 0.75


def read_current_pt(path: str = USER_CONF) -> float:
    try:
        with open(path, "r", encoding="utf-8") as f:
            for line in f:
                m = re.match(r"^\s*font-size\s*=\s*([0-9]+(?:\.[0-9]+)?)", line)
                if m:
                    return float(m.group(1))
    except OSError:
        pass
    return 11.0


def write_pt(new_pt: int, path: str = USER_CONF) -> None:
    new_pt = max(MIN_PT, min(MAX_PT, int(new_pt)))
    lines = []
    replaced = False
    try:
        with open(path, "r", encoding="utf-8") as f:
            for line in f:
                if re.match(r"^\s*font-size\s*=", line):
                    lines.append(f"font-size = {new_pt}\n")
                    replaced = True
                else:
                    lines.append(line)
    except OSError:
        pass
    if not replaced:
        lines.append(f"font-size = {new_pt}\n")
    tmp = f"{path}.tmp.{os.getpid()}"
    os.makedirs(os.path.dirname(path), exist_ok=True)
    with open(tmp, "w", encoding="utf-8") as f:
        f.writelines(lines)
    os.replace(tmp, path)


def find_ghostty_pids() -> list[int]:
    # 1. Walk parent chain first so we signal our own Ghostty window's process.
    pid = os.getppid()
    seen = set()
    while pid > 1 and pid not in seen:
        seen.add(pid)
        try:
            comm = open(f"/proc/{pid}/comm", "r", encoding="utf-8").read().strip()
            if comm == "ghostty":
                return [pid]
            ppid = 0
            for line in open(f"/proc/{pid}/status", "r", encoding="utf-8"):
                if line.startswith("PPid:"):
                    ppid = int(line.split()[1])
                    break
            pid = ppid
        except OSError:
            break

    # 2. Fallback (e.g. systemd transient scope): signal user's ghostty processes.
    uid = os.getuid()
    pids = []
    try:
        for entry in os.listdir("/proc"):
            if not entry.isdigit():
                continue
            p = int(entry)
            try:
                st = os.stat(f"/proc/{p}")
                if st.st_uid != uid:
                    continue
                comm = open(f"/proc/{p}/comm", "r", encoding="utf-8").read().strip()
                if comm == "ghostty":
                    pids.append(p)
            except OSError:
                continue
    except OSError:
        pass
    return pids


def signal_ghostty() -> None:
    for pid in find_ghostty_pids():
        try:
            os.kill(pid, signal.SIGUSR2)
        except OSError:
            pass


def compute_target_pt(xpx: int, ypx: int, cur_pt: float) -> int | None:
    if xpx < 100 or ypx < 100:
        return None
    raw = min(xpx / BASE_PX_PER_PT_X, ypx / BASE_PX_PER_PT_Y)
    raw = max(float(MIN_PT), min(float(MAX_PT), raw))
    if abs(raw - cur_pt) < HYSTERESIS:
        return None
    target = max(MIN_PT, min(MAX_PT, int(round(raw))))
    if target == int(round(cur_pt)):
        return None
    return target


def read_tty_pixels() -> tuple[int, int]:
    fd = -1
    try:
        fd = os.open("/dev/tty", os.O_RDONLY)
        _, _, xpx, ypx = struct.unpack(
            "HHHH", fcntl.ioctl(fd, termios.TIOCGWINSZ, bytes(8))
        )
        return xpx, ypx
    except OSError:
        return 0, 0
    finally:
        if fd >= 0:
            os.close(fd)


def main() -> int:
    args = sys.argv[1:]
    if not args or args[0] == "--winch":
        xpx, ypx = read_tty_pixels()
        cur = read_current_pt()
        target = compute_target_pt(xpx, ypx, cur)
        if target is not None:
            write_pt(target)
            signal_ghostty()
        return 0

    cmd = args[0]
    if cmd == "get":
        print(int(round(read_current_pt())))
        return 0
    if cmd == "reset":
        write_pt(11)
        signal_ghostty()
        return 0
    if cmd == "set" and len(args) >= 2:
        try:
            val = int(round(float(args[1])))
        except ValueError:
            print("Usage: fontsize <number|+|-|reset|auto|off>", file=sys.stderr)
            return 2
        write_pt(val)
        signal_ghostty()
        return 0
    if cmd == "step" and len(args) >= 2:
        delta = int(args[1])
        write_pt(int(round(read_current_pt())) + delta)
        signal_ghostty()
        return 0
    return 2


if __name__ == "__main__":
    raise SystemExit(main())
