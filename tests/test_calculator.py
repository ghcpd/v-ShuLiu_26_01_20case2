from src.calculator import add, multiply


def test_add() -> None:
    assert add(1, 2) == 3


def test_multiply() -> None:
    assert multiply(2, 4) == 8
