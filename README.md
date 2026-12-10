# MASHUP for Octatrack

**For the Elektron Octatrack MKII, OS 1.40C only.**

[MASHUP for Digitakt](https://github.com/ClaidArremer/digitakt-mashup) on the Octatrack: beat-repeats, scrambles, half time, rolls, backspin and
FLUX on the main outs, played from the trig keys while the sequencer runs on underneath. A module for
[octabam](https://github.com/sambanks/octabam). You build it into an image from your own copy of OS 1.40C.

**It needs [MOCKTRON](https://github.com/ClaidArremer/octatrack-mocktron) in the same build:** MASHUP's sound is mixed into the main outs by
MOCKTRON's DSP code. Install both repos into your octabam checkout.

By Robbie (designed and tested on an Octatrack MKII). GPL-3.0.

> **Status: build 38** (10 Dec 2026), the build running on Robbie's Octatrack.

> **Also for the Octatrack, each in its own repo:** [OCTASEQ](https://github.com/ClaidArremer/octatrack-octaseq) (sequencer types, an arp and a scale keyboard), [DIGISLICE](https://github.com/ClaidArremer/octatrack-digislice) (a slice machine for sample chains), [MOCKTRON](https://github.com/ClaidArremer/octatrack-mocktron) (a master stage on the main outs) and [SHAMPLE](https://github.com/ClaidArremer/octatrack-shample) (record the main outs to the card). Each builds on its own, or together in one image.

> Unofficial and unsupported, not made or endorsed by Elektron. Flashing a non-official OS is at your own
> risk: see octabam's [BUILDING.md](https://github.com/sambanks/octabam/blob/main/docs/guide/BUILDING.md) for recovery. Built images contain
> Elektron's OS: never share them. Share this source instead.

## MASHUP (a trig mode: FUNC + UP / DOWN)

The Digitakt's MASHUP on the Octatrack. **FUNC + UP / DOWN** to **MASHUP** (where DELAY CONTROL was): the trig keys play back the last few seconds of the main mix while you hold them, in time, and the sequencer runs on underneath, so letting go drops you back exactly where the music would have been. Everything starts on the next 16th and returns on the 16th after you let go (with the sequencer stopped, at once).

| key | | key | |
|---|---|---|---|
| 1 | **SCRAMBLE** (random 16ths of the last bar) | 9 | repeat the last **1/2 bar** |
| 2 | **SCRAMBLE 1/8** | 10 | **1/4** |
| 3 | **SCRAMBLE + REV** (a third backwards) | 11 | **1/8** |
| 4 | **SCRAMBLE MIX** (random 16ths and 8ths, a third backwards) | 12 | **1/16** |
| 5 | **ACCEL** (each pass shorter, into a buzz; alone, from a 1/4) | 13 | **1/32** |
| 6 | **DECEL** (each pass longer, reaching back, up to 4x) | 14 | **1/8 triplet** |
| 7 | **ROLL** (1/4, 1/8, 1/16, then 1/32, a beat each) | 15 | **HALF-TIME** (with a repeat: at half speed) |
| 8 | **BACKSPIN** | 16 | **FLUX** (backwards from the moment you press; with a repeat: it plays backwards) |

- **Combinations:** two lengths alternate; ACCEL + DECEL = **BOUNCE** (shorter and shorter, back out, again); ACCEL / DECEL with a length or ROLL start from it; SCRAMBLE + a length scrambles slices of that length; a length + HALF-TIME = the repeat at half speed; a length + FLUX = the repeat backwards; BACKSPIN + HALF-TIME = SLOW SPIN; BACKSPIN + FLUX = TAPE START; FLUX + HALF-TIME = backwards at half speed.
- **The screen** (the trig mode panel, bottom right) names what the held keys play (`1/4 BOUNCE REV`) and shows the sixteen keys, held ones filled. **The trig LEDs**, by family: the scrambles green, ACCEL / DECEL / ROLL / BACKSPIN yellow, the lengths red (brighter as they get shorter), HALF-TIME and FLUX yellow; held keys bright.
- **Main outputs only.** MASHUP plays the live mix after MOCKTRON back to the main outs, so nothing is processed by MOCKTRON twice and the CUE bus is untouched. USB audio (MAIN) and SHAMPLE / STEM REC hear MASHUP as the outputs do (build 30; the track recorders with SRC3 MAIN may not); its own memory keeps the live mix, so it never repeats itself.
- DELAY CONTROL gives up its place in the trig mode list (the DELAY effect itself is untouched).

More in `octabam/modules/mashup/README.md`.

## Build and install

You need an [octabam](https://github.com/sambanks/octabam) checkout set up as in its [BUILDING.md](https://github.com/sambanks/octabam/blob/main/docs/guide/BUILDING.md),
with your own copy of OS 1.40C (made and tested with octabam at `ad1523f2`, 5 Dec 2026). Install [octatrack-mocktron](https://github.com/ClaidArremer/octatrack-mocktron) too (its own install script). MASHUP uses octabam's USB, STEM REC and MEMORY modules; with [SHAMPLE](https://github.com/ClaidArremer/octatrack-shample) in the same checkout, the two share one small STEM REC patch (`stems-hooks.patch`), whichever is installed first.

```bash
scripts/install-into-octabam.sh /path/to/octabam     # copies the module, its patches and the remix in
cd /path/to/octabam
make image REMIX=mashup-mocktron BUILD=1 VERSION=MASHUP1
```

This writes:
- `out/OCTATRACK_MASHUP1.bin`: copy it to the CF card root, then PROJECT > SYSTEM > OS UPGRADE.
- `out/OCTATRACK_OS1.40C_MASHUP1.syx`: the same image, for flashing over MIDI.

Raise BUILD each time you flash. `remixes/mashup-mocktron` is the stock Octatrack with MASHUP and MOCKTRON added, and
SPRING REVERB taken off the effect lists: MOCKTRON's DSP code needs room, and the Octatrack makes room by
giving up a stock effect's (the other 13 stay). To put it in a remix of your own, add `"MASHUP"`, `"MOCKTRON"` and what they need to the remix's `modules` (with `"STEM REC"`
listed before `"MASHUP"`, so STEM REC's recording memory stays at the top, where it expects it), and take at least one stock
effect off both FX choosers (see octabam's [COMPOSING.md](https://github.com/sambanks/octabam/blob/main/docs/guide/COMPOSING.md) and `remixes/mashup-mocktron/remix.py`).

To go back to stock, flash Elektron's OS 1.40C.

> Unofficial and unsupported, not made or endorsed by Elektron. Flashing a non-official OS is at your own
> risk: see octabam's [BUILDING.md](https://github.com/sambanks/octabam/blob/main/docs/guide/BUILDING.md) for recovery. Built images contain
> Elektron's OS: never share them. Share this source instead.

## Credits

- After Robbie's [MASHUP for Digitakt](https://github.com/ClaidArremer/digitakt-mashup); FLUX after Traktor's Flux mode.
- USB audio is octabam's USB module (markandrus, Sam Banks, Bryan T); the frame hook is in octabam's STEM REC by [yvesrosius](https://github.com/yvesrosius).
- Firmware addresses are from octabam's reverse-engineering notes (`docs/firmware/`).

## Licence

GPL-3.0. See [LICENSE](LICENSE).
