import io

import boto3
import pandas as pd
from cryptography.fernet import Fernet


def process_file(message: dict) -> None:
    bucket = message["bucket"]
    key = message["key"]

    s3 = boto3.client("s3")

    response = s3.get_object(
        Bucket=bucket,
        Key=key
    )

    cipher = Fernet(b"FERNET_KEY")

    output_buffer = io.StringIO()
    first_batch = True

    for batch in pd.read_csv(
        response["Body"],
        chunksize=100_000
    ):
        batch["email"] = batch["email"].apply(
            lambda email: cipher.encrypt(
                email.encode()
            ).decode()
        )

        batch.to_csv(
            output_buffer,
            index=False,
            header=first_batch
        )

        first_batch = False

    output_key = key.replace(
        "incoming/",
        "processed/"
    )

    s3.put_object(
        Bucket=bucket,
        Key=output_key,
        Body=output_buffer.getvalue()
    )