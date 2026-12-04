# Real photo credits

Adaptations of real photographs, not generated images. Source licenses/public-domain dedications are retained. Processing preserves photographed detail through deterministic masking/crop/resize. The app also draws a white outline at display time.

## animals.cat

File: assets/images/animals/cat_real.webp
Photo author: Matsu1024
Original background removal: YukiKoKo
Source: https://commons.wikimedia.org/wiki/File:Turkish_Van_cat_transparent.png
Source and adaptation license: CC BY-SA 4.0 — https://creativecommons.org/licenses/by-sa/4.0/
Changes: Original transparent cutout retained; alpha-bound crop, aspect-preserving resize and padding. Enlarged to maximum 912 px photo extent, with a 4 px white silhouette outline (combined extent <=920 px, padding >=52 px).

## animals.fish

File: `assets/images/animals/fish_real.webp` (the catalog keeps the legacy `fish_1.png` after this verified photo).
Original photograph: Ffish.asia, [ギンブナ DSC4346.jpg](https://commons.wikimedia.org/wiki/File:%E3%82%AE%E3%83%B3%E3%83%96%E3%83%8A_DSC4346.jpg), CC BY 4.0 — https://creativecommons.org/licenses/by/4.0/.
Transparent derivative: Ellicrum, [Carassius auratus 2.png](https://commons.wikimedia.org/wiki/File:Carassius_auratus_2.png), CC BY-SA 4.0 — https://creativecommons.org/licenses/by-sa/4.0/.
The fish is used for the generic catalog label “Fish”; it is not identified as a goldfish. The derivative's existing transparency was retained. Adaptation: alpha-bound crop, aspect-preserving 912 px maximum extent, centered 1024×1024 RGBA export and 4 px white outer outline. No new mask or generative editing. The adapted PNG is shared under CC BY-SA 4.0, with both creators attributed and source/license links retained.
Original derivative SHA-256: `cc695c641b89bd859d1f1a1f4521dae08a9296acf9565f769bbba0e23ba30357`.
Adapted PNG SHA-256: `4d7581d9fc6c17aba5168f6beeb3b4d8e8707346c9fb884416b7c28317a1ac61`.

## animals.fish — variant 2

File: `assets/images/animals/fish_trout_real.webp`
Photograph: Allan Harris, [iNaturalist photo 14650939](https://www.inaturalist.org/photos/14650939), CC0 1.0 — https://creativecommons.org/publicdomain/zero/1.0/.
Commons source-file contributor: Lodewicus de Honsvels; [source photo file](https://commons.wikimedia.org/wiki/File:Salvelinus_namaycush_-_Amerikanischer_Seesaibling_14650939.jpg).
Transparent derivative and crop: Ellicrum, [Salvelinus namaycush.png](https://commons.wikimedia.org/wiki/File:Salvelinus_namaycush.png), CC BY-SA 4.0 — https://creativecommons.org/licenses/by-sa/4.0/.
Attribution: Allan Harris (photograph), Lodewicus de Honsvels (Commons source-file contributor), and Ellicrum (transparent derivative). Indicate changes and keep the adaptation under CC BY-SA 4.0.
Input derivative: `artifacts/legacy-alpha-source-r13/Salvelinus_namaycush.png` (SHA-256 `41da55b4c37e55fe5f214f1b108db3ef0b981575b2be54088d5820057d7792d4`).
Adapted PNG SHA-256: `2693fe85ce3c7e32940d5777e15254d5d068c3e54e19b5c71c10c1c6b34667fa`.
Changes: Second distinct generic fish photo, a Lake Trout (`Salvelinus namaycush`). Existing transparent alpha and photo RGB retained; alpha-bound crop, aspect-preserving Lanczos resize to 900 px maximum fish extent, centered 1024×1024 RGBA export, and 4 px white outline. No new mask, generative edits, or reconstructed detail. Soft edge pixels from the source cutout remain beneath the outline. Local technical approval is recorded; final human approval is still pending.

## animals.turtle

File: assets/images/animals/turtle_real.webp
Photo author: Katrin Bolovtsova
Source: https://www.pexels.com/photo/photo-of-a-turtle-5263883/
Source and adaptation license: Pexels License — https://www.pexels.com/license/ (free app use and modification under the license terms).
Original: `artifacts/real-animal-turtle-elephant-candidate/alternative-plain-turtle/originals/pexels-5263883.jpg` (6602×4401; SHA-256 `85ac585743ff0b4ec54b3e21d402cad73b3081d2da9bc85ef8c05ee14cb10761`).
Adapted PNG SHA-256: `f692de6d459465afe7d4174db10a8b20ad519cbf24221c4548c817d27af84f74`.
Changes: Classical OpenCV GrabCut used the reviewed source contour, central-shell and visible-head/forelimb foreground seeds, and background seeds (5 iterations at 1800×1200). Original RGB detail retained without repainting; aspect-preserving resize and centering on a 1024×1024 RGBA canvas, with a 4 px white outer outline. Rear limbs and tail are naturally tucked beneath the shell in the source photograph. No generative edits. Reproducible helper inputs and report are retained in `artifacts/real-animal-turtle-elephant-candidate/alternative-plain-turtle/mask2/`.

## produce.apple

File: assets/images/produce/apple_real.webp
Photo author: Evan-Amos
Source: https://commons.wikimedia.org/wiki/File:Honeycrisp-Apple.jpg
Source and adaptation license: CC0 1.0 — https://creativecommons.org/publicdomain/zero/1.0/
Changes: Initial copy uses identical source/destination pixel rectangles, independent of source DPI; decoded opaque RGB and alpha identity verified. Border-connected neutral white removed mechanically; original photographic detail retained before one proportional 912px bicubic resize, centered 1024x1024 RGBA canvas and 4px white silhouette outline. No generative editing.

## produce.avocado

File: assets/images/produce/avocado_real.webp
Photo author: Tiia Monto
Source: https://commons.wikimedia.org/wiki/File:Avocado.png
Source and adaptation license: CC BY-SA 4.0 — https://creativecommons.org/licenses/by-sa/4.0/
Changes: Decoded pixel RGBA checked identical after lossless96dpi working-copy normalization (prevents GDI DrawImageUnscaled physical-size clipping). Existing source transparency retained where present; border-connected neutral white otherwise removed mechanically; disconnected background specks discarded while retaining the largest photographed silhouette. Original RGB detail retained; alpha crop, proportional 912px resize, centered 1024x1024 RGBA and 4px white silhouette outline. No generative editing.

## produce.banana

File: assets/images/produce/banana_real.webp
Photo author: Evan-Amos
Source: https://commons.wikimedia.org/wiki/File:Banana-Single.jpg
Source and adaptation license: CC BY-SA 3.0 — https://creativecommons.org/licenses/by-sa/3.0/
Changes: Initial copy uses identical source/destination pixel rectangles, independent of source DPI; decoded opaque RGB and alpha identity verified. Border-connected neutral white removed mechanically; original photographic detail retained before one proportional 912px bicubic resize, centered 1024x1024 RGBA canvas and 4px white silhouette outline. No generative editing.

## produce.kiwi

File: assets/images/produce/kiwi_real.webp
Photo author: Boris Stumpf
Source: https://commons.wikimedia.org/wiki/File:Whole_kiwifruit_on_white_background.jpg
Source and adaptation license: CC0 1.0 — https://creativecommons.org/publicdomain/zero/1.0/
Changes: Decoded pixel RGBA checked identical after lossless96dpi working-copy normalization (prevents GDI DrawImageUnscaled physical-size clipping). Existing source transparency retained where present; border-connected neutral white otherwise removed mechanically; disconnected background specks discarded while retaining the largest photographed silhouette. Original RGB detail retained; alpha crop, proportional 912px resize, centered 1024x1024 RGBA and 4px white silhouette outline. No generative editing.

## produce.lemon

File: assets/images/produce/lemon_real.webp
Photo author: Evan-Amos
Source: https://commons.wikimedia.org/wiki/File:Whole-Lemon.jpg
Source and adaptation license: CC0 1.0 — https://creativecommons.org/publicdomain/zero/1.0/
Changes: Initial copy uses identical source/destination pixel rectangles, independent of source DPI; decoded opaque RGB and alpha identity verified. Border-connected neutral white removed mechanically; disconnected background specks discarded retaining largest silhouette; original photographic detail retained before one proportional 912px bicubic resize, centered 1024x1024 RGBA canvas and 4px white silhouette outline. No generative editing.

## produce.melon

File: assets/images/produce/melon_real.webp
Photo author: Tiia Monto
Source: https://commons.wikimedia.org/wiki/File:Galia_melon.jpg
Source and adaptation license: CC BY-SA 3.0 — https://creativecommons.org/licenses/by-sa/3.0/
Changes: Decoded pixel RGBA checked identical after lossless96dpi working-copy normalization (prevents GDI DrawImageUnscaled physical-size clipping). Existing source transparency retained where present; border-connected neutral white otherwise removed mechanically; disconnected background specks discarded while retaining the largest photographed silhouette. Original RGB detail retained; alpha crop, proportional 912px resize, centered 1024x1024 RGBA and 4px white silhouette outline. No generative editing.

## produce.orange

File: `assets/images/produce/orange_real.webp`
Photo author: Evan-Amos
Source: https://commons.wikimedia.org/wiki/File:Orange-Whole-%26-Split.jpg
License: CC BY-SA 3.0 - https://creativecommons.org/licenses/by-sa/3.0
Original: `artifacts/photo-replacements-r44/orange/attempt-09/originals/source.jpg` (SHA-256 `bff01adc35ba190f0b22c3ef5d238fd7da04ec6f6c7a272879f78c0dc1aa452f`).
Adapted PNG SHA-256: `f3d1b780ca78ae044eed6f3cc3cc647d7841bd9cc4b229f0671dc9a616688c43`.
Changes: The complete whole orange was isolated from the separate half. Border-connected neutral near-white background was removed within a generous whole-fruit ROI; enclosed highlights and the stem were retained. Original photo RGB was preserved, then adapted with `tools/adapt_cutout_photo.py` to a 912 px maximum extent on a centered 1024x1024 RGBA canvas with a 4 px white outline. Attempt artifacts: `artifacts/photo-replacements-r44/orange/attempt-09/`.
## produce.pepper

File: assets/images/produce/pepper_real.webp
Photo author: Evan-Amos
Source: https://commons.wikimedia.org/wiki/File:Green-Bell-Pepper.jpg
Source and adaptation license: Public domain — https://commons.wikimedia.org/wiki/Commons:Copyright_tags#Public_domain
Changes: Initial copy uses identical source/destination pixel rectangles, independent of source DPI; decoded opaque RGB and alpha identity verified. Border-connected neutral white removed mechanically; disconnected background specks discarded retaining largest silhouette; original photographic detail retained before one proportional 912px bicubic resize, centered 1024x1024 RGBA canvas and 4px white silhouette outline. No generative editing.

## produce.tomato

File: assets/images/produce/tomato_real.webp
Photo author: Renee Comet (Photographer), National Cancer Institute
Source: https://commons.wikimedia.org/wiki/File:Tomato_(1).jpg
Source and adaptation license: Public domain — https://creativecommons.org/publicdomain/mark/1.0/
Changes: Initial copy uses identical source/destination pixel rectangles, independent of source DPI; decoded opaque RGB and alpha identity verified. Border-connected neutral white removed mechanically; disconnected background specks discarded retaining largest silhouette; original photographic detail retained before one proportional 912px bicubic resize, centered 1024x1024 RGBA canvas and 4px white silhouette outline. No generative editing.

## produce.zucchini

File: assets/images/produce/zucchini_real.webp
Photo author: Evan-Amos
Source: https://commons.wikimedia.org/wiki/File:Zucchini-Whole.jpg
Source and adaptation license: Public domain — https://commons.wikimedia.org/wiki/Commons:Copyright_tags#Public_domain
Changes: Initial copy uses identical source/destination pixel rectangles, independent of source DPI; decoded opaque RGB and alpha identity verified. Border-connected neutral white removed mechanically; disconnected background specks discarded retaining largest silhouette; original photographic detail retained before one proportional 912px bicubic resize, centered 1024x1024 RGBA canvas and 4px white silhouette outline. No generative editing.

## produce.leek

File: assets/images/produce/leek_real.webp
Photo author: Amada44
Source: https://commons.wikimedia.org/wiki/File:Leek_on_white_background_-_0947.jpg
Source and adaptation license: CC BY-SA 4.0 — https://creativecommons.org/licenses/by-sa/4.0/
Changes: Decoded RGBA identity checked after lossless96dpi metadata normalization. Near-white neutral background alpha-keyed (minimum RGB249, channel difference<=8), including enclosed leaf gaps; photographed white stem retained. Largest silhouette retained, proportional912px resize, centered1024x1024 RGBA and4px white silhouette outline. Foreground photographic RGB retained without repainting or generative edits.


## produce.pear

File: assets/images/produce/pear_real.webp
Photo author: Fructibus
Source: https://commons.wikimedia.org/wiki/File:Conference_pear_2017_D1.jpg
Source and adaptation license: CC0 1.0 — https://creativecommons.org/publicdomain/zero/1.0/
Changes: Complete pear; source background and cast shadow masked. Original photographed RGB detail retained; transparent exterior created by masking, alpha-bound crop, aspect-preserving resize to a maximum 912 px, centered 1024x1024 RGBA export, and 4 px white silhouette contour. No generative editing.
Original file: artifacts/real-produce-next/source/pear.jpg (SHA-256 `934f71fc0c22a32e90d6c90b797e56cec28545c98643fdbc7231ced2d81c1888`).
Adapted PNG SHA-256: `aae475a8368dd8a21dfb729571f7537c42dc149ab71c770c08e137ec71b48db5`.

## produce.plum

File: assets/images/produce/plum_real.webp
Photo author: Evan-Amos
Source: https://commons.wikimedia.org/wiki/File:Red-Plums.jpg
Source and adaptation license: CC0 1.0 — https://creativecommons.org/publicdomain/zero/1.0/
Changes: Selected the complete whole plum from the left of the source photo; cut half excluded with crop (35, 210, 1785, 1830) in original-image pixels; border-connected background and cast shadow masked. Original photographed RGB detail retained; transparent exterior created by masking, alpha-bound crop, aspect-preserving resize to a maximum 912 px, centered 1024x1024 RGBA export, and 4 px white silhouette contour. No generative editing.
Original file: artifacts/real-produce-next/source/plum.jpg (SHA-256 `9bd1763236d1617f8ac7642a813badd320158942378ca54a4cd94d9f99ad312b`).
Adapted PNG SHA-256: `9fef6259a77ea7dcca8494ac5e042e318fa2eacd39e918af492dcb1dfe29612f`.

## produce.strawberry

File: `assets/images/produce/strawberry_real.webp`
Photo author: Shutterbug26 (Pixabay)
Source: https://pixabay.com/photos/strawberry-berry-fruit-food-fresh-1238295/
Source and adaptation license: Pixabay Content License - https://pixabay.com/service/license-summary/
Original: `artifacts/photo-replacements-r46/strawberry/attempt-01/original.jpg` (SHA-256 `7f53e310196362a977a9cf98a5b7edbc6364d84d39594d404c9df3aa9acdf998`).
Adapted PNG SHA-256: `d8ac7c9533ce5770f1be18f2c9e73c2fd330e797765d5f695bbfad48d8e2aa1f`.
Changes: One whole, bright red strawberry with its green calyx. Foreground alpha with rembg U2Net (largest region kept, holes filled, original RGB retained); alpha-bound crop, aspect-preserving Lanczos resize to a 912 px maximum subject extent, centered 1024x1024 RGBA export and 4 px white outer outline (tools/adapt_cutout_photo.py). No generative editing.

## produce.pomegranate

File: `assets/images/produce/pomegranate_real.webp`
Photo author: Rhododendrites
Source: https://commons.wikimedia.org/wiki/File:Pomegranate_on_white.jpg
Source and adaptation license: CC BY-SA 4.0 — https://creativecommons.org/licenses/by-sa/4.0/
Original: `artifacts/real-produce-batch2/originals/pomegranate_rhododendrites.jpg` (SHA-256 `19bf770bb8af0b5251dbab9871f4fc949b7f97017f4c67798e8ae4dfda73dcd1`).
Adapted PNG SHA-256: `7f6f202ef5274d98ef7eb61622c9210e1cc5aa3fe9574f8e8c063b0ca0f95e33`.
Changes: Single complete photographed pomegranate and crown. A traced closed Catmull-Rom perimeter, refined by red-rind chroma masking on the body, excludes the neutral studio background and cast shadow while retaining crown detail. Original photographed RGB detail retained; alpha-bound crop with 1.2% padding, aspect-preserving LANCZOS resize to 912 px maximum extent, centered 1024x1024 RGBA export and 4 px white silhouette outline. No generative editing; adaptation shared under CC BY-SA 4.0.

## produce.grapefruit

File: `assets/images/produce/grapefruit_real.webp`
Photo author: Evan-Amos
Source: https://commons.wikimedia.org/wiki/File:Grapefruit-Whole-%26-Split.jpg
Source and adaptation license: Public domain — https://creativecommons.org/publicdomain/mark/1.0/
Original: `artifacts/real-produce-batch3/originals/grapefruit_evan_amos.jpg` (SHA-256 `c06202e0a4cc4c0bfbdab4b726f3c78a74bb1900de0a6894da140f20e539298e`).
Adapted PNG SHA-256: `e0a683070903bee496df95212b6a473ea020e1c89ec6d45b10064cce3614a9ed`.
Changes: The complete whole grapefruit was cropped from a source photo also showing a separate cut half. Border-connected near-neutral white and pale cream studio background/shadow were masked; the rind’s chromatic photographed RGB detail was retained. Alpha-bound crop with 14 px padding, aspect-preserving LANCZOS resize to a 912 px maximum extent, centered 1024x1024 RGBA export and 4 px white silhouette outline. No generative editing; public-domain source dedication retained.

## produce.quince

File: `assets/images/produce/quince_real.webp`
Photo author: Rhododendrites
Source: https://commons.wikimedia.org/wiki/File:Quince_(10889s).jpg
Source and adaptation license: CC BY-SA 4.0 — https://creativecommons.org/licenses/by-sa/4.0/
Original: `artifacts/real-produce-batch3/originals/quince_rhododendrites.jpg` (SHA-256 `ee089c9aacfb46cd6279e7f0640a24ac8ad8f52e2b792bfd1016d44dcfd8dc2e`).
Adapted PNG SHA-256: `75a6f5a5c3f7fa087e24482f10fbc10beb9cff24f838800a749eefba9a81c786`.
Changes: Single complete photographed quince. Border-connected neutral studio backdrop and cast shadow were masked; original photographed RGB detail retained. Alpha-bound crop with 14 px padding, aspect-preserving LANCZOS resize to a 912 px maximum extent, centered 1024x1024 RGBA export and 4 px white silhouette outline. No generative editing; adaptation shared under CC BY-SA 4.0.

## vehicles.car

File: `assets/images/vehicles/car_real.webp`
Photo author: Jackson2161
Source: https://commons.wikimedia.org/wiki/File:BMWcar.jpg
Source and adaptation license: CC0 1.0 — https://creativecommons.org/publicdomain/zero/1.0/
Original: `artifacts/real-vehicle-car-candidate/originals/bmwcar_jackson2161.jpg` (SHA-256 `89b6c16f5072f657e2e413200bdcc02a0d9539126bfb646c0109b0692fa46094`).
Adapted PNG SHA-256: `{photo['sha256']}`.
Changes: Complete photographed sedan and both visible tires retained. Manually traced the outer silhouette and made the exterior background transparent; natural scene visible through car windows was preserved. Alpha-bound crop, 16 px padding, aspect-preserving 912 px maximum extent, centered 1024x1024 RGBA export and 4 px white outline. No generative edits.

- `assets/images/produce/peach_real.webp` — Renee Comet (Photographer), National Cancer Institute; public domain by author dedication; source: https://commons.wikimedia.org/wiki/File:Peach_(1).jpg. Complete peach and attached leaf retained. Border-connected neutral-white background masked; original photo detail retained; alpha-bound crop, aspect-preserving resize, 1024x1024 RGBA export and approximately 4 px white outline. No generative editing. Original/output hashes are recorded in `assets/content/real_photo_manifest.json`.

- `assets/images/produce/coconut_real.webp` — Leiliane Dutra; Pexels License (<https://www.pexels.com/license/>); source: <https://www.pexels.com/photo/close-up-of-a-rough-coconut-on-a-surface-35788125/>. Pexels marks this photo free to use; the license permits modifications and app use, while prohibiting stock-photo redistribution and sale of unaltered copies. The complete photographed coconut was manually masked to remove the rail and background; source RGB detail retained; 1024x1024 RGBA export with a 4 px white contour. No generative edits. Hashes are in `assets/content/real_photo_manifest.json`.

## produce.pineapple

File: `assets/images/produce/pineapple_real.webp`
Photo author: Tony Wu
Source: https://www.pexels.com/photo/photo-of-an-pineapple-against-white-background-16814688/
Source and adaptation license: Pexels License — https://www.pexels.com/license/ (Pexels page labels this photo “Free to use”; modification and app use permitted).
Original: `artifacts/real-produce-pineapple-candidate/pineapple-original.jpg` (SHA-256 `2866c6c52fb654de2e5fecf37039c74a20d6b0b28dc0d4401d1a1a67e1773e5b`).
Adapted PNG SHA-256: `d2821a2ec4c0910bfd1189ba2c4bc8c9d051985f7be229c80a3cd44d5926cb7c`.
Changes: Single whole pineapple photographed against a white studio background. Edge-seeded near-white, low-chroma background flood-filled to transparency; a source-coordinate contour removes the floor/contact shadow while retaining the fruit base and crown leaf openings. Original RGB detail retained without repainting or reconstruction; aspect-preserving 910 px maximum extent, centered 1024x1024 RGBA export and approximately 4 px white silhouette outline. No generative editing. Reproducible processing script: `artifacts/real-produce-pineapple-candidate/process_pineapple.py`.

## produce.apricot

File: `assets/images/produce/apricot_real.webp`
Photo author: Benjamint444
Source: https://commons.wikimedia.org/wiki/File:Apricot_whole444.jpg
Source and adaptation license: CC BY-SA 3.0 — https://creativecommons.org/licenses/by-sa/3.0/
Attribution: Benjamint444, “Apricot whole444.jpg,” Wikimedia Commons, CC BY-SA 3.0; include the source and license links and indicate the changes. The adapted PNG is shared under CC BY-SA 3.0.
Original: `artifacts/real-produce-apricot-fig-candidate/apricot_original.jpg` (SHA-256 `E89BFFF5F73E60F94A2028D11EFBC9C83385433D62017185A2C58449D7CEA66A`).
Adapted PNG SHA-256: `CF1AE7A349A422598302457543160DB485203A70F2A89F3777CF86DCC33913AD`.
Changes: Single whole photographed apricot on a white studio background. A smooth manually traced source-coordinate mask removes the background and lower studio/floor fringe while retaining the pale fruit rim and original photographed RGB detail. Aspect-preserving LANCZOS resize to an 870 px maximum extent, centered 1024x1024 RGBA export and approximately 4 px white outer silhouette. No generative edits. Reproducible processing script: `artifacts/real-produce-apricot-fig-candidate/process_apricot.py`.

## produce.artichoke

File: `assets/images/produce/artichoke_real.webp`
Photo author: Antonio Filigno
Source: https://www.pexels.com/photo/an-artichoke-on-a-green-surface-8538302/
Source and adaptation license: Pexels License — https://www.pexels.com/license/ (free use and modification, including app use).
Original: `artifacts/real-produce-artichoke-greenbean-candidate/originals/pexels-antonio-filigno-8538302.jpg` (SHA-256 `df959d287867887d1b3a8a23186df03e860e789ce844474b6251468033bd99fc`).
Changes: Single complete photographed artichoke with crown, side leaves, and cut stem retained. Classical OpenCV GrabCut refined a loose polygon from the existing hand-traced silhouette using protected interior foreground seeds and known green-background seeds (5 iterations, processing side capped at 1800 px). Original photographic RGB detail retained; largest connected object alpha-cropped, aspect-preserving resize to 900 px maximum extent, centered 1024x1024 RGBA export, and 4 px white outer contour. No generative edits or RGB reconstruction. Reproducible mask inputs, command, and hashes: `artifacts/photo-tools/artichoke-pilot/README.md`. Adapted PNG SHA-256: `8f45faa581b1a077523780d3505bdc046dcce4852c97a250a18e8d2f2f69ce9d`.

## produce.raspberry

File: `assets/images/produce/raspberry_real.webp`
Photo author: Ivar Leidus
Source: https://commons.wikimedia.org/wiki/File:Raspberry_-_whole_(Rubus_idaeus).jpg
Attribution: Ivar Leidus, “Raspberry - whole (Rubus idaeus).jpg,” Wikimedia Commons, CC BY-SA 4.0; include source and license links and indicate changes. The adapted PNG is shared under CC BY-SA 4.0.
Source and adaptation license: CC BY-SA 4.0 — https://creativecommons.org/licenses/by-sa/4.0/
Original: `artifacts/real-produce-fig-raspberry-candidate/originals/raspberry-whole.jpg` (SHA-256 `71ac8acd0332ca50c4104d2c2cf96e953f3add685e4b79393a53e49e7f4f7fad`).
Adapted PNG SHA-256: `e0a30588f3dbfdd45f0210c67a12491557f1da39e99c89b640f26e7e4f2aacd9`.
Changes: Single whole photographed raspberry. Classical OpenCV GrabCut used a loose traced probable-foreground polygon, definite foreground seeds restricted to the red berry interior, and reviewed definite-background seeds in the backdrop wedges (5 iterations, processing side capped at 1800 px). Original photographic RGB detail retained; transparent exterior, alpha-bound crop, aspect-preserving resize to 900 px maximum extent, centered 1024x1024 RGBA export, and 4 px white outer contour. No generative edits or RGB reconstruction. Reproducible strategy and hashes: `artifacts/real-produce-fig-raspberry-candidate/SEED_STRATEGY.md`.

## vehicles.airplane

File: `assets/images/vehicles/airplane_real.webp`
Photo author: U.S. Air Force photo by TSgt Ben Bloker; transparent derivative by Kjetil r
Source: https://commons.wikimedia.org/wiki/File:Jagerfly.png
Original photograph: https://commons.wikimedia.org/wiki/File:Two_F-22A_Raptor_in_column_flight.jpg
Source and adaptation license: Public domain (PD-USGov; official-duty U.S. federal government photograph) — https://commons.wikimedia.org/wiki/Template:PD-USGov
Changes: Retained existing transparent photographic cutout and alpha by Kjetil r; alpha-bound crop (existing alpha bounds span the full source dimensions), aspect-preserving Lanczos resize to a 900 px maximum extent, centered 1024x1024 RGBA export and 4 px white outer contour. No new mask, background reconstruction, or generative editing.
Content review: Pending final human approval that this specific F-22 fighter aircraft is suitable for the generic catalog labels “Uçak” / “Airplane”.

## animals.dog

File: `assets/images/animals/dog_real.webp`
Photo author: Anton Porsche (Superanton)
Source: https://commons.wikimedia.org/wiki/File:Labradoodle-Brown-Transparent.png
Source and adaptation license: CC BY-SA 4.0 — https://creativecommons.org/licenses/by-sa/4.0/
Changes: Retained the existing transparent photographic cutout and alpha; alpha-bound crop, aspect-preserving resize to 900 px maximum extent, centered 1024×1024 RGBA export and 4 px white contour derived from the existing alpha. No new segmentation or generative editing. Content review pending for the generic “Köpek” / “Dog” label.


## vehicles.helicopter

File: `assets/images/vehicles/helicopter_real.webp`
Photo: Iain Thomson; Crown Copyright, RAF / Defence Imagery. Transparent cutout derivative retouched by Offnfopt.
Source derivative: https://commons.wikimedia.org/wiki/File:Griffin-HT1-Helicopter.png
Original photograph: https://commons.wikimedia.org/wiki/File:A_Griffin_Helicopter,_with_an_underslung_load,_shown_in_silhouette_against_a_full_moon.jpg
License: Open Government Licence v1.0 — https://nationalarchives.gov.uk/doc/open-government-licence/version/1/
Attribution: Crown Copyright / Defence Imagery and Offnfopt; source and licence links are provided. Contains public sector information licensed under the Open Government Licence v1.0.
Changes: Retained the existing photographic transparent cutout and alpha; alpha-bound crop, aspect-preserving resize to 900 px maximum subject extent, centered 1024×1024 RGBA export and 4 px white contour. The source background/moon and suspended load were removed in the pre-existing cutout. No AI, generative edits, or rerendering. Human content review pending for the dark backlit style and generic “Helicopter” label. SHA-256: `a2948d19cdf008c76825b437123d35ff4120d4fa891bbf59276556648c55a279`.


## animals.bird

File: `assets/images/animals/bird_real.webp`
Photograph: David Raju, [Eurasian crag martin David Raju.jpg](https://commons.wikimedia.org/wiki/File:Eurasian_crag_martin_David_Raju.jpg).
Transparent derivative: Paolo Villa, [Eurasian crag martin David Raju (transparent background).png](https://commons.wikimedia.org/wiki/File:Eurasian_crag_martin_David_Raju_(transparent_background).png).
Source and adaptation license: CC BY-SA 4.0 — https://creativecommons.org/licenses/by-sa/4.0/ . Attribute both creators and share this adaptation under CC BY-SA 4.0.
Changes: Paolo Villa’s existing derivative includes a color correction; its belly appears lighter than in the original JPEG. We retained the derivative alpha, cropped to its alpha bounds, resampled proportionally to a 900 px maximum extent, centered it on a 1024×1024 RGBA canvas, and added a 4 px white outer outline. No further RGB editing, background reconstruction, or generative processing was performed; RGB resampling occurred during resize. Final human approval of the generic “Kuş” / “Bird” label remains pending.
Adapted PNG SHA-256: `bfb9cfb2b73640d95a4fca628d9ad33665a1c90c280e7c39a9ddadf8b840f5f4`.

<!-- food-photos -->
## food.bread

File: `assets/images/food/bread_real.webp`
Photo author: User:Famartin
Source: https://commons.wikimedia.org/wiki/File:Transparent_Slice_of_Sara_Lee_white_whole_grain_bread_in_the_Franklin_Farm_section_of_Oak_Hill,_Fairfax_County,_Virginia.png
License: CC BY-SA 4.0 — https://creativecommons.org/licenses/by-sa/4.0
Changes: Existing transparent cutout from Wikimedia Commons retained (no new mask); alpha-bound crop, aspect-preserving Lanczos resize to a 912 px maximum subject extent, centered 1024x1024 RGBA export and 4 px white outer outline.
Original SHA-256: `9032de473a3bfee90ae37d6228f6d6c4d3d3ca01b732dfa9b0b9a0d820b5a868`.
Adapted PNG SHA-256: `eaffa180ae2f655bec87274284b205b3dcc99a33293eb1be0ca900640159f7da`.
Attempt folder: `artifacts/food-photos-attempt-01/`. Local technical review only; final human approval pending.

## food.egg

File: `assets/images/food/egg_real.webp`
Photo author: User: MrX
Source: https://commons.wikimedia.org/wiki/File:Chicken_egg.png
License: CC BY-SA 3.0 — https://creativecommons.org/licenses/by-sa/3.0
Changes: Existing transparent cutout from Wikimedia Commons retained (no new mask); alpha-bound crop, aspect-preserving Lanczos resize to a 912 px maximum subject extent, centered 1024x1024 RGBA export and 4 px white outer outline.
Original SHA-256: `cc9f522c07b07f3c64106d9b94e01efb538508da3a5512a1743242719cdb0fa0`.
Adapted PNG SHA-256: `15a4c8ad3ccb425177f783c644c7dfe011abf519890e4f5d2391a5f11aa0081f`.
Attempt folder: `artifacts/food-photos-attempt-01/`. Local technical review only; final human approval pending.

## food.cake

File: `assets/images/food/cake_real.webp`
Photo author: Tiia Monto
Source: https://commons.wikimedia.org/wiki/File:Cake_2.png
License: CC BY-SA 3.0 — https://creativecommons.org/licenses/by-sa/3.0
Changes: Existing transparent cutout from Wikimedia Commons retained (no new mask); alpha-bound crop, aspect-preserving Lanczos resize to a 912 px maximum subject extent, centered 1024x1024 RGBA export and 4 px white outer outline.
Original SHA-256: `10cbe0a489628c7045e48fc9c5ee070f96a232cf7bcad87d835d4ece9e770d72`.
Adapted PNG SHA-256: `14c560269222febda8c85ec18f01d607735687fd9fec219a27952dec7375e5a4`.
Attempt folder: `artifacts/food-photos-attempt-01/`. Local technical review only; final human approval pending.

## food.cheese

File: `assets/images/food/cheese_real.webp`
Photo author: Tiia Monto
Source: https://commons.wikimedia.org/wiki/File:Mustaleima.png
License: CC BY-SA 4.0 — https://creativecommons.org/licenses/by-sa/4.0
Changes: Existing transparent cutout from Wikimedia Commons retained (no new mask); alpha-bound crop, aspect-preserving Lanczos resize to a 912 px maximum subject extent, centered 1024x1024 RGBA export and 4 px white outer outline.
Original SHA-256: `0231f9a64f5b17ae35f361f852ae169bc02175be4ee1d0844f33468ab5edf98c`.
Adapted PNG SHA-256: `698050697a50ea9224806b3463ccb792c730e58e064da536c215bc1099c20d73`.
Attempt folder: `artifacts/food-photos-attempt-01/`. Local technical review only; final human approval pending.

## food.cookie

File: `assets/images/food/cookie_real.webp`
Photo author: User:Evan-Amos
Source: https://commons.wikimedia.org/wiki/File:Choc-Chip-Cookie.png
License: Public domain — https://commons.wikimedia.org/wiki/File:Choc-Chip-Cookie.png
Changes: Existing transparent cutout from Wikimedia Commons retained (no new mask); alpha-bound crop, aspect-preserving Lanczos resize to a 912 px maximum subject extent, centered 1024x1024 RGBA export and 4 px white outer outline.
Original SHA-256: `d904d9b9de3ddb522aa130f407dd7e5a41e054b9b63f272f201711ce2a5cffba`.
Adapted PNG SHA-256: `3a27f3bc75ee5644c4c10dff76835e32e4fc86232a1e0d2b4e68dd18315d9067`.
Attempt folder: `artifacts/food-photos-attempt-01/`. Local technical review only; final human approval pending.

## food.ice_cream

File: `assets/images/food/ice_cream_real.webp`
Photo author: Tiia Monto
Source: https://commons.wikimedia.org/wiki/File:Jaffatuutti.png
License: CC BY-SA 3.0 — https://creativecommons.org/licenses/by-sa/3.0
Changes: Existing transparent cutout from Wikimedia Commons retained (no new mask); alpha-bound crop, aspect-preserving Lanczos resize to a 912 px maximum subject extent, centered 1024x1024 RGBA export and 4 px white outer outline.
Original SHA-256: `9547bd7fb248a40bbd61f8bb309f42c662dd422fd79fec891b458dff3c03d7cc`.
Adapted PNG SHA-256: `18ec6f8d68d0b68c3706b8879e68dad2eaa3745a02e8a73ad2d9594aa013a64d`.
Attempt folder: `artifacts/food-photos-attempt-01/`. Local technical review only; final human approval pending.

## food.soup

File: `assets/images/food/soup_real.webp`
Photo author: Security (Pixabay)
Source: https://pixabay.com/photos/soup-cream-soup-tomatosoup-cook-622737/
Source and adaptation license: Pixabay Content License - https://pixabay.com/service/license-summary/
Original: `artifacts/photo-replacements-r47/soup/attempt-01/original.jpg` (SHA-256 `ab52cefa551074e246ddc9b08a61790e4f4ad151e30ba06da8fe9a3334bf8fb5`).
Adapted PNG SHA-256: `c9976eeb755a13e8c28a439397f9fed79e2968ceb0924c1666333f7ebc66dd5e`.
Changes: One white bowl of tomato soup with a sprig of parsley. Foreground alpha with rembg U2Net (largest region kept, holes filled, original RGB retained); alpha-bound crop, aspect-preserving Lanczos resize to a 912 px maximum subject extent, centered 1024x1024 RGBA export and 4 px white outer outline (tools/adapt_cutout_photo.py). No generative editing.

## food.pasta

File: `assets/images/food/pasta_real.webp`
Photo author: Miroslavik (Pixabay)
Source: https://pixabay.com/photos/pasta-food-paste-nutrition-2197831/
Source and adaptation license: Pixabay Content License - https://pixabay.com/service/license-summary/
Original: `artifacts/photo-replacements-r46/pasta/attempt-2197831-b/original.jpg` (SHA-256 `9e4bdf73bd59675d75b49396817489bdbf7a7a5f939c1eb5c687b2493115c6dc`).
Adapted PNG SHA-256: `9bb26729084a1dae9962ddeb1525c28c0be2559abd08bf8cbb86f87fe75f3ac5`.
Changes: One heap of dry penne pasta on its own, no plate. Foreground alpha with rembg ISNet, near-white gaps between pieces cleared and tiny islands removed (original RGB retained); alpha-bound crop, aspect-preserving Lanczos resize to a 912 px maximum subject extent, centered 1024x1024 RGBA export and 4 px white outer outline (tools/adapt_cutout_photo.py). No generative editing.

## food.pizza

File: `assets/images/food/pizza_real.webp`
Photo author: Florian838
Source: https://commons.wikimedia.org/wiki/File:Pizza_Quattro_Stagioni_transparent.png
License: CC0 — http://creativecommons.org/publicdomain/zero/1.0/deed.en
Changes: Existing transparent cutout from Wikimedia Commons retained (no new mask); alpha-bound crop, aspect-preserving Lanczos resize to a 912 px maximum subject extent, centered 1024x1024 RGBA export and 4 px white outer outline.
Original SHA-256: `90a12f8a41d20a644a34160ed032fab7d9ccacb04b14568029e7559f6edf270f`.
Adapted PNG SHA-256: `628a42819e421ce20f05e43ca6334b4326a6039fc955ce2762d04789c59ea319`.
Attempt folder: `artifacts/food-photos-attempt-02/`. Local technical review only; final human approval pending.

## food.simit

File: `assets/images/food/simit_real.webp`
Photo author: Barbarossa (Wikimedia Commons user, "own picture"; GFDL relicensed to CC BY-SA 3.0)
Source: https://commons.wikimedia.org/wiki/File:Simit-2x.JPG
License: CC BY-SA 3.0 — http://creativecommons.org/licenses/by-sa/3.0/
Changes: Background removed with classical OpenCV GrabCut (rectangle start, largest component, 1 px feather; tools/grabcut_rect_mask.py), original photo pixels kept; alpha-bound crop, aspect-preserving Lanczos resize to a 912 px maximum subject extent, centered 1024x1024 RGBA export and 4 px white outer outline.
Original SHA-256: `c05c2c115cbdfef54efe7c746355b4b5fab25dbeb5445856d7c6e595bbfd1d4a`.
Adapted PNG SHA-256: `3e537b228a13870768f0964aada11a5bea6444a2b72d24b23589804e06ae4719`.
Attempt folder: `artifacts/food-photos-attempt-03/`. Local technical review only; final human approval pending.

## vehicles.car (replacement, 20 October 2026)

File: `assets/images/vehicles/car_honda_real.webp`
Photo author: Rich Niewiroski Jr.
Source: https://commons.wikimedia.org/wiki/File:HondaS2000-004.png
License: CC BY 2.5 — https://creativecommons.org/licenses/by/2.5
Changes: Existing transparent cutout from Wikimedia Commons retained (no new mask); baked-in soft drop shadow removed (dark pixels with alpha < 200 cleared); alpha-bound crop, aspect-preserving Lanczos resize to a 912 px maximum subject extent, centered 1024x1024 RGBA export and 4 px white outer outline.
Original SHA-256: `1a3cc5b8446ea405eb340c4fff29eba08d1c19f1298b703ab01dd147cd67bfc3`.
Adapted PNG SHA-256: `5641f0da98995d51480682b49fcfc0f15c6b0f631a244e1947e4ad97fd73a00d`.
Replaces the earlier small red sedan photo (kept on disk). Attempt folders: `artifacts/car-photo-attempt-01/` (shadow kept, rejected) and `-02/` (accepted). Local technical review only.

<!-- produce-photos-r32 -->
## produce.cucumber

File: `assets/images/produce/cucumber_real.webp`
Photo author: Pavlofox (Pixabay)
Source: https://pixabay.com/photos/cucumber-green-vegetable-long-845953/
Source and adaptation license: Pixabay Content License - https://pixabay.com/service/license-summary/
Changes: One whole cucumber, both tips visible. Foreground alpha with rembg U2Net (original RGB retained), alpha edge hardened (threshold and 1 px erode) so the white outline is crisp like the other photos; alpha-bound crop, aspect-preserving Lanczos resize to a 912 px maximum subject extent, centered 1024x1024 RGBA export and 4 px white outer outline. No generative editing.
Original SHA-256: `b397a79ef7f66e2f92ff01c484cb9e4b58495c9e4487e3867367df8776d97492`.
Adapted PNG SHA-256: `d0f173bc566aef3c0e8049ea729d5477753faeddd94f4e0920a7dbe9becac2b7`.
Attempt folder: `artifacts/cucumber-r1/`. Replaces the earlier Commons photo (Yunus, 3 November 2026).

## produce.mandarin

File: `assets/images/produce/mandarin_real.webp`
Photo author: Saramukitza (Pixabay)
Source: https://pixabay.com/photos/mandarin-orange-clementines-fruit-1944930/
Source and adaptation license: Pixabay Content License - https://pixabay.com/service/license-summary/
Original: `artifacts/photo-replacements-r46/mandarin/attempt-1944930/original.jpg` (SHA-256 `7ddf238a2faa6a67128ba396f4be8da1aacfb1754cbff66a82d73a7d39512686`).
Adapted PNG SHA-256: `4fe041dbe2904cebb30abac702e89533b69554301b97621fa3416dbe9c4eaaed`.
Changes: One whole mandarin with a short stem and one green leaf. Foreground alpha with rembg U2Net (largest region kept, holes filled, original RGB retained); alpha-bound crop, aspect-preserving Lanczos resize to a 912 px maximum subject extent, centered 1024x1024 RGBA export and 4 px white outer outline (tools/adapt_cutout_photo.py). No generative editing.

## produce.watermelon

File: `assets/images/produce/watermelon_1.webp`
Photo author: TBIT (Pixabay)
Source: https://pixabay.com/photos/melon-fruit-food-edible-yummy-943753/
Source and adaptation license: Pixabay Content License - https://pixabay.com/service/license-summary/
Original: `artifacts/photo-replacements-r46/watermelon/attempt-943753/original.jpg` (SHA-256 `23c4d0dac936aae92e821295e274501a50caef2caccf821e7c01244e8b95267c`).
Adapted PNG SHA-256: `ca895a1e0ebdc8cd835a56676276eb392ab098e83130586d96fb5570285bcabb`.
Changes: One thick watermelon wedge: red flesh, black seeds, striped green rind. Foreground alpha with rembg U2Net (largest region kept, holes filled, original RGB retained); alpha-bound crop, aspect-preserving Lanczos resize to a 912 px maximum subject extent, centered 1024x1024 RGBA export and 4 px white outer outline (tools/adapt_cutout_photo.py). No generative editing.

## produce.onion

File: `assets/images/produce/onion_real.webp`
Photo author: Colin
Source: https://commons.wikimedia.org/wiki/File:Onion_on_White.JPG
License: CC BY-SA 3.0 — https://creativecommons.org/licenses/by-sa/3.0
Changes: Background removed with classical OpenCV GrabCut (rectangle start, largest component, 1 px feather), original photo pixels kept; alpha-bound crop, aspect-preserving Lanczos resize to a 912 px maximum subject extent, centered 1024x1024 RGBA export and 4 px white outer outline. Light grey floor shadow connected to the background cleared afterwards (HSV S < 0.24, V > 0.40), enclosed holes filled; a few shadow pixels by the root remain.
Original SHA-256: `78ece07db34835f12f21375fb5ba362036f74136dbe271d349d684ddace31009`.
Adapted PNG SHA-256: `8d8eb77e3fbf4e5d5eb992c200c7a93faea781108a44761872c0ab401e8e0fa4`.
Attempt folder: `artifacts/produce-photos-attempt-r32-03/`. Local technical review only; final human approval pending.

<!-- school-drink-photos -->

## school.ball

File: `assets/images/school/ball_real.webp`
Photo author: AlLes (Pixabay)
Source: https://pixabay.com/photos/soccer-ball-football-ball-sports-2844880/
Source and adaptation license: Pixabay Content License - https://pixabay.com/service/license-summary/
Original: `artifacts/school-photos-attempt-03/originals/ball_original.png` (SHA-256 `fc4924d11bac8a15dfa6f95f9f5e6c4d9e366dc7759838d523350e1129503821`).
Adapted WebP SHA-256: `80ab8d475e98858184f8bac276b31fef0521ae97427cf4524b4527ea935067bd`.
Changes: A classic black-and-white stitched football. Cropped to the one object; Existing transparent cutout of the source upload retained (largest region kept); alpha hardened (threshold 140, 1 px erode, 0.6 px blur), original RGB retained; alpha-bound crop, aspect-preserving Lanczos resize to a 912 px maximum subject extent, centered 1024x1024 RGBA export and 4 px white outer outline (tools/adapt_cutout_photo.py), WebP export. No generative editing.

## school.doll

File: `assets/images/school/doll_real.webp`
Photo author: anaterate (Pixabay)
Source: https://pixabay.com/photos/puppet-fabric-figure-costume-2747458/
Source and adaptation license: Pixabay Content License - https://pixabay.com/service/license-summary/
Original: `artifacts/school-photos-attempt-03/originals/doll_original.png` (SHA-256 `97c4ab414b5a93a24e12f87192d0b53680d5415a53d7a2e34d68811ae8a475e9`).
Adapted WebP SHA-256: `9ad9dfdcf36c8603990e42af8b2466ee8256cd6922900652e8b94a0b3b43564d`.
Changes: A soft knitted doll. Existing transparent cutout of the source upload retained (largest region kept); alpha hardened (threshold 140, 1 px erode, 0.6 px blur), original RGB retained; alpha-bound crop, aspect-preserving Lanczos resize to a 912 px maximum subject extent, centered 1024x1024 RGBA export and 4 px white outer outline (tools/adapt_cutout_photo.py), WebP export. No generative editing.

## school.teddy_bear

File: `assets/images/school/teddy_bear_real.webp`
Photo author: bluebudgie (Pixabay)
Source: https://pixabay.com/photos/bear-teddy-soft-toy-cute-fur-2612667/
Source and adaptation license: Pixabay Content License - https://pixabay.com/service/license-summary/
Original: `artifacts/school-photos-attempt-03/originals/teddy_bear_original.png` (SHA-256 `4dcd60f6cbf8f61c67637cb99ea3ae40f7a964b5a7a0e5a5b5d73ccc5e2c2f60`).
Adapted WebP SHA-256: `0b9750abc79ccaddd8f1a3662e387c4a10c4c71419002d66f2487bd44727b16d`.
Changes: A brown teddy bear. Existing transparent cutout of the source upload retained (largest region kept); alpha hardened (threshold 140, 1 px erode, 0.6 px blur), original RGB retained; alpha-bound crop, aspect-preserving Lanczos resize to a 912 px maximum subject extent, centered 1024x1024 RGBA export and 4 px white outer outline (tools/adapt_cutout_photo.py), WebP export. No generative editing.

## school.toy_car

File: `assets/images/school/toy_car_real.webp`
Photo author: Ralphs_Fotos (Pixabay)
Source: https://pixabay.com/photos/running-car-toy-childrens-car-2801291/
Source and adaptation license: Pixabay Content License - https://pixabay.com/service/license-summary/
Original: `artifacts/school-photos-attempt-03/originals/toy_car_original.png` (SHA-256 `aac713df2c857f3154ad2d5598b718b3475247c66d455380b87c7ed3d67981e5`).
Adapted WebP SHA-256: `eb5a6e00b9e6829bf91e793a0a07782d9383539913c034cfa7f769fa85fb83ab`.
Changes: A yellow toy pedal car. Existing transparent cutout of the source upload retained (largest region kept); alpha hardened (threshold 140, 1 px erode, 0.6 px blur), original RGB retained; alpha-bound crop, aspect-preserving Lanczos resize to a 912 px maximum subject extent, centered 1024x1024 RGBA export and 4 px white outer outline (tools/adapt_cutout_photo.py), WebP export. No generative editing.

## school.blocks

File: `assets/images/school/blocks_real.webp`
Photo author: Reseletti
Source: https://commons.wikimedia.org/wiki/File:Block_tower_on_narrow_base.jpg
Source and adaptation license: CC0 - https://creativecommons.org/publicdomain/zero/1.0/
Original: `artifacts/school-photos-attempt-18/originals/blocks_original.jpg` (SHA-256 `2ddc4e48652446be94e39b55a40092c56d1d0742c2b896e4f09c615aa3531937`).
Adapted WebP SHA-256: `ff3ca2a9cc374ce69808942b49212922a29cc88d7e6e620ae862bdc6c39b8ef5`.
Changes: A tower of coloured wooden building blocks. Foreground alpha with rembg ISNet (isnet-general-use) (largest region kept); alpha hardened (threshold 140, 1 px erode, 0.6 px blur), original RGB retained; alpha-bound crop, aspect-preserving Lanczos resize to a 912 px maximum subject extent, centered 1024x1024 RGBA export and 4 px white outer outline (tools/adapt_cutout_photo.py), WebP export. No generative editing.

## school.balloon

File: `assets/images/school/balloon_real.webp`
Photo author: Engin_Akyurt (Pixabay)
Source: https://pixabay.com/photos/balloon-red-weather-inflate-flying-4990657/
Source and adaptation license: Pixabay Content License - https://pixabay.com/service/license-summary/
Original: `artifacts/school-photos-attempt-09/originals/balloon_original.jpg` (SHA-256 `67a327e09ff385c4f6930d1f2dcba031ab494608bdd9ab4b52dea0e2c301e516`).
Adapted WebP SHA-256: `6ef88f951752daf7fa421866f6cc6eff8afc08cde4be152a99c353254e8d9614`.
Changes: A red balloon. Foreground alpha with rembg ISNet (isnet-general-use) (largest region kept, enclosed holes filled); alpha hardened (threshold 140, 1 px erode, 0.6 px blur), original RGB retained; alpha-bound crop, aspect-preserving Lanczos resize to a 912 px maximum subject extent, centered 1024x1024 RGBA export and 4 px white outer outline (tools/adapt_cutout_photo.py), WebP export. No generative editing.

## school.pencil

File: `assets/images/school/pencil_real.webp`
Photo author: 999real
Source: https://commons.wikimedia.org/wiki/File:Yellow_Faber_Castell_2B_pencil_side_no_logo.jpg
Source and adaptation license: CC0 - https://creativecommons.org/publicdomain/zero/1.0/
Original: `artifacts/school-photos-attempt-03/originals/pencil_original.jpg` (SHA-256 `fd9fcb531572b36ddbcdea0f63297c6d392fe2754e5a7ad5a9fbdac3bd23b642`).
Adapted WebP SHA-256: `1334b376e90e62c3c545a339510e45963cfc0b93b05bac4a73d79b3c1a0e9b0b`.
Changes: A yellow wooden pencil (side without lettering). Rotated 35 degrees; Foreground alpha with rembg ISNet (isnet-general-use) (largest region kept, mask closed to its convex outline); alpha hardened (threshold 140, 1 px erode, 0.6 px blur), original RGB retained; alpha-bound crop, aspect-preserving Lanczos resize to a 912 px maximum subject extent, centered 1024x1024 RGBA export and 4 px white outer outline (tools/adapt_cutout_photo.py), WebP export. No generative editing.

## school.book

File: `assets/images/school/book_real.webp`
Photo author: Andrew-Art (Pixabay)
Source: https://pixabay.com/photos/books-book-reading-packaging-1862768/
Source and adaptation license: Pixabay Content License - https://pixabay.com/service/license-summary/
Original: `artifacts/school-photos-attempt-09/originals/book_original.jpg` (SHA-256 `4fcc3aa3e35d303eca08d37d53986807b70f70246ee64b0224dab86a82f895fa`).
Adapted WebP SHA-256: `739f5d024ff206d617cfaf380573b5cdb52a47b27d20fbaa79662686812c85d5`.
Changes: A blue hardcover book. Foreground alpha with rembg ISNet (isnet-general-use) (largest region kept, enclosed holes filled); alpha hardened (threshold 140, 1 px erode, 0.6 px blur), original RGB retained; alpha-bound crop, aspect-preserving Lanczos resize to a 912 px maximum subject extent, centered 1024x1024 RGBA export and 4 px white outer outline (tools/adapt_cutout_photo.py), WebP export. No generative editing.

## school.swing

File: `assets/images/school/swing_real.webp`
Photo author: maja7777 (Pixabay)
Source: https://pixabay.com/photos/swing-wood-isolated-playground-3942090/
Source and adaptation license: Pixabay Content License - https://pixabay.com/service/license-summary/
Original: `artifacts/school-photos-attempt-03/originals/swing_original.png` (SHA-256 `8124f4af4cf0418a8d223a415040b14bde5c9f75ee7338b6179a6e7baae2896b`).
Adapted WebP SHA-256: `94b5cd8af131f56948ce9a6dd673fd144fef6ae53edbc7b8355b35a52dab7ebf`.
Changes: A wooden swing frame with a bench seat. Existing transparent cutout of the source upload retained (largest region kept); alpha hardened (threshold 140, 1 px erode, 0.6 px blur), original RGB retained; alpha-bound crop, aspect-preserving Lanczos resize to a 912 px maximum subject extent, centered 1024x1024 RGBA export and 4 px white outer outline (tools/adapt_cutout_photo.py), WebP export. No generative editing.

## school.puzzle

File: `assets/images/school/puzzle_real.webp`
Photo author: LeoNeoBoy (Pixabay)
Source: https://pixabay.com/photos/puzzle-mosaic-secret-mystery-1816470/
Source and adaptation license: Pixabay Content License - https://pixabay.com/service/license-summary/
Original: `artifacts/school-photos-attempt-09/originals/puzzle_original.jpg` (SHA-256 `0e00b848837eabc91eceaa20f43e637889e3f23f08f26e16451eb09d1975c696`).
Adapted WebP SHA-256: `3fd6ac4b80074ad3ae1128e41a6d5dd1744a8f7f64c04e676eed35a770d47db2`.
Changes: Five white jigsaw puzzle pieces. Foreground alpha with rembg ISNet (isnet-general-use) (small stray regions removed, enclosed holes filled); alpha hardened (threshold 140, 1 px erode, 0.6 px blur), original RGB retained; alpha-bound crop, aspect-preserving Lanczos resize to a 912 px maximum subject extent, centered 1024x1024 RGBA export and 4 px white outer outline (tools/adapt_cutout_photo.py), WebP export. No generative editing.

## school.kite

File: `assets/images/school/kite_real.webp`
Photo author: dimitrisvetsikas1969 (Pixabay)
Source: https://pixabay.com/photos/kite-fly-wind-fun-blue-fun-1159538/
Source and adaptation license: Pixabay Content License - https://pixabay.com/service/license-summary/
Original: `artifacts/school-photos-attempt-03/originals/kite_original.jpg` (SHA-256 `0680e66a3103342b8336841f7ce37fa4827f12e01c85073a2d13b483e0194141`).
Adapted WebP SHA-256: `3b74ac10322fff2d6212beeea7008dab8f2e4aa83a388998c9ba43b4e0e39953`.
Changes: A striped kite with its tail. Foreground alpha with rembg ISNet (isnet-general-use); alpha hardened (threshold 140, 1 px erode, 0.6 px blur), original RGB retained; alpha-bound crop, aspect-preserving Lanczos resize to a 912 px maximum subject extent, centered 1024x1024 RGBA export and 4 px white outer outline (tools/adapt_cutout_photo.py), WebP export. No generative editing.

## school.eraser

File: `assets/images/school/eraser_real.webp`
Photo author: MasterTux (Pixabay)
Source: https://pixabay.com/photos/eraser-abrasion-stationery-office-3822402/
Source and adaptation license: Pixabay Content License - https://pixabay.com/service/license-summary/
Original: `artifacts/school-photos-attempt-03/originals/eraser_original.jpg` (SHA-256 `c0b2fca6a034535ab227b42d349bbe5e137bab18c1ad9760d0c5be3ef74324cf`).
Adapted WebP SHA-256: `5b6f6fd1c6f71937d8a31a2323d78ce2b3668b7970a57012466c43419df182b1`.
Changes: A red and blue eraser. Foreground alpha with rembg ISNet (isnet-general-use) (largest region kept); alpha hardened (threshold 140, 1 px erode, 0.6 px blur), original RGB retained; alpha-bound crop, aspect-preserving Lanczos resize to a 912 px maximum subject extent, centered 1024x1024 RGBA export and 4 px white outer outline (tools/adapt_cutout_photo.py), WebP export. No generative editing.

## school.sharpener

File: `assets/images/school/sharpener_real.webp`
Photo author: ajcespedes (Pixabay)
Source: https://pixabay.com/photos/object-pencil-sharpener-grinder-1675929/
Source and adaptation license: Pixabay Content License - https://pixabay.com/service/license-summary/
Original: `artifacts/school-photos-attempt-03/originals/sharpener_original.jpg` (SHA-256 `d928810e0bc23ecac902e8e64973226ea6395d5c85989ae1d830d2a6d0832d5b`).
Adapted WebP SHA-256: `a5a2343e571f31a4f4f09fc64a1632ac29b3d4dd0a49518395b6849b1485a0a0`.
Changes: A metal pencil sharpener. Foreground alpha with rembg ISNet (isnet-general-use) (largest region kept); alpha hardened (threshold 140, 1 px erode, 0.6 px blur), original RGB retained; alpha-bound crop, aspect-preserving Lanczos resize to a 912 px maximum subject extent, centered 1024x1024 RGBA export and 4 px white outer outline (tools/adapt_cutout_photo.py), WebP export. No generative editing.

## school.notebook

File: `assets/images/school/notebook_real.webp`
Photo author: BRRT (Pixabay)
Source: https://pixabay.com/photos/notebook-copybook-exercise-book-2478554/
Source and adaptation license: Pixabay Content License - https://pixabay.com/service/license-summary/
Original: `artifacts/school-photos-attempt-03/originals/notebook_original.jpg` (SHA-256 `9d9837d0895f050af70de4f6c6ff1e15b175ebba4131ae9be17e5eddcddc1444`).
Adapted WebP SHA-256: `c8731257147b7d3b8ed35955b25ddf17252d39bd23dad5f1804910091d2e57f1`.
Changes: An open lined notebook. Foreground alpha with rembg ISNet (isnet-general-use) (largest region kept, enclosed holes filled); alpha hardened (threshold 140, 1 px erode, 0.6 px blur), original RGB retained; alpha-bound crop, aspect-preserving Lanczos resize to a 912 px maximum subject extent, centered 1024x1024 RGBA export and 4 px white outer outline (tools/adapt_cutout_photo.py), WebP export. No generative editing.

## school.scissors

File: `assets/images/school/scissors_real.webp`
Photo author: Johanna84 (Pixabay)
Source: https://pixabay.com/photos/scissors-pattern-scissors-cut-209583/
Source and adaptation license: Pixabay Content License - https://pixabay.com/service/license-summary/
Original: `artifacts/school-photos-attempt-03/originals/scissors_original.jpg` (SHA-256 `f36705d483af64f389a1516d39ae4fadac8496605d0e816ed4876560f7d6fbe3`).
Adapted WebP SHA-256: `a0d036bb5320ba5f6cec187e60ebc500e230e515e871a72ad759ce6e989e64c2`.
Changes: Children's zigzag craft scissors. Foreground alpha with rembg ISNet (isnet-general-use) (largest region kept); alpha hardened (threshold 140, 1 px erode, 0.6 px blur), original RGB retained; alpha-bound crop, aspect-preserving Lanczos resize to a 912 px maximum subject extent, centered 1024x1024 RGBA export and 4 px white outer outline (tools/adapt_cutout_photo.py), WebP export. No generative editing.

## school.ruler

File: `assets/images/school/ruler_real.webp`
Photo author: BRRT (Pixabay)
Source: https://pixabay.com/photos/ruler-steel-ruler-metal-tool-steel-1878024/
Source and adaptation license: Pixabay Content License - https://pixabay.com/service/license-summary/
Original: `artifacts/school-photos-attempt-12/originals/ruler_original.jpg` (SHA-256 `a83a00a45323ec2698c0bfebc6421f7a49757ae8d93825e7e9395fa76b99d2c4`).
Adapted WebP SHA-256: `849a99bb4adee71e6ee7e55a7cba4cdf14126f3c903a40d1826fb9a4d06188df`.
Changes: A 30 cm steel ruler. Printed lettering and maker marks removed by OpenCV Telea inpainting (non-generative), rotated 30 degrees; Foreground alpha with rembg ISNet (isnet-general-use) (largest region kept, mask closed to its convex outline); alpha hardened (threshold 140, 1 px erode, 0.6 px blur), original RGB retained; alpha-bound crop, aspect-preserving Lanczos resize to a 912 px maximum subject extent, centered 1024x1024 RGBA export and 4 px white outer outline (tools/adapt_cutout_photo.py), WebP export. No generative editing.

## school.board

File: `assets/images/school/board_real.webp`
Photo author: ha11ok (Pixabay)
Source: https://pixabay.com/photos/school-old-plate-learning-1223872/
Source and adaptation license: Pixabay Content License - https://pixabay.com/service/license-summary/
Original: `artifacts/school-photos-attempt-14/originals/board_original.jpg` (SHA-256 `54f6990b8c0c24d7cf7f84e9450bd97ae0d6cd42c6e041f84df5f91a55b1eff2`).
Adapted WebP SHA-256: `453337618221244f59f590ca6cee5a6c19ab3911bf6bfa6c20ef6bfe1858760a`.
Changes: A small slate board in a wooden frame. Foreground alpha with rembg ISNet (isnet-general-use) (largest region kept, enclosed holes filled); alpha hardened (threshold 140, 1 px erode, 0.6 px blur), original RGB retained; alpha-bound crop, aspect-preserving Lanczos resize to a 912 px maximum subject extent, centered 1024x1024 RGBA export and 4 px white outer outline (tools/adapt_cutout_photo.py), WebP export. No generative editing.

## school.jump_rope

File: `assets/images/school/jump_rope_real.webp`
Photo author: wandus (Pixabay)
Source: https://pixabay.com/photos/skipping-rope-sports-game-tool-1443645/
Source and adaptation license: Pixabay Content License - https://pixabay.com/service/license-summary/
Original: `artifacts/school-photos-attempt-09/originals/jump_rope_original.jpg` (SHA-256 `a6fe4394ba503fe87727949ca5da92d9ce0e65fee8bd7479d3feff97bc0a93d1`).
Adapted WebP SHA-256: `63586fce721c7cd83ac2489c9dc0d16babae0986d39b283b115d196980c098a2`.
Changes: A skipping rope with wooden handles. Foreground alpha with rembg ISNet (isnet-general-use) (small stray regions removed); alpha hardened (threshold 140, 1 px erode, 0.6 px blur), original RGB retained; alpha-bound crop, aspect-preserving Lanczos resize to a 912 px maximum subject extent, centered 1024x1024 RGBA export and 4 px white outer outline (tools/adapt_cutout_photo.py), WebP export. No generative editing.

## school.seesaw

File: `assets/images/school/seesaw_real.webp`
Photo author: LoveMyPictures (Pixabay)
Source: https://pixabay.com/photos/swing-playground-to-play-856521/
Source and adaptation license: Pixabay Content License - https://pixabay.com/service/license-summary/
Original: `artifacts/school-photos-attempt-03/originals/seesaw_original.jpg` (SHA-256 `ed20eee282c2ac457217a4ccc2a4f482094ffdbabbe11d71df50edf78907a9fc`).
Adapted WebP SHA-256: `c0618468580967737131528729ab21cc586a427eef8046928212a35263c16223`.
Changes: A log seesaw with handles. Foreground alpha with rembg ISNet (isnet-general-use) (small stray regions removed); alpha hardened (threshold 140, 1 px erode, 0.6 px blur), original RGB retained; alpha-bound crop, aspect-preserving Lanczos resize to a 912 px maximum subject extent, centered 1024x1024 RGBA export and 4 px white outer outline (tools/adapt_cutout_photo.py), WebP export. No generative editing.

## school.sandbox

File: `assets/images/school/sandbox_real.webp`
Photo author: Jonn Leffmann
Source: https://commons.wikimedia.org/wiki/File:Sandl%C3%A5da_-_Sandbox_-_Sandpit_-_Ystad_-_2025.jpg
Source and adaptation license: CC BY 4.0 - https://creativecommons.org/licenses/by/4.0/
Original: `artifacts/school-photos-attempt-13/originals/sandbox_original.jpg` (SHA-256 `9876a0270fda998ef26a3034f269d282926f6f03296b6d7fee251bb5b7e5b818`).
Adapted WebP SHA-256: `ef66c37484b24a1713a1e7ba76b3e46c3edff67ac191b911f2423f6f99b6fc1d`.
Changes: A wooden-framed sandbox with sand and a few sand toys. Foreground alpha with rembg ISNet (isnet-general-use) (small stray regions removed, mask closed to its convex outline); alpha hardened (threshold 140, 1 px erode, 0.6 px blur), original RGB retained; alpha-bound crop, aspect-preserving Lanczos resize to a 912 px maximum subject extent, centered 1024x1024 RGBA export and 4 px white outer outline (tools/adapt_cutout_photo.py), WebP export. No generative editing.

## school.bucket_spade

File: `assets/images/school/bucket_spade_real.webp`
Photo author: joanshannon (Pixabay)
Source: https://pixabay.com/photos/beach-bucket-spade-sand-summer-1520704/
Source and adaptation license: Pixabay Content License - https://pixabay.com/service/license-summary/
Original: `artifacts/school-photos-attempt-14/originals/bucket_spade_original.jpg` (SHA-256 `eacc12f977700a3d52693fd285f12e7ba92183434e9d621303a085630f7ea105`).
Adapted WebP SHA-256: `3cb5dbcdb02955b1b87225cc804b6d6e18934beb63f7d6f7c6aa3d1d81017d76`.
Changes: A blue sand bucket with two spades in it. Foreground alpha with rembg ISNet (isnet-general-use) (largest region kept, enclosed holes filled); alpha hardened (threshold 140, 1 px erode, 0.6 px blur), original RGB retained; alpha-bound crop, aspect-preserving Lanczos resize to a 912 px maximum subject extent, centered 1024x1024 RGBA export and 4 px white outer outline (tools/adapt_cutout_photo.py), WebP export. No generative editing.

## school.play_dough

File: `assets/images/school/play_dough_real.webp`
Photo author: ds_30 (Pixabay)
Source: https://pixabay.com/photos/plasticine-colour-creativity-4847715/
Source and adaptation license: Pixabay Content License - https://pixabay.com/service/license-summary/
Original: `artifacts/school-photos-attempt-09/originals/play_dough_original.jpg` (SHA-256 `ac55dbb75d178063e2562a9c93797849881427d9f18cb371901e9b60a68535b9`).
Adapted WebP SHA-256: `113e249067741335f9e09e61772cec15dd922b31b833d35ed6a89b6c0e8fb656`.
Changes: Coloured modelling clay bars with a modelling tool. Foreground alpha with rembg ISNet (isnet-general-use) (small stray regions removed, enclosed holes filled); alpha hardened (threshold 140, 1 px erode, 0.6 px blur), original RGB retained; alpha-bound crop, aspect-preserving Lanczos resize to a 912 px maximum subject extent, centered 1024x1024 RGBA export and 4 px white outer outline (tools/adapt_cutout_photo.py), WebP export. No generative editing.

## school.paintbrush

File: `assets/images/school/paintbrush_real.webp`
Photo author: mistytableau (Pixabay)
Source: https://pixabay.com/photos/brush-paintbrush-painter-paint-4144493/
Source and adaptation license: Pixabay Content License - https://pixabay.com/service/license-summary/
Original: `artifacts/school-photos-attempt-03/originals/paintbrush_original.png` (SHA-256 `003b69c8c8275e45bbd271404f88612317311a7a315035d0bac3912cca801030`).
Adapted WebP SHA-256: `0fd6b5aa39dfc2627bcb892f522301db2be83bb89d589b163a7ce8dffe14111a`.
Changes: A flat paintbrush. Cropped to the one object; Existing transparent cutout of the source upload retained (largest region kept); alpha hardened (threshold 140, 1 px erode, 0.6 px blur), original RGB retained; alpha-bound crop, aspect-preserving Lanczos resize to a 912 px maximum subject extent, centered 1024x1024 RGBA export and 4 px white outer outline (tools/adapt_cutout_photo.py), WebP export. No generative editing.

## school.whistle

File: `assets/images/school/whistle_real.webp`
Photo author: makamuki0 (Pixabay)
Source: https://pixabay.com/photos/whistle-toy-1115360/
Source and adaptation license: Pixabay Content License - https://pixabay.com/service/license-summary/
Original: `artifacts/school-photos-attempt-06/originals/whistle_original.jpg` (SHA-256 `3552708dcd76298be10b87066c01d77a3f45068e77f1dc861412add8c5e0987f`).
Adapted WebP SHA-256: `c6d3c74cbae6162c8712768aa073b19e291d14d850c181629734bd1d421304c0`.
Changes: A pink plastic whistle. Foreground alpha with rembg ISNet (isnet-general-use) (largest region kept, pale cast-shadow pixels removed, enclosed holes filled); alpha hardened (threshold 140, 1 px erode, 0.6 px blur), original RGB retained; alpha-bound crop, aspect-preserving Lanczos resize to a 912 px maximum subject extent, centered 1024x1024 RGBA export and 4 px white outer outline (tools/adapt_cutout_photo.py), WebP export. No generative editing.

## school.watercolor

File: `assets/images/school/watercolor_real.webp`
Photo author: Stilfehler
Source: https://commons.wikimedia.org/wiki/File:Tuschkasten.jpg
Source and adaptation license: CC BY-SA 3.0 - https://creativecommons.org/licenses/by-sa/3.0/
Original: `artifacts/school-photos-attempt-13/originals/watercolor_original.jpg` (SHA-256 `41fe09e93dcc58713a4628af0f4a3bd4631f8a3986a21bb1ac8b9e62a68e8366`).
Adapted WebP SHA-256: `c12c5d95bc2528279fc44b5d16682f0b01f918e1ae5a684b0163a6020120d590`.
Changes: A watercolour paint box with three brushes. Foreground alpha with rembg ISNet (isnet-general-use) (small stray regions removed, the open transparent lid, cut off by the photo frame, removed from the mask, enclosed holes filled); alpha hardened (threshold 140, 1 px erode, 0.6 px blur), original RGB retained; alpha-bound crop, aspect-preserving Lanczos resize to a 912 px maximum subject extent, centered 1024x1024 RGBA export and 4 px white outer outline (tools/adapt_cutout_photo.py), WebP export. No generative editing.

## school.chalk

File: `assets/images/school/chalk_real.webp`
Photo author: Efraimstochter (Pixabay)
Source: https://pixabay.com/photos/street-chalk-chalk-multicoloured-73583/
Source and adaptation license: Pixabay Content License - https://pixabay.com/service/license-summary/
Original: `artifacts/school-photos-attempt-17/originals/chalk_original.jpg` (SHA-256 `dc05eb9675297bcbf6997fbf55fe890292b560776afc92cb826220be0fdc13e7`).
Adapted WebP SHA-256: `c27386066d0a7fff013d52f266ec1d7a6e051ecadf6acab0183df90dd05c47c7`.
Changes: A pile of coloured chalk sticks. Cropped to the one object; Foreground alpha with rembg ISNet (isnet-general-use) (small stray regions removed, a cast shadow next to one stick removed from the mask, enclosed holes filled); alpha hardened (threshold 140, 1 px erode, 0.6 px blur), original RGB retained; alpha-bound crop, aspect-preserving Lanczos resize to a 912 px maximum subject extent, centered 1024x1024 RGBA export and 4 px white outer outline (tools/adapt_cutout_photo.py), WebP export. No generative editing.

## school.pencil_case

File: `assets/images/school/pencil_case_real.webp`
Photo author: National Assembly for Wales from Wales
Source: https://commons.wikimedia.org/wiki/File:Pencil_case_(9416141198).jpg
Source and adaptation license: CC BY 2.0 - https://creativecommons.org/licenses/by/2.0/
Original: `artifacts/school-photos-attempt-07/originals/pencil_case_original.jpg` (SHA-256 `41f425264622790b03c35d4bac46d26c89f835831d871bbd4e83571868797566`).
Adapted WebP SHA-256: `57f2091d207e5a710408df7bc31ea93daa554a3efd1a6dc3b8a88be4d321582b`.
Changes: A zipped polka-dot pencil case. Foreground alpha with rembg ISNet (isnet-general-use) (largest region kept, enclosed holes filled); alpha hardened (threshold 140, 1 px erode, 0.6 px blur), original RGB retained; alpha-bound crop, aspect-preserving Lanczos resize to a 912 px maximum subject extent, centered 1024x1024 RGBA export and 4 px white outer outline (tools/adapt_cutout_photo.py), WebP export. No generative editing.

## school.globe

File: `assets/images/school/globe_real.webp`
Photo author: MiM326 (Pixabay)
Source: https://pixabay.com/photos/globus-earth-world-map-geography-2534766/
Source and adaptation license: Pixabay Content License - https://pixabay.com/service/license-summary/
Original: `artifacts/school-photos-attempt-03/originals/globe_original.png` (SHA-256 `9562f1518684a7282b72d0d49649e8c5398a48d07f183ba1661b2e7ca49ebfb4`).
Adapted WebP SHA-256: `5805e6e0c2d4aeea698f90ae2a705da5cc2999372f0d7f8f516675941701bc3c`.
Changes: A world globe on a stand. Existing transparent cutout of the source upload retained (largest region kept); alpha hardened (threshold 140, 1 px erode, 0.6 px blur), original RGB retained; alpha-bound crop, aspect-preserving Lanczos resize to a 912 px maximum subject extent, centered 1024x1024 RGBA export and 4 px white outer outline (tools/adapt_cutout_photo.py), WebP export. No generative editing.

## school.school_desk

File: `assets/images/school/school_desk_real.webp`
Photo author: garten-gg (Pixabay)
Source: https://pixabay.com/photos/school-school-desk-isolated-old-3413038/
Source and adaptation license: Pixabay Content License - https://pixabay.com/service/license-summary/
Original: `artifacts/school-photos-attempt-03/originals/school_desk_original.png` (SHA-256 `9802b92f825b16a2abdfb552c8691d8594d187d608518f9310437fc8332d02e6`).
Adapted WebP SHA-256: `1268d62c6589dfbaf6f0517f2e2b4c133ce7ba8cff0bd378b2f22d754fbc0557`.
Changes: An old wooden school desk with its seat. Existing transparent cutout of the source upload retained (largest region kept); alpha hardened (threshold 140, 1 px erode, 0.6 px blur), original RGB retained; alpha-bound crop, aspect-preserving Lanczos resize to a 912 px maximum subject extent, centered 1024x1024 RGBA export and 4 px white outer outline (tools/adapt_cutout_photo.py), WebP export. No generative editing.

## school.school_bell

File: `assets/images/school/school_bell_real.webp`
Photo author: Lari33 (Pixabay)
Source: https://pixabay.com/photos/bells-ringing-time-call-ring-8300486/
Source and adaptation license: Pixabay Content License - https://pixabay.com/service/license-summary/
Original: `artifacts/school-photos-attempt-11/originals/school_bell_original.jpg` (SHA-256 `de1667caa5736d80abc703f44b733da3236adbf313964c063b6f720d53fbb507`).
Adapted WebP SHA-256: `f259029a9311c76f65d999e6fa353c280382872211bfcd3eee03a210318f4d2c`.
Changes: A brass hand bell with a strap handle. Foreground alpha with rembg ISNet (isnet-general-use) (largest region kept); alpha hardened (threshold 140, 1 px erode, 0.6 px blur), original RGB retained; alpha-bound crop, aspect-preserving Lanczos resize to a 912 px maximum subject extent, centered 1024x1024 RGBA export and 4 px white outer outline (tools/adapt_cutout_photo.py), WebP export. No generative editing.

## school.computer

File: `assets/images/school/computer_real.webp`
Photo author: kirill_makes_pics (Pixabay)
Source: https://pixabay.com/photos/computer-laptop-blank-empty-screen-3036166/
Source and adaptation license: Pixabay Content License - https://pixabay.com/service/license-summary/
Original: `artifacts/school-photos-attempt-03/originals/computer_original.jpg` (SHA-256 `b9083874a9963827921424217a97e45f0352dc64a06c8e4d4ae5836e6f8ac6b5`).
Adapted WebP SHA-256: `8dc8f84e73142cfc502cb96244cfa338f0f1b07c06dda80c612311349a61afb6`.
Changes: An open laptop computer. Foreground alpha with rembg ISNet (isnet-general-use) (largest region kept, enclosed holes filled); alpha hardened (threshold 140, 1 px erode, 0.6 px blur), original RGB retained; alpha-bound crop, aspect-preserving Lanczos resize to a 912 px maximum subject extent, centered 1024x1024 RGBA export and 4 px white outer outline (tools/adapt_cutout_photo.py), WebP export. No generative editing.

## school.spinning_top

File: `assets/images/school/spinning_top_real.webp`
Photo author: avantrend (Pixabay)
Source: https://pixabay.com/photos/top-move-rotate-multicoloured-429453/
Source and adaptation license: Pixabay Content License - https://pixabay.com/service/license-summary/
Original: `artifacts/school-photos-attempt-03/originals/spinning_top_original.jpg` (SHA-256 `3fb961e551ea74ae6f05e303a1c685bb54f496f584b9d527902457718b6a6b2f`).
Adapted WebP SHA-256: `9953f9fad1e4d1775eb20891fcf30cf98c688b82acba2d496c95a3d08057dc8d`.
Changes: A striped spinning top. Foreground alpha with rembg ISNet (isnet-general-use) (largest region kept); alpha hardened (threshold 140, 1 px erode, 0.6 px blur), original RGB retained; alpha-bound crop, aspect-preserving Lanczos resize to a 912 px maximum subject extent, centered 1024x1024 RGBA export and 4 px white outer outline (tools/adapt_cutout_photo.py), WebP export. No generative editing.

## school.yoyo

File: `assets/images/school/yoyo_real.webp`
Photo author: luginbuhlta (Pixabay)
Source: https://pixabay.com/photos/yo-yo-toy-colorful-splash-2179905/
Source and adaptation license: Pixabay Content License - https://pixabay.com/service/license-summary/
Original: `artifacts/school-photos-attempt-03/originals/yoyo_original.jpg` (SHA-256 `8f6c9115aa00d2fdf8eb66563693047f2d6c7d60cbcef92766fec1be4e567e86`).
Adapted WebP SHA-256: `d67904cd1027af313e6bf7fd49eee94aa6f91b6f8aae0ad8434fe49a51871cee`.
Changes: A striped yo-yo with its string. Foreground alpha with rembg ISNet (isnet-general-use) (small stray regions removed); alpha hardened (threshold 140, 1 px erode, 0.6 px blur), original RGB retained; alpha-bound crop, aspect-preserving Lanczos resize to a 912 px maximum subject extent, centered 1024x1024 RGBA export and 4 px white outer outline (tools/adapt_cutout_photo.py), WebP export. No generative editing.

## school.marbles

File: `assets/images/school/marbles_real.webp`
Photo author: InspiredImages (Pixabay)
Source: https://pixabay.com/photos/blue-glass-marbles-kids-games-199261/
Source and adaptation license: Pixabay Content License - https://pixabay.com/service/license-summary/
Original: `artifacts/school-photos-attempt-03/originals/marbles_original.jpg` (SHA-256 `7ef4d31bc47c2727cc1393e8f964a49ce015325e827269e6147fa7b87bbc784b`).
Adapted WebP SHA-256: `02aa14fa1870efd9bffdddf320f01f53267f79ca316dadc325fe87fc14fc89a9`.
Changes: Five glass marbles. Foreground alpha with rembg ISNet (isnet-general-use) (small stray regions removed, enclosed holes filled); alpha hardened (threshold 140, 1 px erode, 0.6 px blur), original RGB retained; alpha-bound crop, aspect-preserving Lanczos resize to a 912 px maximum subject extent, centered 1024x1024 RGBA export and 4 px white outer outline (tools/adapt_cutout_photo.py), WebP export. No generative editing.

## school.toy_robot

File: `assets/images/school/toy_robot_real.webp`
Photo author: kostkarubika005 (Pixabay)
Source: https://pixabay.com/photos/robot-toy-electronic-machine-5443208/
Source and adaptation license: Pixabay Content License - https://pixabay.com/service/license-summary/
Original: `artifacts/school-photos-attempt-11/originals/toy_robot_original.jpg` (SHA-256 `db78782a3b638627bc9c3f377eb61a75cd7745a02202124e1b08b59c873d8aae`).
Adapted WebP SHA-256: `a1701afd670b10130e7224c0b696e5433cb56ce5b8f4c01294736534df43ad3f`.
Changes: A white and blue toy robot. Printed lettering and maker marks removed by OpenCV Telea inpainting (non-generative); Foreground alpha with rembg ISNet (isnet-general-use) (largest region kept, enclosed holes filled); alpha hardened (threshold 140, 1 px erode, 0.6 px blur), original RGB retained; alpha-bound crop, aspect-preserving Lanczos resize to a 912 px maximum subject extent, centered 1024x1024 RGBA export and 4 px white outer outline (tools/adapt_cutout_photo.py), WebP export. No generative editing.

## school.dominoes

File: `assets/images/school/dominoes_real.webp`
Photo author: WOKANDAPIX (Pixabay)
Source: https://pixabay.com/photos/dominoes-game-domino-strategy-1615744/
Source and adaptation license: Pixabay Content License - https://pixabay.com/service/license-summary/
Original: `artifacts/school-photos-attempt-03/originals/dominoes_original.jpg` (SHA-256 `8caa25b6346178bfee011b95189b324848a438dd6f2cb26c4f0226738b7d34f3`).
Adapted WebP SHA-256: `d9036b0e0d0d2b721cbb9aeb09148548cf32164b00806840e391cf6ccef82da8`.
Changes: Three domino tiles. Foreground alpha with rembg ISNet (isnet-general-use) (small stray regions removed, enclosed holes filled); alpha hardened (threshold 140, 1 px erode, 0.6 px blur), original RGB retained; alpha-bound crop, aspect-preserving Lanczos resize to a 912 px maximum subject extent, centered 1024x1024 RGBA export and 4 px white outer outline (tools/adapt_cutout_photo.py), WebP export. No generative editing.

## school.slide

File: `assets/images/school/slide_real.webp`
Photo author: LouiseL (Pixabay)
Source: https://pixabay.com/photos/slide-child-child-games-3215361/
Source and adaptation license: Pixabay Content License - https://pixabay.com/service/license-summary/
Original: `artifacts/school-photos-attempt-20/originals/slide_original.png` (SHA-256 `00e2095a9a08c8da6160589f0171735c031620c2ef3cbca21c2c46523895fc28`).
Adapted WebP SHA-256: `d97a6f94d57087742f601110c6e0cf3d22bbea277de9b7c625d210259e50fb5a`.
Changes: A metal playground slide with its ladder. Existing transparent cutout of the source upload retained (largest region kept); alpha hardened (threshold 140, 1 px erode, 0.6 px blur), original RGB retained; alpha-bound crop, aspect-preserving Lanczos resize to a 912 px maximum subject extent, centered 1024x1024 RGBA export and 4 px white outer outline (tools/adapt_cutout_photo.py), WebP export. No generative editing.

## school.climbing_frame

File: `assets/images/school/climbing_frame_real.webp`
Photo author: Irina_kukuts (Pixabay)
Source: https://pixabay.com/photos/playground-outdoors-travel-3269251/
Source and adaptation license: Pixabay Content License - https://pixabay.com/service/license-summary/
Original: `artifacts/school-photos-attempt-21/originals/climbing_frame_original.jpg` (SHA-256 `9f5b2786ea4ecd78c6c4f32421c7b7659a798c31e8b00a1f99ff860e05cc7d2e`).
Adapted WebP SHA-256: `85ed83ff43e83eaaca64e9363f85063e578589b84e9ee04908b444175edd43c5`.
Changes: A free-standing playground climbing wall with climbing holds. Foreground alpha with rembg ISNet (isnet-general-use) (largest region kept, the playground behind the climbing wall (seen between its legs) and the attached swing beam removed from the mask); alpha hardened (threshold 140, 1 px erode, 0.6 px blur), original RGB retained; alpha-bound crop, aspect-preserving Lanczos resize to a 912 px maximum subject extent, centered 1024x1024 RGBA export and 4 px white outer outline (tools/adapt_cutout_photo.py), WebP export. No generative editing.

## food.milk

File: `assets/images/food/milk_real.webp`
Photo author: Bambo (Pixabay)
Source: https://pixabay.com/photos/milk-glass-drink-fresh-beverage-435295/
Source and adaptation license: Pixabay Content License - https://pixabay.com/service/license-summary/
Original: `artifacts/drink-photos-attempt-09/originals/milk_original.png` (SHA-256 `b9f797a5484478c52ef3c6ca418e2c60051a09467d30bf2ca9558731995187f9`).
Adapted WebP SHA-256: `36b887376b57ba0b77386ec6092a0c8f1e2c8638c26994bfeccb5e67739b6751`.
Changes: A glass of milk. Existing transparent cutout of the source upload retained (largest region kept, enclosed holes filled); alpha hardened (threshold 140, 1 px erode, 0.6 px blur), original RGB retained; alpha-bound crop, aspect-preserving Lanczos resize to a 912 px maximum subject extent, centered 1024x1024 RGBA export and 4 px white outer outline (tools/adapt_cutout_photo.py), WebP export. No generative editing.

## food.water

File: `assets/images/food/water_real.webp`
Photo author: boristrost (Pixabay)
Source: https://pixabay.com/photos/water-glass-drops-drink-clear-1585192/
Source and adaptation license: Pixabay Content License - https://pixabay.com/service/license-summary/
Original: `artifacts/drink-photos-attempt-10/originals/water_original.jpg` (SHA-256 `38bea5a29af5b9c91184b37d1d40292a71cde6b2c3f283888dc7b9ea766d99fa`).
Adapted WebP SHA-256: `c00553d59232156ab6cc30db218e161ed420cd8765b57e841198f506f7cfd434`.
Changes: A glass of water. Foreground alpha with rembg ISNet (isnet-general-use) (largest region kept, mask closed to its convex outline); alpha hardened (threshold 140, 1 px erode, 0.6 px blur), original RGB retained; alpha-bound crop, aspect-preserving Lanczos resize to a 912 px maximum subject extent, centered 1024x1024 RGBA export and 4 px white outer outline (tools/adapt_cutout_photo.py), WebP export. No generative editing.

## food.juice

File: `assets/images/food/juice_real.webp`
Photo author: 18447160 (Pixabay)
Source: https://pixabay.com/photos/oranges-orange-juice-fruit-5655291/
Source and adaptation license: Pixabay Content License - https://pixabay.com/service/license-summary/
Original: `artifacts/drink-photos-attempt-05/originals/juice_original.jpg` (SHA-256 `799b0cb5f277859fd54107680304141a172ac477a99a3242f431e4938606fa30`).
Adapted WebP SHA-256: `fc60f2feac37730805b2f49d3191653cd6321f85ec17041e12614bf8027237f4`.
Changes: A glass of orange juice with an orange and an orange wedge. Foreground alpha with rembg ISNet (isnet-general-use) (small stray regions removed, enclosed holes filled); alpha hardened (threshold 140, 1 px erode, 0.6 px blur), original RGB retained; alpha-bound crop, aspect-preserving Lanczos resize to a 912 px maximum subject extent, centered 1024x1024 RGBA export and 4 px white outer outline (tools/adapt_cutout_photo.py), WebP export. No generative editing.

## food.lemonade

File: `assets/images/food/lemonade_real.webp`
Photo author: eommina (Pixabay)
Source: https://pixabay.com/photos/drinks-lemonade-cool-lemonade-1825702/
Source and adaptation license: Pixabay Content License - https://pixabay.com/service/license-summary/
Original: `artifacts/drink-photos-attempt-06/originals/lemonade_original.png` (SHA-256 `b2e870cb92627bbf6a906e692bb7c46d94302019691cebb4364bb34e66039546`).
Adapted WebP SHA-256: `56cbdfe2109c156e5e48ce483dec543ad5feb84c16653084482c70a5ec61007e`.
Changes: A glass of lemonade with a lemon slice and a straw. Foreground alpha with rembg ISNet (isnet-general-use) (largest region kept, enclosed holes filled); alpha hardened (threshold 140, 1 px erode, 0.6 px blur), original RGB retained; alpha-bound crop, aspect-preserving Lanczos resize to a 912 px maximum subject extent, centered 1024x1024 RGBA export and 4 px white outer outline (tools/adapt_cutout_photo.py), WebP export. No generative editing.

## food.salad

File: `assets/images/food/salad_real.webp`
Photo author: kechn (Pixabay)
Source: https://pixabay.com/photos/salad-food-lunch-plate-587673/
Source and adaptation license: Pixabay Content License - https://pixabay.com/service/license-summary/
Original: `artifacts/drink-photos-attempt-06/originals/salad_original.jpg` (SHA-256 `4ee8f623c928e3565e894938dafa4b380585d317813bced7c9f4d54cd13c2c2b`).
Adapted WebP SHA-256: `acd84c911ef6b0937a9e1ea280bf0bbdfa12f62e17f0d019c71777496feae7ef`.
Changes: A green salad with tomatoes and lemon. Foreground alpha with rembg ISNet (isnet-general-use) (largest region kept, enclosed holes filled); alpha hardened (threshold 140, 1 px erode, 0.6 px blur), original RGB retained; alpha-bound crop, aspect-preserving Lanczos resize to a 912 px maximum subject extent, centered 1024x1024 RGBA export and 4 px white outer outline (tools/adapt_cutout_photo.py), WebP export. No generative editing.

## food.meatball

File: `assets/images/food/meatball_real.webp`
Photo author: hansbenn (Pixabay)
Source: https://pixabay.com/photos/meatballs-boulettes-meat-cake-food-1351068/
Source and adaptation license: Pixabay Content License - https://pixabay.com/service/license-summary/
Original: `artifacts/drink-photos-attempt-06/originals/meatball_original.jpg` (SHA-256 `5a82f8f508007b501e81ed0d43e8eabdac9d536aaaae5631056dc6021304e005`).
Adapted WebP SHA-256: `eae046120adb426492f5df8ef7d1165ab05a67a4275cf5d58e456a95d53eafc9`.
Changes: Grilled meatballs (kofte). Foreground alpha with rembg ISNet (isnet-general-use) (largest region kept, enclosed holes filled); alpha hardened (threshold 140, 1 px erode, 0.6 px blur), original RGB retained; alpha-bound crop, aspect-preserving Lanczos resize to a 912 px maximum subject extent, centered 1024x1024 RGBA export and 4 px white outer outline (tools/adapt_cutout_photo.py), WebP export. No generative editing.

## food.chocolate

File: `assets/images/food/chocolate_real.webp`
Photo author: webandi (Pixabay)
Source: https://pixabay.com/photos/chocolate-sweets-sweet-yummy-cocoa-1023317/
Source and adaptation license: Pixabay Content License - https://pixabay.com/service/license-summary/
Original: `artifacts/drink-photos-attempt-06/originals/chocolate_original.jpg` (SHA-256 `0796f9e2033897e0a428892c2e88d37b5c1a20c0717dad8e02af0d674d3b462a`).
Adapted WebP SHA-256: `f12ad086a4b1c3e1850b2dcce837831f6b8197cc3b9d6c2f6f521b39adc5d10a`.
Changes: A milk chocolate bar. Foreground alpha with rembg ISNet (isnet-general-use) (largest region kept, pale cast-shadow pixels removed, enclosed holes filled); alpha hardened (threshold 140, 1 px erode, 0.6 px blur), original RGB retained; alpha-bound crop, aspect-preserving Lanczos resize to a 912 px maximum subject extent, centered 1024x1024 RGBA export and 4 px white outer outline (tools/adapt_cutout_photo.py), WebP export. No generative editing.

## food.ayran

File: `assets/images/food/ayran_real.webp`
Photo author: Manfred&Barbara Aulbach
Source: https://commons.wikimedia.org/wiki/File:Selbst_gemachter_Ayran_im_original-t%C3%BCrkischen_Glas.jpg
Source and adaptation license: CC BY-SA 3.0 - https://creativecommons.org/licenses/by-sa/3.0/
Original: `artifacts/drink-photos-attempt-02/originals/ayran_original.jpg` (SHA-256 `4238ad2c512c21e0dc5d0c23a2ae35e5dbd03a5be43f851c48ea60c9d7a55cac`).
Adapted WebP SHA-256: `0b40257b3e81660c74308e00efec34d1e59711db13ed8588ef43e41bc6781ac5`.
Changes: A glass of homemade ayran in a traditional Turkish glass. Foreground alpha with rembg ISNet (isnet-general-use) (largest region kept, enclosed holes filled); alpha hardened (threshold 140, 1 px erode, 0.6 px blur), original RGB retained; alpha-bound crop, aspect-preserving Lanczos resize to a 912 px maximum subject extent, centered 1024x1024 RGBA export and 4 px white outer outline (tools/adapt_cutout_photo.py), WebP export. No generative editing.

<!-- /school-drink-photos -->
