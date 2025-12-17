# Project Echo Scripting Introduction

Project Echo uses a JSON-based scripting format. This allows you to write the entire story, including logic, audio, and delays, in a simple text format.

## 1. File Structure
The script is a JSON object with `script_id` and a `nodes` map.

```json
{
    "script_id": "chapter_1",
    "nodes": {
        "start": { ... },
        "node_2": { ... }
    }
}
```

## 2. Node Types

### A. Basic Message Node
Displays text from a character.
- `text`: The message content.
- `speakerId`: "Green", "Midori", or "system".
- `nextNodeId`: The ID of the node to jump to immediately after.

```json
"start": {
    "text": "Hey, are you there?",
    "speakerId": "Green",
    "nextNodeId": "choice_node"
}
```

### B. Choice Node
Presents options to the player. The game pauses until a choice is made.
- `choices`: List of option objects.
    - `text`: What the button says.
    - `nextNodeId`: Where this button leads.
    - `condition`: (Optional) Logic to show/hide this choice (e.g., `"trust > 5"`).

```json
"choice_node": {
    "choices": [
        { "text": "Who is this?", "nextNodeId": "node_who_are_you" },
        { "text": "Go away.", "nextNodeId": "end", "condition": "trust < 0" }
    ]
}
```

### C. Wait Node (Real-time Delay)
Makes the character "go offline" for a set time.
- `wait`: Object defining the delay.
    - `durationSeconds`: Seconds to wait (e.g., 60).
    - `notificationText`: Text to show in the system notification when time is up.

```json
"node_brb": {
    "type": "wait",
    "wait": {
        "durationSeconds": 60,
        "notificationText": "Green is back online."
    },
    "nextNodeId": "node_returned"
}
```

### D. System Message Node
Displays central, italicized text without an avatar (e.g., "[Green went offline]").
- `type`: "system"
- `text`: The system message content.
- `nextNodeId`: Where to jump to.

```json
"node_offline": {
    "type": "system",
    "text": "[Green went offline]",
    "nextNodeId": "node_brb"
}
```

### E. Speaker Identity
- **Dynamic Title**: The chat title bar will automatically update to show the current speaker's name based on the `speakerId` field of the messages.
- **Avatars**: Messages from speakers other than "player" will display an avatar (`assets/img/avatar.png`).
- **Grouping**: Consecutive messages from the same speaker will group together, showing the avatar only on the first one.

## 3. Logic & Variables
You can use a simple scripting language in `condition` (for choices) and `actions` (for nodes).

### Variables
Variables start with `$` (e.g., `$trust`, `$haskey`).
- **Initialize**: They default to `0` or `false` if unused.
- **Scope**: Variables persist for the entire save file.

### Actions
List of strings to execute when a node is played.
- `trust += 1` (Increment)
- `trust = 5` (Set)
- `key = true` (Boolean)

```json
"node_nice_reply": {
    "text": "Thanks for being nice.",
    "nextNodeId": "next",
    "actions": [
        "trust += 1",
        "flag_met_before = true"
    ]
}
```

## 4. Special Commands
These are special functions you can use in `actions`.

### Unlock Moment (Social Feed)
Unlocks a post in the Feed tab.
- Syntax: `unlock_moment('moment_id')`

```json
"actions": [ "unlock_moment('moment_roof_view')" ]
```

### Audio (BGM)
Controls background music.
- Syntax: `play_bgm('filename.mp3')`
- Files must be in `assets/sounds/`.

```json
"actions": [ "play_bgm('rain.mp3')" ]
"actions": [ "stop_bgm" ]
```

## 5. Excel/CSV Workflow (Recommended)
You can write your script in a spreadsheet (Excel, Google Sheets) and convert it to JSON.

### Setup
1. Use the template: `tools/template_script.csv`.
2. Ensure you have Python installed.

### Columns
- `id`: Unique Node ID (Required).
- `text`: Dialogue content.
- `speakerId`: "Green", "Midori", or "system".
- `type`: "dialogue" (default), "choice", "system", "wait".
- `nextNodeId`: ID of the next node.
- `choices`: Format "Option A -> node_a | Option B -> node_b".
- `wait_duration`: Seconds (for wait type).
- `wait_notification`: Notification text (for wait type).
- `actions`: "trust += 1 | unlock_moment('m1')".
- `images`: "assets/img/a.png | assets/img/b.png".
- `timestamp_offset`: Integer seconds from "now".

### Converting
Run the following command in the terminal:
```bash
python tools/convert_excel_to_json.py tools/your_script.csv assets/scripts/chapter_1.json
```

## 6. Configuring Moments (Feed) & Hybrid Strategy
"Moments" are social media posts. The game uses a **Hybrid Strategy** to manage them:

1.  **Backstory (Initial State)**: Older posts that exist before the game starts. Defined in `feed_posts.json`.
2.  **Live Events (Story Progression)**: Posts that happen during the game. Defined inline in your CSV script.

### A. Backstory (feed_posts.json)
These posts are loaded when a **New Game** begins. They will appear with timestamps relative to the start (e.g., "Yesterday").

**File**: `assets/scripts/feed_posts.json`

```json
{
    "moment_old_1": {
        "authorId": "Green",
        "content": "Can't believe it's already autumn. 🍂",
        "images": ["assets/img/leaf.png"],
        "timestampOffsetSeconds": 0
    }
}
```

### B. Live Events (Inline CSV)
These posts are triggered automatically when the story reaches that node.

**CSV Columns**:
-   `type`: Set to `moment`.
-   `text`: The content of the post.
-   `speakerId`: The author of the post.
-   `images`: Pipe-separated list of assets (e.g. `assets/img/city.png|assets/img/cat.jpg`).
-   `timestampOffsetSeconds`: (Optional) Offset from "now".

**Example CSV Row**:
| id | type | speakerId | text | models |
| :--- | :--- | :--- | :--- | :--- |
| `moment_roof` | `moment` | Green | `Beautiful view!` | `assets/img/view.png` |

*(Note: The `unlock_moment` action is no longer required for inline moments. They post automatically.)*

### Features
-   **Likes**: Players can tap the heart icon to like a post. This state is saved.
-   **Timestamps**:
    -   Today: Shows time `HH:mm`.
    -   Yesterday: Shows `Yesterday`.
    -   Older: Shows Date `MM-dd`.



