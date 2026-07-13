import logging
import os
from azure.servicebus import (
    ServiceBusClient,
    ServiceBusReceiveMode,
    TransportType
)

CONNECTION_STRING = os.environ( "ENDPOINT" )
QUEUE_NAME = "orders"

#logging.basicConfig(level=logging.DEBUG)

with ServiceBusClient.from_connection_string(CONNECTION_STRING) as client:
    receiver = client.get_queue_receiver(
        queue_name=QUEUE_NAME,
        receive_mode=ServiceBusReceiveMode.PEEK_LOCK
    )

    with receiver:
        print("Connected")

        messages = receiver.receive_messages(
            max_message_count=10,
            max_wait_time=5
        )

        print(f"Received {len(messages)} messages")

        for message in messages:
            body = b"".join(message.body).decode("utf-8")
            print(body)

            receiver.complete_message(message)
