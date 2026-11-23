"""Smoke test: the package imports and has a version string."""

import review_triage_tf_langchain


def test_package_has_a_version():
    assert isinstance(review_triage_tf_langchain.__version__, str)
    assert review_triage_tf_langchain.__version__
