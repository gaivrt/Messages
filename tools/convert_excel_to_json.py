import csv
import json
import sys
import os

def parse_choices(choices_str):
    if not choices_str:
        return None
    choices = []
    # Format: "Text -> NodeId | Text2 -> NodeId2"
    # Example: "Who are you? -> node_who | Leave -> end"
    options = choices_str.split('|')
    for opt in options:
        if '->' in opt:
            text, next_id = opt.split('->', 1)
            choices.append({
                "text": text.strip(),
                "nextNodeId": next_id.strip()
            })
    return choices if choices else None

def parse_actions(actions_str):
    if not actions_str:
        return None
    # Format: "action1 | action2"
    return [a.strip() for a in actions_str.split('|') if a.strip()]

def convert_csv_to_json(csv_path, json_path):
    nodes = {}
    
    try:
        with open(csv_path, 'r', encoding='utf-8-sig') as f: # utf-8-sig handles BOM from Excel
            reader = csv.DictReader(f)
            
            for row in reader:
                # Clean up keys (strip whitespace just in case)
                # And remove None values or convert to string to avoid attribute errors
                cleaned_row = {}
                for k, v in row.items():
                    if k:
                        key = k.strip()
                        val = (v or '').strip()
                        cleaned_row[key] = val
                row = cleaned_row
                
                node_id = row.get('id', '')
                if not node_id:
                    continue
                    
                node = {
                    "id": node_id
                }
                
                # Text
                text = row.get('text', '')
                if text:
                    node['text'] = text
                    
                # Speaker
                speaker = row.get('speakerId', '')
                if speaker:
                    node['speakerId'] = speaker
                    
                # Type
                node_type = row.get('type', '')
                if node_type:
                    node['type'] = node_type
                
                # Next Node
                next_node = row.get('nextNodeId', '')
                if next_node:
                    node['nextNodeId'] = next_node
                    
                # Choices
                choices_str = row.get('choices', '')
                choices = parse_choices(choices_str)
                if choices:
                    node['choices'] = choices
                    
                # Wait
                if node_type == 'wait':
                    duration = row.get('wait_duration', '')
                    notification = row.get('wait_notification', '')
                    node['wait'] = {
                        "durationSeconds": int(duration) if duration.isdigit() else 0,
                        "notificationText": notification
                    }
                    
                # Actions
                actions_str = row.get('actions', '')
                actions = parse_actions(actions_str)
                if actions:
                    node['actions'] = actions

                # Assets (Generic) - for Moments or other rich content
                # Support 'images' column: "img1.png|img2.png"
                images_str = row.get('images', '')
                timestamp_offset = row.get('timestamp_offset', '')
                
                assets = {}
                if images_str:
                    assets['images'] = [img.strip() for img in images_str.split('|') if img.strip()]
                
                if timestamp_offset and timestamp_offset.isdigit():
                    assets['timestampOffsetSeconds'] = int(timestamp_offset)
                
                if assets:
                    node['assets'] = assets
                    
                nodes[node_id] = node
                
        script_data = {
            "script_id": os.path.splitext(os.path.basename(json_path))[0],
            "nodes": nodes
        }
        
        with open(json_path, 'w', encoding='utf-8') as f:
            json.dump(script_data, f, indent=4, ensure_ascii=False)
            
        print(f"Successfully converted {csv_path} to {json_path}")
        
    except Exception as e:
        print(f"Error converting file: {e}")
        sys.exit(1)

if __name__ == "__main__":
    if len(sys.argv) < 2:
        print("Usage: python convert_excel_to_json.py <input.csv> [output.json]")
        print("Columns: id, text, speakerId, type, nextNodeId, choices, wait_duration, wait_notification, actions, images, timestamp_offset")
        sys.exit(1)
        
    input_csv = sys.argv[1]
    output_json = sys.argv[2] if len(sys.argv) > 2 else input_csv.rsplit('.', 1)[0] + '.json'
    
    convert_csv_to_json(input_csv, output_json)
