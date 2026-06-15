package be.pwarnon.worldcup.service;

import org.junit.jupiter.api.Test;

import java.util.List;
import java.util.Map;

import static org.junit.jupiter.api.Assertions.*;

/** Verifies the official FIFA 2026 Annex C third-place allocation table loads and resolves. */
class ThirdPlaceCombinationsTest {

    private final ThirdPlaceCombinations combos = new ThirdPlaceCombinations();

    @Test
    void resolvesOfficialRowOne() {
        // Combination 1 of Annex C: thirds qualify from E,F,G,H,I,J,K,L.
        Map<String, String> a = combos.allocation(List.of("E", "F", "G", "H", "I", "J", "K", "L"));
        assertNotNull(a);
        assertEquals("E", a.get("1A"));
        assertEquals("J", a.get("1B"));
        assertEquals("I", a.get("1D"));
        assertEquals("F", a.get("1E"));
        assertEquals("H", a.get("1G")); // winner of group G plays 3rd of group H
        assertEquals("G", a.get("1I"));
        assertEquals("L", a.get("1K"));
        assertEquals("K", a.get("1L"));
    }

    @Test
    void keyIsOrderIndependent() {
        Map<String, String> sorted = combos.allocation(List.of("A", "B", "C", "D", "E", "F", "G", "H"));
        Map<String, String> shuffled = combos.allocation(List.of("H", "C", "A", "G", "B", "F", "D", "E"));
        assertNotNull(sorted);
        assertEquals(sorted, shuffled);
    }

    @Test
    void everyAllocationRespectsSlotCandidates() {
        Map<String, String> cand = Map.of(
                "1A", "CEFHI", "1B", "EFGIJ", "1D", "BEFIJ", "1E", "ABCDF",
                "1G", "AEHIJ", "1I", "CDFGH", "1K", "DEIJL", "1L", "EHIJK");
        // 1G must always face a third from one of A,E,H,I,J — spot-check a handful of combinations.
        for (String key : List.of("EFGHIJKL", "ABCDEFGH", "ABCDEFGL", "CDEFGHIJ")) {
            Map<String, String> a = combos.allocation(chars(key));
            assertNotNull(a, key);
            a.forEach((slot, group) ->
                    assertTrue(cand.get(slot).contains(group),
                            key + ": " + slot + " -> 3" + group + " not a valid candidate"));
        }
    }

    @Test
    void unknownCombinationReturnsNull() {
        assertNull(combos.allocation(List.of("A", "B", "C"))); // fewer than 8 groups
    }

    private static List<String> chars(String s) {
        return s.chars().mapToObj(c -> String.valueOf((char) c)).toList();
    }
}
