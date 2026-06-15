package be.pwarnon.worldcup.service;

import be.pwarnon.worldcup.web.dto.EquipeDto;
import be.pwarnon.worldcup.web.dto.MatchDto;
import be.pwarnon.worldcup.web.dto.MatchJourDto;
import be.pwarnon.worldcup.web.dto.ResultatSuggeréDto;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.http.HttpEntity;
import org.springframework.http.HttpHeaders;
import org.springframework.http.HttpMethod;
import org.springframework.stereotype.Service;
import org.springframework.web.client.RestTemplate;

import java.text.Normalizer;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.stream.Stream;

/**
 * Fetches live FIFA World Cup 2026 results from the public ESPN scoreboard API
 * (no API key required) and maps them to today's scheduled matches using the
 * FIFA 3-letter country code as the primary key, with a normalised name as fallback.
 *
 * <p>Results are returned as suggestions only — they are never persisted automatically.
 */
@Service
public class ResultatsAutoService {

    private static final Logger log = LoggerFactory.getLogger(ResultatsAutoService.class);

    private static final String ESPN_URL =
            "https://site.api.espn.com/apis/site/v2/sports/soccer/fifa.world/scoreboard?dates=%s";

    /**
     * Small correction map for codes that differ between ESPN and FIFA.
     * Key = ESPN abbreviation, value = FIFA 3-letter code stored in the DB.
     */
    private static final Map<String, String> ESPN_TO_FIFA = Map.of(
            "SKO", "KOR",   // South Korea
            "PRK", "PRK",
            "IRN", "IRN",
            "CRC", "CRC"
    );

    private final MatchService matchService;
    private final ObjectMapper objectMapper;
    private final RestTemplate restTemplate;

    public ResultatsAutoService(MatchService matchService, ObjectMapper objectMapper) {
        this.matchService = matchService;
        this.objectMapper = objectMapper;
        this.restTemplate = new RestTemplate();
    }

    /**
     * Searches for results of all schedulable matches on the given date by querying ESPN,
     * then maps ESPN results to our matches via the FIFA country code.
     */
    public List<ResultatSuggeréDto> rechercherResultats(LocalDate date) {
        MatchJourDto matchJour = matchService.matchesParJour(date);

        List<MatchDto> matches = Stream.concat(
                matchJour.groupes().stream().flatMap(g -> g.matches().stream()),
                matchJour.phaseFinale().stream()
        )
        .filter(m -> m.equipe1() != null && m.equipe2() != null)
        .toList();

        if (matches.isEmpty()) {
            return List.of();
        }

        String dateEspn = date.format(DateTimeFormatter.ofPattern("yyyyMMdd"));
        String espnJson = fetchEspnScoreboard(dateEspn);

        return mapEspnResults(espnJson, matches);
    }

    // ------------------------------------------------------------------ ESPN fetch

    private String fetchEspnScoreboard(String dateYYYYMMDD) {
        String url = String.format(ESPN_URL, dateYYYYMMDD);
        log.info("Appel ESPN : {}", url);
        HttpHeaders headers = new HttpHeaders();
        headers.set("User-Agent", "WorldCup2026-Simulator/1.0");
        HttpEntity<Void> entity = new HttpEntity<>(headers);
        String body = restTemplate.exchange(url, HttpMethod.GET, entity, String.class).getBody();
        log.info("ESPN répond ({} octets)", body == null ? 0 : body.length());
        return body;
    }

    // ------------------------------------------------------------------ mapping

    private List<ResultatSuggeréDto> mapEspnResults(String espnJson, List<MatchDto> matches) {
        List<ResultatSuggeréDto> suggestions = new ArrayList<>();
        try {
            JsonNode root = objectMapper.readTree(espnJson);
            JsonNode events = root.path("events");
            log.info("ESPN : {} événement(s) trouvé(s)", events.size());
            for (JsonNode event : events) {
                JsonNode comp = event.path("competitions").path(0);
                JsonNode status = comp.path("status").path("type");
                // Only keep completed matches.
                if (!status.path("completed").asBoolean(false)) {
                    continue;
                }
                JsonNode competitors = comp.path("competitors");
                if (competitors.size() < 2) continue;

                EspnTeamResult teamA = extractTeam(competitors.get(0));
                EspnTeamResult teamB = extractTeam(competitors.get(1));
                if (teamA == null || teamB == null) continue;

                // Try to find a matching match in our list.
                for (MatchDto m : matches) {
                    ResultatSuggeréDto suggestion = tryMatch(m, teamA, teamB);
                    if (suggestion != null) {
                        suggestions.add(suggestion);
                        break;
                    }
                }
            }
        } catch (Exception ex) {
            log.error("Erreur parsing ESPN ou matching : {}", ex.getMessage(), ex);
        }
        log.info("ESPN mapping : {} résultat(s) trouvé(s)", suggestions.size());
        return suggestions;
    }

    /**
     * Attempts to match an ESPN event (two teams with scores) to one of our matches.
     * Uses FIFA code first, then falls back to normalised name comparison.
     *
     * @return a suggestion with correctly ordered scores, or {@code null} if no match found
     */
    private ResultatSuggeréDto tryMatch(MatchDto m, EspnTeamResult a, EspnTeamResult b) {
        EquipeDto e1 = m.equipe1();
        EquipeDto e2 = m.equipe2();

        boolean directOrder = codesMatch(e1.code(), a.code) && codesMatch(e2.code(), b.code)
                || namesMatch(e1.nom(), a.name)  && namesMatch(e2.nom(), b.name);
        boolean reverseOrder = codesMatch(e1.code(), b.code) && codesMatch(e2.code(), a.code)
                || namesMatch(e1.nom(), b.name)  && namesMatch(e2.nom(), a.name);

        if (directOrder) {
            return new ResultatSuggeréDto(m.numero(), a.score, b.score);
        }
        if (reverseOrder) {
            return new ResultatSuggeréDto(m.numero(), b.score, a.score);
        }
        return null;
    }

    // ------------------------------------------------------------------ helpers

    private record EspnTeamResult(String code, String name, int score) {}

    private EspnTeamResult extractTeam(JsonNode competitor) {
        try {
            JsonNode team = competitor.path("team");
            String abbr  = team.path("abbreviation").asText("");
            String name  = team.path("displayName").asText("");
            int    score = Integer.parseInt(competitor.path("score").asText("0").trim());
            return new EspnTeamResult(normaliseCode(abbr), name, score);
        } catch (Exception e) {
            return null;
        }
    }

    /** Converts an ESPN abbreviation to its FIFA equivalent if a mapping exists. */
    private String normaliseCode(String espnCode) {
        if (espnCode == null) return "";
        String upper = espnCode.toUpperCase();
        return ESPN_TO_FIFA.getOrDefault(upper, upper);
    }

    private boolean codesMatch(String dbCode, String espnCode) {
        if (dbCode == null || espnCode == null || dbCode.isBlank() || espnCode.isBlank()) {
            return false;
        }
        return dbCode.equalsIgnoreCase(espnCode);
    }

    /**
     * Normalised name comparison: strips accents, lowercases, trims.
     * Handles cases like "États-Unis" ↔ "United States" only partially — code matching
     * is the primary strategy; this is a last-resort fallback.
     */
    private boolean namesMatch(String dbName, String espnName) {
        if (dbName == null || espnName == null) return false;
        return normalize(dbName).equals(normalize(espnName));
    }

    private String normalize(String s) {
        String decomposed = Normalizer.normalize(s, Normalizer.Form.NFD);
        return decomposed.replaceAll("\\p{M}", "").toLowerCase().trim();
    }
}
