import logging

logger = logging.getLogger()


def execute(event):
    """
    Alert only. Root access keys can be deleted only while signed in as root,
    so no Lambda role can remove them. A person has to act on this alert.
    """
    detail = event.get("detail", {})
    key = (detail.get("responseElements") or {}).get("accessKey") or {}
    suffix = key.get("accessKeyId", "")[-4:] or "unknown"
    source_ip = detail.get("sourceIPAddress", "unknown")

    logger.warning("Root access key created: suffix=%s source_ip=%s", suffix, source_ip)
    return (
        f"Root access key ending in {suffix} was created from {source_ip}. "
        "Sign in as root and delete it, then review recent root activity in CloudTrail."
    )
