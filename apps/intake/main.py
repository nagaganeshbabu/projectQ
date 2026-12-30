import json
import os
from datetime import datetime, timezone
from google.cloud import pubsub_v1

project_id = os.environ["PROJECT_ID"]
topic_id = os.environ.get("TOPIC_ID", "pcb-ingestion-topic")

publisher = pubsub_v1.PublisherClient()
topic_path = publisher.topic_path(project_id, topic_id)

payload = {
    "package_id": "PKG-DEMO-001",
    "source": "sanmina-lab-intake",
    "has_gerber": True,
    "timestamp": datetime.now(timezone.utc).isoformat(),
}

future = publisher.publish(topic_path, json.dumps(payload).encode("utf-8"))
print(f"Published message ID: {future.result()} to {topic_path}")