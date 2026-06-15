package be.pwarnon.worldcup.service;

import com.fasterxml.jackson.databind.ObjectMapper;
import org.springframework.core.io.ClassPathResource;
import org.springframework.stereotype.Component;

import java.io.IOException;
import java.io.InputStream;
import java.util.Map;

/**
 * Official FIFA 2026 "Annex C" allocation of the eight best third-placed teams to the eight
 * third-consuming round-of-32 slots.
 *
 * <p>With 12 groups and 8 third-placed qualifiers there are C(12,8) = 495 possible combinations.
 * For each one FIFA published (regulations, May 2025, Annex C) a fixed mapping that is <em>not</em>
 * derivable from a simple rule — it is a lookup table. The data file
 * {@code data/third_place_combinations.json} reproduces that table verbatim
 * (source: Wikipedia « 2026 FIFA World Cup knockout stage », template
 * {@code 2026 FIFA World Cup third-place table}).
 *
 * <p>Structure: {@code key -> { "1A": "H", "1B": "G", ... }} where
 * <ul>
 *   <li>the {@code key} is the eight qualifying group letters, sorted alphabetically and
 *       concatenated (e.g. {@code "EFGHIJKL"});</li>
 *   <li>each entry maps a group <b>winner</b> slot ({@code 1A, 1B, 1D, 1E, 1G, 1I, 1K, 1L})
 *       to the group letter whose third-placed team it faces in the round of 32.</li>
 * </ul>
 */
@Component
public class ThirdPlaceCombinations {

    private final Map<String, Map<String, String>> table;

    @SuppressWarnings("unchecked")
    public ThirdPlaceCombinations() {
        try (InputStream in = new ClassPathResource("data/third_place_combinations.json").getInputStream()) {
            this.table = new ObjectMapper().readValue(in, Map.class);
        } catch (IOException e) {
            throw new IllegalStateException("Cannot load FIFA third-place combinations table", e);
        }
    }

    /**
     * Returns the official allocation for a given set of qualifying third-place groups, or
     * {@code null} if the combination is unknown (e.g. fewer than 8 groups have results yet).
     *
     * @param qualifiedGroups the eight group letters whose third-placed teams qualified
     * @return map of winner slot ({@code "1G"} …) to the group letter of the third it faces
     */
    public Map<String, String> allocation(Iterable<String> qualifiedGroups) {
        StringBuilder sb = new StringBuilder();
        // TreeSet to deduplicate + sort the letters into the canonical key.
        java.util.TreeSet<String> sorted = new java.util.TreeSet<>();
        qualifiedGroups.forEach(sorted::add);
        sorted.forEach(sb::append);
        return table.get(sb.toString());
    }
}
