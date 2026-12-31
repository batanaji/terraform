from flask import Flask, render_template_string
from datetime import datetime, timezone
import os
import urllib.request

app = Flask(__name__)

APPLICATION_NAME = "Tanaji AWS Terraform Lab"
ENVIRONMENT = os.getenv("APP_ENVIRONMENT", "Development")
AWS_REGION = os.getenv("AWS_REGION", "eu-north-1")


def get_instance_id():
    """Retrieve EC2 instance ID using IMDSv2."""
    try:
        token_request = urllib.request.Request(
            "http://169.254.169.254/latest/api/token",
            method="PUT",
            headers={
                "X-aws-ec2-metadata-token-ttl-seconds": "21600"
            }
        )

        with urllib.request.urlopen(
            token_request, timeout=2
        ) as response:
            token = response.read().decode()

        metadata_request = urllib.request.Request(
            "http://169.254.169.254/latest/meta-data/instance-id",
            headers={
                "X-aws-ec2-metadata-token": token
            }
        )

        with urllib.request.urlopen(
            metadata_request, timeout=2
        ) as response:
            return response.read().decode()

    except Exception:
        return "Unavailable"


INSTANCE_ID = get_instance_id()


@app.route("/")
def home():
    current_time = datetime.now(timezone.utc).strftime(
        "%Y-%m-%d %H:%M:%S UTC"
    )

    html = """
    <!DOCTYPE html>
    <html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport"
              content="width=device-width, initial-scale=1.0">

        <title>Tanaji AWS Terraform Lab</title>

        <style>
            body {
                font-family: Arial, sans-serif;
                background: #f4f7fb;
                margin: 0;
                padding: 30px;
                color: #243247;
            }

            .container {
                max-width: 650px;
                margin: 60px auto;
                background: white;
                padding: 35px;
                border-radius: 12px;
                box-shadow: 0 4px 18px rgba(0,0,0,0.08);
            }

            h1 {
                color: #1769aa;
                text-align: center;
            }

            .subtitle {
                text-align: center;
                color: #667085;
            }

            .row {
                padding: 15px 0;
                border-bottom: 1px solid #e8edf3;
                overflow-wrap: anywhere;
            }

            .label {
                font-weight: bold;
            }

            .status {
                color: #16803c;
                font-weight: bold;
            }

            .footer {
                margin-top: 25px;
                text-align: center;
                color: #667085;
                font-size: 13px;
            }
        </style>
    </head>

    <body>
        <div class="container">

            <h1>Tanaji AWS Terraform Lab</h1>

            <p class="subtitle">
                AWS Infrastructure Automation with Terraform
            </p>

            <div class="row">
                <span class="label">Application Name:</span>
                {{ application_name }}
            </div>

            <div class="row">
                <span class="label">Environment:</span>
                {{ environment }}
            </div>

            <div class="row">
                <span class="label">Application Status:</span>
                <span class="status">Running</span>
            </div>

            <div class="row">
                <span class="label">EC2 Instance ID:</span>
                {{ instance_id }}
            </div>

            <div class="row">
                <span class="label">AWS Region:</span>
                {{ aws_region }}
            </div>

            <div class="row">
                <span class="label">Current Server Time:</span>
                {{ current_time }}
            </div>

            <div class="footer">
                Deployed using AWS EC2, Terraform,
                Flask, Gunicorn and Nginx
            </div>

        </div>
    </body>
    </html>
    """

    return render_template_string(
        html,
        application_name=APPLICATION_NAME,
        environment=ENVIRONMENT,
        instance_id=INSTANCE_ID,
        aws_region=AWS_REGION,
        current_time=current_time
    )


@app.route("/health")
def health():
    return {
        "application": APPLICATION_NAME,
        "status": "Running",
        "environment": ENVIRONMENT,
        "region": AWS_REGION
    }, 200


if __name__ == "__main__":
    app.run(host="127.0.0.1", port=8000)
