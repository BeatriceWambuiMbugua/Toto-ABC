# Country Scene Prompts — 2D flat style

One iPhone and one iPad prompt per letter. Every prompt shares the same style, layout and "Avoid" line so the 26 scenes look like one set:

- **Flag** large in the foreground, left. **Animal** large in the foreground, right.
- **Landmark and nature** soft and pale in the background.
- **Top-center sky left empty** for the country name; **top corners left empty** for the close and sound buttons.
- **Side safe margins:** the flagpole at least 10% of the width in from the left edge on iPhone (~185 px of 1848) and 8% on iPad (~190 px of 2400); the animal, including its tail, wings or horns, the same distance in from the right edge. The iPhone camera cut-out sits about 14–50 pt from whichever side the phone is turned to.

## Sizes and adding them to Xcode

- **iPhone:** 1848×851 (2.17:1). If your generator can't do that ratio, use 21:9 and crop to 2.17:1, keeping the full flag and animal.
- **iPad:** 2400×1800 (4:3).
- Open the existing image set (for example `sceneGGhana`). In the Attributes inspector set **Devices** to iPhone + iPad, then drop the iPhone image in the iPhone slot and the iPad image in the iPad slot. No code changes needed.

## Checking each result

- The flag matches the description: stripes in the right order, emblem in the right spot.
- The flagpole is at least 185 px in from the left edge (iPhone) or 190 px (iPad), and the animal, tail and wings included, at least the same distance in from the right edge.
- The middle of the top band is empty sky.
- If a flag keeps coming out wrong, generate the scene with an **empty flagpole** and place the real flag on top in Figma.

## iPhone scenes to regenerate

Measured on screen against the camera cut-out, which covers 14–50 pt from the edge. Gaps are for the 6.3-inch iPhone 17 / 17 Pro, the tightest case; the Pro Max has about 5 pt more. Goal: at least 20 pt of clear space (pole at least 185 px in from the left edge of the image).

All 26 iPhone scenes now have the flagpole clear of the cut-out:

- **20–64 pt:** every scene except the two below.
- **18–19 pt (clear, just under the 20 pt goal):** Laos, Norway.

## A — Algeria

Asset: `sceneAAlgeria` · Animal: camel

**iPhone**

```text
Flat 2D vector illustration for a children's alphabet app (ages 3–5), in the style of a modern picture book: soft rounded shapes, clean edges, minimal shading, calm warm pastel palette, no outlines or very thin soft outlines. Simple, uncluttered, gentle. Not 3D, not glossy, not photorealistic.

Ultra-wide landscape banner, 2.17:1 aspect ratio (1848×851).

FOREGROUND, the two focal points:
- LEFT THIRD: a large Algeria flag waving on a simple wooden pole. Accurate flag: two equal vertical halves, green at the pole side and white at the fly side, with a red crescent and a red five-pointed star centered over the line where they meet. The pole is planted in the bottom-left ground, clearly in from the left edge, and the flag sits in the left-middle of the image, starting below the top 20% of the frame, fully visible with clear space around it and never cropped.
- RIGHT THIRD: a cute, friendly cartoon camel with one hump, big kind eyes and a soft smile, wearing a small woven saddle blanket in green and red. Large, full body and clearly readable, with its feet on the ground in the bottom-right area and its head below the top 20% of the frame.

BACKGROUND, soft and quiet:
- Soft golden Sahara sand dunes with one small, simple palm oasis in the distance, simplified with very little detail.
- Background colors muted, lighter and slightly hazy so the flag and animal pop.

COMPOSITION:
- Keep the top-center of the image as open, plain, soft sky with no clouds, trees or objects (a title will be placed there).
- Keep the top-left and top-right corners plain sky (buttons will sit there).
- A wide open middle with lots of breathing room; the ground is simple and soft.
- Clear depth: bold, saturated foreground and a pale, simplified background.

SAFE MARGINS: the flagpole stands at least 10% of the image width (about 185 px) in from the left edge, and the animal ends at least 10% (about 185 px) in from the right edge, including tails, wings, quills and horns. Keep at least 5% (about 45 px) clear at the bottom. Only sky, ground or soft background may reach the edges (the phone's camera cut-out and rounded corners cover the sides).

Avoid: text, letters, numbers, logos, extra flags, tiny props, clutter, busy foliage, dense detail, harsh shadows, photorealism, 3D render, glossy CGI, cropped flag, cropped animal.
```

**iPad**

```text
Flat 2D vector illustration for a children's alphabet app (ages 3–5), in the style of a modern picture book: soft rounded shapes, clean edges, minimal shading, calm warm pastel palette, no outlines or very thin soft outlines. Simple, uncluttered, gentle. Not 3D, not glossy, not photorealistic.

Landscape, 4:3 aspect ratio (2400×1800).

FOREGROUND, the two focal points:
- LEFT SIDE: a large Algeria flag waving on a simple wooden pole. Accurate flag: two equal vertical halves, green at the pole side and white at the fly side, with a red crescent and a red five-pointed star centered over the line where they meet. The pole is planted in the bottom-left ground, clearly in from the left edge, and the flag sits in the left-middle of the image, starting below the top 25% of the frame, fully visible with clear space around it and never cropped.
- RIGHT SIDE: a cute, friendly cartoon camel with one hump, big kind eyes and a soft smile, wearing a small woven saddle blanket in green and red. Large, full body and clearly readable, with its feet on the ground in the bottom-right area and its head below the top 25% of the frame.

BACKGROUND, soft and quiet:
- Soft golden Sahara sand dunes with one small, simple palm oasis in the distance, simplified with very little detail.
- Background colors muted, lighter and slightly hazy so the flag and animal pop.

COMPOSITION:
- The top quarter is open, plain, soft sky: nothing in the top-center (a title goes there) and nothing in the top corners (buttons go there).
- The lower third is simple, soft ground with open space between the flag and the animal.
- Lots of breathing room.
- Clear depth: bold, saturated foreground and a pale, simplified background.

SAFE MARGINS: the flagpole stands at least 8% of the image width (about 190 px) in from the left edge, and the animal ends at least 8% (about 190 px) in from the right edge, including tails, wings, quills and horns. Keep at least 5% (about 90 px) clear at the bottom. Only sky, ground or soft background may reach the edges (the iPad's rounded corners cover the edges).

Avoid: text, letters, numbers, logos, extra flags, tiny props, clutter, busy foliage, dense detail, harsh shadows, photorealism, 3D render, glossy CGI, cropped flag, cropped animal.
```

## B — Brazil

Asset: `sceneBBrazil` · Animal: scarlet macaw

**iPhone**

```text
Flat 2D vector illustration for a children's alphabet app (ages 3–5), in the style of a modern picture book: soft rounded shapes, clean edges, minimal shading, calm warm pastel palette, no outlines or very thin soft outlines. Simple, uncluttered, gentle. Not 3D, not glossy, not photorealistic.

Ultra-wide landscape banner, 2.17:1 aspect ratio (1848×851).

FOREGROUND, the two focal points:
- LEFT THIRD: a large Brazil flag waving on a simple wooden pole. Accurate flag: a green field with a large yellow diamond, and inside it a dark blue circle with small white stars and a plain white curved band (no lettering on the band). The pole is planted in the bottom-left ground, clearly in from the left edge, and the flag sits in the left-middle of the image, starting below the top 20% of the frame, fully visible with clear space around it and never cropped.
- RIGHT THIRD: a cute, friendly cartoon scarlet macaw, standing on the ground, with big kind eyes, a soft smile and bright red, yellow and blue feathers. Large, full body and clearly readable, with its feet on the ground in the bottom-right area and its head below the top 20% of the frame.

BACKGROUND, soft and quiet:
- A calm bay with the rounded Sugarloaf Mountain as a soft distant silhouette and a few simple rainforest hills, simplified with very little detail.
- Background colors muted, lighter and slightly hazy so the flag and animal pop.

COMPOSITION:
- Keep the top-center of the image as open, plain, soft sky with no clouds, trees or objects (a title will be placed there).
- Keep the top-left and top-right corners plain sky (buttons will sit there).
- A wide open middle with lots of breathing room; the ground is simple and soft.
- Clear depth: bold, saturated foreground and a pale, simplified background.

SAFE MARGINS: the flagpole stands at least 10% of the image width (about 185 px) in from the left edge, and the animal ends at least 10% (about 185 px) in from the right edge, including tails, wings, quills and horns. Keep at least 5% (about 45 px) clear at the bottom. Only sky, ground or soft background may reach the edges (the phone's camera cut-out and rounded corners cover the sides).

Avoid: text, letters, numbers, logos, extra flags, tiny props, clutter, busy foliage, dense detail, harsh shadows, photorealism, 3D render, glossy CGI, cropped flag, cropped animal.
```

**iPad**

```text
Flat 2D vector illustration for a children's alphabet app (ages 3–5), in the style of a modern picture book: soft rounded shapes, clean edges, minimal shading, calm warm pastel palette, no outlines or very thin soft outlines. Simple, uncluttered, gentle. Not 3D, not glossy, not photorealistic.

Landscape, 4:3 aspect ratio (2400×1800).

FOREGROUND, the two focal points:
- LEFT SIDE: a large Brazil flag waving on a simple wooden pole. Accurate flag: a green field with a large yellow diamond, and inside it a dark blue circle with small white stars and a plain white curved band (no lettering on the band). The pole is planted in the bottom-left ground, clearly in from the left edge, and the flag sits in the left-middle of the image, starting below the top 25% of the frame, fully visible with clear space around it and never cropped.
- RIGHT SIDE: a cute, friendly cartoon scarlet macaw, standing on the ground, with big kind eyes, a soft smile and bright red, yellow and blue feathers. Large, full body and clearly readable, with its feet on the ground in the bottom-right area and its head below the top 25% of the frame.

BACKGROUND, soft and quiet:
- A calm bay with the rounded Sugarloaf Mountain as a soft distant silhouette and a few simple rainforest hills, simplified with very little detail.
- Background colors muted, lighter and slightly hazy so the flag and animal pop.

COMPOSITION:
- The top quarter is open, plain, soft sky: nothing in the top-center (a title goes there) and nothing in the top corners (buttons go there).
- The lower third is simple, soft ground with open space between the flag and the animal.
- Lots of breathing room.
- Clear depth: bold, saturated foreground and a pale, simplified background.

SAFE MARGINS: the flagpole stands at least 8% of the image width (about 190 px) in from the left edge, and the animal ends at least 8% (about 190 px) in from the right edge, including tails, wings, quills and horns. Keep at least 5% (about 90 px) clear at the bottom. Only sky, ground or soft background may reach the edges (the iPad's rounded corners cover the edges).

Avoid: text, letters, numbers, logos, extra flags, tiny props, clutter, busy foliage, dense detail, harsh shadows, photorealism, 3D render, glossy CGI, cropped flag, cropped animal.
```

## C — Canada

Asset: `sceneCCanada` · Animal: beaver

**iPhone**

```text
Flat 2D vector illustration for a children's alphabet app (ages 3–5), in the style of a modern picture book: soft rounded shapes, clean edges, minimal shading, calm warm pastel palette, no outlines or very thin soft outlines. Simple, uncluttered, gentle. Not 3D, not glossy, not photorealistic.

Ultra-wide landscape banner, 2.17:1 aspect ratio (1848×851).

FOREGROUND, the two focal points:
- LEFT THIRD: a large Canada flag waving on a simple wooden pole. Accurate flag: three vertical bands, red, white (twice as wide) and red, with a single red eleven-pointed maple leaf centered in the white band. The pole is planted in the bottom-left ground, clearly in from the left edge, and the flag sits in the left-middle of the image, starting below the top 20% of the frame, fully visible with clear space around it and never cropped.
- RIGHT THIRD: a cute, friendly cartoon beaver with big kind eyes, a soft smile, two little front teeth and a flat tail, wearing a small red-and-white knitted hat. Large, full body and clearly readable, with its feet on the ground in the bottom-right area and its head below the top 20% of the frame.

BACKGROUND, soft and quiet:
- Soft blue Rocky Mountains with snowy peaks, a calm lake and a few simple pine trees, simplified with very little detail.
- Background colors muted, lighter and slightly hazy so the flag and animal pop.

COMPOSITION:
- Keep the top-center of the image as open, plain, soft sky with no clouds, trees or objects (a title will be placed there).
- Keep the top-left and top-right corners plain sky (buttons will sit there).
- A wide open middle with lots of breathing room; the ground is simple and soft.
- Clear depth: bold, saturated foreground and a pale, simplified background.

SAFE MARGINS: the flagpole stands at least 10% of the image width (about 185 px) in from the left edge, and the animal ends at least 10% (about 185 px) in from the right edge, including tails, wings, quills and horns. Keep at least 5% (about 45 px) clear at the bottom. Only sky, ground or soft background may reach the edges (the phone's camera cut-out and rounded corners cover the sides).

Avoid: text, letters, numbers, logos, extra flags, tiny props, clutter, busy foliage, dense detail, harsh shadows, photorealism, 3D render, glossy CGI, cropped flag, cropped animal.
```

**iPad**

```text
Flat 2D vector illustration for a children's alphabet app (ages 3–5), in the style of a modern picture book: soft rounded shapes, clean edges, minimal shading, calm warm pastel palette, no outlines or very thin soft outlines. Simple, uncluttered, gentle. Not 3D, not glossy, not photorealistic.

Landscape, 4:3 aspect ratio (2400×1800).

FOREGROUND, the two focal points:
- LEFT SIDE: a large Canada flag waving on a simple wooden pole. Accurate flag: three vertical bands, red, white (twice as wide) and red, with a single red eleven-pointed maple leaf centered in the white band. The pole is planted in the bottom-left ground, clearly in from the left edge, and the flag sits in the left-middle of the image, starting below the top 25% of the frame, fully visible with clear space around it and never cropped.
- RIGHT SIDE: a cute, friendly cartoon beaver with big kind eyes, a soft smile, two little front teeth and a flat tail, wearing a small red-and-white knitted hat. Large, full body and clearly readable, with its feet on the ground in the bottom-right area and its head below the top 25% of the frame.

BACKGROUND, soft and quiet:
- Soft blue Rocky Mountains with snowy peaks, a calm lake and a few simple pine trees, simplified with very little detail.
- Background colors muted, lighter and slightly hazy so the flag and animal pop.

COMPOSITION:
- The top quarter is open, plain, soft sky: nothing in the top-center (a title goes there) and nothing in the top corners (buttons go there).
- The lower third is simple, soft ground with open space between the flag and the animal.
- Lots of breathing room.
- Clear depth: bold, saturated foreground and a pale, simplified background.

SAFE MARGINS: the flagpole stands at least 8% of the image width (about 190 px) in from the left edge, and the animal ends at least 8% (about 190 px) in from the right edge, including tails, wings, quills and horns. Keep at least 5% (about 90 px) clear at the bottom. Only sky, ground or soft background may reach the edges (the iPad's rounded corners cover the edges).

Avoid: text, letters, numbers, logos, extra flags, tiny props, clutter, busy foliage, dense detail, harsh shadows, photorealism, 3D render, glossy CGI, cropped flag, cropped animal.
```

## D — Denmark

Asset: `sceneDDenmark` · Animal: white swan

**iPhone**

```text
Flat 2D vector illustration for a children's alphabet app (ages 3–5), in the style of a modern picture book: soft rounded shapes, clean edges, minimal shading, calm warm pastel palette, no outlines or very thin soft outlines. Simple, uncluttered, gentle. Not 3D, not glossy, not photorealistic.

Ultra-wide landscape banner, 2.17:1 aspect ratio (1848×851).

FOREGROUND, the two focal points:
- LEFT THIRD: a large Denmark flag waving on a simple wooden pole. Accurate flag: a red field with a white Nordic cross, the upright of the cross set closer to the pole side. The pole is planted in the bottom-left ground, clearly in from the left edge, and the flag sits in the left-middle of the image, starting below the top 20% of the frame, fully visible with clear space around it and never cropped.
- RIGHT THIRD: a cute, friendly cartoon white swan with big kind eyes, a soft smile and an orange beak, wearing a tiny red bow. Large, full body and clearly readable, with its feet on the ground in the bottom-right area and its head below the top 20% of the frame.

BACKGROUND, soft and quiet:
- A calm harbor with a simplified row of colorful gabled houses (Nyhavn) as a soft distant strip, simplified with very little detail.
- Background colors muted, lighter and slightly hazy so the flag and animal pop.

COMPOSITION:
- Keep the top-center of the image as open, plain, soft sky with no clouds, trees or objects (a title will be placed there).
- Keep the top-left and top-right corners plain sky (buttons will sit there).
- A wide open middle with lots of breathing room; the ground is simple and soft.
- Clear depth: bold, saturated foreground and a pale, simplified background.

SAFE MARGINS: the flagpole stands at least 10% of the image width (about 185 px) in from the left edge, and the animal ends at least 10% (about 185 px) in from the right edge, including tails, wings, quills and horns. Keep at least 5% (about 45 px) clear at the bottom. Only sky, ground or soft background may reach the edges (the phone's camera cut-out and rounded corners cover the sides).

Avoid: text, letters, numbers, logos, extra flags, tiny props, clutter, busy foliage, dense detail, harsh shadows, photorealism, 3D render, glossy CGI, cropped flag, cropped animal.
```

**iPad**

```text
Flat 2D vector illustration for a children's alphabet app (ages 3–5), in the style of a modern picture book: soft rounded shapes, clean edges, minimal shading, calm warm pastel palette, no outlines or very thin soft outlines. Simple, uncluttered, gentle. Not 3D, not glossy, not photorealistic.

Landscape, 4:3 aspect ratio (2400×1800).

FOREGROUND, the two focal points:
- LEFT SIDE: a large Denmark flag waving on a simple wooden pole. Accurate flag: a red field with a white Nordic cross, the upright of the cross set closer to the pole side. The pole is planted in the bottom-left ground, clearly in from the left edge, and the flag sits in the left-middle of the image, starting below the top 25% of the frame, fully visible with clear space around it and never cropped.
- RIGHT SIDE: a cute, friendly cartoon white swan with big kind eyes, a soft smile and an orange beak, wearing a tiny red bow. Large, full body and clearly readable, with its feet on the ground in the bottom-right area and its head below the top 25% of the frame.

BACKGROUND, soft and quiet:
- A calm harbor with a simplified row of colorful gabled houses (Nyhavn) as a soft distant strip, simplified with very little detail.
- Background colors muted, lighter and slightly hazy so the flag and animal pop.

COMPOSITION:
- The top quarter is open, plain, soft sky: nothing in the top-center (a title goes there) and nothing in the top corners (buttons go there).
- The lower third is simple, soft ground with open space between the flag and the animal.
- Lots of breathing room.
- Clear depth: bold, saturated foreground and a pale, simplified background.

SAFE MARGINS: the flagpole stands at least 8% of the image width (about 190 px) in from the left edge, and the animal ends at least 8% (about 190 px) in from the right edge, including tails, wings, quills and horns. Keep at least 5% (about 90 px) clear at the bottom. Only sky, ground or soft background may reach the edges (the iPad's rounded corners cover the edges).

Avoid: text, letters, numbers, logos, extra flags, tiny props, clutter, busy foliage, dense detail, harsh shadows, photorealism, 3D render, glossy CGI, cropped flag, cropped animal.
```

## E — Egypt

Asset: `sceneEEgypt` · Animal: spotted Egyptian Mau cat

**iPhone**

```text
Flat 2D vector illustration for a children's alphabet app (ages 3–5), in the style of a modern picture book: soft rounded shapes, clean edges, minimal shading, calm warm pastel palette, no outlines or very thin soft outlines. Simple, uncluttered, gentle. Not 3D, not glossy, not photorealistic.

Ultra-wide landscape banner, 2.17:1 aspect ratio (1848×851).

FOREGROUND, the two focal points:
- LEFT THIRD: a large Egypt flag waving on a simple wooden pole. Accurate flag: three horizontal stripes, red (top), white (middle) and black (bottom), with a simple gold eagle emblem centered in the white stripe. The pole is planted in the bottom-left ground, clearly in from the left edge, and the flag sits in the left-middle of the image, starting below the top 20% of the frame, fully visible with clear space around it and never cropped.
- RIGHT THIRD: a cute, friendly cartoon spotted Egyptian Mau cat, sitting upright, with big kind green eyes, a soft smile and a small gold collar. Large, full body and clearly readable, with its feet on the ground in the bottom-right area and its head below the top 20% of the frame.

BACKGROUND, soft and quiet:
- The three Pyramids of Giza as soft sandy silhouettes and a calm, gentle Nile river, simplified with very little detail.
- Background colors muted, lighter and slightly hazy so the flag and animal pop.

COMPOSITION:
- Keep the top-center of the image as open, plain, soft sky with no clouds, trees or objects (a title will be placed there).
- Keep the top-left and top-right corners plain sky (buttons will sit there).
- A wide open middle with lots of breathing room; the ground is simple and soft.
- Clear depth: bold, saturated foreground and a pale, simplified background.

SAFE MARGINS: the flagpole stands at least 10% of the image width (about 185 px) in from the left edge, and the animal ends at least 10% (about 185 px) in from the right edge, including tails, wings, quills and horns. Keep at least 5% (about 45 px) clear at the bottom. Only sky, ground or soft background may reach the edges (the phone's camera cut-out and rounded corners cover the sides).

Avoid: text, letters, numbers, logos, extra flags, tiny props, clutter, busy foliage, dense detail, harsh shadows, photorealism, 3D render, glossy CGI, cropped flag, cropped animal.
```

**iPad**

```text
Flat 2D vector illustration for a children's alphabet app (ages 3–5), in the style of a modern picture book: soft rounded shapes, clean edges, minimal shading, calm warm pastel palette, no outlines or very thin soft outlines. Simple, uncluttered, gentle. Not 3D, not glossy, not photorealistic.

Landscape, 4:3 aspect ratio (2400×1800).

FOREGROUND, the two focal points:
- LEFT SIDE: a large Egypt flag waving on a simple wooden pole. Accurate flag: three horizontal stripes, red (top), white (middle) and black (bottom), with a simple gold eagle emblem centered in the white stripe. The pole is planted in the bottom-left ground, clearly in from the left edge, and the flag sits in the left-middle of the image, starting below the top 25% of the frame, fully visible with clear space around it and never cropped.
- RIGHT SIDE: a cute, friendly cartoon spotted Egyptian Mau cat, sitting upright, with big kind green eyes, a soft smile and a small gold collar. Large, full body and clearly readable, with its feet on the ground in the bottom-right area and its head below the top 25% of the frame.

BACKGROUND, soft and quiet:
- The three Pyramids of Giza as soft sandy silhouettes and a calm, gentle Nile river, simplified with very little detail.
- Background colors muted, lighter and slightly hazy so the flag and animal pop.

COMPOSITION:
- The top quarter is open, plain, soft sky: nothing in the top-center (a title goes there) and nothing in the top corners (buttons go there).
- The lower third is simple, soft ground with open space between the flag and the animal.
- Lots of breathing room.
- Clear depth: bold, saturated foreground and a pale, simplified background.

SAFE MARGINS: the flagpole stands at least 8% of the image width (about 190 px) in from the left edge, and the animal ends at least 8% (about 190 px) in from the right edge, including tails, wings, quills and horns. Keep at least 5% (about 90 px) clear at the bottom. Only sky, ground or soft background may reach the edges (the iPad's rounded corners cover the edges).

Avoid: text, letters, numbers, logos, extra flags, tiny props, clutter, busy foliage, dense detail, harsh shadows, photorealism, 3D render, glossy CGI, cropped flag, cropped animal.
```

## F — France

Asset: `sceneFFrance` · Animal: rooster

**iPhone**

```text
Flat 2D vector illustration for a children's alphabet app (ages 3–5), in the style of a modern picture book: soft rounded shapes, clean edges, minimal shading, calm warm pastel palette, no outlines or very thin soft outlines. Simple, uncluttered, gentle. Not 3D, not glossy, not photorealistic.

Ultra-wide landscape banner, 2.17:1 aspect ratio (1848×851).

FOREGROUND, the two focal points:
- LEFT THIRD: a large France flag waving on a simple wooden pole. Accurate flag: three equal vertical stripes, blue (pole side), white and red. The pole is planted in the bottom-left ground, clearly in from the left edge, and the flag sits in the left-middle of the image, starting below the top 20% of the frame, fully visible with clear space around it and never cropped.
- RIGHT THIRD: a cute, friendly cartoon rooster with big kind eyes, a soft smile, a red comb and colorful tail feathers, wearing a small blue-white-red striped scarf. Large, full body and clearly readable, with its feet on the ground in the bottom-right area and its head below the top 20% of the frame.

BACKGROUND, soft and quiet:
- The Eiffel Tower as a soft distant silhouette over simple green parkland, simplified with very little detail.
- Background colors muted, lighter and slightly hazy so the flag and animal pop.

COMPOSITION:
- Keep the top-center of the image as open, plain, soft sky with no clouds, trees or objects (a title will be placed there).
- Keep the top-left and top-right corners plain sky (buttons will sit there).
- A wide open middle with lots of breathing room; the ground is simple and soft.
- Clear depth: bold, saturated foreground and a pale, simplified background.

SAFE MARGINS: the flagpole stands at least 10% of the image width (about 185 px) in from the left edge, and the animal ends at least 10% (about 185 px) in from the right edge, including tails, wings, quills and horns. Keep at least 5% (about 45 px) clear at the bottom. Only sky, ground or soft background may reach the edges (the phone's camera cut-out and rounded corners cover the sides).

Avoid: text, letters, numbers, logos, extra flags, tiny props, clutter, busy foliage, dense detail, harsh shadows, photorealism, 3D render, glossy CGI, cropped flag, cropped animal.
```

**iPad**

```text
Flat 2D vector illustration for a children's alphabet app (ages 3–5), in the style of a modern picture book: soft rounded shapes, clean edges, minimal shading, calm warm pastel palette, no outlines or very thin soft outlines. Simple, uncluttered, gentle. Not 3D, not glossy, not photorealistic.

Landscape, 4:3 aspect ratio (2400×1800).

FOREGROUND, the two focal points:
- LEFT SIDE: a large France flag waving on a simple wooden pole. Accurate flag: three equal vertical stripes, blue (pole side), white and red. The pole is planted in the bottom-left ground, clearly in from the left edge, and the flag sits in the left-middle of the image, starting below the top 25% of the frame, fully visible with clear space around it and never cropped.
- RIGHT SIDE: a cute, friendly cartoon rooster with big kind eyes, a soft smile, a red comb and colorful tail feathers, wearing a small blue-white-red striped scarf. Large, full body and clearly readable, with its feet on the ground in the bottom-right area and its head below the top 25% of the frame.

BACKGROUND, soft and quiet:
- The Eiffel Tower as a soft distant silhouette over simple green parkland, simplified with very little detail.
- Background colors muted, lighter and slightly hazy so the flag and animal pop.

COMPOSITION:
- The top quarter is open, plain, soft sky: nothing in the top-center (a title goes there) and nothing in the top corners (buttons go there).
- The lower third is simple, soft ground with open space between the flag and the animal.
- Lots of breathing room.
- Clear depth: bold, saturated foreground and a pale, simplified background.

SAFE MARGINS: the flagpole stands at least 8% of the image width (about 190 px) in from the left edge, and the animal ends at least 8% (about 190 px) in from the right edge, including tails, wings, quills and horns. Keep at least 5% (about 90 px) clear at the bottom. Only sky, ground or soft background may reach the edges (the iPad's rounded corners cover the edges).

Avoid: text, letters, numbers, logos, extra flags, tiny props, clutter, busy foliage, dense detail, harsh shadows, photorealism, 3D render, glossy CGI, cropped flag, cropped animal.
```

## G — Ghana

Asset: `sceneGGhana` · Animal: porcupine

**iPhone**

```text
Flat 2D vector illustration for a children's alphabet app (ages 3–5), in the style of a modern picture book: soft rounded shapes, clean edges, minimal shading, calm warm pastel palette, no outlines or very thin soft outlines. Simple, uncluttered, gentle. Not 3D, not glossy, not photorealistic.

Ultra-wide landscape banner, 2.17:1 aspect ratio (1848×851).

FOREGROUND, the two focal points:
- LEFT THIRD: a large Ghana flag waving on a simple wooden pole. Accurate flag: three equal horizontal stripes of red (top), gold (middle) and green (bottom), with one black five-pointed star centered in the gold stripe. The pole is planted in the bottom-left ground, clearly in from the left edge, and the flag sits in the left-middle of the image, starting below the top 20% of the frame, fully visible with clear space around it and never cropped.
- RIGHT THIRD: a cute, friendly cartoon porcupine with big kind eyes, a soft smile and simple rounded quills, wearing a small kente-pattern scarf. Large, full body and clearly readable, with its feet on the ground in the bottom-right area and its head below the top 20% of the frame.

BACKGROUND, soft and quiet:
- A calm sea and a gentle coastline with one simplified white coastal castle on a low hill and two or three simple palm trees, simplified with very little detail.
- Background colors muted, lighter and slightly hazy so the flag and animal pop.

COMPOSITION:
- Keep the top-center of the image as open, plain, soft sky with no clouds, trees or objects (a title will be placed there).
- Keep the top-left and top-right corners plain sky (buttons will sit there).
- A wide open middle with lots of breathing room; the ground is simple and soft.
- Clear depth: bold, saturated foreground and a pale, simplified background.

SAFE MARGINS: the flagpole stands at least 10% of the image width (about 185 px) in from the left edge, and the animal ends at least 10% (about 185 px) in from the right edge, including tails, wings, quills and horns. Keep at least 5% (about 45 px) clear at the bottom. Only sky, ground or soft background may reach the edges (the phone's camera cut-out and rounded corners cover the sides).

Avoid: text, letters, numbers, logos, extra flags, tiny props, clutter, busy foliage, dense detail, harsh shadows, photorealism, 3D render, glossy CGI, cropped flag, cropped animal.
```

**iPad**

```text
Flat 2D vector illustration for a children's alphabet app (ages 3–5), in the style of a modern picture book: soft rounded shapes, clean edges, minimal shading, calm warm pastel palette, no outlines or very thin soft outlines. Simple, uncluttered, gentle. Not 3D, not glossy, not photorealistic.

Landscape, 4:3 aspect ratio (2400×1800).

FOREGROUND, the two focal points:
- LEFT SIDE: a large Ghana flag waving on a simple wooden pole. Accurate flag: three equal horizontal stripes of red (top), gold (middle) and green (bottom), with one black five-pointed star centered in the gold stripe. The pole is planted in the bottom-left ground, clearly in from the left edge, and the flag sits in the left-middle of the image, starting below the top 25% of the frame, fully visible with clear space around it and never cropped.
- RIGHT SIDE: a cute, friendly cartoon porcupine with big kind eyes, a soft smile and simple rounded quills, wearing a small kente-pattern scarf. Large, full body and clearly readable, with its feet on the ground in the bottom-right area and its head below the top 25% of the frame.

BACKGROUND, soft and quiet:
- A calm sea and a gentle coastline with one simplified white coastal castle on a low hill and two or three simple palm trees, simplified with very little detail.
- Background colors muted, lighter and slightly hazy so the flag and animal pop.

COMPOSITION:
- The top quarter is open, plain, soft sky: nothing in the top-center (a title goes there) and nothing in the top corners (buttons go there).
- The lower third is simple, soft ground with open space between the flag and the animal.
- Lots of breathing room.
- Clear depth: bold, saturated foreground and a pale, simplified background.

SAFE MARGINS: the flagpole stands at least 8% of the image width (about 190 px) in from the left edge, and the animal ends at least 8% (about 190 px) in from the right edge, including tails, wings, quills and horns. Keep at least 5% (about 90 px) clear at the bottom. Only sky, ground or soft background may reach the edges (the iPad's rounded corners cover the edges).

Avoid: text, letters, numbers, logos, extra flags, tiny props, clutter, busy foliage, dense detail, harsh shadows, photorealism, 3D render, glossy CGI, cropped flag, cropped animal.
```

## H — Hungary

Asset: `sceneHHungary` · Animal: horse

**iPhone**

```text
Flat 2D vector illustration for a children's alphabet app (ages 3–5), in the style of a modern picture book: soft rounded shapes, clean edges, minimal shading, calm warm pastel palette, no outlines or very thin soft outlines. Simple, uncluttered, gentle. Not 3D, not glossy, not photorealistic.

Ultra-wide landscape banner, 2.17:1 aspect ratio (1848×851).

FOREGROUND, the two focal points:
- LEFT THIRD: a large Hungary flag waving on a simple wooden pole. Accurate flag: three equal horizontal stripes, red (top), white (middle) and green (bottom). The pole is planted in the bottom-left ground, clearly in from the left edge, and the flag sits in the left-middle of the image, starting below the top 20% of the frame, fully visible with clear space around it and never cropped.
- RIGHT THIRD: a cute, friendly cartoon horse with big kind eyes, a soft smile and a flowing mane, wearing a small saddle blanket with Hungarian folk-embroidery flowers. Large, full body and clearly readable, with its feet on the ground in the bottom-right area and its head below the top 20% of the frame.

BACKGROUND, soft and quiet:
- The Hungarian Parliament building as a soft distant silhouette across the calm Danube river, simplified with very little detail.
- Background colors muted, lighter and slightly hazy so the flag and animal pop.

COMPOSITION:
- Keep the top-center of the image as open, plain, soft sky with no clouds, trees or objects (a title will be placed there).
- Keep the top-left and top-right corners plain sky (buttons will sit there).
- A wide open middle with lots of breathing room; the ground is simple and soft.
- Clear depth: bold, saturated foreground and a pale, simplified background.

SAFE MARGINS: the flagpole stands at least 10% of the image width (about 185 px) in from the left edge, and the animal ends at least 10% (about 185 px) in from the right edge, including tails, wings, quills and horns. Keep at least 5% (about 45 px) clear at the bottom. Only sky, ground or soft background may reach the edges (the phone's camera cut-out and rounded corners cover the sides).

Avoid: text, letters, numbers, logos, extra flags, tiny props, clutter, busy foliage, dense detail, harsh shadows, photorealism, 3D render, glossy CGI, cropped flag, cropped animal.
```

**iPad**

```text
Flat 2D vector illustration for a children's alphabet app (ages 3–5), in the style of a modern picture book: soft rounded shapes, clean edges, minimal shading, calm warm pastel palette, no outlines or very thin soft outlines. Simple, uncluttered, gentle. Not 3D, not glossy, not photorealistic.

Landscape, 4:3 aspect ratio (2400×1800).

FOREGROUND, the two focal points:
- LEFT SIDE: a large Hungary flag waving on a simple wooden pole. Accurate flag: three equal horizontal stripes, red (top), white (middle) and green (bottom). The pole is planted in the bottom-left ground, clearly in from the left edge, and the flag sits in the left-middle of the image, starting below the top 25% of the frame, fully visible with clear space around it and never cropped.
- RIGHT SIDE: a cute, friendly cartoon horse with big kind eyes, a soft smile and a flowing mane, wearing a small saddle blanket with Hungarian folk-embroidery flowers. Large, full body and clearly readable, with its feet on the ground in the bottom-right area and its head below the top 25% of the frame.

BACKGROUND, soft and quiet:
- The Hungarian Parliament building as a soft distant silhouette across the calm Danube river, simplified with very little detail.
- Background colors muted, lighter and slightly hazy so the flag and animal pop.

COMPOSITION:
- The top quarter is open, plain, soft sky: nothing in the top-center (a title goes there) and nothing in the top corners (buttons go there).
- The lower third is simple, soft ground with open space between the flag and the animal.
- Lots of breathing room.
- Clear depth: bold, saturated foreground and a pale, simplified background.

SAFE MARGINS: the flagpole stands at least 8% of the image width (about 190 px) in from the left edge, and the animal ends at least 8% (about 190 px) in from the right edge, including tails, wings, quills and horns. Keep at least 5% (about 90 px) clear at the bottom. Only sky, ground or soft background may reach the edges (the iPad's rounded corners cover the edges).

Avoid: text, letters, numbers, logos, extra flags, tiny props, clutter, busy foliage, dense detail, harsh shadows, photorealism, 3D render, glossy CGI, cropped flag, cropped animal.
```

## I — Indonesia

Asset: `sceneIIndonesia` · Animal: Komodo dragon

**iPhone**

```text
Flat 2D vector illustration for a children's alphabet app (ages 3–5), in the style of a modern picture book: soft rounded shapes, clean edges, minimal shading, calm warm pastel palette, no outlines or very thin soft outlines. Simple, uncluttered, gentle. Not 3D, not glossy, not photorealistic.

Ultra-wide landscape banner, 2.17:1 aspect ratio (1848×851).

FOREGROUND, the two focal points:
- LEFT THIRD: a large Indonesia flag waving on a simple wooden pole. Accurate flag: two equal horizontal stripes, red (top) and white (bottom). The pole is planted in the bottom-left ground, clearly in from the left edge, and the flag sits in the left-middle of the image, starting below the top 20% of the frame, fully visible with clear space around it and never cropped.
- RIGHT THIRD: a cute, friendly cartoon Komodo dragon with big kind eyes, a gentle smile and rounded, non-scary features, wearing a small batik-pattern bandana. Large, full body and clearly readable, with its feet on the ground in the bottom-right area and its head below the top 20% of the frame.

BACKGROUND, soft and quiet:
- Soft green rice terraces with one gentle volcano as a distant silhouette, simplified with very little detail.
- Background colors muted, lighter and slightly hazy so the flag and animal pop.

COMPOSITION:
- Keep the top-center of the image as open, plain, soft sky with no clouds, trees or objects (a title will be placed there).
- Keep the top-left and top-right corners plain sky (buttons will sit there).
- A wide open middle with lots of breathing room; the ground is simple and soft.
- Clear depth: bold, saturated foreground and a pale, simplified background.

SAFE MARGINS: the flagpole stands at least 10% of the image width (about 185 px) in from the left edge, and the animal ends at least 10% (about 185 px) in from the right edge, including tails, wings, quills and horns. Keep at least 5% (about 45 px) clear at the bottom. Only sky, ground or soft background may reach the edges (the phone's camera cut-out and rounded corners cover the sides).

Avoid: text, letters, numbers, logos, extra flags, tiny props, clutter, busy foliage, dense detail, harsh shadows, photorealism, 3D render, glossy CGI, cropped flag, cropped animal.
```

**iPad**

```text
Flat 2D vector illustration for a children's alphabet app (ages 3–5), in the style of a modern picture book: soft rounded shapes, clean edges, minimal shading, calm warm pastel palette, no outlines or very thin soft outlines. Simple, uncluttered, gentle. Not 3D, not glossy, not photorealistic.

Landscape, 4:3 aspect ratio (2400×1800).

FOREGROUND, the two focal points:
- LEFT SIDE: a large Indonesia flag waving on a simple wooden pole. Accurate flag: two equal horizontal stripes, red (top) and white (bottom). The pole is planted in the bottom-left ground, clearly in from the left edge, and the flag sits in the left-middle of the image, starting below the top 25% of the frame, fully visible with clear space around it and never cropped.
- RIGHT SIDE: a cute, friendly cartoon Komodo dragon with big kind eyes, a gentle smile and rounded, non-scary features, wearing a small batik-pattern bandana. Large, full body and clearly readable, with its feet on the ground in the bottom-right area and its head below the top 25% of the frame.

BACKGROUND, soft and quiet:
- Soft green rice terraces with one gentle volcano as a distant silhouette, simplified with very little detail.
- Background colors muted, lighter and slightly hazy so the flag and animal pop.

COMPOSITION:
- The top quarter is open, plain, soft sky: nothing in the top-center (a title goes there) and nothing in the top corners (buttons go there).
- The lower third is simple, soft ground with open space between the flag and the animal.
- Lots of breathing room.
- Clear depth: bold, saturated foreground and a pale, simplified background.

SAFE MARGINS: the flagpole stands at least 8% of the image width (about 190 px) in from the left edge, and the animal ends at least 8% (about 190 px) in from the right edge, including tails, wings, quills and horns. Keep at least 5% (about 90 px) clear at the bottom. Only sky, ground or soft background may reach the edges (the iPad's rounded corners cover the edges).

Avoid: text, letters, numbers, logos, extra flags, tiny props, clutter, busy foliage, dense detail, harsh shadows, photorealism, 3D render, glossy CGI, cropped flag, cropped animal.
```

## J — Japan

Asset: `sceneJJapan` · Animal: red-crowned crane

**iPhone**

```text
Flat 2D vector illustration for a children's alphabet app (ages 3–5), in the style of a modern picture book: soft rounded shapes, clean edges, minimal shading, calm warm pastel palette, no outlines or very thin soft outlines. Simple, uncluttered, gentle. Not 3D, not glossy, not photorealistic.

Ultra-wide landscape banner, 2.17:1 aspect ratio (1848×851).

FOREGROUND, the two focal points:
- LEFT THIRD: a large Japan flag waving on a simple wooden pole. Accurate flag: a white field with one large red circle in the center. The pole is planted in the bottom-left ground, clearly in from the left edge, and the flag sits in the left-middle of the image, starting below the top 20% of the frame, fully visible with clear space around it and never cropped.
- RIGHT THIRD: a cute, friendly cartoon red-crowned crane with big kind eyes, a soft smile, a little red cap and long elegant legs. Large, full body and clearly readable, with its feet on the ground in the bottom-right area and its head below the top 20% of the frame.

BACKGROUND, soft and quiet:
- Mount Fuji with a snowy peak as a soft distant silhouette, a calm lake and one simple cherry blossom tree, simplified with very little detail.
- Background colors muted, lighter and slightly hazy so the flag and animal pop.

COMPOSITION:
- Keep the top-center of the image as open, plain, soft sky with no clouds, trees or objects (a title will be placed there).
- Keep the top-left and top-right corners plain sky (buttons will sit there).
- A wide open middle with lots of breathing room; the ground is simple and soft.
- Clear depth: bold, saturated foreground and a pale, simplified background.

SAFE MARGINS: the flagpole stands at least 10% of the image width (about 185 px) in from the left edge, and the animal ends at least 10% (about 185 px) in from the right edge, including tails, wings, quills and horns. Keep at least 5% (about 45 px) clear at the bottom. Only sky, ground or soft background may reach the edges (the phone's camera cut-out and rounded corners cover the sides).

Avoid: text, letters, numbers, logos, extra flags, tiny props, clutter, busy foliage, dense detail, harsh shadows, photorealism, 3D render, glossy CGI, cropped flag, cropped animal.
```

**iPad**

```text
Flat 2D vector illustration for a children's alphabet app (ages 3–5), in the style of a modern picture book: soft rounded shapes, clean edges, minimal shading, calm warm pastel palette, no outlines or very thin soft outlines. Simple, uncluttered, gentle. Not 3D, not glossy, not photorealistic.

Landscape, 4:3 aspect ratio (2400×1800).

FOREGROUND, the two focal points:
- LEFT SIDE: a large Japan flag waving on a simple wooden pole. Accurate flag: a white field with one large red circle in the center. The pole is planted in the bottom-left ground, clearly in from the left edge, and the flag sits in the left-middle of the image, starting below the top 25% of the frame, fully visible with clear space around it and never cropped.
- RIGHT SIDE: a cute, friendly cartoon red-crowned crane with big kind eyes, a soft smile, a little red cap and long elegant legs. Large, full body and clearly readable, with its feet on the ground in the bottom-right area and its head below the top 25% of the frame.

BACKGROUND, soft and quiet:
- Mount Fuji with a snowy peak as a soft distant silhouette, a calm lake and one simple cherry blossom tree, simplified with very little detail.
- Background colors muted, lighter and slightly hazy so the flag and animal pop.

COMPOSITION:
- The top quarter is open, plain, soft sky: nothing in the top-center (a title goes there) and nothing in the top corners (buttons go there).
- The lower third is simple, soft ground with open space between the flag and the animal.
- Lots of breathing room.
- Clear depth: bold, saturated foreground and a pale, simplified background.

SAFE MARGINS: the flagpole stands at least 8% of the image width (about 190 px) in from the left edge, and the animal ends at least 8% (about 190 px) in from the right edge, including tails, wings, quills and horns. Keep at least 5% (about 90 px) clear at the bottom. Only sky, ground or soft background may reach the edges (the iPad's rounded corners cover the edges).

Avoid: text, letters, numbers, logos, extra flags, tiny props, clutter, busy foliage, dense detail, harsh shadows, photorealism, 3D render, glossy CGI, cropped flag, cropped animal.
```

## K — Kenya

Asset: `sceneKKenya` · Animal: giraffe

**iPhone**

```text
Flat 2D vector illustration for a children's alphabet app (ages 3–5), in the style of a modern picture book: soft rounded shapes, clean edges, minimal shading, calm warm pastel palette, no outlines or very thin soft outlines. Simple, uncluttered, gentle. Not 3D, not glossy, not photorealistic.

Ultra-wide landscape banner, 2.17:1 aspect ratio (1848×851).

FOREGROUND, the two focal points:
- LEFT THIRD: a large Kenya flag waving on a simple wooden pole. Accurate flag: three horizontal stripes, black (top), red (middle) and green (bottom), separated by two thin white stripes, with a red, black and white Maasai shield and two crossed white spears in the center. The pole is planted in the bottom-left ground, clearly in from the left edge, and the flag sits in the left-middle of the image, starting below the top 20% of the frame, fully visible with clear space around it and never cropped.
- RIGHT THIRD: a cute, friendly cartoon giraffe with big kind eyes, a soft smile and simple rounded spots, wearing a small colorful beaded Maasai necklace. Large, full body and clearly readable, with its feet on the ground in the bottom-right area and its head below the top 20% of the frame.

BACKGROUND, soft and quiet:
- A calm golden savanna with two or three flat-topped acacia trees and Mount Kenya as a soft distant silhouette, simplified with very little detail.
- Background colors muted, lighter and slightly hazy so the flag and animal pop.

COMPOSITION:
- Keep the top-center of the image as open, plain, soft sky with no clouds, trees or objects (a title will be placed there).
- Keep the top-left and top-right corners plain sky (buttons will sit there).
- A wide open middle with lots of breathing room; the ground is simple and soft.
- Clear depth: bold, saturated foreground and a pale, simplified background.

SAFE MARGINS: the flagpole stands at least 10% of the image width (about 185 px) in from the left edge, and the animal ends at least 10% (about 185 px) in from the right edge, including tails, wings, quills and horns. Keep at least 5% (about 45 px) clear at the bottom. Only sky, ground or soft background may reach the edges (the phone's camera cut-out and rounded corners cover the sides).

Avoid: text, letters, numbers, logos, extra flags, tiny props, clutter, busy foliage, dense detail, harsh shadows, photorealism, 3D render, glossy CGI, cropped flag, cropped animal.
```

**iPad**

```text
Flat 2D vector illustration for a children's alphabet app (ages 3–5), in the style of a modern picture book: soft rounded shapes, clean edges, minimal shading, calm warm pastel palette, no outlines or very thin soft outlines. Simple, uncluttered, gentle. Not 3D, not glossy, not photorealistic.

Landscape, 4:3 aspect ratio (2400×1800).

FOREGROUND, the two focal points:
- LEFT SIDE: a large Kenya flag waving on a simple wooden pole. Accurate flag: three horizontal stripes, black (top), red (middle) and green (bottom), separated by two thin white stripes, with a red, black and white Maasai shield and two crossed white spears in the center. The pole is planted in the bottom-left ground, clearly in from the left edge, and the flag sits in the left-middle of the image, starting below the top 25% of the frame, fully visible with clear space around it and never cropped.
- RIGHT SIDE: a cute, friendly cartoon giraffe with big kind eyes, a soft smile and simple rounded spots, wearing a small colorful beaded Maasai necklace. Large, full body and clearly readable, with its feet on the ground in the bottom-right area and its head below the top 25% of the frame.

BACKGROUND, soft and quiet:
- A calm golden savanna with two or three flat-topped acacia trees and Mount Kenya as a soft distant silhouette, simplified with very little detail.
- Background colors muted, lighter and slightly hazy so the flag and animal pop.

COMPOSITION:
- The top quarter is open, plain, soft sky: nothing in the top-center (a title goes there) and nothing in the top corners (buttons go there).
- The lower third is simple, soft ground with open space between the flag and the animal.
- Lots of breathing room.
- Clear depth: bold, saturated foreground and a pale, simplified background.

SAFE MARGINS: the flagpole stands at least 8% of the image width (about 190 px) in from the left edge, and the animal ends at least 8% (about 190 px) in from the right edge, including tails, wings, quills and horns. Keep at least 5% (about 90 px) clear at the bottom. Only sky, ground or soft background may reach the edges (the iPad's rounded corners cover the edges).

Avoid: text, letters, numbers, logos, extra flags, tiny props, clutter, busy foliage, dense detail, harsh shadows, photorealism, 3D render, glossy CGI, cropped flag, cropped animal.
```

## L — Laos

Asset: `sceneLLaos` · Animal: white-cheeked gibbon

**iPhone**

```text
Flat 2D vector illustration for a children's alphabet app (ages 3–5), in the style of a modern picture book: soft rounded shapes, clean edges, minimal shading, calm warm pastel palette, no outlines or very thin soft outlines. Simple, uncluttered, gentle. Not 3D, not glossy, not photorealistic.

Ultra-wide landscape banner, 2.17:1 aspect ratio (1848×851).

FOREGROUND, the two focal points:
- LEFT THIRD: a large Laos flag waving on a simple wooden pole. Accurate flag: three horizontal stripes, red (top), dark blue (middle, twice as tall) and red (bottom), with a white circle centered in the blue stripe. The pole is planted in the bottom-left ground, clearly in from the left edge, and the flag sits in the left-middle of the image, starting below the top 20% of the frame, fully visible with clear space around it and never cropped.
- RIGHT THIRD: a cute, friendly cartoon white-cheeked gibbon with big kind eyes, a soft smile and long arms, standing and waving. Large, full body and clearly readable, with its feet on the ground in the bottom-right area and its head below the top 20% of the frame.

BACKGROUND, soft and quiet:
- The golden Pha That Luang stupa as a soft distant silhouette with gentle green hills, simplified with very little detail.
- Background colors muted, lighter and slightly hazy so the flag and animal pop.

COMPOSITION:
- Keep the top-center of the image as open, plain, soft sky with no clouds, trees or objects (a title will be placed there).
- Keep the top-left and top-right corners plain sky (buttons will sit there).
- A wide open middle with lots of breathing room; the ground is simple and soft.
- Clear depth: bold, saturated foreground and a pale, simplified background.

SAFE MARGINS: the flagpole stands at least 10% of the image width (about 185 px) in from the left edge, and the animal ends at least 10% (about 185 px) in from the right edge, including tails, wings, quills and horns. Keep at least 5% (about 45 px) clear at the bottom. Only sky, ground or soft background may reach the edges (the phone's camera cut-out and rounded corners cover the sides).

Avoid: text, letters, numbers, logos, extra flags, tiny props, clutter, busy foliage, dense detail, harsh shadows, photorealism, 3D render, glossy CGI, cropped flag, cropped animal.
```

**iPad**

```text
Flat 2D vector illustration for a children's alphabet app (ages 3–5), in the style of a modern picture book: soft rounded shapes, clean edges, minimal shading, calm warm pastel palette, no outlines or very thin soft outlines. Simple, uncluttered, gentle. Not 3D, not glossy, not photorealistic.

Landscape, 4:3 aspect ratio (2400×1800).

FOREGROUND, the two focal points:
- LEFT SIDE: a large Laos flag waving on a simple wooden pole. Accurate flag: three horizontal stripes, red (top), dark blue (middle, twice as tall) and red (bottom), with a white circle centered in the blue stripe. The pole is planted in the bottom-left ground, clearly in from the left edge, and the flag sits in the left-middle of the image, starting below the top 25% of the frame, fully visible with clear space around it and never cropped.
- RIGHT SIDE: a cute, friendly cartoon white-cheeked gibbon with big kind eyes, a soft smile and long arms, standing and waving. Large, full body and clearly readable, with its feet on the ground in the bottom-right area and its head below the top 25% of the frame.

BACKGROUND, soft and quiet:
- The golden Pha That Luang stupa as a soft distant silhouette with gentle green hills, simplified with very little detail.
- Background colors muted, lighter and slightly hazy so the flag and animal pop.

COMPOSITION:
- The top quarter is open, plain, soft sky: nothing in the top-center (a title goes there) and nothing in the top corners (buttons go there).
- The lower third is simple, soft ground with open space between the flag and the animal.
- Lots of breathing room.
- Clear depth: bold, saturated foreground and a pale, simplified background.

SAFE MARGINS: the flagpole stands at least 8% of the image width (about 190 px) in from the left edge, and the animal ends at least 8% (about 190 px) in from the right edge, including tails, wings, quills and horns. Keep at least 5% (about 90 px) clear at the bottom. Only sky, ground or soft background may reach the edges (the iPad's rounded corners cover the edges).

Avoid: text, letters, numbers, logos, extra flags, tiny props, clutter, busy foliage, dense detail, harsh shadows, photorealism, 3D render, glossy CGI, cropped flag, cropped animal.
```

## M — Mexico

Asset: `sceneMMexico` · Animal: pink axolotl

**iPhone**

```text
Flat 2D vector illustration for a children's alphabet app (ages 3–5), in the style of a modern picture book: soft rounded shapes, clean edges, minimal shading, calm warm pastel palette, no outlines or very thin soft outlines. Simple, uncluttered, gentle. Not 3D, not glossy, not photorealistic.

Ultra-wide landscape banner, 2.17:1 aspect ratio (1848×851).

FOREGROUND, the two focal points:
- LEFT THIRD: a large Mexico flag waving on a simple wooden pole. Accurate flag: three equal vertical stripes, green (pole side), white and red, with a simplified brown eagle perched on a green cactus centered in the white stripe. The pole is planted in the bottom-left ground, clearly in from the left edge, and the flag sits in the left-middle of the image, starting below the top 20% of the frame, fully visible with clear space around it and never cropped.
- RIGHT THIRD: a cute, friendly cartoon pink axolotl with big kind eyes, a soft smile and frilly pink gills, sitting at the edge of a small shallow pond in the foreground, wearing a small crown of orange marigold flowers. Large, full body and clearly readable, with its feet on the ground in the bottom-right area and its head below the top 20% of the frame.

BACKGROUND, soft and quiet:
- The stepped Chichén Itzá pyramid as a soft distant silhouette with simple green jungle, simplified with very little detail.
- Background colors muted, lighter and slightly hazy so the flag and animal pop.

COMPOSITION:
- Keep the top-center of the image as open, plain, soft sky with no clouds, trees or objects (a title will be placed there).
- Keep the top-left and top-right corners plain sky (buttons will sit there).
- A wide open middle with lots of breathing room; the ground is simple and soft.
- Clear depth: bold, saturated foreground and a pale, simplified background.

SAFE MARGINS: the flagpole stands at least 10% of the image width (about 185 px) in from the left edge, and the animal ends at least 10% (about 185 px) in from the right edge, including tails, wings, quills and horns. Keep at least 5% (about 45 px) clear at the bottom. Only sky, ground or soft background may reach the edges (the phone's camera cut-out and rounded corners cover the sides).

Avoid: text, letters, numbers, logos, extra flags, tiny props, clutter, busy foliage, dense detail, harsh shadows, photorealism, 3D render, glossy CGI, cropped flag, cropped animal.
```

**iPad**

```text
Flat 2D vector illustration for a children's alphabet app (ages 3–5), in the style of a modern picture book: soft rounded shapes, clean edges, minimal shading, calm warm pastel palette, no outlines or very thin soft outlines. Simple, uncluttered, gentle. Not 3D, not glossy, not photorealistic.

Landscape, 4:3 aspect ratio (2400×1800).

FOREGROUND, the two focal points:
- LEFT SIDE: a large Mexico flag waving on a simple wooden pole. Accurate flag: three equal vertical stripes, green (pole side), white and red, with a simplified brown eagle perched on a green cactus centered in the white stripe. The pole is planted in the bottom-left ground, clearly in from the left edge, and the flag sits in the left-middle of the image, starting below the top 25% of the frame, fully visible with clear space around it and never cropped.
- RIGHT SIDE: a cute, friendly cartoon pink axolotl with big kind eyes, a soft smile and frilly pink gills, sitting at the edge of a small shallow pond in the foreground, wearing a small crown of orange marigold flowers. Large, full body and clearly readable, with its feet on the ground in the bottom-right area and its head below the top 25% of the frame.

BACKGROUND, soft and quiet:
- The stepped Chichén Itzá pyramid as a soft distant silhouette with simple green jungle, simplified with very little detail.
- Background colors muted, lighter and slightly hazy so the flag and animal pop.

COMPOSITION:
- The top quarter is open, plain, soft sky: nothing in the top-center (a title goes there) and nothing in the top corners (buttons go there).
- The lower third is simple, soft ground with open space between the flag and the animal.
- Lots of breathing room.
- Clear depth: bold, saturated foreground and a pale, simplified background.

SAFE MARGINS: the flagpole stands at least 8% of the image width (about 190 px) in from the left edge, and the animal ends at least 8% (about 190 px) in from the right edge, including tails, wings, quills and horns. Keep at least 5% (about 90 px) clear at the bottom. Only sky, ground or soft background may reach the edges (the iPad's rounded corners cover the edges).

Avoid: text, letters, numbers, logos, extra flags, tiny props, clutter, busy foliage, dense detail, harsh shadows, photorealism, 3D render, glossy CGI, cropped flag, cropped animal.
```

## N — Norway

Asset: `sceneNNorway` · Animal: reindeer

**iPhone**

```text
Flat 2D vector illustration for a children's alphabet app (ages 3–5), in the style of a modern picture book: soft rounded shapes, clean edges, minimal shading, calm warm pastel palette, no outlines or very thin soft outlines. Simple, uncluttered, gentle. Not 3D, not glossy, not photorealistic.

Ultra-wide landscape banner, 2.17:1 aspect ratio (1848×851).

FOREGROUND, the two focal points:
- LEFT THIRD: a large Norway flag waving on a simple wooden pole. Accurate flag: a red field with a dark blue Nordic cross outlined in white, the upright of the cross set closer to the pole side. The pole is planted in the bottom-left ground, clearly in from the left edge, and the flag sits in the left-middle of the image, starting below the top 20% of the frame, fully visible with clear space around it and never cropped.
- RIGHT THIRD: a cute, friendly cartoon reindeer with big kind eyes, a soft smile and rounded antlers, wearing a small knitted scarf with a Nordic pattern. Large, full body and clearly readable, with its feet on the ground in the bottom-right area and its head below the top 20% of the frame.

BACKGROUND, soft and quiet:
- A calm fjord with soft blue mountains and a few simple pine trees, simplified with very little detail.
- Background colors muted, lighter and slightly hazy so the flag and animal pop.

COMPOSITION:
- Keep the top-center of the image as open, plain, soft sky with no clouds, trees or objects (a title will be placed there).
- Keep the top-left and top-right corners plain sky (buttons will sit there).
- A wide open middle with lots of breathing room; the ground is simple and soft.
- Clear depth: bold, saturated foreground and a pale, simplified background.

SAFE MARGINS: the flagpole stands at least 10% of the image width (about 185 px) in from the left edge, and the animal ends at least 10% (about 185 px) in from the right edge, including tails, wings, quills and horns. Keep at least 5% (about 45 px) clear at the bottom. Only sky, ground or soft background may reach the edges (the phone's camera cut-out and rounded corners cover the sides).

Avoid: text, letters, numbers, logos, extra flags, tiny props, clutter, busy foliage, dense detail, harsh shadows, photorealism, 3D render, glossy CGI, cropped flag, cropped animal.
```

**iPad**

```text
Flat 2D vector illustration for a children's alphabet app (ages 3–5), in the style of a modern picture book: soft rounded shapes, clean edges, minimal shading, calm warm pastel palette, no outlines or very thin soft outlines. Simple, uncluttered, gentle. Not 3D, not glossy, not photorealistic.

Landscape, 4:3 aspect ratio (2400×1800).

FOREGROUND, the two focal points:
- LEFT SIDE: a large Norway flag waving on a simple wooden pole. Accurate flag: a red field with a dark blue Nordic cross outlined in white, the upright of the cross set closer to the pole side. The pole is planted in the bottom-left ground, clearly in from the left edge, and the flag sits in the left-middle of the image, starting below the top 25% of the frame, fully visible with clear space around it and never cropped.
- RIGHT SIDE: a cute, friendly cartoon reindeer with big kind eyes, a soft smile and rounded antlers, wearing a small knitted scarf with a Nordic pattern. Large, full body and clearly readable, with its feet on the ground in the bottom-right area and its head below the top 25% of the frame.

BACKGROUND, soft and quiet:
- A calm fjord with soft blue mountains and a few simple pine trees, simplified with very little detail.
- Background colors muted, lighter and slightly hazy so the flag and animal pop.

COMPOSITION:
- The top quarter is open, plain, soft sky: nothing in the top-center (a title goes there) and nothing in the top corners (buttons go there).
- The lower third is simple, soft ground with open space between the flag and the animal.
- Lots of breathing room.
- Clear depth: bold, saturated foreground and a pale, simplified background.

SAFE MARGINS: the flagpole stands at least 8% of the image width (about 190 px) in from the left edge, and the animal ends at least 8% (about 190 px) in from the right edge, including tails, wings, quills and horns. Keep at least 5% (about 90 px) clear at the bottom. Only sky, ground or soft background may reach the edges (the iPad's rounded corners cover the edges).

Avoid: text, letters, numbers, logos, extra flags, tiny props, clutter, busy foliage, dense detail, harsh shadows, photorealism, 3D render, glossy CGI, cropped flag, cropped animal.
```

## O — Oman

Asset: `sceneOOman` · Animal: Arabian oryx

**iPhone**

```text
Flat 2D vector illustration for a children's alphabet app (ages 3–5), in the style of a modern picture book: soft rounded shapes, clean edges, minimal shading, calm warm pastel palette, no outlines or very thin soft outlines. Simple, uncluttered, gentle. Not 3D, not glossy, not photorealistic.

Ultra-wide landscape banner, 2.17:1 aspect ratio (1848×851).

FOREGROUND, the two focal points:
- LEFT THIRD: a large Oman flag waving on a simple wooden pole. Accurate flag: a vertical red band at the pole side with a small white emblem of a curved dagger and two crossed swords at its top, and the rest of the flag in three horizontal stripes, white (top), red (middle) and green (bottom). The pole is planted in the bottom-left ground, clearly in from the left edge, and the flag sits in the left-middle of the image, starting below the top 20% of the frame, fully visible with clear space around it and never cropped.
- RIGHT THIRD: a cute, friendly cartoon Arabian oryx, white with soft brown markings, big kind eyes, a soft smile and two long straight horns. Large, full body and clearly readable, with its feet on the ground in the bottom-right area and its head below the top 20% of the frame.

BACKGROUND, soft and quiet:
- A simple sand-colored hilltop fort as a soft distant silhouette with gentle rocky desert mountains, simplified with very little detail.
- Background colors muted, lighter and slightly hazy so the flag and animal pop.

COMPOSITION:
- Keep the top-center of the image as open, plain, soft sky with no clouds, trees or objects (a title will be placed there).
- Keep the top-left and top-right corners plain sky (buttons will sit there).
- A wide open middle with lots of breathing room; the ground is simple and soft.
- Clear depth: bold, saturated foreground and a pale, simplified background.

SAFE MARGINS: the flagpole stands at least 10% of the image width (about 185 px) in from the left edge, and the animal ends at least 10% (about 185 px) in from the right edge, including tails, wings, quills and horns. Keep at least 5% (about 45 px) clear at the bottom. Only sky, ground or soft background may reach the edges (the phone's camera cut-out and rounded corners cover the sides).

Avoid: text, letters, numbers, logos, extra flags, tiny props, clutter, busy foliage, dense detail, harsh shadows, photorealism, 3D render, glossy CGI, cropped flag, cropped animal.
```

**iPad**

```text
Flat 2D vector illustration for a children's alphabet app (ages 3–5), in the style of a modern picture book: soft rounded shapes, clean edges, minimal shading, calm warm pastel palette, no outlines or very thin soft outlines. Simple, uncluttered, gentle. Not 3D, not glossy, not photorealistic.

Landscape, 4:3 aspect ratio (2400×1800).

FOREGROUND, the two focal points:
- LEFT SIDE: a large Oman flag waving on a simple wooden pole. Accurate flag: a vertical red band at the pole side with a small white emblem of a curved dagger and two crossed swords at its top, and the rest of the flag in three horizontal stripes, white (top), red (middle) and green (bottom). The pole is planted in the bottom-left ground, clearly in from the left edge, and the flag sits in the left-middle of the image, starting below the top 25% of the frame, fully visible with clear space around it and never cropped.
- RIGHT SIDE: a cute, friendly cartoon Arabian oryx, white with soft brown markings, big kind eyes, a soft smile and two long straight horns. Large, full body and clearly readable, with its feet on the ground in the bottom-right area and its head below the top 25% of the frame.

BACKGROUND, soft and quiet:
- A simple sand-colored hilltop fort as a soft distant silhouette with gentle rocky desert mountains, simplified with very little detail.
- Background colors muted, lighter and slightly hazy so the flag and animal pop.

COMPOSITION:
- The top quarter is open, plain, soft sky: nothing in the top-center (a title goes there) and nothing in the top corners (buttons go there).
- The lower third is simple, soft ground with open space between the flag and the animal.
- Lots of breathing room.
- Clear depth: bold, saturated foreground and a pale, simplified background.

SAFE MARGINS: the flagpole stands at least 8% of the image width (about 190 px) in from the left edge, and the animal ends at least 8% (about 190 px) in from the right edge, including tails, wings, quills and horns. Keep at least 5% (about 90 px) clear at the bottom. Only sky, ground or soft background may reach the edges (the iPad's rounded corners cover the edges).

Avoid: text, letters, numbers, logos, extra flags, tiny props, clutter, busy foliage, dense detail, harsh shadows, photorealism, 3D render, glossy CGI, cropped flag, cropped animal.
```

## P — Peru

Asset: `scenePPeru` · Animal: llama

**iPhone**

```text
Flat 2D vector illustration for a children's alphabet app (ages 3–5), in the style of a modern picture book: soft rounded shapes, clean edges, minimal shading, calm warm pastel palette, no outlines or very thin soft outlines. Simple, uncluttered, gentle. Not 3D, not glossy, not photorealistic.

Ultra-wide landscape banner, 2.17:1 aspect ratio (1848×851).

FOREGROUND, the two focal points:
- LEFT THIRD: a large Peru flag waving on a simple wooden pole. Accurate flag: three equal vertical stripes, red (pole side), white and red. The pole is planted in the bottom-left ground, clearly in from the left edge, and the flag sits in the left-middle of the image, starting below the top 20% of the frame, fully visible with clear space around it and never cropped.
- RIGHT THIRD: a cute, friendly cartoon llama with big kind eyes, a soft smile and fluffy wool, wearing small colorful woven tassels on its ears. Large, full body and clearly readable, with its feet on the ground in the bottom-right area and its head below the top 20% of the frame.

BACKGROUND, soft and quiet:
- Machu Picchu terraces and the pointed peak behind it as a soft, misty distant silhouette, simplified with very little detail.
- Background colors muted, lighter and slightly hazy so the flag and animal pop.

COMPOSITION:
- Keep the top-center of the image as open, plain, soft sky with no clouds, trees or objects (a title will be placed there).
- Keep the top-left and top-right corners plain sky (buttons will sit there).
- A wide open middle with lots of breathing room; the ground is simple and soft.
- Clear depth: bold, saturated foreground and a pale, simplified background.

SAFE MARGINS: the flagpole stands at least 10% of the image width (about 185 px) in from the left edge, and the animal ends at least 10% (about 185 px) in from the right edge, including tails, wings, quills and horns. Keep at least 5% (about 45 px) clear at the bottom. Only sky, ground or soft background may reach the edges (the phone's camera cut-out and rounded corners cover the sides).

Avoid: text, letters, numbers, logos, extra flags, tiny props, clutter, busy foliage, dense detail, harsh shadows, photorealism, 3D render, glossy CGI, cropped flag, cropped animal.
```

**iPad**

```text
Flat 2D vector illustration for a children's alphabet app (ages 3–5), in the style of a modern picture book: soft rounded shapes, clean edges, minimal shading, calm warm pastel palette, no outlines or very thin soft outlines. Simple, uncluttered, gentle. Not 3D, not glossy, not photorealistic.

Landscape, 4:3 aspect ratio (2400×1800).

FOREGROUND, the two focal points:
- LEFT SIDE: a large Peru flag waving on a simple wooden pole. Accurate flag: three equal vertical stripes, red (pole side), white and red. The pole is planted in the bottom-left ground, clearly in from the left edge, and the flag sits in the left-middle of the image, starting below the top 25% of the frame, fully visible with clear space around it and never cropped.
- RIGHT SIDE: a cute, friendly cartoon llama with big kind eyes, a soft smile and fluffy wool, wearing small colorful woven tassels on its ears. Large, full body and clearly readable, with its feet on the ground in the bottom-right area and its head below the top 25% of the frame.

BACKGROUND, soft and quiet:
- Machu Picchu terraces and the pointed peak behind it as a soft, misty distant silhouette, simplified with very little detail.
- Background colors muted, lighter and slightly hazy so the flag and animal pop.

COMPOSITION:
- The top quarter is open, plain, soft sky: nothing in the top-center (a title goes there) and nothing in the top corners (buttons go there).
- The lower third is simple, soft ground with open space between the flag and the animal.
- Lots of breathing room.
- Clear depth: bold, saturated foreground and a pale, simplified background.

SAFE MARGINS: the flagpole stands at least 8% of the image width (about 190 px) in from the left edge, and the animal ends at least 8% (about 190 px) in from the right edge, including tails, wings, quills and horns. Keep at least 5% (about 90 px) clear at the bottom. Only sky, ground or soft background may reach the edges (the iPad's rounded corners cover the edges).

Avoid: text, letters, numbers, logos, extra flags, tiny props, clutter, busy foliage, dense detail, harsh shadows, photorealism, 3D render, glossy CGI, cropped flag, cropped animal.
```

## Q — Qatar

Asset: `sceneQQatar` · Animal: falcon

**iPhone**

```text
Flat 2D vector illustration for a children's alphabet app (ages 3–5), in the style of a modern picture book: soft rounded shapes, clean edges, minimal shading, calm warm pastel palette, no outlines or very thin soft outlines. Simple, uncluttered, gentle. Not 3D, not glossy, not photorealistic.

Ultra-wide landscape banner, 2.17:1 aspect ratio (1848×851).

FOREGROUND, the two focal points:
- LEFT THIRD: a large Qatar flag waving on a simple wooden pole. Accurate flag: a maroon field with a white band at the pole side, joined to the maroon by a zigzag edge of nine white points. The pole is planted in the bottom-left ground, clearly in from the left edge, and the flag sits in the left-middle of the image, starting below the top 20% of the frame, fully visible with clear space around it and never cropped.
- RIGHT THIRD: a cute, friendly cartoon falcon with big kind eyes and a soft expression, perched on a simple wooden falconry stand. Large, full body and clearly readable, with its feet on the ground in the bottom-right area and its head below the top 20% of the frame.

BACKGROUND, soft and quiet:
- The Doha skyline as a soft, pale distant silhouette across calm water, with a few soft sand dunes, simplified with very little detail.
- Background colors muted, lighter and slightly hazy so the flag and animal pop.

COMPOSITION:
- Keep the top-center of the image as open, plain, soft sky with no clouds, trees or objects (a title will be placed there).
- Keep the top-left and top-right corners plain sky (buttons will sit there).
- A wide open middle with lots of breathing room; the ground is simple and soft.
- Clear depth: bold, saturated foreground and a pale, simplified background.

SAFE MARGINS: the flagpole stands at least 10% of the image width (about 185 px) in from the left edge, and the animal ends at least 10% (about 185 px) in from the right edge, including tails, wings, quills and horns. Keep at least 5% (about 45 px) clear at the bottom. Only sky, ground or soft background may reach the edges (the phone's camera cut-out and rounded corners cover the sides).

Avoid: text, letters, numbers, logos, extra flags, tiny props, clutter, busy foliage, dense detail, harsh shadows, photorealism, 3D render, glossy CGI, cropped flag, cropped animal.
```

**iPad**

```text
Flat 2D vector illustration for a children's alphabet app (ages 3–5), in the style of a modern picture book: soft rounded shapes, clean edges, minimal shading, calm warm pastel palette, no outlines or very thin soft outlines. Simple, uncluttered, gentle. Not 3D, not glossy, not photorealistic.

Landscape, 4:3 aspect ratio (2400×1800).

FOREGROUND, the two focal points:
- LEFT SIDE: a large Qatar flag waving on a simple wooden pole. Accurate flag: a maroon field with a white band at the pole side, joined to the maroon by a zigzag edge of nine white points. The pole is planted in the bottom-left ground, clearly in from the left edge, and the flag sits in the left-middle of the image, starting below the top 25% of the frame, fully visible with clear space around it and never cropped.
- RIGHT SIDE: a cute, friendly cartoon falcon with big kind eyes and a soft expression, perched on a simple wooden falconry stand. Large, full body and clearly readable, with its feet on the ground in the bottom-right area and its head below the top 25% of the frame.

BACKGROUND, soft and quiet:
- The Doha skyline as a soft, pale distant silhouette across calm water, with a few soft sand dunes, simplified with very little detail.
- Background colors muted, lighter and slightly hazy so the flag and animal pop.

COMPOSITION:
- The top quarter is open, plain, soft sky: nothing in the top-center (a title goes there) and nothing in the top corners (buttons go there).
- The lower third is simple, soft ground with open space between the flag and the animal.
- Lots of breathing room.
- Clear depth: bold, saturated foreground and a pale, simplified background.

SAFE MARGINS: the flagpole stands at least 8% of the image width (about 190 px) in from the left edge, and the animal ends at least 8% (about 190 px) in from the right edge, including tails, wings, quills and horns. Keep at least 5% (about 90 px) clear at the bottom. Only sky, ground or soft background may reach the edges (the iPad's rounded corners cover the edges).

Avoid: text, letters, numbers, logos, extra flags, tiny props, clutter, busy foliage, dense detail, harsh shadows, photorealism, 3D render, glossy CGI, cropped flag, cropped animal.
```

## R — Rwanda

Asset: `sceneRRwanda` · Animal: mountain gorilla

**iPhone**

```text
Flat 2D vector illustration for a children's alphabet app (ages 3–5), in the style of a modern picture book: soft rounded shapes, clean edges, minimal shading, calm warm pastel palette, no outlines or very thin soft outlines. Simple, uncluttered, gentle. Not 3D, not glossy, not photorealistic.

Ultra-wide landscape banner, 2.17:1 aspect ratio (1848×851).

FOREGROUND, the two focal points:
- LEFT THIRD: a large Rwanda flag waving on a simple wooden pole. Accurate flag: three horizontal stripes, sky blue (top, half the flag), yellow (middle) and green (bottom), with a golden yellow sun with many short rays in the upper corner away from the pole. The pole is planted in the bottom-left ground, clearly in from the left edge, and the flag sits in the left-middle of the image, starting below the top 20% of the frame, fully visible with clear space around it and never cropped.
- RIGHT THIRD: a cute, friendly cartoon mountain gorilla with big kind eyes, a soft smile and fluffy dark fur, sitting and waving. Large, full body and clearly readable, with its feet on the ground in the bottom-right area and its head below the top 20% of the frame.

BACKGROUND, soft and quiet:
- Soft misty green volcanic hills (the Virunga mountains) with gentle terraced slopes, simplified with very little detail.
- Background colors muted, lighter and slightly hazy so the flag and animal pop.

COMPOSITION:
- Keep the top-center of the image as open, plain, soft sky with no clouds, trees or objects (a title will be placed there).
- Keep the top-left and top-right corners plain sky (buttons will sit there).
- A wide open middle with lots of breathing room; the ground is simple and soft.
- Clear depth: bold, saturated foreground and a pale, simplified background.

SAFE MARGINS: the flagpole stands at least 10% of the image width (about 185 px) in from the left edge, and the animal ends at least 10% (about 185 px) in from the right edge, including tails, wings, quills and horns. Keep at least 5% (about 45 px) clear at the bottom. Only sky, ground or soft background may reach the edges (the phone's camera cut-out and rounded corners cover the sides).

Avoid: text, letters, numbers, logos, extra flags, tiny props, clutter, busy foliage, dense detail, harsh shadows, photorealism, 3D render, glossy CGI, cropped flag, cropped animal.
```

**iPad**

```text
Flat 2D vector illustration for a children's alphabet app (ages 3–5), in the style of a modern picture book: soft rounded shapes, clean edges, minimal shading, calm warm pastel palette, no outlines or very thin soft outlines. Simple, uncluttered, gentle. Not 3D, not glossy, not photorealistic.

Landscape, 4:3 aspect ratio (2400×1800).

FOREGROUND, the two focal points:
- LEFT SIDE: a large Rwanda flag waving on a simple wooden pole. Accurate flag: three horizontal stripes, sky blue (top, half the flag), yellow (middle) and green (bottom), with a golden yellow sun with many short rays in the upper corner away from the pole. The pole is planted in the bottom-left ground, clearly in from the left edge, and the flag sits in the left-middle of the image, starting below the top 25% of the frame, fully visible with clear space around it and never cropped.
- RIGHT SIDE: a cute, friendly cartoon mountain gorilla with big kind eyes, a soft smile and fluffy dark fur, sitting and waving. Large, full body and clearly readable, with its feet on the ground in the bottom-right area and its head below the top 25% of the frame.

BACKGROUND, soft and quiet:
- Soft misty green volcanic hills (the Virunga mountains) with gentle terraced slopes, simplified with very little detail.
- Background colors muted, lighter and slightly hazy so the flag and animal pop.

COMPOSITION:
- The top quarter is open, plain, soft sky: nothing in the top-center (a title goes there) and nothing in the top corners (buttons go there).
- The lower third is simple, soft ground with open space between the flag and the animal.
- Lots of breathing room.
- Clear depth: bold, saturated foreground and a pale, simplified background.

SAFE MARGINS: the flagpole stands at least 8% of the image width (about 190 px) in from the left edge, and the animal ends at least 8% (about 190 px) in from the right edge, including tails, wings, quills and horns. Keep at least 5% (about 90 px) clear at the bottom. Only sky, ground or soft background may reach the edges (the iPad's rounded corners cover the edges).

Avoid: text, letters, numbers, logos, extra flags, tiny props, clutter, busy foliage, dense detail, harsh shadows, photorealism, 3D render, glossy CGI, cropped flag, cropped animal.
```

## S — South Africa

Asset: `sceneSSouthAfrica` · Animal: springbok

**iPhone**

```text
Flat 2D vector illustration for a children's alphabet app (ages 3–5), in the style of a modern picture book: soft rounded shapes, clean edges, minimal shading, calm warm pastel palette, no outlines or very thin soft outlines. Simple, uncluttered, gentle. Not 3D, not glossy, not photorealistic.

Ultra-wide landscape banner, 2.17:1 aspect ratio (1848×851).

FOREGROUND, the two focal points:
- LEFT THIRD: a large South Africa flag waving on a simple wooden pole. Accurate flag: a green horizontal Y shape lying on its side, bordered in white on the fly side and gold on the pole side, with a black triangle at the pole, a red band on top and a blue band at the bottom. The pole is planted in the bottom-left ground, clearly in from the left edge, and the flag sits in the left-middle of the image, starting below the top 20% of the frame, fully visible with clear space around it and never cropped.
- RIGHT THIRD: a cute, friendly cartoon springbok with big kind eyes, a soft smile, curved little horns and a white face. Large, full body and clearly readable, with its feet on the ground in the bottom-right area and its head below the top 20% of the frame.

BACKGROUND, soft and quiet:
- Flat-topped Table Mountain as a soft distant silhouette above a calm bay, simplified with very little detail.
- Background colors muted, lighter and slightly hazy so the flag and animal pop.

COMPOSITION:
- Keep the top-center of the image as open, plain, soft sky with no clouds, trees or objects (a title will be placed there).
- Keep the top-left and top-right corners plain sky (buttons will sit there).
- A wide open middle with lots of breathing room; the ground is simple and soft.
- Clear depth: bold, saturated foreground and a pale, simplified background.

SAFE MARGINS: the flagpole stands at least 10% of the image width (about 185 px) in from the left edge, and the animal ends at least 10% (about 185 px) in from the right edge, including tails, wings, quills and horns. Keep at least 5% (about 45 px) clear at the bottom. Only sky, ground or soft background may reach the edges (the phone's camera cut-out and rounded corners cover the sides).

Avoid: text, letters, numbers, logos, extra flags, tiny props, clutter, busy foliage, dense detail, harsh shadows, photorealism, 3D render, glossy CGI, cropped flag, cropped animal.
```

**iPad**

```text
Flat 2D vector illustration for a children's alphabet app (ages 3–5), in the style of a modern picture book: soft rounded shapes, clean edges, minimal shading, calm warm pastel palette, no outlines or very thin soft outlines. Simple, uncluttered, gentle. Not 3D, not glossy, not photorealistic.

Landscape, 4:3 aspect ratio (2400×1800).

FOREGROUND, the two focal points:
- LEFT SIDE: a large South Africa flag waving on a simple wooden pole. Accurate flag: a green horizontal Y shape lying on its side, bordered in white on the fly side and gold on the pole side, with a black triangle at the pole, a red band on top and a blue band at the bottom. The pole is planted in the bottom-left ground, clearly in from the left edge, and the flag sits in the left-middle of the image, starting below the top 25% of the frame, fully visible with clear space around it and never cropped.
- RIGHT SIDE: a cute, friendly cartoon springbok with big kind eyes, a soft smile, curved little horns and a white face. Large, full body and clearly readable, with its feet on the ground in the bottom-right area and its head below the top 25% of the frame.

BACKGROUND, soft and quiet:
- Flat-topped Table Mountain as a soft distant silhouette above a calm bay, simplified with very little detail.
- Background colors muted, lighter and slightly hazy so the flag and animal pop.

COMPOSITION:
- The top quarter is open, plain, soft sky: nothing in the top-center (a title goes there) and nothing in the top corners (buttons go there).
- The lower third is simple, soft ground with open space between the flag and the animal.
- Lots of breathing room.
- Clear depth: bold, saturated foreground and a pale, simplified background.

SAFE MARGINS: the flagpole stands at least 8% of the image width (about 190 px) in from the left edge, and the animal ends at least 8% (about 190 px) in from the right edge, including tails, wings, quills and horns. Keep at least 5% (about 90 px) clear at the bottom. Only sky, ground or soft background may reach the edges (the iPad's rounded corners cover the edges).

Avoid: text, letters, numbers, logos, extra flags, tiny props, clutter, busy foliage, dense detail, harsh shadows, photorealism, 3D render, glossy CGI, cropped flag, cropped animal.
```

## T — Thailand

Asset: `sceneTThailand` · Animal: elephant

**iPhone**

```text
Flat 2D vector illustration for a children's alphabet app (ages 3–5), in the style of a modern picture book: soft rounded shapes, clean edges, minimal shading, calm warm pastel palette, no outlines or very thin soft outlines. Simple, uncluttered, gentle. Not 3D, not glossy, not photorealistic.

Ultra-wide landscape banner, 2.17:1 aspect ratio (1848×851).

FOREGROUND, the two focal points:
- LEFT THIRD: a large Thailand flag waving on a simple wooden pole. Accurate flag: five horizontal stripes, red, white, dark blue (double height, in the middle), white and red. The pole is planted in the bottom-left ground, clearly in from the left edge, and the flag sits in the left-middle of the image, starting below the top 20% of the frame, fully visible with clear space around it and never cropped.
- RIGHT THIRD: a cute, friendly cartoon elephant with big kind eyes, a soft smile and a curled trunk, wearing a simple colorful cloth on its back. Large, full body and clearly readable, with its feet on the ground in the bottom-right area and its head below the top 20% of the frame.

BACKGROUND, soft and quiet:
- A Thai temple with layered pointed roofs as a soft distant silhouette beside a calm river, simplified with very little detail.
- Background colors muted, lighter and slightly hazy so the flag and animal pop.

COMPOSITION:
- Keep the top-center of the image as open, plain, soft sky with no clouds, trees or objects (a title will be placed there).
- Keep the top-left and top-right corners plain sky (buttons will sit there).
- A wide open middle with lots of breathing room; the ground is simple and soft.
- Clear depth: bold, saturated foreground and a pale, simplified background.

SAFE MARGINS: the flagpole stands at least 10% of the image width (about 185 px) in from the left edge, and the animal ends at least 10% (about 185 px) in from the right edge, including tails, wings, quills and horns. Keep at least 5% (about 45 px) clear at the bottom. Only sky, ground or soft background may reach the edges (the phone's camera cut-out and rounded corners cover the sides).

Avoid: text, letters, numbers, logos, extra flags, tiny props, clutter, busy foliage, dense detail, harsh shadows, photorealism, 3D render, glossy CGI, cropped flag, cropped animal.
```

**iPad**

```text
Flat 2D vector illustration for a children's alphabet app (ages 3–5), in the style of a modern picture book: soft rounded shapes, clean edges, minimal shading, calm warm pastel palette, no outlines or very thin soft outlines. Simple, uncluttered, gentle. Not 3D, not glossy, not photorealistic.

Landscape, 4:3 aspect ratio (2400×1800).

FOREGROUND, the two focal points:
- LEFT SIDE: a large Thailand flag waving on a simple wooden pole. Accurate flag: five horizontal stripes, red, white, dark blue (double height, in the middle), white and red. The pole is planted in the bottom-left ground, clearly in from the left edge, and the flag sits in the left-middle of the image, starting below the top 25% of the frame, fully visible with clear space around it and never cropped.
- RIGHT SIDE: a cute, friendly cartoon elephant with big kind eyes, a soft smile and a curled trunk, wearing a simple colorful cloth on its back. Large, full body and clearly readable, with its feet on the ground in the bottom-right area and its head below the top 25% of the frame.

BACKGROUND, soft and quiet:
- A Thai temple with layered pointed roofs as a soft distant silhouette beside a calm river, simplified with very little detail.
- Background colors muted, lighter and slightly hazy so the flag and animal pop.

COMPOSITION:
- The top quarter is open, plain, soft sky: nothing in the top-center (a title goes there) and nothing in the top corners (buttons go there).
- The lower third is simple, soft ground with open space between the flag and the animal.
- Lots of breathing room.
- Clear depth: bold, saturated foreground and a pale, simplified background.

SAFE MARGINS: the flagpole stands at least 8% of the image width (about 190 px) in from the left edge, and the animal ends at least 8% (about 190 px) in from the right edge, including tails, wings, quills and horns. Keep at least 5% (about 90 px) clear at the bottom. Only sky, ground or soft background may reach the edges (the iPad's rounded corners cover the edges).

Avoid: text, letters, numbers, logos, extra flags, tiny props, clutter, busy foliage, dense detail, harsh shadows, photorealism, 3D render, glossy CGI, cropped flag, cropped animal.
```

## U — Uganda

Asset: `sceneUUganda` · Animal: grey crowned crane

**iPhone**

```text
Flat 2D vector illustration for a children's alphabet app (ages 3–5), in the style of a modern picture book: soft rounded shapes, clean edges, minimal shading, calm warm pastel palette, no outlines or very thin soft outlines. Simple, uncluttered, gentle. Not 3D, not glossy, not photorealistic.

Ultra-wide landscape banner, 2.17:1 aspect ratio (1848×851).

FOREGROUND, the two focal points:
- LEFT THIRD: a large Uganda flag waving on a simple wooden pole. Accurate flag: six equal horizontal stripes, black, yellow, red, black, yellow and red, with a white circle in the center holding a grey crowned crane. The pole is planted in the bottom-left ground, clearly in from the left edge, and the flag sits in the left-middle of the image, starting below the top 20% of the frame, fully visible with clear space around it and never cropped.
- RIGHT THIRD: a cute, friendly cartoon grey crowned crane with big kind eyes, a soft smile, a golden feather crown and long legs. Large, full body and clearly readable, with its feet on the ground in the bottom-right area and its head below the top 20% of the frame.

BACKGROUND, soft and quiet:
- The calm shore of Lake Victoria with soft rolling green hills, simplified with very little detail.
- Background colors muted, lighter and slightly hazy so the flag and animal pop.

COMPOSITION:
- Keep the top-center of the image as open, plain, soft sky with no clouds, trees or objects (a title will be placed there).
- Keep the top-left and top-right corners plain sky (buttons will sit there).
- A wide open middle with lots of breathing room; the ground is simple and soft.
- Clear depth: bold, saturated foreground and a pale, simplified background.

SAFE MARGINS: the flagpole stands at least 10% of the image width (about 185 px) in from the left edge, and the animal ends at least 10% (about 185 px) in from the right edge, including tails, wings, quills and horns. Keep at least 5% (about 45 px) clear at the bottom. Only sky, ground or soft background may reach the edges (the phone's camera cut-out and rounded corners cover the sides).

Avoid: text, letters, numbers, logos, extra flags, tiny props, clutter, busy foliage, dense detail, harsh shadows, photorealism, 3D render, glossy CGI, cropped flag, cropped animal.
```

**iPad**

```text
Flat 2D vector illustration for a children's alphabet app (ages 3–5), in the style of a modern picture book: soft rounded shapes, clean edges, minimal shading, calm warm pastel palette, no outlines or very thin soft outlines. Simple, uncluttered, gentle. Not 3D, not glossy, not photorealistic.

Landscape, 4:3 aspect ratio (2400×1800).

FOREGROUND, the two focal points:
- LEFT SIDE: a large Uganda flag waving on a simple wooden pole. Accurate flag: six equal horizontal stripes, black, yellow, red, black, yellow and red, with a white circle in the center holding a grey crowned crane. The pole is planted in the bottom-left ground, clearly in from the left edge, and the flag sits in the left-middle of the image, starting below the top 25% of the frame, fully visible with clear space around it and never cropped.
- RIGHT SIDE: a cute, friendly cartoon grey crowned crane with big kind eyes, a soft smile, a golden feather crown and long legs. Large, full body and clearly readable, with its feet on the ground in the bottom-right area and its head below the top 25% of the frame.

BACKGROUND, soft and quiet:
- The calm shore of Lake Victoria with soft rolling green hills, simplified with very little detail.
- Background colors muted, lighter and slightly hazy so the flag and animal pop.

COMPOSITION:
- The top quarter is open, plain, soft sky: nothing in the top-center (a title goes there) and nothing in the top corners (buttons go there).
- The lower third is simple, soft ground with open space between the flag and the animal.
- Lots of breathing room.
- Clear depth: bold, saturated foreground and a pale, simplified background.

SAFE MARGINS: the flagpole stands at least 8% of the image width (about 190 px) in from the left edge, and the animal ends at least 8% (about 190 px) in from the right edge, including tails, wings, quills and horns. Keep at least 5% (about 90 px) clear at the bottom. Only sky, ground or soft background may reach the edges (the iPad's rounded corners cover the edges).

Avoid: text, letters, numbers, logos, extra flags, tiny props, clutter, busy foliage, dense detail, harsh shadows, photorealism, 3D render, glossy CGI, cropped flag, cropped animal.
```

## V — Vietnam

Asset: `sceneVVietnam` · Animal: water buffalo

**iPhone**

```text
Flat 2D vector illustration for a children's alphabet app (ages 3–5), in the style of a modern picture book: soft rounded shapes, clean edges, minimal shading, calm warm pastel palette, no outlines or very thin soft outlines. Simple, uncluttered, gentle. Not 3D, not glossy, not photorealistic.

Ultra-wide landscape banner, 2.17:1 aspect ratio (1848×851).

FOREGROUND, the two focal points:
- LEFT THIRD: a large Vietnam flag waving on a simple wooden pole. Accurate flag: a red field with one large yellow five-pointed star in the center. The pole is planted in the bottom-left ground, clearly in from the left edge, and the flag sits in the left-middle of the image, starting below the top 20% of the frame, fully visible with clear space around it and never cropped.
- RIGHT THIRD: a cute, friendly cartoon water buffalo with big kind eyes, a soft smile and gently curved horns. Large, full body and clearly readable, with its feet on the ground in the bottom-right area and its head below the top 20% of the frame.

BACKGROUND, soft and quiet:
- Soft green rice paddies and the tall limestone islands of Ha Long Bay as pale distant silhouettes, simplified with very little detail.
- Background colors muted, lighter and slightly hazy so the flag and animal pop.

COMPOSITION:
- Keep the top-center of the image as open, plain, soft sky with no clouds, trees or objects (a title will be placed there).
- Keep the top-left and top-right corners plain sky (buttons will sit there).
- A wide open middle with lots of breathing room; the ground is simple and soft.
- Clear depth: bold, saturated foreground and a pale, simplified background.

SAFE MARGINS: the flagpole stands at least 10% of the image width (about 185 px) in from the left edge, and the animal ends at least 10% (about 185 px) in from the right edge, including tails, wings, quills and horns. Keep at least 5% (about 45 px) clear at the bottom. Only sky, ground or soft background may reach the edges (the phone's camera cut-out and rounded corners cover the sides).

Avoid: text, letters, numbers, logos, extra flags, tiny props, clutter, busy foliage, dense detail, harsh shadows, photorealism, 3D render, glossy CGI, cropped flag, cropped animal.
```

**iPad**

```text
Flat 2D vector illustration for a children's alphabet app (ages 3–5), in the style of a modern picture book: soft rounded shapes, clean edges, minimal shading, calm warm pastel palette, no outlines or very thin soft outlines. Simple, uncluttered, gentle. Not 3D, not glossy, not photorealistic.

Landscape, 4:3 aspect ratio (2400×1800).

FOREGROUND, the two focal points:
- LEFT SIDE: a large Vietnam flag waving on a simple wooden pole. Accurate flag: a red field with one large yellow five-pointed star in the center. The pole is planted in the bottom-left ground, clearly in from the left edge, and the flag sits in the left-middle of the image, starting below the top 25% of the frame, fully visible with clear space around it and never cropped.
- RIGHT SIDE: a cute, friendly cartoon water buffalo with big kind eyes, a soft smile and gently curved horns. Large, full body and clearly readable, with its feet on the ground in the bottom-right area and its head below the top 25% of the frame.

BACKGROUND, soft and quiet:
- Soft green rice paddies and the tall limestone islands of Ha Long Bay as pale distant silhouettes, simplified with very little detail.
- Background colors muted, lighter and slightly hazy so the flag and animal pop.

COMPOSITION:
- The top quarter is open, plain, soft sky: nothing in the top-center (a title goes there) and nothing in the top corners (buttons go there).
- The lower third is simple, soft ground with open space between the flag and the animal.
- Lots of breathing room.
- Clear depth: bold, saturated foreground and a pale, simplified background.

SAFE MARGINS: the flagpole stands at least 8% of the image width (about 190 px) in from the left edge, and the animal ends at least 8% (about 190 px) in from the right edge, including tails, wings, quills and horns. Keep at least 5% (about 90 px) clear at the bottom. Only sky, ground or soft background may reach the edges (the iPad's rounded corners cover the edges).

Avoid: text, letters, numbers, logos, extra flags, tiny props, clutter, busy foliage, dense detail, harsh shadows, photorealism, 3D render, glossy CGI, cropped flag, cropped animal.
```

## W — Wales

Asset: `sceneWWales` · Animal: little red dragon

**iPhone**

```text
Flat 2D vector illustration for a children's alphabet app (ages 3–5), in the style of a modern picture book: soft rounded shapes, clean edges, minimal shading, calm warm pastel palette, no outlines or very thin soft outlines. Simple, uncluttered, gentle. Not 3D, not glossy, not photorealistic.

Ultra-wide landscape banner, 2.17:1 aspect ratio (1848×851).

FOREGROUND, the two focal points:
- LEFT THIRD: a large Wales flag waving on a simple wooden pole. Accurate flag: two equal horizontal stripes, white (top) and green (bottom), with a red dragon walking across the middle. The pole is planted in the bottom-left ground, clearly in from the left edge, and the flag sits in the left-middle of the image, starting below the top 20% of the frame, fully visible with clear space around it and never cropped.
- RIGHT THIRD: a cute, friendly cartoon little red dragon with big kind eyes, a soft smile, tiny wings and rounded, non-scary features. Large, full body and clearly readable, with its feet on the ground in the bottom-right area and its head below the top 20% of the frame.

BACKGROUND, soft and quiet:
- Soft green mountains of Snowdonia with one simple stone castle as a distant silhouette, simplified with very little detail.
- Background colors muted, lighter and slightly hazy so the flag and animal pop.

COMPOSITION:
- Keep the top-center of the image as open, plain, soft sky with no clouds, trees or objects (a title will be placed there).
- Keep the top-left and top-right corners plain sky (buttons will sit there).
- A wide open middle with lots of breathing room; the ground is simple and soft.
- Clear depth: bold, saturated foreground and a pale, simplified background.

SAFE MARGINS: the flagpole stands at least 10% of the image width (about 185 px) in from the left edge, and the animal ends at least 10% (about 185 px) in from the right edge, including tails, wings, quills and horns. Keep at least 5% (about 45 px) clear at the bottom. Only sky, ground or soft background may reach the edges (the phone's camera cut-out and rounded corners cover the sides).

Avoid: text, letters, numbers, logos, extra flags, tiny props, clutter, busy foliage, dense detail, harsh shadows, photorealism, 3D render, glossy CGI, cropped flag, cropped animal.
```

**iPad**

```text
Flat 2D vector illustration for a children's alphabet app (ages 3–5), in the style of a modern picture book: soft rounded shapes, clean edges, minimal shading, calm warm pastel palette, no outlines or very thin soft outlines. Simple, uncluttered, gentle. Not 3D, not glossy, not photorealistic.

Landscape, 4:3 aspect ratio (2400×1800).

FOREGROUND, the two focal points:
- LEFT SIDE: a large Wales flag waving on a simple wooden pole. Accurate flag: two equal horizontal stripes, white (top) and green (bottom), with a red dragon walking across the middle. The pole is planted in the bottom-left ground, clearly in from the left edge, and the flag sits in the left-middle of the image, starting below the top 25% of the frame, fully visible with clear space around it and never cropped.
- RIGHT SIDE: a cute, friendly cartoon little red dragon with big kind eyes, a soft smile, tiny wings and rounded, non-scary features. Large, full body and clearly readable, with its feet on the ground in the bottom-right area and its head below the top 25% of the frame.

BACKGROUND, soft and quiet:
- Soft green mountains of Snowdonia with one simple stone castle as a distant silhouette, simplified with very little detail.
- Background colors muted, lighter and slightly hazy so the flag and animal pop.

COMPOSITION:
- The top quarter is open, plain, soft sky: nothing in the top-center (a title goes there) and nothing in the top corners (buttons go there).
- The lower third is simple, soft ground with open space between the flag and the animal.
- Lots of breathing room.
- Clear depth: bold, saturated foreground and a pale, simplified background.

SAFE MARGINS: the flagpole stands at least 8% of the image width (about 190 px) in from the left edge, and the animal ends at least 8% (about 190 px) in from the right edge, including tails, wings, quills and horns. Keep at least 5% (about 90 px) clear at the bottom. Only sky, ground or soft background may reach the edges (the iPad's rounded corners cover the edges).

Avoid: text, letters, numbers, logos, extra flags, tiny props, clutter, busy foliage, dense detail, harsh shadows, photorealism, 3D render, glossy CGI, cropped flag, cropped animal.
```

## X — Explorer (X marks the spot!)

Asset: `sceneXExplorer` · No country, so the flag is a treasure pennant. The fox is a suggestion; swap in any explorer animal you like.

**iPhone**

```text
Flat 2D vector illustration for a children's alphabet app (ages 3–5), in the style of a modern picture book: soft rounded shapes, clean edges, minimal shading, calm warm pastel palette, no outlines or very thin soft outlines. Simple, uncluttered, gentle. Not 3D, not glossy, not photorealistic.

Ultra-wide landscape banner, 2.17:1 aspect ratio (1848×851).

FOREGROUND, the two focal points:
- LEFT THIRD: a large explorer's pennant flag in sunny yellow with a big brown X on it, waving on a simple wooden pole. The pole is planted in the bottom-left ground, clearly in from the left edge, and the flag sits in the left-middle of the image, starting below the top 20% of the frame, fully visible with clear space around it and never cropped.
- RIGHT THIRD: a cute, friendly cartoon fox explorer with big kind eyes and a soft smile, wearing a small safari hat and holding an open treasure map. Large, full body and clearly readable, with its feet on the ground in the bottom-right area and its head below the top 20% of the frame.

BACKGROUND, soft and quiet:
- A gentle tropical island with a sandy beach, calm sea and two or three simple palm trees, with a small red X drawn in the sand in the middle distance, simplified with very little detail.
- Background colors muted, lighter and slightly hazy so the flag and animal pop.

COMPOSITION:
- Keep the top-center of the image as open, plain, soft sky with no clouds, trees or objects (a title will be placed there).
- Keep the top-left and top-right corners plain sky (buttons will sit there).
- A wide open middle with lots of breathing room; the ground is simple and soft.
- Clear depth: bold, saturated foreground and a pale, simplified background.

SAFE MARGINS: the flagpole stands at least 10% of the image width (about 185 px) in from the left edge, and the animal ends at least 10% (about 185 px) in from the right edge, including tails, wings, quills and horns. Keep at least 5% (about 45 px) clear at the bottom. Only sky, ground or soft background may reach the edges (the phone's camera cut-out and rounded corners cover the sides).

Avoid: text, numbers, logos, extra flags, tiny props, clutter, busy foliage, dense detail, harsh shadows, photorealism, 3D render, glossy CGI, cropped flag, cropped animal.
```

**iPad**

```text
Flat 2D vector illustration for a children's alphabet app (ages 3–5), in the style of a modern picture book: soft rounded shapes, clean edges, minimal shading, calm warm pastel palette, no outlines or very thin soft outlines. Simple, uncluttered, gentle. Not 3D, not glossy, not photorealistic.

Landscape, 4:3 aspect ratio (2400×1800).

FOREGROUND, the two focal points:
- LEFT SIDE: a large explorer's pennant flag in sunny yellow with a big brown X on it, waving on a simple wooden pole. The pole is planted in the bottom-left ground, clearly in from the left edge, and the flag sits in the left-middle of the image, starting below the top 25% of the frame, fully visible with clear space around it and never cropped.
- RIGHT SIDE: a cute, friendly cartoon fox explorer with big kind eyes and a soft smile, wearing a small safari hat and holding an open treasure map. Large, full body and clearly readable, with its feet on the ground in the bottom-right area and its head below the top 25% of the frame.

BACKGROUND, soft and quiet:
- A gentle tropical island with a sandy beach, calm sea and two or three simple palm trees, with a small red X drawn in the sand in the middle distance, simplified with very little detail.
- Background colors muted, lighter and slightly hazy so the flag and animal pop.

COMPOSITION:
- The top quarter is open, plain, soft sky: nothing in the top-center (a title goes there) and nothing in the top corners (buttons go there).
- The lower third is simple, soft ground with open space between the flag and the animal.
- Lots of breathing room.
- Clear depth: bold, saturated foreground and a pale, simplified background.

SAFE MARGINS: the flagpole stands at least 8% of the image width (about 190 px) in from the left edge, and the animal ends at least 8% (about 190 px) in from the right edge, including tails, wings, quills and horns. Keep at least 5% (about 90 px) clear at the bottom. Only sky, ground or soft background may reach the edges (the iPad's rounded corners cover the edges).

Avoid: text, numbers, logos, extra flags, tiny props, clutter, busy foliage, dense detail, harsh shadows, photorealism, 3D render, glossy CGI, cropped flag, cropped animal.
```

## Y — Yemen

Asset: `sceneYYemen` · Animal: Arabian leopard

**iPhone**

```text
Flat 2D vector illustration for a children's alphabet app (ages 3–5), in the style of a modern picture book: soft rounded shapes, clean edges, minimal shading, calm warm pastel palette, no outlines or very thin soft outlines. Simple, uncluttered, gentle. Not 3D, not glossy, not photorealistic.

Ultra-wide landscape banner, 2.17:1 aspect ratio (1848×851).

FOREGROUND, the two focal points:
- LEFT THIRD: a large Yemen flag waving on a simple wooden pole. Accurate flag: three equal horizontal stripes, red (top), white (middle) and black (bottom). The pole is planted in the bottom-left ground, clearly in from the left edge, and the flag sits in the left-middle of the image, starting below the top 20% of the frame, fully visible with clear space around it and never cropped.
- RIGHT THIRD: a cute, friendly cartoon Arabian leopard with big kind eyes, a soft smile and simple rounded spots. Large, full body and clearly readable, with its feet on the ground in the bottom-right area and its head below the top 20% of the frame.

BACKGROUND, soft and quiet:
- The tall tower houses of Old Sana'a with white decorated windows as a soft distant silhouette, with gentle mountains, simplified with very little detail.
- Background colors muted, lighter and slightly hazy so the flag and animal pop.

COMPOSITION:
- Keep the top-center of the image as open, plain, soft sky with no clouds, trees or objects (a title will be placed there).
- Keep the top-left and top-right corners plain sky (buttons will sit there).
- A wide open middle with lots of breathing room; the ground is simple and soft.
- Clear depth: bold, saturated foreground and a pale, simplified background.

SAFE MARGINS: the flagpole stands at least 10% of the image width (about 185 px) in from the left edge, and the animal ends at least 10% (about 185 px) in from the right edge, including tails, wings, quills and horns. Keep at least 5% (about 45 px) clear at the bottom. Only sky, ground or soft background may reach the edges (the phone's camera cut-out and rounded corners cover the sides).

Avoid: text, letters, numbers, logos, extra flags, tiny props, clutter, busy foliage, dense detail, harsh shadows, photorealism, 3D render, glossy CGI, cropped flag, cropped animal.
```

**iPad**

```text
Flat 2D vector illustration for a children's alphabet app (ages 3–5), in the style of a modern picture book: soft rounded shapes, clean edges, minimal shading, calm warm pastel palette, no outlines or very thin soft outlines. Simple, uncluttered, gentle. Not 3D, not glossy, not photorealistic.

Landscape, 4:3 aspect ratio (2400×1800).

FOREGROUND, the two focal points:
- LEFT SIDE: a large Yemen flag waving on a simple wooden pole. Accurate flag: three equal horizontal stripes, red (top), white (middle) and black (bottom). The pole is planted in the bottom-left ground, clearly in from the left edge, and the flag sits in the left-middle of the image, starting below the top 25% of the frame, fully visible with clear space around it and never cropped.
- RIGHT SIDE: a cute, friendly cartoon Arabian leopard with big kind eyes, a soft smile and simple rounded spots. Large, full body and clearly readable, with its feet on the ground in the bottom-right area and its head below the top 25% of the frame.

BACKGROUND, soft and quiet:
- The tall tower houses of Old Sana'a with white decorated windows as a soft distant silhouette, with gentle mountains, simplified with very little detail.
- Background colors muted, lighter and slightly hazy so the flag and animal pop.

COMPOSITION:
- The top quarter is open, plain, soft sky: nothing in the top-center (a title goes there) and nothing in the top corners (buttons go there).
- The lower third is simple, soft ground with open space between the flag and the animal.
- Lots of breathing room.
- Clear depth: bold, saturated foreground and a pale, simplified background.

SAFE MARGINS: the flagpole stands at least 8% of the image width (about 190 px) in from the left edge, and the animal ends at least 8% (about 190 px) in from the right edge, including tails, wings, quills and horns. Keep at least 5% (about 90 px) clear at the bottom. Only sky, ground or soft background may reach the edges (the iPad's rounded corners cover the edges).

Avoid: text, letters, numbers, logos, extra flags, tiny props, clutter, busy foliage, dense detail, harsh shadows, photorealism, 3D render, glossy CGI, cropped flag, cropped animal.
```

## Z — Zambia

Asset: `sceneZZambia` · Animal: hippo

**iPhone**

```text
Flat 2D vector illustration for a children's alphabet app (ages 3–5), in the style of a modern picture book: soft rounded shapes, clean edges, minimal shading, calm warm pastel palette, no outlines or very thin soft outlines. Simple, uncluttered, gentle. Not 3D, not glossy, not photorealistic.

Ultra-wide landscape banner, 2.17:1 aspect ratio (1848×851).

FOREGROUND, the two focal points:
- LEFT THIRD: a large Zambia flag waving on a simple wooden pole. Accurate flag: a green field with three short vertical stripes, red, black and orange, in the lower corner away from the pole, and an orange eagle with open wings flying just above them. The pole is planted in the bottom-left ground, clearly in from the left edge, and the flag sits in the left-middle of the image, starting below the top 20% of the frame, fully visible with clear space around it and never cropped.
- RIGHT THIRD: a cute, friendly cartoon hippo with big kind eyes, a soft smile and little rounded ears, standing at the edge of the water. Large, full body and clearly readable, with its feet on the ground in the bottom-right area and its head below the top 20% of the frame.

BACKGROUND, soft and quiet:
- Victoria Falls as a soft, misty distant waterfall with gentle green riverbanks, simplified with very little detail.
- Background colors muted, lighter and slightly hazy so the flag and animal pop.

COMPOSITION:
- Keep the top-center of the image as open, plain, soft sky with no clouds, trees or objects (a title will be placed there).
- Keep the top-left and top-right corners plain sky (buttons will sit there).
- A wide open middle with lots of breathing room; the ground is simple and soft.
- Clear depth: bold, saturated foreground and a pale, simplified background.

SAFE MARGINS: the flagpole stands at least 10% of the image width (about 185 px) in from the left edge, and the animal ends at least 10% (about 185 px) in from the right edge, including tails, wings, quills and horns. Keep at least 5% (about 45 px) clear at the bottom. Only sky, ground or soft background may reach the edges (the phone's camera cut-out and rounded corners cover the sides).

Avoid: text, letters, numbers, logos, extra flags, tiny props, clutter, busy foliage, dense detail, harsh shadows, photorealism, 3D render, glossy CGI, cropped flag, cropped animal.
```

**iPad**

```text
Flat 2D vector illustration for a children's alphabet app (ages 3–5), in the style of a modern picture book: soft rounded shapes, clean edges, minimal shading, calm warm pastel palette, no outlines or very thin soft outlines. Simple, uncluttered, gentle. Not 3D, not glossy, not photorealistic.

Landscape, 4:3 aspect ratio (2400×1800).

FOREGROUND, the two focal points:
- LEFT SIDE: a large Zambia flag waving on a simple wooden pole. Accurate flag: a green field with three short vertical stripes, red, black and orange, in the lower corner away from the pole, and an orange eagle with open wings flying just above them. The pole is planted in the bottom-left ground, clearly in from the left edge, and the flag sits in the left-middle of the image, starting below the top 25% of the frame, fully visible with clear space around it and never cropped.
- RIGHT SIDE: a cute, friendly cartoon hippo with big kind eyes, a soft smile and little rounded ears, standing at the edge of the water. Large, full body and clearly readable, with its feet on the ground in the bottom-right area and its head below the top 25% of the frame.

BACKGROUND, soft and quiet:
- Victoria Falls as a soft, misty distant waterfall with gentle green riverbanks, simplified with very little detail.
- Background colors muted, lighter and slightly hazy so the flag and animal pop.

COMPOSITION:
- The top quarter is open, plain, soft sky: nothing in the top-center (a title goes there) and nothing in the top corners (buttons go there).
- The lower third is simple, soft ground with open space between the flag and the animal.
- Lots of breathing room.
- Clear depth: bold, saturated foreground and a pale, simplified background.

SAFE MARGINS: the flagpole stands at least 8% of the image width (about 190 px) in from the left edge, and the animal ends at least 8% (about 190 px) in from the right edge, including tails, wings, quills and horns. Keep at least 5% (about 90 px) clear at the bottom. Only sky, ground or soft background may reach the edges (the iPad's rounded corners cover the edges).

Avoid: text, letters, numbers, logos, extra flags, tiny props, clutter, busy foliage, dense detail, harsh shadows, photorealism, 3D render, glossy CGI, cropped flag, cropped animal.
```
