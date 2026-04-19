import { fetchApiFootballHistorical } from './_lib/providers.js';
import { computeEloRatings, extractForm } from './_lib/elo.js';
import { getCached, setCached } from './_lib/cache.js';
import { setCors } from './_lib/cors.js';

export default async function handler(req, res) {
  setCors(res);
  if (req.method === 'OPTIONS') return res.status(200).end();

  try {
    const cached = getCached('teams');
    if (cached) return res.status(200).json(cached);

    const leagueId = parseInt(process.env.LEAGUE_ID || '39', 10);
    const prevSeasonNum = parseInt(process.env.PREVIOUS_SEASON || '2024', 10);
    const currSeasonNum = parseInt(process.env.CURRENT_SEASON || '2025', 10);

    const prevSeason = await fetchApiFootballHistorical(leagueId, prevSeasonNum);
    const currentSeason = await fetchApiFootballHistorical(leagueId, currSeasonNum);
    const allMatches = [...prevSeason, ...currentSeason];

    if (allMatches.length === 0) return res.status(200).json([]);

    const eloRatings = computeEloRatings(allMatches);

    const teamMap = {};
    for (const m of allMatches) {
      if (!teamMap[m.homeId]) teamMap[m.homeId] = { id: m.homeId, name: m.homeName, sport: 'football' };
      if (!teamMap[m.awayId]) teamMap[m.awayId] = { id: m.awayId, name: m.awayName, sport: 'football' };
    }

    const teams = Object.values(teamMap).map(t => ({
      ...t,
      elo: eloRatings[t.id] || 1500,
      form: extractForm(t.id, allMatches, 10),
      injuries: 0,
    }));

    setCached('teams', teams);
    return res.status(200).json(teams);
  } catch (err) {
    console.error('teams error:', err);
    return res.status(500).json({ error: err.message });
  }
}
