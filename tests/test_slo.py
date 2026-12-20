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


@pytest.mark.parametrize("total,target", [(10, 0.9), (100, 0.99), (1000, 0.999)])
def test_exact_budget(total, target):
    assert burn_rate(total, 1, target) == 1
    assert burn_rate(total, total, target) == total


@pytest.mark.parametrize("target", [None, True, "0.99", float("nan"), float("inf")])
def test_invalid_target_even_without_traffic(target):
    with pytest.raises(ValueError):
        burn_rate(0, 0, target)


@pytest.mark.parametrize("counts", [(True, 0), (1, False), (0, 1)])
def test_bad_counts(counts):
    with pytest.raises(ValueError):
        burn_rate(*counts)


def test_demo(capsys):
    import runpy

    runpy.run_path("atlas/slo.py", run_name="__main__")
    assert "2.00x" in capsys.readouterr().out
