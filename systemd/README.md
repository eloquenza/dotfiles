# Current service choices

## Time synchronization

On pcquenza, verified 2026-11-21, `systemd-timesyncd.service` is enabled and
active. It replaces the old `ntpd/` configuration. There are no local
timesyncd overrides: `/etc/systemd/timesyncd.conf` contains only the `[Time]`
section and commented distribution defaults. No fixed server list is pinned
in this repository; preserve the distribution's defaults and network-provided
time servers.

Enable the selected implementation on a restored system with:

```sh
systemctl enable --now systemd-timesyncd.service
```

The adjacent `list-of-services.txt` records installed system and user service
unit files and enablement as of 2026-11-21, not running-service state. Refresh
it with `python3 systemd/update-service-inventory.py` from a normal user
session. Generated units and masks are retained; transient units are excluded.
This is an inventory, not a bulk enablement recipe.
