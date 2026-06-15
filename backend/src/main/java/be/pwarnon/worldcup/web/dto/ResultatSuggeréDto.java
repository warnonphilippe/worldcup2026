package be.pwarnon.worldcup.web.dto;

/**
 * Score suggéré par la recherche automatique (non persisté — l'utilisateur doit confirmer).
 *
 * @param matchNumero numéro stable du match
 * @param score1      buts de l'équipe 1 ({@code null} si résultat inconnu)
 * @param score2      buts de l'équipe 2 ({@code null} si résultat inconnu)
 */
public record ResultatSuggeréDto(Integer matchNumero, Integer score1, Integer score2) {}
