"""Tests for the exception hierarchy."""

from {{package_name}}.exceptions import (
    {{ProjectName}}Error,
    {{ProjectName}}NetworkError,
    {{ProjectName}}ValidationError,
)


def test_base_error_is_exception() -> None:
    assert issubclass({{ProjectName}}Error, Exception)


def test_network_error_is_base_error() -> None:
    assert issubclass({{ProjectName}}NetworkError, {{ProjectName}}Error)


def test_validation_error_is_base_error() -> None:
    assert issubclass({{ProjectName}}ValidationError, {{ProjectName}}Error)


def test_can_raise_and_catch_base() -> None:
    with pytest.raises({{ProjectName}}Error):
        raise {{ProjectName}}NetworkError("connection refused")


import pytest  # noqa: E402 — import after the simple tests above intentionally
