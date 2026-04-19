import { fetchApiFootballHistorical } from './_lib/providers.js';
import { getCached, setCached } from './_lib/cache.js';
import { setCors } from './_lib/cors.js';

export default async function handler(req, res) {
  setCors(res);
  if (req.method === 'OPTIONS') return res.status(200).end();

  try {
    const cached = getCached('historical');
    if (cached) return res.status(200).json(cached);

    const leagueId = parseInt(process.env.LEAGUE_ID || '39', 10);
    const seasonNum = parseInt(process.env.PREVIOUS_SEASON || '2024', 10);

    const matches = await fetchApiFootballHistorical(leagueId, seasonNum);

    const simplified = matches.map(m => ({
      id: m.id,
      home: m.homeId,
      away: m.awayId,
      homeWon: m.homeWon,
      date: m.date,
    }));

    setCached('historical', simplified);
    return res.status(200).json(simplified);
  } catch (err) {
    console.error('historical error:', err);
    return res.status(500).json({ error: err.message });
  }
}
