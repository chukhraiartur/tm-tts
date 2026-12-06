# Changelog

All notable changes to the mod scripts are documented here.
The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).

## [Unreleased]

## 2026-12-06 — Workshop update

### Changed

- **Underground resource tokens are cards in their bag.** When Underworld is set up, every token in the locked
  «Подземные ресурсы» bag is replaced with a square card (`groundResourcesCards` in Global): the same resource image on
  the front, the «?» image on the back, 0.8 × 0.8 like the tokens scaled to 80% (`GROUND_RES_CARD_SCALE`), thinner
  than a token, stored «?» side up. Why cards: TTS only stacks identical tokens, so different resource tokens never
  formed a stack, while cards of any kind do. The bag stays, so it does not move and draws at random. Rules for the
  bag: it accepts only resource cards; a card put in resource side up is first turned «?» side up (the bag remembers
  each card's side), a stack put in is split into single cards (`unstackIntoBag`; otherwise it would come out again
  as the same stack), and the bag is shuffled after a card goes in. The players' own stacks are never shuffled. TTS
  only joins cards dropped almost exactly on top of each other, so a resource card or stack dropped within 0.7 of
  another one (where it was released or where it landed) joins it (`stackGroundRes`, `GROUND_RES_STACK_RADIUS`; card
  to card with `group`, because `putObject` only works with a deck). The cards can't be taken into a hand. This
  replaces the earlier attempts: smaller and thinner tiles, stackable identical tiles, flipping tiles when they left
  the bag (a held tile jumped back and briefly showed its resource), and a card deck instead of the bag (it did not
  shuffle returned cards and could be moved).
- **Token stacks go back into their infinite bags, and every infinite bag takes only its own token.** A stack of
  tokens (8 microbes, 3 data, ...) dropped on its bag used to stay on top, because TTS puts only single objects into
  an infinite bag. Now such a stack is removed from the table, which is what putting the tokens back one by one does
  with an infinite bag (`tryObjectEnterContainer`, plus `dropStackIntoInfiniteBag` on drop). The «own token only» rule
  that the city and greenery bags had now applies to every infinite bag (`sameAsBagToken`: same object type, ignoring
  the `_Stack` suffix of a stack, same description, and same name if the bag's token has one), so microbes can't go
  into the animal bag and so on.

### Fixed

- **Underworld excavation markers have a thick black outline.** A marker in a player colour blended into a city of the
  same colour. The marker image is replaced with a copy that has an 8 px black outline (`EXCAVATION_MARKER_IMAGE` in
  Global, uploaded to Steam Cloud). The tint only colours the light parts, so the outline stays black.
- **Underworld excavation markers keep their rotation and go back into their bag.** The Mars hex snap points turn
  everything to 270°, so a marker taken at 180° turned a quarter when placed. Markers no longer use snap points:
  when dropped, Global centres them on the nearest snap point (Mars hex or colony slot) and keeps the rotation they
  had in hand. A marker dropped over the «Маркеры раскопок» bag (or within 0.3 of it) always goes back into it:
  the bag is infinite, so the marker is simply removed (dropping onto the flat bag sometimes failed, and `putObject`
  does nothing with an infinite bag). Markers can't enter any other bag or deck.
- **Underworld excavation markers are smaller and not stretched.** The marker template was scaled 0.25 wide and 0.4
  high, so a flat marker looked stretched upwards. It is now scaled evenly to 0.2083 (`EXCAVATION_MARKER_SCALE` in
  Global), a bit smaller than before. Its thickness was 1.0 (made for a standing token), so it looked thick and got
  thicker when resized with + and -. It is now 0.2, like the other tokens in the mod.
- **Underworld excavation markers lie flat.** The marker template in the «Маркеры раскопок» bag had «stand up» turned
  on, so every marker stood upright and its player colour was hard to see from above. When Underworld is set up, the
  bag is respawned with that flag off (`flatExcavationMarkers` in Global), so markers lie flat on the board.
- **Underworld cards that need another expansion.** The same `CONDITIONAL_CARDS` rule now covers the Underworld decks,
  following the `compatibility` field of the terraforming-mars card manifest. Without Venus: the projects Soil Export
  and Public Spaceline, the corporation Voltagon and the prelude Cloud Vortex Outpost. Without Colonies: the
  corporation Hecate Speditions and the preludes Free Trade Port, Ganymede Trading Company and Prospecting. Without
  Turmoil: the prelude Election Sponsorship. Without Pathfinders: Public Spaceline. Ares Media stays (it needs nothing
  else); Acidizing and Exploitation of Venus are not in this version of the cards.
- **«Саботаж серверов» card text** (new project sheet in Steam Cloud, set in the save). The English rule text was
  printed under the Russian one. It is erased, and the Russian text is redrawn to match the English text on this
  version of the card: remove 2 data from any player's card, unclaimed underground resources go back to the pile.

## 2026-11-21 — Workshop release (3843503851)

### Added

- **Ares ocean stack automation.** Picking up the «Эрозия» tile places both erosion tiles on Mars: a random space, or if
  it is taken, the next free one left to right and top to bottom for the first erosion, right to left and bottom to
  top for the second. If the temperature is already -4 °C or higher, the erosions are placed on their severe
  side.
- **Ares severe hazards follow the threshold markers.** The thresholds are read from where the «Усиление эрозии» and
  «Усиление пылевых бурь» markers lie on the temperature and oxygen tracks (default -4 °C and 5%; cards can move them).
  When the temperature or oxygen reaches its marker, or a marker is moved onto the current value, the erosions or dust
  storms on Mars flip to their severe side. Nothing happens if there are none, and the chat says how many were flipped. Picking up the «Пылевые бури» tile removes all dust storms from Mars except those with a player marker on top
  (protected by a card) and gives the player 1 TR.
  Both are logged in chat, and the special tile is removed after use.
- **Random expansions** (new setup option «РАНДОМ ДОПОВ»). Turning it on rolls Corporate Era, Venus, Colonies, Turmoil,
  Pathfinders and Ares independently (50% each, like a die roll: any combination is possible). If Venus is rolled,
  «Обязат. Венера» is rolled too (50%). Without Venus it is always off. The result is shown as checkmarks and in chat.
  While the option is on, these options are greyed out and can't be clicked. Turning it off clears them and
  makes them clickable again. The
  option label is drawn on the settings tile image (`assets/settings-tile.png`).
- **Snap points for colony slots.** Every slot of the colony row gets a global snap point (`Global.setSnapPoints`),
  so colonies placed by hand snap into place. This works in both the normal and the custom start.
- **Clear game-over screen.** When the final production phase ends the game, the on-screen tip (and the chat) shows
  «ИГРА ОКОНЧЕНА» with a summary built from the game's settings:
  - why the game ended: temperature, oxygen and oceans maxed. With Venus Next it says whether Venus was required
    («Обязат. Венера») or not;
  - what the rules skip in the last generation, listing only what applies: colony trade fleets and tracks (Colonies),
    government support, the Turmoil phase with its −1 TR, global event and new chairman (Turmoil);
  - the final plant-to-greenery conversion in turn order;
  - what to score: TR, milestones, awards, greeneries, cities, cards, plus corruption with Underworld.

  The ready panel is hidden so nobody presses «Готов» waiting for a phase that will not come. The state (`STEP = 6`)
  is restored when such a save is loaded.
- **Random board.** The «ПОЛЕ» setup option now cycles База → Эллада → Элизий → **Рандом**. With «Рандом», `mapSelect()`
  in Global picks one of the three boards at random when the game starts and announces it in chat.
- **Alternating turn order** (new setup option «ЧЕРЕДОВ. ХОДА», off by default). With the option off, turns always pass
  clockwise, as before. With it on, the action phase goes clockwise (←) in even generations and counter-clockwise (→)
  in odd ones, like the draft, so no player always depends on the same neighbour. It uses TTS's built-in
  `Turns.reverse_order`, set at the start of each action phase. The direction is announced in chat. The option label and
  checkbox are drawn on a new settings tile image in the same style as the other options
  ([assets/settings-tile.png](assets/settings-tile.png), uploaded to Steam Cloud and set on tile `86fef0` in the save).
- **Venus track bonuses.** When a player raises Venus to 8%, they get a project card (dealt into the small hand, like
  any card drawn from the deck). At 16% they get one extra TR. This works for the `+` button on the Venus board
  and for the «Очистка воздуха» standard project: both now go through one function, `raiseVenus`, in the
  «Стандартные проекты» script (`f802b0`), which redirects the board's `+` button to itself. A Venus raise from
  government support gives no bonus, as in the rules.
- **Venus standard project** «Очистка воздуха» (15 M€). The Venus board now has a button on its standard project, like
  the standard projects on the Mars board: after confirmation it takes 15 M€, raises Venus by one step (2%) and gives
  the player 1 TR. It is disabled at 30%. The button is created from the «Стандартные проекты» script (`f802b0`)
  when the Venus board is taken out of its bag during setup, or on load if a Venus game is already running.

### Changed

- **Ares erosions and dust storms are triggered by the ocean count.** The special tile stack on the ocean bag looked
  messy and its oceans gave no TR (TR is given when an ocean leaves the bag). The stack is gone: all oceans stay in the
  bag, and the bag counts them. Taking the 3rd ocean places the erosions, taking the 6th removes unprotected dust storms
  and gives that player 1 TR. A government ocean triggers them too, without TR. Both events fire once (kept in the
  save) and are logged in chat.
- **TR recalculation is always on.** The «ПЕРЕРАСЧЕТ РТ» setup option is now greyed out and locked on, because the
  Turmoil rules require it. Without Turmoil it is not used.
- **Draft** (setup option «Драфт»). The old draft passed cards automatically as soon as every player had exactly the
  expected number of cards in the hidden draft zone. It gave no feedback and hung silently on any mistake. Now, during
  the draft only, every player sees their own «Готов передать карты» button on the right side of the screen. The text is red while the
  player is not ready and turns green after a click. The button also shows the direction (← clockwise in even generations,
  → counter-clockwise in odd ones). When all players are ready, the script checks the cards: the right number in the
  draft zone, the rest in the hand, nothing held. If something is wrong, it tells the player and resets their button.
  Otherwise the remaining cards go to the neighbour. The last card joins the hand by itself, the draft zones are removed
  and the buying phase starts. The chat shows who is ready (`N/M`) and the current round. The on-screen tip now says
  where to put the card (the zone *below* the hand, not above).

### Fixed

- **Ares ocean stack still out of order, special tiles deleted.** The oceans dropped onto the ocean bag were taken back
  into it, so the two special tiles ended up on top. While the stack is built, the ocean bag now accepts nothing, and
  it never accepts the Ares special tiles. The special tiles are no longer deleted after use: they stay where the
  player put them, and a «already used» mark (kept in the save) stops them from firing twice.
- **Project deck running out.** Dealing failed when the deck had 0 or 1 card left, and a discard pile that was a single card
  was never reshuffled. Cards are now dealt one at a time (4 per player each generation, the Venus 8% bonus): before
  each card the deck is checked, and an empty deck is replaced by the discard pile, turned face down and shuffled, in
  the middle of the deal if needed. When a player draws the last card by hand, the discard pile is reshuffled into a
  new deck a second later. The chat says when this happens and if even the discard pile runs out.
- **Special tiles getting lost.** Ares and Pathfinders special tiles were spawned in one heap right on top of the
  «Специальные тайлы» bag, 0.1 units apart, so physics could throw them off, and tiles put back on the heap fell into
  the bag unnoticed. Two infinite bags (cities, greeneries) nearby destroyed any special tile dropped on them. Now all
  special tiles go inside the «Специальные тайлы» bag (Ares tiles replace the base ones, Pathfinders tiles are added),
  erosions are taken from that bag when needed, and the city and greenery infinite bags accept only their own tiles.
- **Special city tiles not counted as cities.** With Ares on, the regular special tiles (including the Capital marked
  «Город») are replaced by Ares tiles without that description, so the city counters and `!поле` ignored them. The
  Ares Capital, Ocean City (Ares) and Red City (Pathfinders) now get the «Город» description when they leave their
  bag, and on load if they are already on the table (`CITY_TILES` in Global).
- **Ares special tiles in the ocean stack out of order.** The stack on the ocean bag must give the erosion tile before the
  3rd ocean and the dust storm removal tile before the 6th. The two special tiles were placed instantly while the oceans
  flew out of the bag with an animation, 0.2 units apart, so the stack ended up in landing order. Tiles are now placed one
  by one, bottom to top, without animation and with a pause between them.
- **Ares dust storms on the same space.** The starting dust storms only checked the previous storm for a repeat, and
  on a repeat they moved to the next space (or past the last one). Spaces are now drawn from the list of 61 without
  replacement: always different, truly random. The number of storms is unchanged and matches the rules (3/2/1 for
  1-3/4/5 players).
- **Pathfinders cards that need another expansion.** Each deck keeps its common cards, and its conditional cards go into the
  game only with the expansion they need (`CONDITIONAL_CARDS` in Global). Without Turmoil: 7 projects, the corporations
  Mars Frontier Alliance and Mind Set Mars, and 2 preludes. Without Colonies: 3 projects, the corporations Collegium
  Copernicus and Adhai, and 2 preludes. Without Venus: 6 projects, the corporations Ambient and Robin Haulings, and
  4 preludes.
- **Turmoil card text** (new sheets in Steam Cloud, set in the save). Utopia Invest: the missing 40 M€ icon, text and a
  typo. Pristar: 53 M€, −2 TR, the effect gives 6 M€ once. Mons Insurance: translated and completed. All 12 projects
  with a party requirement now say «2 ваших делегатов», as in the English original.
- **Corporate Era cards without Corporate Era.** With Ares off, the 4 cards of «Эра корпораций без "Арес"» always went
  into the project deck, even with Corporate Era off. They are now added only with Corporate Era.
- **Inactive colonies started on the trade track.** Titan (floaters), Enceladus (microbes) and Miranda (animals)
  can't be used until a card that holds that resource is in play, but their trade marker was placed on the 2nd track
  step like any other colony. Their marker is now placed off the track, on the planet art (`INACTIVE_COLONIES`,
  `placeColonyMarker` in Global). The yearly colony track movement skips it. Players move it onto the track by hand
  when such a card appears. Works in the normal setup and in the custom start.
- **«Обязат. Венера» without Venus.** The option could be turned on without the Venus expansion. The game-end check
  would then read the Venus board, which is not on the table. Now it can only be turned on together with Venus, and
  turning Venus off clears it.
- **Custom start («Выбор. старт») never finishing, reworked around the ready button.** The old flow waited until
  every player had exactly one token of each enabled type in a hidden lower draft hand, without using the «Готов»
  button. With Colonies it could never finish: colony tokens have «can be held in hand» turned off (`Hands = false`),
  so they were dealt onto the table and could not be put into the draft hand. The flow now matches how the group
  plays:
  - tokens are dealt into the hand as before. Colonies are taken one by one with `use_hands = true`, so they really
    land in hand 3, face up and turned towards the player like cards;
  - players place the chosen tokens on the table themselves (colony into a free slot of the colony row, milestone and
    award onto their boards, sponsor next to the sponsors) and press «Готов»;
  - when everyone is ready, tokens left in any hand go back to their decks and the colony bag. Colonies in the
    players' slots are aligned and locked, get a colony track marker, and a slot left empty is filled from the bag.
    Then the buying phase starts;
  - the phase tip lists only the enabled token types and where to put each one.
- **Automation breaking when a player disconnects.** Several places in Global assumed every player is seated:
  - the first-player announcement used `Player[color].steam_name`, which is `nil` for a disconnected player. The Lua
    error stopped the start of the generation: no cards dealt, no draft, no buying phase. Names now go through
    `playerName(color)`, which falls back to the colour;
  - `deal4card` used `deck.deal(4)`, which deals only to seated players. Each player in the game now gets 4 cards
    explicitly (`deal(4, color)`), so a disconnected player has their cards waiting when they come back and the draft
    count still matches;
  - government support showed its dialog only to the first player. If they are away, the first seated player
    chooses, and the chat says so;
  - loading a save rebuilt the player list from whoever was seated at that moment, so a disconnected player dropped
    out of production, turns and the draft. The saved list is now kept;
  - the draft prints who it is waiting for and marks disconnected players «(не за столом)». They press their button
    when they come back.
- **Player markers falling under tiles.** For the greenery and city standard projects and for the plant-to-greenery
  conversion on player boards, the tile and the player's marker (cube or city figure) were taken out of their bags at
  the same time and almost at the same point. The marker could spawn inside the tile and get pushed under it. Now the
  marker is taken only when the tile has finished spawning (`takeObject` `callback_function`), 1.5 units above it, and
  falls onto it.
- **Draft direction not shown for the host.** The direction arrow was part of each player's button text, changed with
  `UI.setValue`. On these per-player buttons (`visibility="<colour>"`) the change reached other players but not the
  host, who kept the plain «Готов передать карты». The button text is now constant, and the direction
  (`←  по часовой` / `против часовой  →`) is a separate line above the buttons. It is shared by all players and has no
  visibility restriction.
- **Steel and titanium value on player boards.** Right-clicking the steel or titanium value and entering a new price
  (e.g. 3 instead of 2) saved the number but updated the wrong buttons. Steel overwrote the heat cost label, and
  titanium changed an invisible button. The value on the board stayed 2/3. Both now update their own labels
  (`Button.Steel` / `Button.Titan`) in all five player zone scripts.

## 2026-10-03

### Fixed

- **Total city counter** («Всего городов», `Counter.8df3e7`). The old script counted cities only inside two scripting
  zones. The Mars zone (`f83d45`) floats about 20 units above the table, and the second zone (`62b7cb`) covers only the
  colony area, so the counter stayed at 0. It now counts every object with the description «Город» anywhere on the
  table: Mars, Ganymede Colony, Phobos Space Haven, the Venus board and the Capital tile. It recounts one second after a
  city tile is dropped, deleted or put into a container, and on load.

### Added

- **Mars-surface city counter** («Городов на поверхности Марса», `Counter.d6dfbb`). Same script with
  `ONLY_MARS = true`: a city counts only if it lies within the Mars disc on the board, so off-Mars spaces and Venus
  are excluded.

## 2026-10-03 — baseline

- Original scripts of «Покорение Марса [Rus Scripted]» (Steam Workshop 3389459032), used as the rollback point.
