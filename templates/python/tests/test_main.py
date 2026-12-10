from click.testing import CliRunner

from __PKG__.main import main


def test_main() -> None:
    result = CliRunner().invoke(main, ["you"])
    assert result.exit_code == 0
    assert "Hello, you!" in result.output
