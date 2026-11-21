# CPU policy on pcquenza

Verified 2026-11-21: AMD P-state runs in active mode (`amd-pstate-epp`).
The running power-profiles-daemon manages frequency/EPP policy. cpupower,
tuned, and auto-cpufreq are inactive. The daemon is D-Bus activated; its
service is active but not explicitly enabled.

Inspect policy with `powerprofilesctl get`, `powerprofilesctl list`, and
`powerprofilesctl list-holds`. It changed from performance to balanced during
inspection, with all CPUs then reporting the powersave governor. This is
AMD P-state EPP operation, not a reason to force the performance governor.

On restore, install power-profiles-daemon and select the desired baseline with
`powerprofilesctl set balanced` or `powerprofilesctl set performance`. No new
service pins a governor. Generated daemon state is not copied: its saved
performance value differed from the live profile during inspection.

Scheduling is separate. `etc/scx_loader/config.toml` is the active config for
scx_cosmos in Gaming mode. Install it at `/etc/scx_loader/config.toml` with
scx_loader and scx_cosmos available. The service is enabled and active;
restore that with `systemctl enable --now scx_loader.service`.

This daemon-managed setup replaces the inactive `etc/default/cpupower` recipe.
