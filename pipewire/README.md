# PipeWire audio

Use the packaged PipeWire and WirePlumber configuration. No custom audio
drop-ins are currently needed. The old `99-gaming-quantum.conf` and
`99-gaming-buffer.conf` files were removed from both this repository and the
live user configuration after the review below.

The host uses `pipewire`, `pipewire-pulse`, and WirePlumber. Its
`pipewire.socket` and `pipewire-pulse.socket` user units are enabled. Reproduce
that socket activation with:

```sh
systemctl --user enable --now pipewire.socket pipewire-pulse.socket
```

Configuration changes take effect at the next audio-service restart; a reboot
will apply them. The running audio services were left uninterrupted during
cleanup. The `pactl` commands
used by the X11 desktop and audio helper work through `pipewire-pulse`.

## Audio review — 2026-11-21

Preference: sound quality before CPU usage or latency. EasyEffects was inspected
but not changed. Notifications and device profiles were not changed.

### PipeWire cleanup

The removed drop-ins contained these overrides:

| Setting | Previous value | Reason for removal |
| --- | --- | --- |
| `default.clock.rate` | 48000 | Already the default. |
| `default.clock.max-quantum` | 2048 | Already the effective packaged default on this host. |
| `default.clock.quantum` | 512 | A lower fallback buffer than the default 1024, without a fidelity benefit. |
| `default.clock.min-quantum` | 256 | An extra restriction on client buffer negotiation; no demonstrated need. |
| `pulse.min.req` | 256/48000 | Already the default. |
| `pulse.min.quantum` | 256/48000 | Already the default. |
| `pulse.default.req` | 512/48000 | A shorter default request than the upstream 960/48000, without a fidelity benefit. |

This restores normal buffer negotiation; it does not force every application
to use 1024 frames. The graph quantum is a processing interval, not the total
application-to-headphones latency. Larger buffers can tolerate scheduling
delays but do not improve frequency response or bit depth.

`pw-config paths` confirmed that only the packaged configuration remains for
both services. A temporary isolated PipeWire server, without WirePlumber or
hardware devices, verified the compiled defaults: 48000 Hz, quantum 1024,
minimum 32, maximum 2048. The live settings remain those of the current
session until the services restart. Original live files were backed up under
`/tmp/audio-quality-backup-2026-11-21/`; this backup is temporary and may be
cleared on reboot. The deleted tracked files also remain available in Git.

The active graph before cleanup ran at 48 kHz. Playback used 2048 frames
(42.7 ms) and capture used 512 frames (10.7 ms), despite the 512-frame default.
An eight-second `pw-top` sample showed zero errors for all displayed nodes.
This was a short observation during normal playback, not a gaming/load stress
test. The multiband compressor was the largest visible playback DSP workload,
around 1.1 ms per 42.7 ms cycle in the final sample. There was no evidence of
CPU starvation requiring aggressive scheduling or buffer changes.

Keep the working 48 kHz graph and default resampler quality 4. Spotify exposed
a 44.1 kHz stream, so rate conversion can be necessary. Higher sample rates or
automatic rate switching are not automatically better, particularly with
simultaneous playback, capture, and 48 kHz voice processing. PipeWire documents
the default resampler as already having artifacts below audibility; raising
its quality trades more CPU, latency, and ringing for a sharper cutoff. No
audible deficiency was established here, so no speculative override was added.

The analog device negotiated stereo S32_LE at 48 kHz; its ALSA property reports
16 resolution bits. The transport container size does not establish the DAC's
effective resolution or measured analog performance. Do not force a sample
format or enable high sample rates solely because the format name is larger.

Realtime scheduling already works: the PipeWire data thread used FIFO priority
88 and the PulseAudio/EasyEffects data threads used FIFO priority 83. The
`@audio` limits in `/etc/security/limits.d/20-audio.conf` do not apply to this
user, who is not in that group. No group or system limits changes are needed.
ALSA period counts and ringbuffer capacity are negotiated defaults, not local
overrides; capacity alone is not a measurement of playback latency.

### EasyEffects findings — unchanged

The actual playback links were:

`Easy Effects Sink → Filter → Multiband Compressor → Compressor → Stereo Tools
→ Limiter → Level Meter → Equalizer → physical output`.

- **EQ follows the limiter.** EQ boosts can increase peaks after limiting, so
  the limiter's -2.8 dB threshold is not a guaranteed final output ceiling.
  The EQ has a -2.7 dB preamp and positive bands, but clipping was not measured.
  Consider a final limiter after EQ if peak protection is the intent.
- **Two compressors change dynamics.** The multiband compressor and the
  additional parallel compressor can be intentional for quiet listening or
  loudness, but they do not preserve the recording's original dynamics. A
  level-matched listening comparison is needed before calling either useless.
- **Stereo Tools modifies mid/side levels.** `mlev=1` and `slev=0.9` are
  +1 dB mid and +0.9 dB side gains, not linear multipliers. Their 0.1 dB
  difference only slightly changes relative stereo width, while both add
  gain. Verify that this small adjustment warrants a separate processor.
  This is not a PipeWire channel-map setting.
- **Limiter dithering is applied before later DSP.** Playback uses 24-bit
  dithering and capture uses 16-bit dithering, followed by floating-point
  processing or volume conversion. Dither normally belongs at the final
  reduction to a lower integer precision. Its usefulness here is questionable.
- **The limiter has no oversampling configured.** It should not be treated
  as a verified true-peak limiter. Consider true-peak operation only if that
  is the intended protection; it adds processing and delay.
- **Broken DeepFilterNet stage removed after review.** Session logs reported
  missing LADSPA controls and that the selected model was not installed.
  It was removed from the active microphone chain and the autoloaded preset.
  RNNoise now connects directly to the gate. Before/after snapshots verified
  that all other input and playback parameters remained unchanged.
- **Use one denoiser at a time.** Stacking denoisers plus a gate can remove
  speech detail and add delay. RNNoise remains the selected microphone denoiser.
- **The de-esser is bypassed.** It remains in the microphone plugin list but
  its stored `bypass=true` means it is not doing the expected de-essing.
- **Capture is not universally processed.** `processAllInputs=false`; apps
  using the physical source directly can bypass the effects. Explicitly
  selecting Easy Effects Source in an app is different from assuming every
  microphone client is filtered.
- **Autoload mismatch was corrected after this review.** Front-mic autoload
  now selects `fifine_masc_voice_noise_reduction`. Headphone autoload selects
  `MMX 330 PRO - GentleDynamics + EQ`, a separate snapshot of current playback
  parameters including the EQ absent from the saved GentleDynamics preset.
  Current scalar/enum playback values were read through the EasyEffects local
  socket using the installed version's schema; no effects were reloaded.
  Bindings and their target presets are preserved under `../easyeffects/`.
  The rear microphone route still needs review when its cable moves. The
  permanently connected rear line-out now selects `Edifier MR3 - GentleDynamics`,
  a copy of the current playback snapshot without the headphone equalizer.
  This preserves the intended dynamics processing on speakers without applying
  headphone EQ. The active route was not switched to test it audibly.
- **Both inactivity timers are disabled.** The input effects run even with
  no recording app visible. This costs CPU and power but may deliberately
  avoid wake-up delays. No quality-driven reason to change this was found.

The front microphone jack still emits unstable presence events. The previous
custom ACP workaround was rolled back after a headphone-channel regression;
it is not part of this setup. Testing the rear jacks remains the next hardware
diagnostic step.

References:
[PipeWire properties](https://docs.pipewire.org/page_man_pipewire-props_7.html),
[Pulse compatibility buffering](https://docs.pipewire.org/page_module_protocol_pulse.html),
[WirePlumber ALSA configuration](https://pipewire.pages.freedesktop.org/wireplumber/daemon/configuration/alsa.html),
and the [EasyEffects 8.3.2 source](https://github.com/wwmm/easyeffects/tree/v8.3.2/src).

### Follow-up: denoiser research and equipment

Equipment: Beyerdynamic MMX 330 PRO headset and Edifier MR3 speakers. The user
intends the compression to expose quiet details and reduce loudness differences;
the compressors are therefore purposeful, not redundant solely because there
are two. Preserving an EQ is not evidence that it is correct for these devices.
Likewise, the microphone preset's Fifine name does not establish suitability
for the MMX microphone. No microphone effect settings were changed.

The reported microphone nuisances are background voices and breathing. General
speech enhancement does not provide a reliable identity-based separation of
the user from overlapping speakers. Evaluate background speech alone and
overlapping the user's speech separately. Breathing suppression must be checked
against consonant/quiet-speech loss, with mechanical wind/pop noise considered
separately. The user prefers one guided recording followed by automated offline
comparisons rather than manually changing filters. No recording has been made
or microphone filter changed for this comparison.

Quality-first testing candidates are DPDFNet (HushMic LADSPA, directly supported
by this EasyEffects version), DeepFilterNet3, and the existing RNNoise baseline.
The DPDFNet authors report stronger results than RNNoise and DeepFilterNet3
on their evaluation set and DNS4 metrics, but those scores do not identify the
best model for this user's voice. HushMic's separate comparison has only three
constructed clips, with one voice and no versioned scoring run; it is supporting
evidence rather than a general ranking. Its integration reports 80 ms processing
delay. DeepFilterNet documents a 20 ms minimum LADSPA delay; the RNNoise design
targets approximately 10 ms lookahead. These are not comparable measurements
of complete EasyEffects end-to-end latency.

Use one denoiser at a time, compare identical speech/noise material at matched
levels, and include unprocessed speech to check for lost consonants and voice
coloration. Speaker leakage requires consideration of echo cancellation as
well as noise suppression. No additional denoiser packages or services were
installed during research. The broken DeepFilterNet stage was subsequently
removed at the user's request, without changing the other effect parameters.

Sources: [DPDFNet paper](https://arxiv.org/html/2512.16420v1),
[HushMic comparison and its limitations](https://github.com/Fovty/HushMic/blob/main/docs/comparison.md),
[EasyEffects plugin integration](https://github.com/Fovty/HushMic/blob/main/docs/usage.md#using-the-plugin-in-easyeffects),
[DeepFilterNet LADSPA](https://github.com/Rikorose/DeepFilterNet/blob/main/ladspa/README.md),
[RNNoise design](https://jmvalin.ca/demo/rnnoise/).
