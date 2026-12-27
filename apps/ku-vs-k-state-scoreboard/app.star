def main(c, ctx):
    ku = ctx.inputs.get("setting1", "0") or "0"
    ksu = ctx.inputs.get("setting2", "0") or "0"
    clock = ctx.inputs.get("setting3", "20:00") or "20:00"
    period = ctx.inputs.get("setting4", "1ST HALF") or "1ST HALF"

    c.fill("black")

    # Team backgrounds
    c.rect(0, 0, 62, 17, fill="#005AFF")
    c.rect(65, 0, 63, 17, fill="#7521F9")

    # Team names and scores
    c.text("KU", 5, 5, font="5x7", color="white")
    c.text(str(ku), 34, 2, font="7x12", color="white")

    c.text("KSU", 68, 5, font="5x7", color="white")
    c.text(str(ksu), 105, 2, font="7x12", color="white")

    # Divider
    c.line(63, 0, 63, 17, "white")

    # Game clock and period
    c.text_center(
        str(period) + "  " + str(clock),
        22,
        font="5x7",
        color="#FFDC50"
    )