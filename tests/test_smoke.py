"""Smoke test: the package imports and has a version string."""

import project_name


def test_package_has_a_version():
    assert isinstance(project_name.__version__, str)
    assert project_name.__version__
