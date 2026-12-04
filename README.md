# RustyRig test data

Reproducible audio test recordings for the RustyRig
`recording.playback` graph source and independent modem receiver tests.

`tools/generate-modem-testdata.py` produces mono PCM16 WAV files at 16 kHz.
Includes deterministic CW20, IFKP1 and FSQ3 receive recordings alongside
existing digital modes. The IFKP/FSQ generators only produce local test
waveforms; they do not enable transmitting from RustyRig.
The program never accesses a rig, PTT, radio device or FD5 TX channel.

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
