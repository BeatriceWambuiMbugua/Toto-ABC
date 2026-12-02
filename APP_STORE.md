# Toto ABC: Little Explorers — App Store Submission Details

Everything to paste into **App Store Connect**, in the order you'll meet it. Character counts are checked against Apple's limits.

> **Website links:** these assume your Vercel project is named `toto-abc`, giving `https://toto-abc.vercel.app`. If Vercel gives you a different address, replace it in the three URL fields below.

---

## 1. App Information

| Field | Value |
|---|---|
| **Name** (max 30) | `Toto ABC: Little Explorers` (26) |
| **Subtitle** (max 30) | `Trace letters, meet the world` (29) |
| **Bundle ID** | `bobo.Toto-ABC` |
| **SKU** (your own reference, never shown) | `TOTOABC001` |
| **Primary language** | English (U.S.) |
| **Primary category** | Education |
| **Secondary category** | Games › Educational *(optional)* |
| **Kids category** | **Made for Kids → Ages 5 and Under** |
| **Content rights** | "Does not contain, show, or access third-party content" |

The home-screen name stays **Toto ABC** (it's short enough to fit under the icon). The App Store name can be longer.

## 2. Age Rating

Answer **None / No** to every question (violence, scary content, gambling, web access, user-generated content, etc.). Result: **4+**.

Because you choose the Kids category, Apple also requires:

- [x] No third-party advertising — *the app has none*
- [x] No third-party analytics — *the app has none*
- [x] No links out of the app or purchases without a parental gate — *the app has neither*
- [x] A privacy policy URL — *provided on the website*

## 3. Pricing and Availability

- **Price:** Free (or choose a price tier — the description below says "no in-app purchases", which stays true either way).
- **Availability:** All countries, or pick specific ones.

## 4. App Privacy

- **Privacy Policy URL:** `https://toto-abc.vercel.app/privacy`
- **Data collection:** choose **"No, we do not collect data from this app."** → the listing shows **"Data Not Collected"**.

This is accurate: the app has no accounts, no analytics, no ads and makes no internet connections. A privacy manifest saying the same (`PrivacyInfo.xcprivacy`) is included in the app.

## 5. Version 1.0 — Store Listing

### Promotional Text (max 170, can be changed anytime without a new build)

```
Trace a letter and watch it wake up with googly eyes! Then fly off to meet a new country and its animal friend — from A for Algeria to Z for Zambia.
```

### Description (max 4000)

```
Trace a letter. Watch it wake up. Discover the world!

Toto ABC: Little Explorers turns learning the alphabet into a joyful adventure for little ones aged 3 to 5. Every letter becomes a new friend — and every friend takes your child somewhere new.

HOW IT WORKS
• See it: a big, friendly letter appears with a simple dotted path and numbered start dots.
• Trace it: little fingers fill the letter with bright color as they trace. There's no "wrong" — every try counts.
• Watch it come alive: finished letters wake up with googly eyes, a wiggle and a burst of flag-colored confetti.
• Discover a country: each letter opens a colorful scene with a friendly animal and its flag — A is for Algeria, B is for Brazil, all the way to Z is for Zambia.

MADE FOR LITTLE HANDS
• Forgiving tracing designed for ages 3–5 — no precise penmanship needed
• One simple action at a time, with no reading required
• Spoken guidance for every letter and country
• Moves on to the next letter automatically
• Big, easy buttons and a mute switch for quiet time

26 LETTERS, 26 PLACES, 26 ANIMAL FRIENDS
Meet a macaw, a beaver, a porcupine, a jaguar, a puffin, a gorilla, a hippo and many more while exploring Algeria, Brazil, Canada, Denmark, Egypt, France, Ghana, Hungary, Indonesia, Japan, Kenya, Laos, Mexico, Norway, Oman, Peru, Qatar, Rwanda, South Africa, Thailand, Uganda, Vietnam, Wales and Yemen to Zambia. X has its own treasure-map surprise — X marks the spot!

SAFE FOR KIDS, PEACE OF MIND FOR PARENTS
• No ads
• No in-app purchases
• No accounts or sign-ups
• No data collected — ever
• Works completely offline

Toto ABC: Little Explorers helps children recognize letter shapes, build early writing skills and grow curious about the world — one happy letter at a time.
```

### Keywords (max 100, commas, no spaces)

```
alphabet,tracing,letters,toddler,preschool,kids,learn,writing,countries,flags,animals,baby,world
```
(96 characters. Words already in the name — "Toto", "ABC", "Little", "Explorers" — are searched automatically, so they're left out.)

### URLs

| Field | Value |
|---|---|
| **Support URL** (required) | `https://toto-abc.vercel.app/support` |
| **Marketing URL** (optional) | `https://toto-abc.vercel.app` |

### Copyright

```
2026 <your full legal name>
```
(Apple adds the © itself. Use the name on your Apple Developer account.)

## 6. Screenshots

Your app runs on **iPhone and iPad**, so both sets are required. Landscape screenshots are fine. 1–10 per device; 3–5 is typical.

| Device set | Size (landscape) | Simulator to use |
|---|---|---|
| **iPhone 6.9"** (required) | **2868 × 1320** | iPhone 17 Pro Max |
| **iPad 13"** (required) | **2752 × 2064** | iPad Pro 13-inch |

Smaller iPhone/iPad sizes are generated from these automatically.

Suggested shots, in order:
1. The start screen ("Little Global Explorers" with the globe)
2. A letter ready to trace (dotted path + start dots)
3. A letter half-traced, color filling in
4. A finished letter with googly eyes and confetti
5. A country scene (e.g. Brazil's macaw or Kenya's lion)

To take one: run the app on that simulator from Xcode, then press **⌘S** in the Simulator — it saves a full-size PNG to your Desktop.

## 7. App Review Information

| Field | Value |
|---|---|
| **Sign-in required** | No |
| **Contact** | Your name, phone and `beatricewambuimbugua@gmail.com` |

**Notes for the reviewer:**
```
Toto ABC: Little Explorers is an alphabet tracing app for children aged 3–5. No account or sign-in is needed.

How to use: tap Start, then tap the ABC card. Trace the letter by following the dotted lines with a finger, starting at the green numbered dot. When every stroke is traced, the letter comes alive and a country scene appears, then the app moves to the next letter automatically. The X button returns to the start; the speaker button mutes the voice.

The app runs in landscape only. It has no ads, no in-app purchases, no external links, no analytics and makes no network connections; it collects no data.
```

## 8. Build & Export Compliance

- Version **1.0**, build **1** (raise the build number by 1 for every new upload).
- **Encryption:** the app declares `ITSAppUsesNonExemptEncryption = NO`, so App Store Connect won't ask the export-compliance question.
- Upload from Xcode: **Product › Archive → Distribute App → App Store Connect**.

## 9. Final checklist before "Submit for Review"

- [ ] Website deployed on Vercel and the three URLs open
- [ ] URLs above updated if your Vercel address differs
- [ ] iPhone 6.9" and iPad 13" screenshots uploaded
- [ ] Copyright filled in with your legal name
- [ ] Age rating answered (4+), Kids category set to 5 and Under
- [ ] App Privacy set to "Data Not Collected"
- [ ] Build selected on the version page
- [ ] *(Optional)* Voice recordings added from `VOICE_SCRIPT.md`
