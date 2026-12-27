import json
import os

def _response(status_code, body):
    return {
        "statusCode": status_code,
        "headers": {
            "content-type": "application/json",
            "cache-control": "no-store"
        },
        "body": json.dumps(body)
    }

def handler(event, context):
    # CloudFront adds this origin-only header. Requests sent directly to
    # API Gateway will not have it. Keep this value secret.
    headers = {k.lower(): v for k, v in (event.get("headers") or {}).items()}
    expected = os.environ.get("ORIGIN_SECRET", "")
    supplied = headers.get("x-origin-verify", "")

    if not expected or supplied != expected:
        return _response(403, {"error": "forbidden"})

    path = event.get("rawPath", "/")
    method = event.get("requestContext", {}).get("http", {}).get("method", "GET")

    if path == "/health" and method == "GET":
        return _response(200, {"status": "healthy"})

    # Replace this scaffold with your MCP protocol handler and OAuth
    # authorization-code/token endpoints. Infrastructure resources,
    # environment variables, and IAM permissions are provisioned by Terraform.
    return _response(501, {
        "error": "not_implemented",
        "message": "Deploy the MCP/OAuth application handler for this route.",
        "path": path,
        "method": method
    })
