# RustyRig test data

Reproducible audio test recordings for the RustyRig
`recording.playback` graph source and independent modem receiver tests.

`tools/generate-modem-testdata.py` produces mono PCM16 WAV files at 16 kHz.
Includes a deterministic CW20 message fixture alongside digital modes.
The program never accesses a rig, PTT, radio device or FD5 TX channel.

```sh
make test
make install DESTDIR=/tmp/rustyrig-testdata-staging
make deb
```

Debian package: `rustyrig-testdata`.
Installed assets: `/usr/share/rustyrig/testdata/recordings/*.wav`.

Use separate packages and clearly attributed, redistributable assets for
any future recordings sourced from third parties. Original generated test
waveforms should remain distinguishable from on-air captures.
