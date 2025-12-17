# Project Echo Development Log

## Phase 1: The Foundation (Completed)

**Objective**: Build a robust, data-driven interactive fiction engine with "fake social" elements and real-time immersion.

### 📅 Milestones Achieved

#### Slice 1: The Walking Skeleton 💀
- **Core Architecture**: Established `Bloc` (State Management), `GetIt` (DI), and `Isar` (Local Database).
- **Data Layer**: Designed `Message`, `ScriptNode`, and `GameState` models.
- **Engine V1**: Implemented linear narrative flow (JSON -> UI).
- **UI**: Built the chat interface with message bubbles and input simulation.

#### Slice 2: The Social Layer 📱
- **Feed System**: Created a mock social feed (`FeedPage`) simulating "Moments".
- **Unlock Mechanics**: Implemented logic to unlock feed posts based on story events (`unlock_moment('id')`).
- **Data Persistence**: Ensured feed state persists across app restarts.

#### Slice 3: Logic & Interactive Core 🧠
- **Expression Engine**: Built a custom DSL parser for conditions and actions (e.g., `$trust > 5`, `set($trust, +1)`).
- **Choice System**: Implemented branching narratives (`ChoiceNode`) where user decisions alter the `GameState`.
- **Variable State**: Dynamic tracking of story variables (Trust, Inventory, Flags).

#### Slice 4: Time & Immersion ⏳
- **Wait Nodes**: Implemented real-time delays (e.g., Character goes offline for 60s).
- **Notification System**: Integrated `flutter_local_notifications` to pull players back.
- **Robust Scheduling**:
    - Solved Android 14+ exact alarm restrictions.
    - Implemented **UTC Absolute Scheduling** to fix timezone reliability issues.
    - Added critical `Manifest` receivers for background execution.
    - Achieved 100% reliability for background wakeups vs. "Wall Clock" drifts.

#### Slice 5: Moments Integration (Hybrid Strategy) 📸
-   **Inline Moments**: Integrated social feed posts directly into the CSV/JSON scripting flow for seamless storytelling.
-   **Hybrid Loading**: Implemented a dual-source strategy:
    -   `feed_posts.json`: For "Backstory" (pre-game historical posts).
    -   Inline Script: For "Live" events triggered by story progression.
-   **Interactive Feed**:
    -   Added "Like" toggle with database persistence.
    -   Implemented WeChat-style timestamp formatting (Today/Yesterday/Date).

#### Slice 6: Chat Aesthetics & Timestamps 🕒
-   **Date Headers**: Implemented WhatsApp-style date separators (e.g., "Today", "Yesterday") that appear dynamically when the conversation day changes.
-   **Message Times**: Added discrete timestamps next to message bubbles for better context.
-   **Visual Polish**: Aligned timestamps to the bottom-right of bubbles and refined the "System Message" styling.

### 🛠️ Technical Highlights
- **Engine Design**: The `NarrativeEngine` is completely decoupled from the UI, allowing for background processing and robust state management.
- **Database**: `Isar` provides high-performance, synchronous/asynchronous access to game state, ensuring no data loss.
- **Notifications**: Overcame significant Android platform fragmentation issues (Channels, Permissions, Exact Alarms) to ensure the "Real-time" illusion works.

## Next Steps: Phase 2 (Polish & Immersion)
- **Audio**: Soundscape integration (BGM, SFX).
- **Visuals**: Typing indicators, animations.
- **Settings**: User preferences and controls.
