"""Python custom keywords. Only keywords here, no variables or test logic."""
import random
import string
from datetime import datetime

from robot.api.deco import keyword


@keyword("Generate Random Username")
def generate_random_username(prefix="user", length=5):
    chars = string.ascii_lowercase + string.digits
    suffix = "".join(random.choice(chars) for _ in range(int(length)))
    return f"{prefix}_{suffix}"


@keyword("Get Current Timestamp")
def get_current_timestamp(fmt="%Y%m%d_%H%M%S"):
    return datetime.now().strftime(fmt)


@keyword("Should Be Valid Post")
def should_be_valid_post(post):
    required = ["userId", "id", "title", "body"]
    missing = [field for field in required if field not in post]
    if missing:
        raise AssertionError(f"Post is missing fields: {missing}")
