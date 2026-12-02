# Toto ABC: Little Explorers — TestFlight External Testing

Everything to paste into **App Store Connect › TestFlight** for an external testing group. External builds go through a short Beta App Review first (usually about a day).

---

## 1. Test Information (App Store Connect › TestFlight › Test Information)

| Field | Value |
|---|---|
| **Beta App Description** | see below |
| **Feedback Email** | `beatricewambuimbugua@gmail.com` |
| **Marketing URL** | `https://toto-abc.vercel.app` |
| **Privacy Policy URL** | `https://toto-abc.vercel.app/privacy` |

### Beta App Description

```
Toto ABC: Little Explorers is an alphabet tracing app for children aged 3–5. Children trace each letter with a finger; when they finish, the letter comes alive and takes them to a country with a friendly animal — from A for Algeria to Z for Zambia.

This is a test version. We're testing it with real families to learn what children enjoy, where tracing feels hard, and what to polish before release. No account is needed, and the app collects no data.
```

## 2. Beta App Review Information

| Field | Value |
|---|---|
| **Sign-in required** | No |
| **Contact** | Your name, phone, `beatricewambuimbugua@gmail.com` |

**Review notes:**
```
Alphabet tracing app for children aged 3–5. No sign-in needed.

Tap Start, then the ABC card. Drag the white arrow along the dotted line, one stroke at a time; a bubble glides along each stroke first to show the way. When every stroke is traced, the letter celebrates and a country scene appears, then the next letter follows automatically. Tapping empty space pauses (tap again to resume); swiping right on empty space goes back one letter. X returns to the start; the speaker button mutes the voice. Landscape only, iPhone and iPad.

Narration is recorded. No ads, purchases, external links, analytics or network use.
```

## 3. What to Test (per build, max 4000 characters)

```
Thank you for testing Toto ABC with your little one! 💜

HOW TO PLAY
Tap Start, then the ABC card. A bubble glides along the letter to show the way; your child drags the white arrow along the dots, one stroke at a time. When the letter is done it wakes up with googly eyes and confetti, a country and its animal appear, and the next letter starts by itself. Please let your child play naturally and only help if they're stuck.

HANDY CONTROLS (for you)
• Tap empty space to pause; tap again to carry on.
• Swipe right on empty space to go back one letter.
• X returns to the start screen; the speaker button mutes the voice.

PLEASE TRY
1. Start screen: does your child tap the globe, watch the plane or the letter bubbles? Do they find Start on their own?
2. Tracing: easy or frustrating? Do the bubble and arrow make it clear where to go? Which letters were hard to finish?
3. Tracing across to the right: does the app ever jump back a letter by mistake while your child is tracing?
4. Celebration: how does your child react when the letter wakes up (smile, laugh, point, copy it, nothing)?
5. Country scenes: do they notice the flag and the animal? Any favourites? Is any flag or animal hidden by the phone's camera notch, or anything cut off at the edges?
6. Voice and sounds: is the voice clear and friendly? Can you hear the little chimes when a stroke and a letter are done? Does anything cut off, overlap or come in late?
7. Pause and back: do they work when you need them, and never get in the way of your child?
8. Staying power: how far did your child get, and where did they lose interest?
9. iPad: if you have one, does everything fit and look right?
10. Anything confusing, slow, frozen or broken.

HOW TO SEND FEEDBACK
Take a screenshot and add a note in TestFlight, or email beatricewambuimbugua@gmail.com. Please include your child's age and your device (e.g. iPhone 15, iPad Air). Short notes are perfect — even "he laughed at the eyes on K" helps a lot!
```

(About 2,000 characters, well under the 4,000 limit.)

---

## 4. Optional: quick parent questionnaire

If you prefer to collect answers in a form (e.g. Google Forms), use these questions:

1. Child's age: 2 · 3 · 4 · 5 · 6+
2. Device: iPhone · iPad
3. How long did your child play? <5 min · 5–10 · 10–20 · 20+
4. How far did they get? (last letter reached)
5. Did your child follow the white arrow on their own, or need help to know where to trace?
   - On their own · With a little help · Needed a lot of help
6. What did they do when a letter came alive? (smiled · laughed · pointed · talked about it · copied it · no reaction)
7. Tracing was: very easy · easy · OK · hard · very hard. Any hard letters?
8. The voice: helped · ignored it · disliked it · didn't hear it (muted)
9. Did the app ever go back a letter by itself while your child was tracing? Yes · No · Not sure
10. Did you use pause (tap empty space) or back (swipe right)? Did they work?
11. Was any flag or animal hidden by the camera notch or cut off at the edges? Which country?
12. Favourite country or animal?
13. Would your child want to play again? Yes · Maybe · No
14. Anything else?

## 5. Notes for you

- **Kids' apps in TestFlight:** testers must be adults (parents/teachers) who install the build on their own device and hand it to the child.
- **Recorded voice:** narration is now in the app (see `VOICE_SCRIPT.md` for every line). Any line that's missing falls back to the device voice.
- **Your own pre-release checks** (before sending a build): trace a few letters on a 6.3-inch iPhone and an iPad; try a fast swipe right while tracing to make sure it doesn't go back; tap the background to pause and resume mid-voice; turn on Settings › Accessibility › Motion › Reduce Motion and check the start screen and celebration stay calm; play through to Z once to see every country scene.
