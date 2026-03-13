"""Shared pytest fixtures for {{ProjectName}} tests.

Fixtures defined here are automatically available to all test modules.
Add project-specific fixtures as the test suite grows.

Fixture Inventory
-----------------
sample_bbox
    A valid EPSG:4326 bounding box covering a small test area.

"""

import pytest


@pytest.fixture
def sample_bbox() -> tuple[float, float, float, float]:
    """A small EPSG:4326 bounding box for use in tests.

    Returns
    -------
    tuple of float
        (west, south, east, north) in decimal degrees.

    """
    # TODO: update to a bbox appropriate for your domain
    return (-85.0, 37.0, -84.0, 38.0)


# TODO: add more fixtures as needed
#
# @pytest.fixture
# def mock_api_response() -> dict:
#     """Minimal valid API response for unit test mocking."""
#     return {
#         "type": "FeatureCollection",
#         "features": [],
#     }
#
# @pytest.fixture
# def tmp_output_dir(tmp_path: Path) -> Path:
#     """Temporary directory for file output tests."""
#     return tmp_path / "output"
