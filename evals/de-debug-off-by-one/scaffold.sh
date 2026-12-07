#!/bin/bash
set -euo pipefail
cat > pagination.py <<'PY'
def paginate(items, page, per_page):
    """Return the items of a 1-based page."""
    start = (page - 1) * per_page
    end = start + per_page
    return [items[i] for i in range(start, min(end, len(items)) - 1)]
PY
cat > test_pagination.py <<'PY'
from pagination import paginate

def test_first_page():
    assert paginate(list(range(10)), 1, 3) == [0, 1, 2]

def test_last_partial_page():
    assert paginate(list(range(10)), 4, 3) == [9]

if __name__ == "__main__":
    test_first_page()
    test_last_partial_page()
    print("ok")
PY
