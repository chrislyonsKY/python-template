"""Configuration and constants for {{ProjectName}}.

All configurable values live here. Never hardcode URLs, credentials,
or environment-specific paths anywhere else in the codebase.

Environment Variables
---------------------
{{PACKAGE_NAME}}_API_URL
    Override the default API endpoint. Optional.

{{PACKAGE_NAME}}_TIMEOUT
    HTTP request timeout in seconds. Defaults to 30.

"""

import logging
import os

logger = logging.getLogger(__name__)

# ---------------------------------------------------------------------------
# Default values
# ---------------------------------------------------------------------------

# TODO: define your project's constants here
# DEFAULT_API_URL = "https://example.com/api/v1"
# DEFAULT_TIMEOUT = 30
# DEFAULT_MAX_RESULTS = 100

# ---------------------------------------------------------------------------
# Environment variable overrides
# ---------------------------------------------------------------------------

# API_URL: str = os.environ.get("{{PACKAGE_NAME}}_API_URL", DEFAULT_API_URL)
# TIMEOUT: int = int(os.environ.get("{{PACKAGE_NAME}}_TIMEOUT", DEFAULT_TIMEOUT))

# if API_URL != DEFAULT_API_URL:
#     logger.debug("Using custom API URL from environment: %s", API_URL)
