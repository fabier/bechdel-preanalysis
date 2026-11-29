import pandas as pd
import numpy as np
import matplotlib.pyplot as plt
from unidecode import unidecode


def cleanTextColumn(column_data: pd.Series) -> pd.DataFrame:
    return (
        column_data.str.lower()
        .replace(r"[^\w\s]", "", regex=True)
        .apply(lambda x: unidecode(x) if isinstance(x, str) else x)
    ).copy()
