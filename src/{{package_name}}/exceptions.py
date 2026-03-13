"""Exception hierarchy for {{ProjectName}}.

All domain exceptions inherit from ``{{ProjectName}}Error`` so callers can
catch the base class to handle any library error:

    try:
        result = {{package_name}}.search(...)
    except {{package_name}}.{{ProjectName}}Error as exc:
        logger.error("{{ProjectName}} operation failed: %s", exc)

"""


class {{ProjectName}}Error(Exception):
    """Base exception for all {{ProjectName}} errors."""


class {{ProjectName}}NetworkError({{ProjectName}}Error):
    """Raised when a network request fails or returns an unexpected status."""


class {{ProjectName}}ValidationError({{ProjectName}}Error):
    """Raised when input parameters fail validation."""


# TODO: add domain-specific exception subclasses as needed
# class {{ProjectName}}ParseError({{ProjectName}}Error):
#     """Raised when a data format cannot be parsed."""
