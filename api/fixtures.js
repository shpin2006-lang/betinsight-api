import { fetchApiFootballFixtures, fetchOdds } from './_lib/providers.js';
import { getCached, setCached } from './_lib/cache.js';
import { setCors } from './_lib/cors.js';

export default async function handler(req, res) {
  setCors(res);
  if (req.method === 'OPTIONS') return res.status(200).end();

  try {
    const cached = getCached('fixtures');
    if (cached) return res.status(200).json(cached);

    const fixtures = await fetchApiFootballFixtures();
    const odds = await fetchOdds('soccer_epl');

    const enriched = fixtures.map(f => {
      const oddsKey = `${f.homeName}|${f.awayName}`;
      return { ...f, bookmakerOdds: odds[oddsKey] || null };
    });

    setCached('fixtures', enriched);
    return res.status(200).json(enriched);
  } catch (err) {
    console.error('fixtures error:', err);
    return res.status(500).json({ error: err.message });
  }
}
