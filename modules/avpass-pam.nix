# AVEST AvPass USB token as a second PAM authentication factor.
#
# The token (USB ID c1a5:0502) speaks a proprietary HID protocol: commands are
# sent via SET_FEATURE report 0 ([02 sub ...]) and responses are read back via
# GET_FEATURE report 0 ([00 02 status data...]). Possession check = handshake:
#   [02 01] — open session (00 = ok, 11 = already open)
#   [02 0a] — status 00 + data 08 01
#   [02 13] — status 00 + data 0f 01
{
  pkgs,
  config,
  ...
}:
let
  avpassCheck = pkgs.writeScript "avpass-check" ''
    #!${pkgs.python3}/bin/python3
    import fcntl
    import glob
    import sys
    import time

    VID_PID = "0003:0000c1a5:00000502"
    SERIAL = "AVP5080030161"

    _IOC = lambda nr, size: (3 << 30) | (size << 16) | (0x48 << 8) | nr
    IOC_SET = _IOC(0x06, 65)  # HIDIOCSFEATURE(65)
    IOC_GET = _IOC(0x07, 65)  # HIDIOCGFEATURE(65)

    def fail(msg):
        print(f"avpass: {msg}", file=sys.stderr)
        sys.exit(1)

    def find_hidraw():
        for dev in sorted(glob.glob("/sys/class/hidraw/hidraw*")):
            try:
                with open(dev + "/device/uevent") as f:
                    uev = f.read().lower()
                if VID_PID not in uev:
                    continue
                with open(dev + "/device/../../serial") as f:
                    if f.read().strip() != SERIAL:
                        continue
                return "/dev/" + dev.rsplit("/", 1)[1]
            except OSError:
                continue
        fail("AvPass token not found — plug it in and try again")

    def xfer(fd, payload):
        sbuf = bytes([0]) + payload
        fcntl.ioctl(fd, IOC_SET, sbuf)
        time.sleep(0.25)
        gbuf = bytearray(65)
        fcntl.ioctl(fd, IOC_GET, gbuf)
        return bytes(gbuf)

    def check(resp, want_data, what):
        if resp[1] != 0x02:
            fail(f"{what}: invalid protocol byte")
        if resp[2] != 0x00:
            fail(f"{what}: status {resp[2]:02x} (expected 00)")
        if resp[3:3 + len(want_data)] != want_data:
            fail(f"{what}: data {resp[3:8].hex()} != {want_data.hex()}")

    def main():
        path = find_hidraw()
        try:
            fd = open(path, "rb+", buffering=0)
        except OSError as e:
            fail(f"failed to open {path}: {e}")
        try:
            r = xfer(fd, bytes([0x02, 0x01]) + bytes(62))
            if r[2] not in (0x00, 0x11):
                fail(f"session open: status {r[2]:02x}")
            r = xfer(fd, bytes([0x02, 0x0A]) + bytes(62))
            check(r, bytes([0x08, 0x01]), "command 0a")
            r = xfer(fd, bytes([0x02, 0x13]) + bytes(62))
            check(r, bytes([0x0F, 0x01]), "command 13")
        except OSError as e:
            fail(f"token I/O error: {e}")
        finally:
            fd.close()
        print("avpass: token recognized")
        sys.exit(0)

    if __name__ == "__main__":
        main()
  '';
in
{
  security.pam.services.sudo.rules.auth.avpass = {
    order = config.security.pam.services.sudo.rules.auth.unix.order - 10;
    control = "requisite";
    modulePath = "${pkgs.linux-pam}/lib/security/pam_exec.so";
    args = [ "${avpassCheck}" ];
  };
}
