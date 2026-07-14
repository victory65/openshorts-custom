"""
s3_uploader.py — LOCAL-MODE STUB
=================================
Cloud backup / S3 upload has been disabled. This stub exports all the
original function signatures so the rest of the codebase imports without
errors, but every function is a harmless no-op.

To re-enable S3, restore the original implementation and set AWS_* env vars.
"""

import logging

logger = logging.getLogger(__name__)


# ---------------------------------------------------------------------------
# No-op stubs (same signatures as the original)
# ---------------------------------------------------------------------------

def upload_file_to_s3(file_path, bucket_name, s3_key):
    """Disabled — S3 upload is turned off in local mode."""
    logger.debug("[S3 stub] upload_file_to_s3 called but S3 is disabled.")
    return False


def get_s3_client():
    """Disabled — returns None in local mode."""
    return None


def generate_presigned_url(bucket_name, object_key, expiration=3600):
    """Disabled — returns None in local mode."""
    return None


def list_all_clips(bucket_name=None, limit=50, force_refresh=False):
    """Disabled — returns empty list in local mode."""
    return []


def upload_actor_to_s3(file_path, description=""):
    """Disabled — returns None in local mode."""
    return None


def list_actor_gallery():
    """Disabled — returns empty list in local mode."""
    return []


def upload_video_to_gallery(video_path, actor_image_path, metadata, video_id=None):
    """Disabled — returns None in local mode."""
    return None


def list_video_gallery(limit=50, force_refresh=False):
    """Disabled — returns empty list in local mode."""
    return []


def upload_job_artifacts(directory, job_id):
    """
    Disabled — clips are saved locally only.
    Output files are already written to output/<job_id>/ on disk.
    """
    logger.debug(
        "[S3 stub] upload_job_artifacts called but S3 is disabled. "
        "Files remain at: %s", directory
    )
