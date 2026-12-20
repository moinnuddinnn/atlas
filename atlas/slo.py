"""Request-based error budget consumption for one observation window."""

from fractions import Fraction


def burn_rate(total: int, failed: int, target: float = 0.999) -> float | None:
    if type(total) is not int or type(failed) is not int or not 0 <= failed <= total:
        raise ValueError("Expected integer counts with 0 <= failed <= total")
    if type(target) is not float or not 0 < target < 1:
        raise ValueError("Success target must be strictly between zero and one")
    # Preserve decimal SLO thresholds until the final conversion.
    if not total:
        return None
    return float(Fraction(failed, total) / (1 - Fraction(str(target))))


if __name__ == "__main__":
    print(f"2 failures in 1000 requests at 99.9% target: {burn_rate(1000, 2):.2f}x")
