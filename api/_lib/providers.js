// Data provider adapters. Normalize external API shapes to our internal format.

const RAPIDAPI_KEY = process.env.RAPIDAPI_KEY;
const ODDS_API_KEY = process.env.ODDS_API_KEY;
const LEAGUE_ID = parseInt(process.env.LEAGUE_ID || '39', 10);
const CURRENT_SEASON = parseInt(process.env.CURRENT_SEASON || '2025', 10);
const PREVIOUS_SEASON = parseInt(process.env.PREVIOUS_SEASON || '2024', 10);

export { LEAGUE_ID, CURRENT_SEASON, PREVIOUS_SEASON };

export async function fetchApiFootballFixtures(leagueId = LEAGUE_ID, season = CURRENT_SEASON) {
  if (!RAPIDAPI_KEY) throw new Error('RAPIDAPI_KEY not set in environment');

  const url = `https://api-football-v1.p.rapidapi.com/v3/fixtures?league=${leagueId}&season=${season}&next=20`;
  const res = await fetch(url, {
    headers: {
      'X-RapidAPI-Key': RAPIDAPI_KEY,
      'X-RapidAPI-Host': 'api-football-v1.p.rapidapi.com',
    },
  });

  if (!res.ok) {
    const text = await res.text();
    throw new Error(`API-Football fixtures error (${res.status}): ${text.slice(0, 200)}`);
  }

  const json = await res.json();
  return (json.response || []).map(f => ({
    id: `af_${f.fixture.id}`,
    home: `af_team_${f.teams.home.id}`,
    away: `af_team_${f.teams.away.id}`,
    homeName: f.teams.home.name,
    awayName: f.teams.away.name,
    date: f.fixture.date.split('T')[0],
    time: f.fixture.date.split('T')[1].slice(0, 5),
    venue: f.fixture.venue?.name || 'TBD',
    league: f.league.name,
  }));
}

export async function fetchApiFootballHistorical(leagueId = LEAGUE_ID, season = PREVIOUS_SEASON) {
  if (!RAPIDAPI_KEY) throw new Error('RAPIDAPI_KEY not set in environment');

  const url = `https://api-football-v1.p.rapidapi.com/v3/fixtures?league=${leagueId}&season=${season}&status=FT`;
  const res = await fetch(url, {
    headers: {
      'X-RapidAPI-Key': RAPIDAPI_KEY,
      'X-RapidAPI-Host': 'api-football-v1.p.rapidapi.com',
    },
  });

  if (!res.ok) {
    const text = await res.text();
    throw new Error(`API-Football historical error (${res.status}): ${text.slice(0, 200)}`);
  }

  const json = await res.json();
  return (json.response || [])
    .filter(f => f.goals.home !== null && f.goals.away !== null)
    .map(f => ({
      id: `af_${f.fixture.id}`,
      homeId: `af_team_${f.teams.home.id}`,
      awayId: `af_team_${f.teams.away.id}`,
      homeName: f.teams.home.name,
      awayName: f.teams.away.name,
      homeScore: f.goals.home,
      awayScore: f.goals.away,
      date: f.fixture.date.split('T')[0],
      homeWon: f.goals.home > f.goals.away,
    }))
    .sort((a, b) => a.date.localeCompare(b.date));
}

export async function fetchOdds(sport = 'soccer_epl') {
  if (!ODDS_API_KEY) return {};

  const url = `https://api.the-odds-api.com/v4/sports/${sport}/odds/?apiKey=${ODDS_API_KEY}&regions=uk,eu&markets=h2h&oddsFormat=decimal`;
  const res = await fetch(url);
  if (!res.ok) return {};
  const json = await res.json();

  const lookup = {};
  for (const game of json) {
    if (!game.bookmakers || !game.bookmakers[0]) continue;
    const market = game.bookmakers[0].markets?.find(m => m.key === 'h2h');
    if (!market) continue;

    const homeOutcome = market.outcomes.find(o => o.name === game.home_team);
    const awayOutcome = market.outcomes.find(o => o.name === game.away_team);
    const drawOutcome = market.outcomes.find(o => o.name === 'Draw');

    const key = `${game.home_team}|${game.away_team}`;
    lookup[key] = {
      home: homeOutcome?.price || null,
      away: awayOutcome?.price || null,
      draw: drawOutcome?.price || null,
    };
  }
  return lookup;
}
