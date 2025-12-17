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

### Converting
Run the following command in the terminal:
```bash
python tools/convert_excel_to_json.py tools/your_script.csv assets/scripts/chapter_1.json
```

## 6. Configuring Moments (Feed)
"Moments" are social media posts that can be unlocked by the script command `unlock_moment('moment_id')`.

### File Location
Definitions are stored in: `assets/scripts/feed_posts.json`

### Format
It is a simple JSON map where the key is the `moment_id`.

```json
{
    "moment_roof": {
        "authorId": "Green",
        "content": "The smoke smells like burnt peaches today. 🚬🌇",
        "images": ["assets/img/city_view.png"],
        "timestampOffsetSeconds": 0
    }
}
```

- **Keys**:
    - `authorId`: Display name of the poster.
    - `content`: Text content of the post.
    - `images`: List of asset paths for attached images.

### Important: Triggers
Defining a moment in `feed_posts.json` **does not** show it automatically. You MUST trigger it in the script using the action:
`unlock_moment('moment_id')`

### Inline vs External
| Feature | Inline (CSV `type=moment`) | External (JSON + `unlock_moment`) |
| :--- | :--- | :--- |
| **Where to write** | Directly in the CSV script row | `feed_posts.json` |
| **Trigger** | Automatic when node is reached | Manual via `actions` column |
| **Use Case** | Simple, story-flow driven posts | Complex posts, or posts unlocked by choices/logic |


