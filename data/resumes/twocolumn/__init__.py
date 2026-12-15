from typing import Literal

from rendercv.schema.models.design.classic_theme import ClassicTheme


class TwocolumnTheme(ClassicTheme):
    theme: Literal["twocolumn"] = "twocolumn"
    column_starts: tuple[str, ...] = ()
