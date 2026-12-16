# Steam Cultivator — v0.9.17-DEV

**v0.9.17 — Individual duel arena (visual stage 1).** Standard Battles → Duel actions now open a retained-canvas arena for Sparring, Competitive and Lethal duels. The selected character appears on the left, with both cultivators' pre-duel realm, power, sect and role above the arena. Simple lunges, slashes and sparks illustrate the encounter. Choose Normal, Fast ×3 or Skip to Result, then Continue to return to the game.

Combat still resolves once through the existing engine. This is an illustrative replay, not a turn-by-turn combat simulation: health, Qi and attack choices are not introduced yet. The final report shows the actual saved result and consequences. Skipping or closing the replay does not reroll combat, duplicate rewards or reverse a completed duel. The existing Battles report remains available afterward.

World progression pauses during preparation and presentation and resumes when the arena closes; a pre-existing manual pause remains paused. In-flight simulation work finishes before the duel starts. NPC-only battles remain on their existing autonomous path. Team battles, army clashes and special political confrontation presentations are outside this first stage.

No save migration, new module or dependency is required for this release. Existing schema-9 and schema-10 saves remain compatible. Close the old game and retain a backup of its complete cache before upgrading.


**v0.9.16 — Stage 3 lossless relationship storage.** Fresh worlds use a compact primary-key table for relationships. Every directional pair and opinion field is retained. No NPC opinions are deleted, capped, merged or forgotten. The previous scheduling, regional news, retention, indexes and SQLite durability settings remain in place.

Existing schema-9 worlds remain playable without a startup rewrite. To convert your latest save, close the game and editor, retain the original cache as your backup, then run **Optimize Relationship Storage.cmd** in this release. Alternatively:

```text
python storage.py --relationships-copy "cache/world.relationships.db"
```

For another installation, add `--cache "D:\path\to\cache"`. Conversion uses a consistent SQLite backup and writes only to a private working copy. It checks every relationship value, preserves explicit relationship indexes, and validates/compacts the completed world before publishing the requested new file. It never replaces world.db or an existing output. Allow several minutes and enough temporary disk space for the working copy and compact output. Interruption leaves the original intact; an incomplete scratch file is not a playable output. Restart with a new output name if needed.

To use the result, create a fresh installation with an empty cache folder and place the output there renamed `world.db`. You may also copy `recent_lookups.json` for the recent-profile picker. Do not mix the converted database with old world.db-wal, world.db-shm or journal files. Keep the original closed cache separately. Do not run the original installation and new installation against the same cache.

Converted/new worlds use schema 10 and require v0.9.16 or newer. Older releases reject them. Reverting requires your untouched schema-9 backup. This operation does not advance world time, apply retention cleanup, or reset queued simulation work. No new module or dependency is required.

**v0.9.15 — Stage 2 regional news and physical carriers.** New notable action reports start only in the region where the event occurred, including upset victories and high-importance action events. They no longer jump automatically to other regions or a distant participant's sect headquarters. Witness effects, victory rewards, and reputation amounts are unchanged.

During an existing NPC social action, each participant can share at most two eligible reports with the person physically present. The World news conversation also exchanges eligible reports with the player. No rumor is sent merely because someone arrives. Each speaker checks only their 32 most recent known event IDs, prioritizing significant reports from the last six Heavenly days. Hidden, unsupported/legacy, archived, future, and already-known events are excluded. Information may travel onward with subsequent carriers; arrivals do not create regional rebroadcast queues. There is no extra NPC decision loop or per-NPC rumor ledger.

Existing memories and already queued deliveries are retained. Consequently, old worldwide deliveries may still finish after upgrading. The 25-entry routine history and 170-report retention rules remain intact. World-visible ascension warnings and existing political notifications/World History visibility are unchanged; browsing World History does not teach every NPC its contents. `Retention` log lines now also count `traveler_reports` separately from queued news deliveries. No schema migration or new dependency is needed. Keep a backup of your closed cache when upgrading.

**v0.9.14 — Stage 1 retention maintenance.** Completed backfills no longer waste catch-up maintenance slots. Eligible secondhand reports are removed in indexed groups of at most 256 per actor/job, with no-replay guards committed atomically. The existing target of 170 Local reports, six-day grace period, protection for propagating news, 25 routine activity entries, and all meaningful relationships/direct memories remain unchanged. Maintenance budgets are soft checks between bounded jobs, not hard disk-I/O deadlines.

`Logs/performance.log` adds periodic `Retention` summaries: maintenance jobs, news deliveries, Local reports removed, maintenance work milliseconds, and oldest queued maintenance age in Heavenly days. Deliveries include reports that need no trimming; these counters are diagnostic, not a count of unique events or NPC decisions.

This release does not change news distribution, relationships, simulation scheduling, SQLite indexes/schema, synchronization durability, or WAL checkpoint policy. It does not guarantee that database growth is fully bounded. Large existing cleanup debt is best handled with the existing offline `--optimize-copy` tool, which validates and compacts a new file without replacing the input. Close the game and editor first. Do not overwrite a newer save with an older optimized copy.

**v0.9.13 — Sect Membership & Politics dashboard.** The window now groups membership, treasury, council confidence, mentorship, council support, career advancement and public political warnings into labeled dark panels. Wide windows use two columns; narrow windows stack panels. Existing controls remain available, with a persistent feedback/refresh footer. Council selection, the requested position, payment input and report scroll position survive refreshes. The widget tree is retained rather than rebuilt. Closing during a refresh does not reopen the dialog, and its delayed UI callbacks are canceled when it closes. No decorative artwork or new UI dependency is required.

Mentor information distinguishes the ordinary council-support chance from mentorship eligibility. The payment field is explicitly a Spirit Stone offer, not a count of backers. Application buttons explain known blockers; existing backend validation remains authoritative. Disciple capacity displays living disciples, matching the existing application rule. Salary and membership timers show active-play time at the last refresh; use Refresh sect affairs to update the snapshot.

**Fresh player progress:** newly created normal offline players start with zero completed missions. Their initial sect-point allowance stays within the existing 0–600 range. Initial balance adjustments are no longer described as sales or rebirth. Actual mission rewards continue to add points and increase the completed-mission count. Existing profiles keep their balances and mission counts; no earned progress is reset. Developer-customized mission counts and autonomous NPC generation remain supported.

Political rules, mentorship eligibility, salaries, mine income, simulation scheduling and the SQLite schema are unchanged by this release. Close the game/editor, extract to a new folder, and copy your entire closed cache when upgrading. Keep your previous installation as a backup. The v0.9.12 retention improvements below remain in place.

**v0.9.12 — bounded retention during simulation catch-up.** NPCs now keep 25 recent routine activity entries and a target of 170 secondhand Local reports. Significant structured milestones, direct memories, existing relationships, and player history are preserved. Reports younger than six Heavenly days or still propagating remain temporarily protected. One bounded round-robin maintenance job runs even while simulation time is pending; ordinary updates can do up to eight jobs within their existing time budget.

Ordinary notable news now travels within its region and to the participants' sect headquarters. Major events and exceptional victories still travel worldwide. Existing queued news is honored. Each news batch teaches at most 128 previously uninformed recipients; unfinished deliveries persist and cannot duplicate relationship effects. NPC scheduling, travel, politics, armies, payroll, population, indexes, and WAL checkpoint behavior are unchanged.

**Upgrade:** close the game and editor, retain your old installation, and copy the entire closed cache into this release. An existing populated save gets a consistent backup named `cache/migration_backups/before_retention_25_170_*.db` before a small, additive policy table schedules a resumable cleanup pass. Schema version remains 9. This backup can briefly lengthen first startup and takes disk space. Old versions do not enforce the new policy; use the backup if reverting. No live VACUUM or mass relationship deletion runs. The offline `--optimize-copy` command below applies the new limits to a validated compact copy without advancing time or replacing your original.

**v0.9.11 — simulation read efficiency and load diagnostics.** Within a transaction, unchanged profile JSON is strictly decoded once and field reads reuse a bounded private cache. Raw profile queries are reused inside a stable transaction and invalidated by every database write, including salary credits and direct SQL edits. Mutable results remain isolated and transaction completion or rollback clears the cache. Membership checks reuse existing records. NPCs travelling to a selected sect mission retain the offer and complete it on arrival if it is still valid and feasible. Higher-priority duties can supersede it; changed sects, expired offers, injuries, or interrupted trips are rechecked. Existing military polling, action frequencies, and mission cooldown rules remain unchanged.

`Logs/performance.log` now records Map, Population, Campaigns, Leadership, Relationships, People here, World History, and profile-card loads. `worker_wait_ms` measures waiting to start background work (including queued view replacement); `data_ms` measures background data preparation; `delivery_ms` measures waiting for the main thread to receive the result; `apply_ms` measures the GUI update callback; `total_ms` spans the measured request through callback completion. Apply time does not measure the operating system's final screen paint. Status distinguishes successful, failed, hidden, superseded, and render-failed view requests. Query text, profile contents, and API keys are not included in these records.

Simulation summaries approximately every 30 seconds report committed NPC turn checks (including duty/travel checks) and event-loop iteration counts, total and maximum batch duration, and queued active-play seconds. Slow SQLite transactions and snapshots (250 ms or more on workers) report their phases. WAL checkpoint/reclaim diagnostics remain. GUI diagnostics use a bounded background logging queue; if saturated, diagnostic records may be dropped to keep gameplay responsive. performance.log rotates at approximately 512 KiB and retains one previous file.

No save schema migration is required. Keep the entire closed cache when upgrading; retain the old installation as a backup. Existing NPCs gain mission intentions only when choosing a new mission trip.

**v0.9.10 — WAL disk-space recovery.** Large temporary WAL files are now reclaimed by SQLite in the existing checkpoint worker once they reach 64 MiB and their frames have been copied. A zero lock-wait timeout makes reclaim defer if an active reader or writer prevents a safe reset. This is a reclaim threshold, not a hard cap: an active transaction or long-running reader can temporarily exceed it. Reclaim successes and persistent deferrals are recorded in performance.log. No vacuum, manual file deletion, weakened durability, or simulation-data trimming is used. The path caching and GUI responsiveness fixes from v0.9.9 remain.

Close the game and editor before moving saves. Copy the entire closed cache, including any SQLite sidecars; never delete world.db-wal while the game is running. Existing v0.9.9 saves need no schema migration.

**v0.9.9 — post-cultivation responsiveness.** Running worlds reuse their resolved database path for reads and writes. Background WAL checkpoints follow committed changes and retry reader-pinned pages without repeated idle maintenance. Cultivation retains its short batch interval; older queued simulation continues in bounded background batches with a small scheduling gap. The World header shows remaining catch-up days after cultivation finishes. No queued time, NPC actions, payroll, travel, or campaign work is discarded, and SQLite durability remains unchanged.

For v0.9.8 saves, this release requires no schema migration. Close the game and editor, extract to a new folder, and copy the entire closed cache (including SQLite sidecars, if present). Keep the old installation and cache as a backup. Large existing backlogs still need processing; this update keeps that processing responsive rather than instantly skipping it.

Choose **Cultivate (+1 day)** on the Cultivator tab at a public pavilion site or your sect headquarters. Your cultivator gains power immediately and the whole world advances one extra Heavenly day through the regular simulation. All player profiles in the save share five minutes of active-play recovery. You can keep playing during recovery. Journeys, encounters and military assignments still apply. Competitive and lethal duels can also teach 1–3 power against an equally strong or stronger opponent, once per opponent per Heavenly day. An uninjured survivor can learn from a closely matched loss.


**World map armies.** Orange A flags show attacking troops, blue D flags show defenders. The number is the troop count at that marker. Hover for the sect and location. Select a flag or use **Find an army** to set a travel destination. Moving units show their progress on the road. Selecting them sets their journey destination; use the usual travel button to move. Population and People here cards distinguish reputation rank from council office and mentorship.


Use **World → Pause simulation** to browse the same world while the clock is paused. Previously earned catch-up time is retained. World History reads independently of player actions. Log shows the latest 64 KiB of the daily file. On local Windows disks the running game uses SQLite write-ahead logging so committed history remains readable during writes. Close the game before copying the entire cache, including any SQLite sidecars. A delayed GUI event loop or slow history read is recorded in `Logs/performance.log` for diagnosis. Existing small mines receive their higher yield on world initialization, from the next payroll onward.

Sect councils yield between reviews during simulation catch-up. Before starting an offensive the treasury must cover mobilization, ten rounds of supplies, one payroll, wage arrears and occupation upkeep. Autonomous leaders compare the available fighting strength on both sides. Cautious leaders require a larger advantage. A cash-starved attacker withdraws at its next field turn. A settlement protects the two opposing sects for two active hours and defers both councils’ ordinary policy reviews for at least one hour. Existing treaty deadlines carry over. Developer force mode remains available for testing.

## Pavilions and immortal ascension

For an existing world, close both the game and editor. Extract this release into a new folder and copy the **entire closed cache** beside the scripts. First launch creates a SQLite backup before upgrading the world to schema 9. Keep the original installation for rollback.

* Open **Pavilion** at your own sect seat to spend sect points. Visit Jade Market, Snowfall Village, Red Canyon, Mistwood Valley, or Reed Village for public trade in Spirit Stones. Wanderers can buy and sell there. Herbs and cauldrons are supplies for future alchemy.
* Use a Qi Gathering Pill or Meridian Cleansing Pill in Pavilion when injured to shorten the remaining recovery by 15% or 50%. Every Qi Condensation → Foundation Establishment attempt consumes a Foundation Establishment Pill. The optional Heaven-Defying pill improves ordinary attempts through Mahayana → Tribulation Transcendence.
* Sect mission successes increase the completed mission count and award the listed stones and standing. Adventures occasionally yield 10–20 Spirit Stones. NPCs travel to shop according to needs, available funds and personality.
* A qualified Tribulation cultivator needs a Dao Integration Pill. In **Breakthrough**, you can first gather protectors and let them arrive. Starting consumes the pill. The ascender stays at the site for five Heavenly days (25 active minutes at default speed). Survive the ritual to become immortal. Rival councils can dispatch raiders. Only raiders who reach the site and get past its protectors can interrupt it. Interruption inflicts a major injury.
* Follow an active ascension in **World → Campaigns** or view its record in **World History**. The pill is available through Developer Tools for this release. Its ordinary acquisition is reserved for future inheritance expeditions.
* In **Developer tools → Living World Debug**, load world choices, select the command and its participants, then apply it. Campaign targets list the objective, site and owner. Force mode can select a campaign or coup stage. Opinion changes are directional and do not create a conversation. Each command makes a SQLite backup in the chosen cache.


## Inter-sect campaigns and diplomacy

Close the game and editor. Extract this release into a new folder and copy your entire closed cache alongside the scripts. Startup upgrades older campaign saves as part of the migration to schema 9. Keep your original installation and cache for rollback.

World → Leadership defaults to your selected cultivator’s own sect. In Member roster, the row marked **You** comes first on page one. You can still select another sect.

Open **World → Campaigns** to review objectives, fighting strength at the objective, casualties, diplomacy, holdings and upkeep. Refresh updates the board. Choose an order and target, then select Issue order. Available orders follow your current role. A disciple can volunteer, report to muster, march, choose a stance, issue a lethal challenge, or withdraw. Elders can propose campaigns and direct their detachments. A master can commission a commander, conduct diplomacy, negotiate peace, and post or relieve garrisons. A field commander issues army-wide orders.

Councils may target a mine, a pass, reparations or a headquarters. A pass starts under the nearest founding sect. Mobilization costs 600 Spirit Stones and requires a majority of elders or an explicit master override. Overruling a failed vote costs 30 council confidence and 30 respect with each voting elder. Embassies cost 200 stones. Goodwill can lead to a defensive alliance. Alliance renunciation and peace terms impose a truce.

NPCs answer invitations according to courage, personality and relative strength. Participants must physically reach muster, travel to the objective and be fit to fight. Settlements record territorial or monetary concessions in World History. The map shows the holder of a pass or seat separately from its mine owner. A displaced sect uses another holding or takes refuge at Jade Market. Founding, extinction and inheritance expeditions are outside this release.

## Earlier territory and economy release

The v0.7.0 release introduced schema 7 and the shared treasury.

World → Map now has nine districts. Select a headquarters to inspect its small home mine, or visit the four frontier lodes. Each frontier has two approach roads, a pass, a hold and one large mine. Local wardens travel to their posts. Mine ownership is tracked separately from headquarters.

Open Sect management to see the treasury, income, payroll, arrears and council confidence. Every founding sect receives 10,000 Spirit Stones once. A small mine produces 18,000–22,500 stones per two hours of active play and a large mine produces 25,000–35,000. Each mine has a fixed yield for the world, deposited in four installments if owned by a sect.

Whole-period salaries are 20 for members, 50 for direct disciples, 200 for elders and 500 for the master or acting master. Partial payments are proportional, and outstanding wages stay on the books. Repeated short payrolls reduce respect for the master and increase departure pressure during ordinary NPC membership reviews. Loyal members stay. The council can remove a master after sustained loss of confidence, triggering the existing succession process.


## Previous releases

### v0.6.6 offline origins, profile windows and Pavilion categories

New offline player characters use their saved 20-digit local ID as a generation seed. Their realm, power, general reputation, talent and traits are drawn as cultivation attributes. Starting general reputation is 0–50 and the saved reputation adjustment starts at zero. World NPCs use the same offline generator, with world-specific population weights, sect placement and calendar. Cultivation, mentor training, adventures and duel rewards continue from saved state.

The new offline_generator.py module owns local creation, validation and lookup. The existing generator.py module handles Steam inputs and shared cultivation rules. The developer editor retains manual overrides and compatibility inputs. Old local characters retain their saved power, fame and history; older combined reputation adjustments are not labeled as duel results. Steam creation keeps its Steam-based scoring.

Click a World cultivator to open their scrollable profile. The profile window reuses the same canvas, keeps conversation controls near the top, and refreshes a reply in place. The Martial Pavilion separates Pills, Weapons, Treasures, Talismans and Sell treasures with gold section headings.



## Leadership portraits and spoken contacts

World → Leadership opens on the council hierarchy. Gold marks the master or acting master, silver marks elders, and jade branches connect direct disciples to their own mentor. Click a portrait to open the cultivator. Arrow keys select a portrait and Enter opens it. Use the horizontal scrollbar or Shift + wheel for wider councils. Choose Member roster for the full paginated list.

Illustrated portraits come from a shared set of sixteen. The same character keeps their illustration across promotions and restarts. The chart reads current offices and mentor assignments from the save.

World → Relationships lists cultivators you have actually spoken with. Rumors, sect missions and other events still affect NPC opinions before you meet. The Cultivator card shows your sect rank. The Sect tab shows the exact sect reputation points. The local player creator writes its generated source stats to the command log. Steam source stats still appear on Steam profiles.

This release uses the same database format as v0.6.4. Close the game and editor before copying your existing cache into the new folder.

## Stable scrolling across the main tabs

People here and Leadership use the same single drawing surface as Population. People here preserves the first visible surviving NPC during arrivals and departures and holds new snapshots while a profile link or scrollbar is pressed. Leadership retains its officers and paginated members.

Cultivator keeps its Adventure control and progress bars in a fixed header. The details underneath, Sect and its mission board, Pavilion, personal History and duel results update their cards in place. Gold links support mouse clicks or Up/Down and Enter. Unavailable goods have no Buy action. Pavilion verifies the displayed item, price and character before a transaction. Use Copy report in Battles to copy the full duel report. The Log keeps its reading position as output arrives.

Close the game and editor, extract the ZIP to a fresh folder and copy your entire cache beside the scripts. v0.6.4 uses the same database format as v0.6.3.

## World cards and political history

Population, Relationships and World History use scrollable cards with retained text and profile links. Click a gold profile link or focus the list, use Up/Down to select a link, and press Enter to open it. Returning to a page preserves the scroll position. Changing a page or search starts the list at the top.

Population and the full cultivator profile show overall power, sect office and sect reputation rank. Office tells you who holds authority or has a mentor. Reputation rank describes personal standing and discounts. Nearby people also display special offices and direct discipleship. Injured cultivators show their current adjusted power.

World History supports the politics filter and searching by sect. New succession and takeover reports identify the sect and the incoming leader's position at the time of the change. Older political events display the recorded sect wherever available. The original wording of past reports is preserved.

The earlier portrait release used schema 6.



## v0.6.2 Storage retention

This patch preserves the v0.6.1 scheduling, indexes, World refresh behavior and fifteen-module structure. It adds storage retention; it does not implement part 4.

- NPCs keep their latest **25 routine activity entries** in the frequently updated profile (updated in v0.9.12). Structured significant outcomes are kept separately: breakthroughs, rebirths, upset/lethal duels, adventure discoveries or reputation changes, injuries/deaths and mentor achievement rewards. Current resources and character state are unchanged. Player activity retains its existing policy.
- Existing untyped NPC messages cannot safely be classified by narrative wording. Older ones are preserved in a one-time legacy archive outside the hot profile. The History view merges recent activity, significant milestones and these older records. New routine messages do not grow that archive.
- NPCs retain their latest **170 secondhand Local reports** (updated in v0.9.12), with temporary exceptions while news is still propagating or less than six Heavenly days old (30 active minutes at the default calendar pace). Small background jobs remove eligible excess reports, including during catch-up. The offline copy tool can finish eligible cleanup immediately. Direct memories, official sect reports, relationships, participant achievements and significant World History remain.
- Before a report is forgotten, its event is permanently marked as archived for relationship effects. Rehearing it can restore the text but cannot award respect, fear or hostility again. Existing relationships are never deleted or reset by this update.
- The duplicate per-witness effect ledger stops growing. Its old redundant rows are retired in bounded batches, with legacy replay guards preserved until safe to remove. All existing indexes remain; new indexes support memory retention and expired duel cooldowns.
- JSON uses compact whitespace, without compression. Ordinary event expiration and the 100-event cleanup limit from v0.6.1 remain in place.

**Upgrade:** close the game and developer editor, keep your old installation, and copy your entire cache into a new v0.6.2 installation. Startup creates a consistent SQLite backup at `cache/migration_backups/before_storage_retention_*.db` before upgrading to **schema 6**. The first startup can take longer to create indexes. Profile/memory cleanup then progresses in small, resumable transactions. v0.6.1 cannot open schema 6; use the pre-upgrade backup when reverting. Backups consume additional disk space and are not automatically deleted.

### Reclaiming physical file space

Deleting records frees pages for reuse; it usually does not immediately shrink `world.db`. The game never runs VACUUM automatically or on its GUI thread.

For an existing mature save, close the game/editor and run this from the game folder:

```powershell
python storage.py --optimize-copy "cache/world.optimized.db"
```

This uses SQLite's backup API to make a private copy, finishes currently eligible retention without advancing simulation time, and validates a compact output. It can take several minutes for a large save and needs temporary disk space for copies. It never replaces the original database or an existing output file. Entries still protected by active news propagation or the six-day grace period remain.

If retention is already complete and you only want compaction:

```powershell
python storage.py --compact-copy "cache/world.compact.db"
```

Both commands print the original/output byte counts on success. To use the result, keep the original cache as a backup, copy the cache to a separate installation, and use the validated output as that copy's `world.db`. Do not pair it with the old database's journal/WAL/SHM files. Interrupted tools leave the original intact; use only the final output filename, not an `.incomplete-*` staging file.

Meaningful milestones, direct major memories and financial/political history can still grow. This is not a fixed-size database, and no thousand-hour runtime guarantee is implied.


## v0.6.1 World performance fixes

This patch addresses the shared-world loading bottlenecks found in v0.5.2/v0.6.0. The 2,500-NPC simulation, authoritative journeys, encounters, sect politics and incremental People here rendering remain in place.

- Nested database operations reuse the current transaction's path and connection. Alternate cache folders are still validated; they cannot accidentally share a transaction.
- GUI simulation ticks have a **100 ms soft work budget**, checked between complete scheduler actions, plus the existing 200-iteration limit. Transactions never yield halfway through an action. Remaining active time is saved as pending work, and the GUI requests another tick after 10 ms while work remains. An individual action, commit or housekeeping pass can exceed the soft budget.
- NPC social and duel decisions fetch relationships only for nearby candidates using the existing pair index, avoiding a full relationship-table scan.
- Map reads check only the requested actor for a missing affiliation. Full population attachment remains a startup/initialization operation.
- If a World tab is requested while another action is busy, the latest requested visible tab is retried after completion using its current filters/page. Intermediate requests are coalesced; the retry does not reopen a tab you have left.
- Windows uses its sleep-excluding active-time clock. Processing delays longer than a minute are retained rather than mistaken for computer suspension. Closed-game time and encounter-choice waiting remain paused.
- Event cleanup has supporting SQLite indexes and removes at most 100 expired routine events per pass. A large cleanup resumes on following ticks. Significant history and rewarded achievements remain protected.

**Upgrade:** close the game/editor, extract this version into a new folder, and copy your entire existing `cache` folder beside the scripts. v0.6.0 saves retain schema version 5; startup only adds compatible indexes, without rebuilding the world or resetting profiles. Older supported saves follow the existing backed-up migrations. Do not run two writers against one cache.

The original fifteen Python modules are retained. This patch does not introduce part-4 gameplay.

## Sect expansion, part 3: membership and internal politics

Open **Sect → Membership, mentorship and sect politics**. This window is refreshed after your actions or with its Refresh button, so background simulation does not replace controls you are using.

- **Choose a sect:** player creation and the developer local generator offer only the world's twenty chartered sects. Each choice previews living member count, current master (including acting master), and elder count. New local players start at that headquarters. Existing unlisted memberships receive a one-time choice that transfers their current sect standing and retains currencies, inventory and history.
- **Leave and join:** travel to the destination headquarters to join. Voluntary changes have a two-hour active-play cooldown; returning restores that sect's saved standing. Ordinary departures cost 5 trust and respect with former members; leaving an office or mentorship costs 15. Offices, council promises and mentor ties are relinquished. A newly joined sect starts standing from the character's realm. Former memberships remain archived. Wanderers have no sect missions.
- **NPC membership:** dissatisfaction is reviewed every 4–8 active hours. A dissatisfied ordinary member has a 4% departure chance per review; office holders/direct disciples 0.5%, and ambitious holders 0.1%. Loyal NPCs never voluntarily leave. Wanderers occasionally seek membership and physically travel to headquarters before joining. Loyal players retain freedom to leave.
- **Direct disciples:** meet a current elder or master, then apply. Selection weighs talent, verified achievements, compatibility and standing; the mentor must be stronger. Elders have two places, masters three. Training grants 3–7 power every ten active minutes; breakthroughs still use the normal requirements. Verified mission success can earn 10 Spirit Stones, breakthrough 30, and a victory at least two realms above the disciple 100 plus 25 per additional realm. Gifts come from the mentor's actual wallet and each achievement is rewarded only once. NPCs use these same checks.
- **Salaries:** direct disciple 50, elder 200, master/acting master 500 Spirit Stones per 30 active-play minutes. Only the highest role pays. Appointment starts a new pay period; death or loss of eligibility stops pay. Closing the game and paused encounter time earn no salary. Stipends currently use a dedicated issuance ledger; sect income and territory funding can replace the funding step in part 4.
- **Council appointments:** elder applicants need at least 1,200 sect standing, sufficient strength (80% of the weakest current elder), an available council seat and backing from at least half the other council members. Master applicants must be elders/acting masters or guardians with at least 5,000 standing, and meet the backing/strength checks. A legitimate living master cannot be displaced through an ordinary appointment application.
- **Succession:** after a master's death or departure, the strongest living elder becomes acting master. The normal council decision is due after 90 active minutes; a qualified, backed candidate can request a decision in ten minutes. Selection weighs strength, sect standing, loyalty and support. The player can win either office. These durations are balance constants in `gamedata.py`.
- **Council support and bribes:** meet the council member to request backing. A zero offer is a normal request; accepted bribes transfer real Spirit Stones. Refusal may expose the offer and cost standing. Failed requests have a ten-minute cooldown. Schemers are most inclined to bribe, ambitious NPCs next, loyal NPCs least; Loyal members never knowingly back a betrayal.
- **Takeover plots:** eligible schemer/ambitious NPC elders may gather support for 30–60 active minutes, followed by 10–20 minutes of preparation and public warning signs. Bribes, possible assassination of a physically present loyal NPC elder, evidence and council opposition affect the outcome. Private organizers remain hidden until enough evidence is learned or an open conflict begins. Ordinary sect reports appear in conversations and Sect affairs; major political outcomes enter World History.
- **Intervention:** attend headquarters to investigate, warn, accuse, negotiate, back a challenger or defend leadership. The interface shows chances and consequences. Two pieces of evidence are needed for a persuasive accusation/warning; failed unsupported claims cost standing. NPC councils can resist without the player's involvement. Armed conflicts have three confrontations, with real travel, injuries and deaths. Player participation in lethal combat requires explicit confirmation; choosing no fight never initiates an off-screen player duel.

Full inter-sect war, diplomacy, territory conquest and major inheritance expeditions are reserved for part 4. Stable sect/actor IDs, departure records, council campaigns, evidence, political facts and salary ledgers are separate SQLite records. No extra game modules were added; the original fifteen-module structure remains.

## Upgrade to v0.6.0

Close the game and developer editor. Extract the new package into a separate folder and copy your existing **entire `cache` folder** beside the new Python scripts before launching. Keep your old installation as a fallback. Do not launch both versions against the same cache.

SQLite schema 5 upgrades the existing world in place and first creates a database backup under `cache/migration_backups/before_sect_politics_*.db`. NPCs, IDs, locations, prior memberships and balances are retained. Older versions cannot open schema 5; use the pre-upgrade backup with the older installation if rolling back. The package contains no saves, logs or API keys.

## v0.5.2 interface fixes

World → People here now retains rows by NPC ID. Background activity changes update the existing label; only arrivals and departures create or remove rows. The visible scroll anchor is preserved after layout, mouse presses defer list updates, and outdated polling results cannot overwrite a newer filter/page/manual refresh. An unchanged encounter banner is no longer redrawn on every tick. All widget changes remain in main-thread callbacks; workers return data only.

The Heavenly Calendar is displayed with an explicit separator, for example **Year 3,200  |  Day 4**. This formatting remains in v0.6.0.

The v0.5.2 UI fixes remain in this release. Follow the v0.6.0 upgrade instructions above.

## Earlier expansion: part 2

**World → People here** lists available living NPCs at your location, with name filtering, pagination and automatic refresh. Open a profile to talk or set up a duel. Global profiles, history and relationships remain browsable at a distance, but conversation requires co-location and checks again when clicked.

Every cultivator is either present at a location or travelling. An active journey overrides the saved departure point: its traveller is not available at either endpoint. NPCs use the same timed roads as players, and conversations, missions, adventures, breakthroughs, pavilion transactions and battles check physical availability in the service layer. Missions name saved map locations; return there to complete an offer. Mission rewards and real-time cooldowns keep their existing rules.

NPCs choose cultivation, missions, adventures, travel, duels and social activity. Dominant and secondary personalities weight those choices; injuries, low Spirit Stones, relationships and nearby people also matter. Cautious travellers favor safer routes, loyal travellers favor returning home, and competitive personalities seek more duels. NPCs train, earn actual rewards, develop relationships and can die. NPC combat targets other NPCs; it never initiates an unwarned off-screen duel against a player.

**Battles** offers three duel modes:

- Sparring: always nonlethal, no injury, theft or reputation awards.
- Competitive: always nonlethal; the loser has a 5% chance of temporary injury.
- Lethal: explicit confirmation in the GUI; the loser has a 15% chance of death, otherwise an injury. Existing loot rules apply here.

Competitive/lethal rematches between the same pair have a one-minute active-play cooldown. Existing realm-gap reputation rewards are applied once. A win against someone at least two realms higher becomes notable news. Team battles keep their existing rules, with co-location and injury guards added.

Temporary injuries reduce effective power by 20% for ten minutes of active world time and block dangerous activities. They do not reduce lifespan by themselves. Conversation, browsing, travel and sparring remain possible. Sect-mission injuries retain their original lifespan loss and can still be fatal; they also cause temporary impairment if survived.

**Road encounters:** route danger affects the encounter chance. Fastest/Safer routing is selectable. Player encounters pause the entire world and all journeys until a choice is resolved. Retreat safely cancels the trip; Escape shows its success chance and causes injury/return on failure; Fight shows its victory chance, awards 25 Spirit Stones on success, and a defeat has a 5% death chance. The pending choice survives closing/reopening. Closing the dialog leaves the world paused; use the World encounter banner to reopen it. NPCs resolve their road choices autonomously, without pausing player time.

**News and recognition:** actual actions create immutable outcome records with actor IDs, realm/sect/office snapshots and location. Witnesses learn first; notable news spreads geographically. Learned consequences apply once and cannot award duplicate general reputation. Trust, respect, fear and hostility remain separate; witnesses react more strongly to the killing of a sectmate. Conversations recognize known deeds, public fame, sect offices and guardian-level standing. World news dialogue uses what that NPC has learned. Relationships show the latest known deed behind the relationship.

Major combat/adventure chronicle publication uses a 30–90-minute active-play interval. Actual leadership changes and major political crises are also reported when they occur. The interval creates no invented wars or catastrophes. Routine errands have a small witness audience and expire from the shared event ledger after one hour of active play; personal activity summaries and accumulated relationships remain. Significant events are retained.

Schema 4 adds injury, encounter, news, event-fact and rematch records and backs up schema 3 before migration. Keep your existing cache; no new world is required. Part 3 now supplies internal succession, mentor progression, support factions and civil conflict as described above. Inter-sect warfare and inheritance expeditions remain for part 4.

## Earlier foundation: part 1

Open **World** for four tabs: Population, Map, Leadership, and Relationships.

- **Map:** a fixed 40-location starting region in five districts. Twenty headquarters have fixed sites; sect identities are saved for your world. Click a location to preview the full route and total travel time, then Travel. Adjacent local roads take 15–35 seconds; inter-district roads take 80–95 seconds. Multi-road journeys are capped at 100 seconds total, distributing time over their road segments. A moving marker shows your progress. Travel pauses on closing and resumes from SQLite; it does not catch up offline. Route danger now affects encounters (see part 2).
- **Population:** existing NPC IDs, profiles, balances, ages, and mission records are retained. A 2,000-NPC world receives 500 more NPCs, including 250 wanderers. New worlds have 2,250 sect members with varied sect sizes and 250 wanderers. Existing affiliations are preserved rather than redistributed.
- **Leadership:** each populated starting sect receives one master and a council of 3–6 elders, limited by available membership. These are stored offices, separate from reputation titles. Initial offices go to the strongest living NPCs. Deceased officeholders remain identifiable in the roster; succession is now handled by part 3. The roster has 50 members per page.
- **Direct disciples:** seeded mentors have at most three direct disciples for a master and two for an elder. Selection considers talent, recorded achievements and shared personality. Mentorship is distinct from office and reputation. Player applications and promotions are available through Sect affairs.
- **Personalities:** Ambitious, Cautious, Loyal, Competitive, Adventurous, Sociable and Schemer are independently persisted: one dominant and up to two secondary motivations. Existing Brave/Social/Fearless and other stat traits keep their bonuses and are labeled Traits in character cards. New personalities are shown separately; personalities now influence NPC activities.
- **Relationships:** acquaintances, trust, respect, fear, hostility, last-known locations and remembered conversations. Trust changes through conversation; event knowledge now affects the other feelings and recognition.

Schema 3 adds indexed social, location, travel and event-knowledge tables. A full schema-2 database backup is saved under `cache/migration_backups` before the upgrade. Close all game/editor instances first. Older versions cannot open an upgraded database; retain the old installation or restore the pre-upgrade backup for rollback. No saves or API keys are included in this release.

The foundation features remain; see part 2 above for the behavior systems now connected to them.

## v0.3.1 fixes

The background clock no longer uses the player-action loading routine: it does not disable Lookup, Breakthrough, Adventure or other controls, and does not repeatedly change the status/loading indicator. Visible dates update when the calendar day changes. Actual player actions retain their normal busy protection.

Schema 2 safely renumbers v0.3.0 calendars to Year 3200, preserving structured historical dates and scheduled intervals. Previous conversation transcripts retain their original words and are marked as recorded before calendar renumbering. Close all game windows before upgrading. Keep your existing `cache/world.db`; do not delete it to obtain the new date.

Additional validation rejects malformed clock values, birthdays, lifespans, saved histories, death/incarnation records, NPC realms and chronicle participants with errors rather than passing them into simulation or rendering. Steam key checks reject malformed success responses. Network errors no longer echo exception URLs that could contain API keys. Live Steam credentials were not used in testing.

## Living world and Heavenly Calendar

This update adds a persistent population of **2,500 NPC cultivators, including wanderers and members of 20 generated sects**, stored in **one `cache/world.db` SQLite database**. SQLite is included with Python; no database server or account is needed. The original 15 Python modules are retained.

- **World:** search NPC names or IDs, browse 50 profiles per page, and open a character's profile without replacing your selected player. Living NPCs train, travel and undertake sect duties on saved schedules. Training can lead to breakthroughs; lifespan exhaustion and mission deaths persist. The population is generated once, not regenerated at launch.
- **Talk:** select your player in Cultivator, open an NPC from World, then choose a conversation topic. Dialogue is offline and rule-based, reflecting personality, age, sect, activity and public news. NPCs remember meetings and trust separately for each player. A greeting can improve trust once per world day; the latest 30 exchanges per relationship are retained. This is not free-text AI chat.
- **World History:** a permanent chronicle of major public events, searchable by text and category. Major breakthroughs and prominent deaths are connected to real game outcomes. Involved profiles can be opened from their entries. Hidden events are excluded; rumors are marked as unconfirmed. War and inheritance categories are ready for future systems; this release does not simulate wars or inheritance expeditions.
- **One Heavenly Calendar:** one world day passes per **five minutes of play**, with 365 days per year. Age derives from a saved birthday. Closing the game pauses the simulation; reopening never catches up elapsed calendar time. Long session-clock interruptions over 60 seconds are treated as suspension, not play. Player mission, breakthrough and rebirth cooldowns retain their existing real-time rules.
- **Calendar compatibility:** new worlds start in Year **3200**. Cultivators older than the calendar retain their ages; their birthdays may precede the Heavenly Calendar. Existing v0.3.0 worlds are renumbered to this epoch without resetting elapsed play time, ages, cooldowns or event ordering. A full database backup is saved in `cache/migration_backups` first. Rebirth continues to retain the previous incarnation's record.

## Upgrade safely

1. Close the old game and editor. Keep the original installation as a backup.
2. Extract this release into a new folder. **Before its first launch**, copy your old `cache` folder beside the new scripts. Do not merge two existing world databases.
3. Start `python steam_cultivator_gui.py --offline`, or start without `--offline` to use Steam.
4. The first database access imports legacy profile JSON and `sects.json` in one transaction. Original files remain unchanged. Corrupt or unsupported saves stop migration with a message; no partially imported world is accepted.
5. After migration, `world.db` is authoritative. Later edits or additions to the old JSON files do not overwrite it. Keep the database when updating again; **never delete cache to troubleshoot**, because it now contains permanent world progress.

Normal new characters create database records, not individual JSON files. SQLite may briefly create a journal file. Temporary Steam lookup/achievement caches can still use a small number of auxiliary JSON files. Steam cache sections embedded in old profile records are preserved during migration. API-key settings remain separate and optional.

The database keeps flexible character data in individual JSON-text records with indexed IDs/names, plus separate tables for sects, schedules, world events, relationships and conversations. It does not load or rewrite the whole population for each action. Game actions involving multiple profiles commit together. Developer editing uses revision conflict checks and full SQLite backups in `cache/devtools_backups`; restore stages the selected profile from a backup for review. Use **Choose cache folder** to select another world's directory.

Only one game session may advance a given world clock. A second session is rejected; after an unclean shutdown its clock lease expires after approximately 30 seconds. This is a local desktop world, not a multiplayer server.

## Sect world and missions

The new **Sect** tab beside Cultivator shows the selected character's sect identity, current character title, separate sect reputation/rank, spendable sect points and Spirit Stones. This works for Steam and local characters. Shared identities live in the database sect table; personal memberships, five-offer boards, cooldown timestamps and mission history live in each character record. Names are canonically normalized so the same sect name shares an identity. Boards and rewards remain personal.

### Reputation ranks and starting values

| Sect reputation | Rank | Discounts for original prices <500 / 500–1,999 / 2,000–4,999 / 5,000+ |
| --- | --- | --- |
| 0–199 | Random sect initiate | 0 / 0 / 0 / 0% |
| 200–399 | Sect Junior outer disciple | 5 / 4 / 3 / 2% |
| 400–599 | Sect Outer disciple | 10 / 8 / 6 / 4% |
| 600–850 | Sect Inner disciple | 15 / 12 / 9 / 6% |
| 851–1,199 | Sect Senior inner disciple | 20 / 16 / 12 / 8% |
| 1,200–4,999 | Elder | 25 / 20 / 15 / 10% |
| 5,000+ | The sect guardian and protector | 30 / 24 / 18 / 12% |

Initial reputation by realm is 0, 200, 400, 600, 700, 851, 1,200, 2,500, 4,000 and 5,000, respectively. This is initialized once on first membership; breakthroughs do not subsequently grant automatic reputation. A new sect after rebirth creates a separate membership, while earlier memberships are retained. All pavilion items use the discount based on their original price. Fractional discounted prices round upward, with the same price used for display, affordability and the purchase charge. Selling prices remain unchanged.

### Mission rules

**Go out on a sect mission** displays five persistent offers with randomized variants. Choose one; it resolves immediately, consumes the board and starts a real-time cooldown. Restarting does not reset it. New offers become available after the cooldown. Bodyguards use the existing gendered name/title templates.

| Mission | Sect points | Spirit Stones | Sect reputation | Success cooldown |
| --- | ---: | ---: | ---: | --- |
| Healing herbs | 5 | 20 | 10 | 5 minutes |
| Nearby delivery | 5 | 30 | 10 | 5 minutes |
| Bodyguard | 15 | 100 | 30 | 10 minutes |
| Slay a beast | 15 | 120 | 30 | 10 minutes |

Easy missions always succeed. Hard outcomes are mutually exclusive: 15% failure, 4% injury, 0.08% death, otherwise success. A talent above Regular Martial Body reduces injury by two percentage points to 2%, and death by 0.03 percentage points to 0.05%. The formulas enforce injury/death floors of 1%/0.02%. The bonus applies once, not once per talent tier.

Failure gives no rewards and a 10-minute cooldown; injury gives no rewards and a 15-minute cooldown. Injury removes 10 lifespan years per realm number: Mortal 10, Qi 20, through Immortal 100. It preserves age; insufficient remaining lifespan kills the character. Fatal injury and direct mission death are recorded as killed during a sect mission, block missions and purchases, and use the existing Adventure/rebirth flow. Later mission injuries can also reduce an immortal's lifespan. Success updates the two currencies and sect reputation together; all outcomes, consumed offers and cooldown are saved in the same profile write to prevent replay.

SQLite transactions protect related gameplay changes. Mission rewards, injuries, consumed offers and history commit together; failed actions roll back.

### Skull and game window icon

The character card now shows a transparent skull beside the Death risk percentage. It uses the same 28-pixel, Pillow-optional rendering as the affinities. The supplied Mystical Steam Cultivator image is bundled unchanged at `assets/game_icon.png` and used for the GUI window icon, including the developer editor. Restart the game after extracting the complete update. On Windows, the app declares its own taskbar identity; OS taskbar caches and Python-hosted launchers can still affect grouping. This updates running GUI window icons, not the icon of the Python executable or a desktop shortcut.

The original generated skull PNG is at `assets/icons/status/skull.png`. It was created with the built-in image-generation tool using this prompt:

Use case: stylized-concept. Create a single transparent PNG skull status icon for the Death risk row of a dark cultivation fantasy RPG GUI. Front-facing ivory bone skull, deep dark eye sockets, subtle muted violet rim highlights, compact clean jaw and teeth. Polished hand-painted fantasy UI style with a bold simple silhouette, slightly beveled large facets, crisp dark contour; legible at 28 pixels. Centered, square canvas with generous transparent padding. No crossbones, no blood, no gore, no text, no frame, no badge, no background, no watermark. Match a set of glossy faceted elemental UI icons.

The playable package contains the original **15 Python modules**, nine affinity PNGs, the skull and game-window PNG under `assets`, this guide, and a developer-tools launcher. No test modules, saves, logs, or API keys are included.

## Player-facing local creation and Steam age personalities

### Steam Community inventory treasures

When a Steam-backed profile needs its initial treasure, the game samples public inventories from **CS2, Dota 2 and TF2**. It joins owned assets to their descriptions and chooses a random eligible item name, for example `Steam item · CS2 · AK-47 | Redline`. CS2 candidates are weapons/knives/gloves; the other games exclude obvious containers/keys/tools. Descriptions without a matching owned asset are ignored. This uses read-only Steam Community requests without sending your API key or login cookies, and never trades, consumes or modifies real Steam items.

Private, empty, unavailable, invalid or rate-limited inventories fall back to the normal fantasy treasure templates. Requests run in parallel for the three games with short timeouts and no retries; only their first 1,000 assets each are sampled to limit work. This is not an exhaustive inventory scan or market-price/rarity integration. Imported treasures currently use the normal low-tier fallback valuation in game.

The initial result, including fallback, is saved rather than rerolled on refresh. Existing profiles are upgraded only when their inventory is exactly one untouched recorded starter with no activity/shop history. Earned, purchased, sold, stolen and manually edited inventories are preserved. Local characters never make inventory requests. The cache field `steam_inventory_origin` records the one-time result. Making an inventory public later does not automatically replace a saved starter.

Public Community inventories are an external dependency and can change or reject requests independently of the Steam Web API key. Inventory behavior was verified with mocked responses, including privacy/rate-limit/network failures and saved-state integration; live Steam inventories were not queried during testing.

After **Continue offline**, the lookup screen offers **Create random local cultivator**. One click generates a fresh random name, identity, traits, realm and stats, saves a unique local profile, and displays the new character. There are no editable fields in this creation flow and no Steam calls. Each character uses a fresh random local ID, not a SteamID. The profile remains accessible through the cached-name picker and participates in normal game actions. Creation runs in a worker and disables its button until complete. Existing developer tools remain a separate development feature; this is not an anti-tampering mechanism.

Player-facing random starts are limited to Mortal Body Tempering or Qi Condensation, with power inside the selected realm's range (0–49 or 50–149), at most 50 reputation and at most 600 spendable sect points. Starting mission credits are also capped at 600 earned sect points. Age and lifespan are generated from the starter realm, and Spirit Stones start at zero. These are initial-generation limits, not permanent progression caps. Existing characters are not nerfed, and the developer generator continues to allow all realms and manual values. The starter caps were verified against 500 generated characters and the real GUI creation flow.

Steam-backed characters now receive **Veteran** for an account age of at least 10 but under 20 years: **+70 power, +30 reputation**. At 20 years and above, **Sage** replaces Veteran: **+120 power, +150 reputation**. These guaranteed bonuses do not stack. Account age is based on Steam's account creation timestamp and is re-evaluated at lookup using the game's existing 365.25-day year model. Unknown creation dates receive neither trait. Local character age and birth year do not grant these traits. The local creator excludes them, and the local engine ignores them even if inserted manually into personality settings. Existing Steam personality reputation RNG draws are preserved by appending the new templates.

## Install without leaving old scripts behind

1. Close your current game and extract this ZIP into a **new folder**.
2. Copy your current `cache` folder into the new folder beside the Python scripts. Keep a backup of your original folder.
3. If you previously opted into remembering your API key and want to keep it, copy `steam_api_settings.json` yourself. This is optional. Never share or upload that file.
4. Start `python steam_cultivator_gui.py`, or use `python steam_cultivator.py` for the terminal game.

Use the Python installation that already runs your game. The GUI uses CustomTkinter and the game uses requests. Pillow enables the DPI-aware CTkImage icon path; the native Tk PNG fallback still works without it and avoids CustomTkinter image warnings. Keep the supplied `assets` folder beside the scripts.

## Developer tools

### Realm power ranges and Spirit Stones

Changing **Current realm** in the local character form now sets power to the selected realm's minimum (Core Formation: 300). **Randomize everything** draws a score inside the chosen realm's range (Core Formation: 300–549; 550 qualifies for Nascent Soul). The final Immortal tier has no upper threshold in the engine, so its random creation range is 6,000–15,000; this is not a gameplay limit. You can still enter a manual score, and talent/path/personality/training changes still adjust it, including reaching the next breakthrough threshold. Changing a local profile's realm on the editor's **Profile values** tab also sets its saved power to that realm's minimum. Born realm does not change power. Existing saves are not silently rerolled.

**Spirit Stones** are now shown on Steam and local character cards and in terminal output. They are a nonnegative whole-number balance stored at `wallet.spirit_stones` in the character database record. Existing saves default to zero. Edit the balance on **Profile values → Spirit Stones**, or set a starting balance in the local profile creator. **Edit loaded local profile** also loads and saves the current balance. These controls use the existing validation, backup and conflict protections. Spirit Stones are earned from sect missions but currently have no spending or combat effects; they are separate from sect points and remain unchanged by normal save updates.

### Cached-profile picker and reactive power update

The lookup screen now includes **Cached cultivators**, listing saved profiles by cultivator name. Selecting an entry loads its stored ID automatically. Local and Steam entries are labelled; duplicate names receive a number. **Refresh list** reads the database index without contacting Steam. Autonomous NPCs are listed separately in World. The list also refreshes after a lookup and after closing the integrated editor. Steam-backed profiles still use the normal Steam cache/refresh rules and need a key when Steam access is required. This is a convenient selector, not an offline substitute for Steam data.

In the local profile creator, power is now calculated from the same contributors as Steam mode: `level × 10 + library size × 2 + hours ÷ 10 + talent + path + personality bonuses`, rounded to whole points and clamped at zero. Changing affinity, name, or sect adds no power bonus because the existing game rules do not assign one. Power remains editable: typing a total creates a manual adjustment, while subsequent contributor changes still update it. **Reset power to calculated** removes the manual adjustment. The formula and adjustment are shown below the controls.

To change an existing local character, select its file at the editor's top and click **Load / reload**, open **Generate offline profile**, then click **Edit loaded local profile**. Change its power/talent or other fields and click **Save edited profile**. This creates a backup, preserves inventory/history and current state unless explicitly edited, and rejects concurrent changes to the same profile record. Close the editor and look up the character again. **Create in world** continues to create a new profile, not overwrite the loaded one.

Old local saves keep their previous exact power until edited with these controls; the editor initially preserves that score as a manual adjustment, so opening an old save does not unexpectedly change it. Saving adds `power_offset` to its local settings. Steam profiles retain their normal Steam-derived power rules.

Click **Developer tools** on the main game's bottom bar, or launch **Launch Dev Tools.cmd** (`python steam_cultivator_gui.py --devtools`). The editor still includes profile values, JSON editing, change review, backup/restore, and offline profile generation. You can specify another installation with `--devtools --cache "C:\path\to\cache"`.

The integrated editor opens as a separate window under the same GUI process. It waits for an active game action to finish before opening and blocks further GUI interaction until closed. Look up the character again after editing to load the new values. If using the standalone editor, close the game before saving.

## Where the code lives

Files use clearly marked sections; new public helpers have descriptive names.

| Module | Responsibility |
| --- | --- |
| `steam_cultivator.py` | Terminal entry point and commands |
| `steam_cultivator_gui.py` | Developer creation tab, developer editor window, game controller/views, game GUI and entry point |
| `storage.py` | SQLite migration, transactions, world clock, chronicle queries, cache/key settings, backup and editor conflict protection |
| `generator.py` | Existing character/arsenal/story generation; offline settings, synthetic inputs, local lookup and profile creation |
| `steam_api.py` | Steam requests and profile resolution, including local-name resolution before Steam |
| `steam_profile.py` | Steam profile inputs |
| `achievements.py` | Steam achievement cache and counting |
| `gamedata.py` | Realms, lifespan ranges, elements, talents, paths, items and other game content |
| `gametext.py` | Story/event/battle text templates |
| `progress.py` | Adventure, breakthroughs, rebirth, sect missions, scheduled NPC simulation and conversations |
| `combat.py` | Duels and combat effects |
| `teambattle.py` | Team battles |
| `pavilion_shop.py` | Purchases, sales and shop rules |
| `display.py` | Terminal presentation |
| `logs.py` | Run logs, request counts and key redaction |

The old `devtools.py`, `profile_creator.py`, `offline_profiles.py`, `key_settings.py`, and `affinity_assets.py` are no longer imported or needed. The embedded image archive was removed; icons come from the normal PNG assets. This is why a new installation folder is recommended.

## Features retained

- Offline characters load by their full name or `local:<ID>` with no API key. Creation supports randomized templates and manually selected stats, and writes records into the selected world database. Existing offline save files remain compatible.
- Both local and Steam-backed characters gain the requested realm lifespan on successful breakthroughs, preserving current age and birth year. Successful breakthroughs clear prior lifespan penalties; failed breakthroughs keep their normal penalties. The saved roll survives refresh/restart.
- Affinity icons display on the character card and duel cards. Missing/unreadable icons fall back to readable text with an availability note, and failures are retried.
- Remembering a key is disabled by default. Selecting it opens the explicit plaintext-storage warning. Only confirmation plus successful validation saves it. Offline entry and failed validation do not save a key. The next GUI launch can use the saved key; **Forget saved API key** deletes the file. `--offline` ignores saved keys. Saved keys are never included in profile saves or logs.

## Verification and development

The release is checked with the regression suite plus migration, calendar, scheduler, conversation, rollback and session-ownership tests. A live CustomTkinter smoke test initializes 2,000 NPCs, verifies UI responsiveness, browsing, NPC dialogue, World History, Sect spacing and mission rewards, clock progression, and clean shutdown. Live Steam requests and real credentials were not tested. See the accompanying release notes for the final test counts and measurements.

Tests are kept in a separate developer archive, not in the playable package. To run them, extract them into a separate directory and point `PYTHONPATH` at the game folder. The GUI tests need an available Tk installation; icon tests use CustomTkinter and Pillow. The game never imports those test files.

When sharing your own game ZIP, exclude `cache` if it contains private profiles, `Logs`, `__pycache__`, `steam_api_settings.json`, and `.steam-key-*.tmp`. API key storage remains optional and unencrypted.


## Sect stage-one review patch (2026-11-02)

Preserves v0.2.6-DEV gameplay rules and the original 15 Python modules.
- Sect status labels have a wider column and a visible gap before their values.
- Sect cooldown text counts down once per second on the UI thread.
- Sect registry, membership, board and mission writes report failure instead of accepting unsaved gameplay state.
- Saved mission data is validated before use; invalid data reports an actionable error without resetting reputation.
- Pavilion purchases and sales report failed saves and leave the displayed character unchanged.

Keep your existing cache when upgrading. Do not delete it: it contains permanent characters and progress.
Do not run an older JSON-based game against an upgraded world. Its JSON changes will not update the database.

