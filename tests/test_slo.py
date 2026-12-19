import pytest

from atlas.slo import burn_rate


def test_window():
    assert burn_rate(1000, 2) == pytest.approx(2)
    assert burn_rate(100, 1, 0.99) == pytest.approx(1)
    assert burn_rate(10, 0) == 0
    assert burn_rate(0, 0) is None


@pytest.mark.parametrize("args", [(-1, 0), (1, 2), (1, -1), (1, 0, 1), (1, 0, 0), (1.5, 1)])
def test_invalid(args):
    with pytest.raises(ValueError):
        burn_rate(*args)
