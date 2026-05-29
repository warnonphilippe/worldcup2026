package be.pwarnon.worldcup.repository.entity;

/**
 * Phase of the FIFA World Cup 2026.
 * Knockout phases follow the 48-team format: Round of 32 -> Round of 16 -> QF -> SF -> Final
 * (plus the third-place match).
 */
public enum Phase {
    GROUPE,
    R32,
    R16,
    QF,
    SF,
    THIRD_PLACE,
    FINALE
}
