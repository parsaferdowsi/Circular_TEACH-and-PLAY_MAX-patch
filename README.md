# Teach and Play

A Max patch for live performance. First you teach it short phrases on stage, then you play. When a phrase comes back, the patch recognizes it, and your own recordings of it sound with you.

It starts with nothing: every sound comes from what you play during the performance, or from recordings that you load yourself.

Made for *Circular Music No. 1* by Parsa Ferdowsi, but it knows nothing about that piece. It works with any phrases and any instrument.

## What it does

- **Teaching.** You record up to 12 phrases ("boxes"), each one or more times. The electronics are silent.
- **Samples.** You play a phrase again. The patch compares it with your takes, and a take of the same phrase joins you. It can sound in a place of its own: a room, an ambient sound, or both.
- **Drone.** Pure tones, taken from the strongest partials of your sound. It grows slowly with every phrase.
- **Fragments.** The takes are cut into small slices, which answer in your silences. How loud, high, bright and fast you play decides which slices are chosen. A map shows all slices; you can listen to them with the mouse and mark the ones to use.
- **Processing.** EQ, reverb, time-stretch, pitch, speed and shimmer. The settings can change with every chord that you play.

## What you need

- [Max 9](https://cycling74.com)
- Two free packages, from the Package Manager in Max (*File > Show Package Manager*):
  - **FluCoMa** (Fluid Corpus Manipulation)
  - **HISSTools Impulse Response Toolbox** (HIRT)
- A microphone, an audio interface and two loudspeakers. For trying it out, a sound file and headphones are enough.

## Installing

1. Download this folder: *Code > Download ZIP*, then unpack it.
2. Install the two packages and restart Max.
3. Open `teach_and_play.maxpat`. Keep all the files together in one folder.

## First try, with a sound file

Use a recording in which a few short phrases come back, with silences between them.

1. In section 1, choose **a file**, then press **open file**.
2. Set **how many** boxes you need, and check that **BOXES** is on.
3. Drag over one phrase in the waveform, turn on **LOOP**, then press **TEACH**. The highlighted part plays round and round.
4. Press **R** to start recording and **R** again to stop. Two takes of each phrase are better than one.
5. Press **N** for the next box, highlight another phrase, and record it in the same way.
6. Turn off **LOOP**, click in the waveform where the playing should start, then press **PLAY**. When a phrase that you taught comes back, a take joins it after a few seconds.
7. Turn on **DRONE** or **FRAGMENTS** and listen.

To play live, choose **microphone** instead. A MIDI pedal can replace the keys R and N.

[HOW_TO_USE.md](HOW_TO_USE.md) explains every control.

## Good to know

- **No sounds are included.** Put your own in with the *load* buttons: impulse responses for rooms, field recordings for ambient sounds.
- **Your sounds stay yours.** Takes, loaded sounds and settings are saved in this folder, but Git ignores them, so they are not uploaded by accident.
- **Feedback.** There is no protection against it. Start softly, and keep the loudspeakers away from the microphone.
- The patch has one input. Mix several microphones into one before it.
- It has been tested only on a Mac.
