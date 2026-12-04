# RustyRig test data

Reproducible audio test recordings for the RustyRig
`recording.playback` graph source and independent modem receiver tests.

`tools/generate-modem-testdata.py` produces mono PCM16 WAV files at 16 kHz.
Includes deterministic CW20, IFKP1 and FSQ3 receive recordings alongside
existing digital modes. The IFKP/FSQ generators only produce local test
waveforms; they do not enable transmitting from RustyRig.
The program never accesses a rig, PTT, radio device or FD5 TX channel.

The OZ7IGY fixtures include a full **60-second** receive-only beacon cycle:

- `oz7igy-pi4-cw-fsk250-60s.wav` — original PI4 146-symbol burst
  (0–24.33 seconds), FSK Morse `OZ7IGY JO55WM` at 12 WPM with
  mark 800 Hz / space 550 Hz, and 800 Hz unmodulated carrier
- `oz7igy-pi4-cw-fsk400-60s.wav` — identical timing and call,
  with 400 Hz Morse FSK shift (space 400 Hz)

These fixtures independently reproduce the published PI4 vector and
beacon timings. They are **not** off-air recordings or live transmitters.
The GPLv3 `rrmodem-pi4` worker tests its known-call correlation against
these WAVs; the GPLv2 CW worker tests its dual-tone FSK reception separately.
The recordings only appear with the optional `rustyrig-testdata` package.


```sh
make test
make install DESTDIR=/tmp/rustyrig-testdata-staging
make deb
```

Debian package: `rustyrig-testdata`.
Installed assets: `/usr/share/rustyrig/testdata/recordings/*.wav`.
The fixture generator is installed separately at
`/usr/share/rustyrig/testdata/tools/generate-modem-testdata.py` so
optional decoder integration tests can locate it. Neither the WAV files
nor the generator is installed by `rustyrig-fw` or `rustyrig-modems`.

Use separate packages and clearly attributed, redistributable assets for
any future recordings sourced from third parties. Original generated test
waveforms should remain distinguishable from on-air captures.
