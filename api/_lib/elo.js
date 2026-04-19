// ELO rating system for team strength estimation.
// Run over chronological match history to bootstrap ratings.

const K_FACTOR = 32;
const INITIAL_ELO = 1500;
const HOME_ADV_ELO = 60;

export function expectedScore(ratingA, ratingB) {
  return 1 / (1 + Math.pow(10, (ratingB - ratingA) / 400));
}

export function updateElo(homeElo, awayElo, result) {
  // result: 1 = home win, 0.5 = draw, 0 = away win
  const expectedHome = expectedScore(homeElo + HOME_ADV_ELO, awayElo);
  const newHome = homeElo + K_FACTOR * (result - expectedHome);
  const newAway = awayElo + K_FACTOR * ((1 - result) - (1 - expectedHome));
  return { homeElo: Math.round(newHome), awayElo: Math.round(newAway) };
}

export function computeEloRatings(matches) {
  const ratings = {};
  for (const m of matches) {
    if (!(m.homeId in ratings)) ratings[m.homeId] = INITIAL_ELO;
    if (!(m.awayId in ratings)) ratings[m.awayId] = INITIAL_ELO;

    let result;
    if (m.homeScore > m.awayScore) result = 1;
    else if (m.homeScore < m.awayScore) result = 0;
    else result = 0.5;

    const { homeElo, awayElo } = updateElo(ratings[m.homeId], ratings[m.awayId], result);
    ratings[m.homeId] = homeElo;
    ratings[m.awayId] = awayElo;
  }
  return ratings;
}

export function extractForm(teamId, matches, limit = 10) {
  return matches
    .filter(m => m.homeId === teamId || m.awayId === teamId)
    .slice(-limit)
    .map(m => {
      const isHome = m.homeId === teamId;
      const won = isHome ? m.homeScore > m.awayScore : m.awayScore > m.homeScore;
      return won ? 1 : 0;
    });
}
