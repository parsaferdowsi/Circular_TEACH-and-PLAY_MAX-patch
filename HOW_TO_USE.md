# Teach and Play

First you teach the boxes, then you play them. The patch recognises the box that you play, and a recording of the same box sounds with you. Teaching can be the opening of the piece: the electronics are silent while you teach.
It needs Max 9 and the free packages FluCoMa and HISSTools Impulse Response Toolbox (HIRT).

## The window
From top to bottom; scroll down for the last part.
- **The bar at the top**: TEACH, PLAY, STOP, what is happening now, SOUND and the level of everything.
- **1 INPUT AND RECORDING**: the microphone or a file, how the patch listens, and recording takes.
- **2 SOUNDS**: the boxes with their places beside them, the drone, the fragments.
- **3 PROCESSING**: EQ, reverb, time and pitch, shimmer, for you, the boxes, the drone and the fragments side by side.

## Before the concert
1. Open `teach_and_play.maxpat`. Set **how many boxes**.
2. Click a box in the list. Choose a **place** for it, if you like: what you teach on the stage will come back in that place. You make places right beside the boxes (see Places).
3. **load a recording**, if you have one of this box from another place or time. You can load more than one. It is heard as it is.
4. **pedal 1** and **pedal 2**: press a pedal; its number appears beside them. Type the numbers in.

## Teaching
Press **TEACH**. Pedal 1 (or the key R) starts and stops a take. Pedal 2 (or N) goes to the next box. Two takes of every box are much better than one.
- Press pedal 1 twice quickly to throw the take away.
- A take is ready about a second or two after you stop. You can go on at once.
- After the last box, pedal 2 begins the playing part. **PLAY** does the same at any moment.
- Every take is also a file in the folder `takes`.
- **TAKES OF BOX ...** (under the boxes) lists the takes of the chosen box. Click a take to hear it as it sounds in the piece; click again to stop. Click its cross twice to delete it: **the file is deleted for good**. A recording that you loaded is only taken out; its file stays.
- If you delete a take in the Finder, it leaves its box after about two seconds (not while PLAY is on or a take is being recorded).
- **throw away the last take**, **clear this box** and **clear all takes** only stop using the takes. Their files stay in the folder.

## Playing
Play the boxes in any order. After a few seconds the place opens softly; when the patch is sure, a take or recording of the same box joins in. If a box has several, they take turns.
- **Pedal 1**: the electronics are silent; once more, and they listen again.
- **ON** beside BOXES: the patch works out which box you play. Off: it does not compare your playing with the takes, which saves work for the computer, and no take and no place sounds. The drone, the EQ and the steps still work, and FRAGMENTS chooses from the slices of all boxes. If you switch it on in the middle of a phrase, it begins with the next one.
- **Pedal 2** (or N) moves the piece forward: first press the DRONE, second press the FRAGMENTS as well, third press ends both. The two TURN ON buttons do the same, one by one.
- FRAGMENTS: slices of the same box play in your silences.
- A box with takes is recognised by its takes. A box without takes is recognised by the recordings that you loaded.
- **the same box: from**: higher is stricter. Lower it if boxes are not recognised.
- **you play above**: just above the noise of the room.

## Places
Places are made beside the boxes. A place is a room, an ambient sound, or both.
1. **THE ROOM**: *load ...* an impulse response. **how much room**: 0 % is only the instrument, 100 % only the room.
2. **THE AMBIENT SOUND**: *load ...* a field recording. Its first minute goes round and round. **its level** is how loud it is.
3. **TRY IT**: listen to the last take of the chosen box (or a part of the file, if there is no take), only the ambient sound, or yourself, live. Press again to stop. The sliders work while you listen. For *yourself, live*, use headphones.
4. Type a name and press **SAVE THIS PLACE**. The place is in the list of every box at once.
- To change a place, choose it, change it and save it with the same name. Boxes that use it change too.
- Files that you load are copied to the folders `impulse responses` and `ambient sounds`, so the originals may move. Files over 300 MB are not copied; leave those where they are.
- **delete** removes a place from the list; its sound files stay.
- You cannot try a place while TEACH or PLAY is on, and TEACH and PLAY stop a trial.

## The phrases of a file
**find the phrases** listens to the open file and draws its phrases under the waveform. The same letter and colour mean the same phrase. They are kept in the folder `analysis` and come back with the file.

## The map of the slices
**THE MAP** in FRAGMENTS opens a window in which every slice is a dot, in the colour of its box.
- **left to right** and **bottom to top**: what the position means: pitch, brightness or loudness. The few strangest slices are drawn at the edge.
- **LISTEN**: click a dot to hear it, or hold the button and move over the dots. The level and the processing are those of FRAGMENTS, but without the hard cuts; each dot fades into the next. Not while a take is being recorded.
- **MARK**: draw around some dots. FRAGMENTS then uses only the marked ones. You can draw several areas; they add up. With no area, FRAGMENTS uses all slices.
- With BOXES on, FRAGMENTS uses the marked slices of the box that you play. A box without marked slices stays silent; the line under the map tells you which.
- An area means a range of sound, for example high and bright. Slices of new takes that fall into it are marked too. An area is drawn only while its own two axes are chosen, but it always counts.
- The areas are kept when you close the patch. The keys R and N work only in the main window; the pedals always work.

## The drone
Pure tones, taken from the strongest partials of what you play, in your own tuning. It starts with the first phrase after you turn it on. Every phrase adds a few tones, whichever box it is, and the drone slowly becomes louder.
- **new tones a phrase**: how fast it grows. **tones at most**: when it is full, tones that you have not played for a while make room for new ones.
- **a tone enters in**: how slowly a tone comes in.
- **the ending lasts**: when you turn the drone off, it loses its tones one by one, the youngest first. The last two leave together.
- Phrases shorter than about 2.5 seconds add nothing. Pedal 1 silences the drone too; it comes back with the next press.
- STOP and TEACH end the drone at once.

## Processing
The third section of the window. While everything there is neutral, the sounds stay as they are.
- **on / off**: every effect has a switch beside its name, and every sound has one at the top of its column. Off means that the sound goes past untouched; your settings are kept. A pale switch: the whole sound is off. The switches are the same for all steps.
- **EQ**: one point for each of the twelve strongest partials, from low to high, with a curve through them. Drag a point up or down; at the bottom it is off. With **shift** its neighbours come along, as a wide hill. Double-click a point to put it back to 0. The numbers below are the frequencies that sound now. The points follow the notes, so point 1 is always the lowest strong partial of the dyad that sounds. For the drone they stay where they are, from 180 to about 2900 Hz.
- **REVERB**: how much, and how long it lasts.
- **time-stretch**: longer or shorter, same pitch. **pitch**: higher or lower, same length. **speed**: both together, like tape.
- For the drone, stretch and speed change how slowly its tones come and go; speed also changes its pitch. **overtones** makes it less pure.
- **MICROPHONE, DRY**: normally only the reverb of the microphone is heard. Open this only with care: feedback.

### Steps
Each step holds the EQ, reverb, stretch, speed and pitch. Click a step to hear and change it. With **STEPS MOVE** on, every dyad that you play goes one step on: 1 2 3 4 5 1 2 ... With five steps and phrases of three dyads, the same meeting comes back only after fifteen dyads.
- A dyad counts when the notes that you strike change. Riz on the same notes is one dyad. After a silence the next stroke is a new one.
- **new dyad: how sure**: lower it if it counts too many, raise it if it misses some.
- **a step takes**: how slowly one sound turns into the next.
- Steps 2 to 5 come with examples for the EQ. **make this step plain** clears one.

### Shimmer
Two kinds of shimmer, added to your sound. You set everything by hand; it is the same in all steps.
- **how much**, under YOU and under BOXES, in percent. At 0 % there is none. The other four controls are shared by both.
- **spectral flux**: 0 % is only the halo, in the manner of the shimmer in Ableton's Hybrid Reverb: half shimmer, half small room. 100 % is only the flux: the partials that you play come back as pure tones, each swelling at its own pace. In between you hear both. The flux needs PLAY.
- **the halo lasts**: how long the halo takes to die away. Live starts at 3.5 s; much shorter, and the shimmer has no time to build up.
- **tuned to** and **fine tuning**: how far above (or below) you the shimmer sits, up to one octave.
- Pedal 1 silences the shimmer while you play. With a microphone, start low: the shimmer can feed back.

### Overprints (crayonnes)
**takes at once**: how many takes of the same box sound together. **apart in time** and **apart in pitch**: how far they are from each other. With fewer takes than layers, the same take is used again.

### Cuts that click
How many of the fragments are cut hard: no fades, and each one chops off the one before it.

## Trying it without playing
**open file** and choose *a file* at the top. It plays instead of you, for teaching and for playing. In the waveform:
- **Click** to choose where to start.
- **Drag** to highlight a part, or **click a letter** below the waveform to highlight that phrase. Only the highlighted part plays. Drag its edges to change it; click anywhere else to remove it.
- **LOOP** repeats the highlighted part (or the file, if nothing is highlighted). Without it, the part plays once and stops.

## Good to know
- Takes and recordings come back when you open the patch again. **clear all takes** empties them before a new performance.
- Together: up to 12 boxes, 50 takes and recordings, and 15 minutes of sound for slices. When it is full, the patch says NO ROOM and does not record.
- Keep the loudspeakers away from the microphone. There is no protection against feedback. The drone never stops, so if the microphone hears it above **you play above**, the patch thinks that you are still playing: raise that value, or make the drone softer.
