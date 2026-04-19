// Simple in-memory cache with TTL. Resets on cold starts.
const cache = new Map();

export function getCached(key, ttlMs = 15 * 60 * 1000) {
  const entry = cache.get(key);
  if (!entry) return null;
  if (Date.now() - entry.time > ttlMs) {
    cache.delete(key);
    return null;
  }
  return entry.data;
}

export function setCached(key, data) {
  cache.set(key, { data, time: Date.now() });
}
