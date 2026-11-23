"""review_triage_tf_langchain: replace this line with a one-line description."""

from importlib.metadata import PackageNotFoundError, version

try:
    __version__ = version("review_triage_tf_langchain")
except PackageNotFoundError:  # running from a checkout that was never installed
    __version__ = "0.0.0"

__all__ = ["__version__"]
