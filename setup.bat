@echo off
REM ============================================================
REM  BetInsight API - one-shot Windows setup script (v2)
REM  Uses Base64 encoding to safely write JS files.
REM ============================================================

echo.
echo === BetInsight API setup ===
echo Creating folder structure...

if not exist "api" mkdir api
if not exist "api\_lib" mkdir api\_lib

echo Writing config files...

REM ============================================================
REM Simple text files via echo
REM ============================================================
(
echo {
echo   "name": "betinsight-api",
echo   "version": "1.0.0",
echo   "private": true,
echo   "type": "module",
echo   "description": "BetInsight AI backend - sports analytics API",
echo   "engines": {
echo     "node": "^>=18"
echo   },
echo   "scripts": {
echo     "dev": "vercel dev"
echo   }
echo }
) > package.json

(
echo {
echo   "functions": {
echo     "api/**/*.js": {
echo       "maxDuration": 10
echo     }
echo   }
echo }
) > vercel.json

(
echo RAPIDAPI_KEY=your_rapidapi_key_here
echo ODDS_API_KEY=your_odds_api_key_here
echo ALLOWED_ORIGIN=*
echo LEAGUE_ID=39
echo CURRENT_SEASON=2025
echo PREVIOUS_SEASON=2024
) > .env.example

(
echo node_modules/
echo .env
echo .env.local
echo .vercel
echo .DS_Store
echo *.log
) > .gitignore

(
echo # BetInsight API
echo.
echo Backend for BetInsight AI. Serverless functions on Vercel.
echo.
echo ## Endpoints
echo - GET /api/teams
echo - GET /api/fixtures
echo - GET /api/historical
echo.
echo ## Setup
echo 1. Get API keys from RapidAPI ^(API-Football^) and The Odds API
echo 2. Set env vars in Vercel: RAPIDAPI_KEY, ODDS_API_KEY, ALLOWED_ORIGIN
echo 3. Push to GitHub, import into Vercel, deploy
) > README.md

echo Writing JS files via Base64 decode...

REM ============================================================
REM api\_lib\cache.js
REM ============================================================
powershell -NoProfile -Command "[IO.File]::WriteAllBytes('api\_lib\cache.js', [Convert]::FromBase64String('Ly8gU2ltcGxlIGluLW1lbW9yeSBjYWNoZSB3aXRoIFRUTC4gUmVzZXRzIG9uIGNvbGQgc3RhcnRzLgpjb25zdCBjYWNoZSA9IG5ldyBNYXAoKTsKCmV4cG9ydCBmdW5jdGlvbiBnZXRDYWNoZWQoa2V5LCB0dGxNcyA9IDE1ICogNjAgKiAxMDAwKSB7CiAgY29uc3QgZW50cnkgPSBjYWNoZS5nZXQoa2V5KTsKICBpZiAoIWVudHJ5KSByZXR1cm4gbnVsbDsKICBpZiAoRGF0ZS5ub3coKSAtIGVudHJ5LnRpbWUgPiB0dGxNcykgewogICAgY2FjaGUuZGVsZXRlKGtleSk7CiAgICByZXR1cm4gbnVsbDsKICB9CiAgcmV0dXJuIGVudHJ5LmRhdGE7Cn0KCmV4cG9ydCBmdW5jdGlvbiBzZXRDYWNoZWQoa2V5LCBkYXRhKSB7CiAgY2FjaGUuc2V0KGtleSwgeyBkYXRhLCB0aW1lOiBEYXRlLm5vdygpIH0pOwp9Cg=='))"

REM ============================================================
REM api\_lib\cors.js
REM ============================================================
powershell -NoProfile -Command "[IO.File]::WriteAllBytes('api\_lib\cors.js', [Convert]::FromBase64String('Ly8gQ09SUyBoZWFkZXJzLiBTZXQgQUxMT1dFRF9PUklHSU4gZW52IHZhciB0byBsb2NrIHRvIHlvdXIgZnJvbnRlbmQgZG9tYWluLgpleHBvcnQgZnVuY3Rpb24gc2V0Q29ycyhyZXMpIHsKICBjb25zdCBvcmlnaW4gPSBwcm9jZXNzLmVudi5BTExPV0VEX09SSUdJTiB8fCAnKic7CiAgcmVzLnNldEhlYWRlcignQWNjZXNzLUNvbnRyb2wtQWxsb3ctT3JpZ2luJywgb3JpZ2luKTsKICByZXMuc2V0SGVhZGVyKCdBY2Nlc3MtQ29udHJvbC1BbGxvdy1NZXRob2RzJywgJ0dFVCwgT1BUSU9OUycpOwogIHJlcy5zZXRIZWFkZXIoJ0FjY2Vzcy1Db250cm9sLUFsbG93LUhlYWRlcnMnLCAnQ29udGVudC1UeXBlJyk7Cn0K'))"

REM ============================================================
REM api\_lib\elo.js
REM ============================================================
powershell -NoProfile -Command "[IO.File]::WriteAllBytes('api\_lib\elo.js', [Convert]::FromBase64String('Ly8gRUxPIHJhdGluZyBzeXN0ZW0gZm9yIHRlYW0gc3RyZW5ndGggZXN0aW1hdGlvbi4KLy8gUnVuIG92ZXIgY2hyb25vbG9naWNhbCBtYXRjaCBoaXN0b3J5IHRvIGJvb3RzdHJhcCByYXRpbmdzLgoKY29uc3QgS19GQUNUT1IgPSAzMjsKY29uc3QgSU5JVElBTF9FTE8gPSAxNTAwOwpjb25zdCBIT01FX0FEVl9FTE8gPSA2MDsKCmV4cG9ydCBmdW5jdGlvbiBleHBlY3RlZFNjb3JlKHJhdGluZ0EsIHJhdGluZ0IpIHsKICByZXR1cm4gMSAvICgxICsgTWF0aC5wb3coMTAsIChyYXRpbmdCIC0gcmF0aW5nQSkgLyA0MDApKTsKfQoKZXhwb3J0IGZ1bmN0aW9uIHVwZGF0ZUVsbyhob21lRWxvLCBhd2F5RWxvLCByZXN1bHQpIHsKICAvLyByZXN1bHQ6IDEgPSBob21lIHdpbiwgMC41ID0gZHJhdywgMCA9IGF3YXkgd2luCiAgY29uc3QgZXhwZWN0ZWRIb21lID0gZXhwZWN0ZWRTY29yZShob21lRWxvICsgSE9NRV9BRFZfRUxPLCBhd2F5RWxvKTsKICBjb25zdCBuZXdIb21lID0gaG9tZUVsbyArIEtfRkFDVE9SICogKHJlc3VsdCAtIGV4cGVjdGVkSG9tZSk7CiAgY29uc3QgbmV3QXdheSA9IGF3YXlFbG8gKyBLX0ZBQ1RPUiAqICgoMSAtIHJlc3VsdCkgLSAoMSAtIGV4cGVjdGVkSG9tZSkpOwogIHJldHVybiB7IGhvbWVFbG86IE1hdGgucm91bmQobmV3SG9tZSksIGF3YXlFbG86IE1hdGgucm91bmQobmV3QXdheSkgfTsKfQoKZXhwb3J0IGZ1bmN0aW9uIGNvbXB1dGVFbG9SYXRpbmdzKG1hdGNoZXMpIHsKICBjb25zdCByYXRpbmdzID0ge307CiAgZm9yIChjb25zdCBtIG9mIG1hdGNoZXMpIHsKICAgIGlmICghKG0uaG9tZUlkIGluIHJhdGluZ3MpKSByYXRpbmdzW20uaG9tZUlkXSA9IElOSVRJQUxfRUxPOwogICAgaWYgKCEobS5hd2F5SWQgaW4gcmF0aW5ncykpIHJhdGluZ3NbbS5hd2F5SWRdID0gSU5JVElBTF9FTE87CgogICAgbGV0IHJlc3VsdDsKICAgIGlmIChtLmhvbWVTY29yZSA+IG0uYXdheVNjb3JlKSByZXN1bHQgPSAxOwogICAgZWxzZSBpZiAobS5ob21lU2NvcmUgPCBtLmF3YXlTY29yZSkgcmVzdWx0ID0gMDsKICAgIGVsc2UgcmVzdWx0ID0gMC41OwoKICAgIGNvbnN0IHsgaG9tZUVsbywgYXdheUVsbyB9ID0gdXBkYXRlRWxvKHJhdGluZ3NbbS5ob21lSWRdLCByYXRpbmdzW20uYXdheUlkXSwgcmVzdWx0KTsKICAgIHJhdGluZ3NbbS5ob21lSWRdID0gaG9tZUVsbzsKICAgIHJhdGluZ3NbbS5hd2F5SWRdID0gYXdheUVsbzsKICB9CiAgcmV0dXJuIHJhdGluZ3M7Cn0KCmV4cG9ydCBmdW5jdGlvbiBleHRyYWN0Rm9ybSh0ZWFtSWQsIG1hdGNoZXMsIGxpbWl0ID0gMTApIHsKICByZXR1cm4gbWF0Y2hlcwogICAgLmZpbHRlcihtID0+IG0uaG9tZUlkID09PSB0ZWFtSWQgfHwgbS5hd2F5SWQgPT09IHRlYW1JZCkKICAgIC5zbGljZSgtbGltaXQpCiAgICAubWFwKG0gPT4gewogICAgICBjb25zdCBpc0hvbWUgPSBtLmhvbWVJZCA9PT0gdGVhbUlkOwogICAgICBjb25zdCB3b24gPSBpc0hvbWUgPyBtLmhvbWVTY29yZSA+IG0uYXdheVNjb3JlIDogbS5hd2F5U2NvcmUgPiBtLmhvbWVTY29yZTsKICAgICAgcmV0dXJuIHdvbiA/IDEgOiAwOwogICAgfSk7Cn0K'))"

REM ============================================================
REM api\_lib\providers.js
REM ============================================================
powershell -NoProfile -Command "[IO.File]::WriteAllBytes('api\_lib\providers.js', [Convert]::FromBase64String('Ly8gRGF0YSBwcm92aWRlciBhZGFwdGVycy4gTm9ybWFsaXplIGV4dGVybmFsIEFQSSBzaGFwZXMgdG8gb3VyIGludGVybmFsIGZvcm1hdC4KCmNvbnN0IFJBUElEQVBJX0tFWSA9IHByb2Nlc3MuZW52LlJBUElEQVBJX0tFWTsKY29uc3QgT0REU19BUElfS0VZID0gcHJvY2Vzcy5lbnYuT0REU19BUElfS0VZOwpjb25zdCBMRUFHVUVfSUQgPSBwYXJzZUludChwcm9jZXNzLmVudi5MRUFHVUVfSUQgfHwgJzM5JywgMTApOwpjb25zdCBDVVJSRU5UX1NFQVNPTiA9IHBhcnNlSW50KHByb2Nlc3MuZW52LkNVUlJFTlRfU0VBU09OIHx8ICcyMDI1JywgMTApOwpjb25zdCBQUkVWSU9VU19TRUFTT04gPSBwYXJzZUludChwcm9jZXNzLmVudi5QUkVWSU9VU19TRUFTT04gfHwgJzIwMjQnLCAxMCk7CgpleHBvcnQgeyBMRUFHVUVfSUQsIENVUlJFTlRfU0VBU09OLCBQUkVWSU9VU19TRUFTT04gfTsKCmV4cG9ydCBhc3luYyBmdW5jdGlvbiBmZXRjaEFwaUZvb3RiYWxsRml4dHVyZXMobGVhZ3VlSWQgPSBMRUFHVUVfSUQsIHNlYXNvbiA9IENVUlJFTlRfU0VBU09OKSB7CiAgaWYgKCFSQVBJREFQSV9LRVkpIHRocm93IG5ldyBFcnJvcignUkFQSURBUElfS0VZIG5vdCBzZXQgaW4gZW52aXJvbm1lbnQnKTsKCiAgY29uc3QgdXJsID0gYGh0dHBzOi8vYXBpLWZvb3RiYWxsLXYxLnAucmFwaWRhcGkuY29tL3YzL2ZpeHR1cmVzP2xlYWd1ZT0ke2xlYWd1ZUlkfSZzZWFzb249JHtzZWFzb259Jm5leHQ9MjBgOwogIGNvbnN0IHJlcyA9IGF3YWl0IGZldGNoKHVybCwgewogICAgaGVhZGVyczogewogICAgICAnWC1SYXBpZEFQSS1LZXknOiBSQVBJREFQSV9LRVksCiAgICAgICdYLVJhcGlkQVBJLUhvc3QnOiAnYXBpLWZvb3RiYWxsLXYxLnAucmFwaWRhcGkuY29tJywKICAgIH0sCiAgfSk7CgogIGlmICghcmVzLm9rKSB7CiAgICBjb25zdCB0ZXh0ID0gYXdhaXQgcmVzLnRleHQoKTsKICAgIHRocm93IG5ldyBFcnJvcihgQVBJLUZvb3RiYWxsIGZpeHR1cmVzIGVycm9yICgke3Jlcy5zdGF0dXN9KTogJHt0ZXh0LnNsaWNlKDAsIDIwMCl9YCk7CiAgfQoKICBjb25zdCBqc29uID0gYXdhaXQgcmVzLmpzb24oKTsKICByZXR1cm4gKGpzb24ucmVzcG9uc2UgfHwgW10pLm1hcChmID0+ICh7CiAgICBpZDogYGFmXyR7Zi5maXh0dXJlLmlkfWAsCiAgICBob21lOiBgYWZfdGVhbV8ke2YudGVhbXMuaG9tZS5pZH1gLAogICAgYXdheTogYGFmX3RlYW1fJHtmLnRlYW1zLmF3YXkuaWR9YCwKICAgIGhvbWVOYW1lOiBmLnRlYW1zLmhvbWUubmFtZSwKICAgIGF3YXlOYW1lOiBmLnRlYW1zLmF3YXkubmFtZSwKICAgIGRhdGU6IGYuZml4dHVyZS5kYXRlLnNwbGl0KCdUJylbMF0sCiAgICB0aW1lOiBmLmZpeHR1cmUuZGF0ZS5zcGxpdCgnVCcpWzFdLnNsaWNlKDAsIDUpLAogICAgdmVudWU6IGYuZml4dHVyZS52ZW51ZT8ubmFtZSB8fCAnVEJEJywKICAgIGxlYWd1ZTogZi5sZWFndWUubmFtZSwKICB9KSk7Cn0KCmV4cG9ydCBhc3luYyBmdW5jdGlvbiBmZXRjaEFwaUZvb3RiYWxsSGlzdG9yaWNhbChsZWFndWVJZCA9IExFQUdVRV9JRCwgc2Vhc29uID0gUFJFVklPVVNfU0VBU09OKSB7CiAgaWYgKCFSQVBJREFQSV9LRVkpIHRocm93IG5ldyBFcnJvcignUkFQSURBUElfS0VZIG5vdCBzZXQgaW4gZW52aXJvbm1lbnQnKTsKCiAgY29uc3QgdXJsID0gYGh0dHBzOi8vYXBpLWZvb3RiYWxsLXYxLnAucmFwaWRhcGkuY29tL3YzL2ZpeHR1cmVzP2xlYWd1ZT0ke2xlYWd1ZUlkfSZzZWFzb249JHtzZWFzb259JnN0YXR1cz1GVGA7CiAgY29uc3QgcmVzID0gYXdhaXQgZmV0Y2godXJsLCB7CiAgICBoZWFkZXJzOiB7CiAgICAgICdYLVJhcGlkQVBJLUtleSc6IFJBUElEQVBJX0tFWSwKICAgICAgJ1gtUmFwaWRBUEktSG9zdCc6ICdhcGktZm9vdGJhbGwtdjEucC5yYXBpZGFwaS5jb20nLAogICAgfSwKICB9KTsKCiAgaWYgKCFyZXMub2spIHsKICAgIGNvbnN0IHRleHQgPSBhd2FpdCByZXMudGV4dCgpOwogICAgdGhyb3cgbmV3IEVycm9yKGBBUEktRm9vdGJhbGwgaGlzdG9yaWNhbCBlcnJvciAoJHtyZXMuc3RhdHVzfSk6ICR7dGV4dC5zbGljZSgwLCAyMDApfWApOwogIH0KCiAgY29uc3QganNvbiA9IGF3YWl0IHJlcy5qc29uKCk7CiAgcmV0dXJuIChqc29uLnJlc3BvbnNlIHx8IFtdKQogICAgLmZpbHRlcihmID0+IGYuZ29hbHMuaG9tZSAhPT0gbnVsbCAmJiBmLmdvYWxzLmF3YXkgIT09IG51bGwpCiAgICAubWFwKGYgPT4gKHsKICAgICAgaWQ6IGBhZl8ke2YuZml4dHVyZS5pZH1gLAogICAgICBob21lSWQ6IGBhZl90ZWFtXyR7Zi50ZWFtcy5ob21lLmlkfWAsCiAgICAgIGF3YXlJZDogYGFmX3RlYW1fJHtmLnRlYW1zLmF3YXkuaWR9YCwKICAgICAgaG9tZU5hbWU6IGYudGVhbXMuaG9tZS5uYW1lLAogICAgICBhd2F5TmFtZTogZi50ZWFtcy5hd2F5Lm5hbWUsCiAgICAgIGhvbWVTY29yZTogZi5nb2Fscy5ob21lLAogICAgICBhd2F5U2NvcmU6IGYuZ29hbHMuYXdheSwKICAgICAgZGF0ZTogZi5maXh0dXJlLmRhdGUuc3BsaXQoJ1QnKVswXSwKICAgICAgaG9tZVdvbjogZi5nb2Fscy5ob21lID4gZi5nb2Fscy5hd2F5LAogICAgfSkpCiAgICAuc29ydCgoYSwgYikgPT4gYS5kYXRlLmxvY2FsZUNvbXBhcmUoYi5kYXRlKSk7Cn0KCmV4cG9ydCBhc3luYyBmdW5jdGlvbiBmZXRjaE9kZHMoc3BvcnQgPSAnc29jY2VyX2VwbCcpIHsKICBpZiAoIU9ERFNfQVBJX0tFWSkgcmV0dXJuIHt9OwoKICBjb25zdCB1cmwgPSBgaHR0cHM6Ly9hcGkudGhlLW9kZHMtYXBpLmNvbS92NC9zcG9ydHMvJHtzcG9ydH0vb2Rkcy8/YXBpS2V5PSR7T0REU19BUElfS0VZfSZyZWdpb25zPXVrLGV1Jm1hcmtldHM9aDJoJm9kZHNGb3JtYXQ9ZGVjaW1hbGA7CiAgY29uc3QgcmVzID0gYXdhaXQgZmV0Y2godXJsKTsKICBpZiAoIXJlcy5vaykgcmV0dXJuIHt9OwogIGNvbnN0IGpzb24gPSBhd2FpdCByZXMuanNvbigpOwoKICBjb25zdCBsb29rdXAgPSB7fTsKICBmb3IgKGNvbnN0IGdhbWUgb2YganNvbikgewogICAgaWYgKCFnYW1lLmJvb2ttYWtlcnMgfHwgIWdhbWUuYm9va21ha2Vyc1swXSkgY29udGludWU7CiAgICBjb25zdCBtYXJrZXQgPSBnYW1lLmJvb2ttYWtlcnNbMF0ubWFya2V0cz8uZmluZChtID0+IG0ua2V5ID09PSAnaDJoJyk7CiAgICBpZiAoIW1hcmtldCkgY29udGludWU7CgogICAgY29uc3QgaG9tZU91dGNvbWUgPSBtYXJrZXQub3V0Y29tZXMuZmluZChvID0+IG8ubmFtZSA9PT0gZ2FtZS5ob21lX3RlYW0pOwogICAgY29uc3QgYXdheU91dGNvbWUgPSBtYXJrZXQub3V0Y29tZXMuZmluZChvID0+IG8ubmFtZSA9PT0gZ2FtZS5hd2F5X3RlYW0pOwogICAgY29uc3QgZHJhd091dGNvbWUgPSBtYXJrZXQub3V0Y29tZXMuZmluZChvID0+IG8ubmFtZSA9PT0gJ0RyYXcnKTsKCiAgICBjb25zdCBrZXkgPSBgJHtnYW1lLmhvbWVfdGVhbX18JHtnYW1lLmF3YXlfdGVhbX1gOwogICAgbG9va3VwW2tleV0gPSB7CiAgICAgIGhvbWU6IGhvbWVPdXRjb21lPy5wcmljZSB8fCBudWxsLAogICAgICBhd2F5OiBhd2F5T3V0Y29tZT8ucHJpY2UgfHwgbnVsbCwKICAgICAgZHJhdzogZHJhd091dGNvbWU/LnByaWNlIHx8IG51bGwsCiAgICB9OwogIH0KICByZXR1cm4gbG9va3VwOwp9Cg=='))"

REM ============================================================
REM api\fixtures.js
REM ============================================================
powershell -NoProfile -Command "[IO.File]::WriteAllBytes('api\fixtures.js', [Convert]::FromBase64String('aW1wb3J0IHsgZmV0Y2hBcGlGb290YmFsbEZpeHR1cmVzLCBmZXRjaE9kZHMgfSBmcm9tICcuL19saWIvcHJvdmlkZXJzLmpzJzsKaW1wb3J0IHsgZ2V0Q2FjaGVkLCBzZXRDYWNoZWQgfSBmcm9tICcuL19saWIvY2FjaGUuanMnOwppbXBvcnQgeyBzZXRDb3JzIH0gZnJvbSAnLi9fbGliL2NvcnMuanMnOwoKZXhwb3J0IGRlZmF1bHQgYXN5bmMgZnVuY3Rpb24gaGFuZGxlcihyZXEsIHJlcykgewogIHNldENvcnMocmVzKTsKICBpZiAocmVxLm1ldGhvZCA9PT0gJ09QVElPTlMnKSByZXR1cm4gcmVzLnN0YXR1cygyMDApLmVuZCgpOwoKICB0cnkgewogICAgY29uc3QgY2FjaGVkID0gZ2V0Q2FjaGVkKCdmaXh0dXJlcycpOwogICAgaWYgKGNhY2hlZCkgcmV0dXJuIHJlcy5zdGF0dXMoMjAwKS5qc29uKGNhY2hlZCk7CgogICAgY29uc3QgZml4dHVyZXMgPSBhd2FpdCBmZXRjaEFwaUZvb3RiYWxsRml4dHVyZXMoKTsKICAgIGNvbnN0IG9kZHMgPSBhd2FpdCBmZXRjaE9kZHMoJ3NvY2Nlcl9lcGwnKTsKCiAgICBjb25zdCBlbnJpY2hlZCA9IGZpeHR1cmVzLm1hcChmID0+IHsKICAgICAgY29uc3Qgb2Rkc0tleSA9IGAke2YuaG9tZU5hbWV9fCR7Zi5hd2F5TmFtZX1gOwogICAgICByZXR1cm4geyAuLi5mLCBib29rbWFrZXJPZGRzOiBvZGRzW29kZHNLZXldIHx8IG51bGwgfTsKICAgIH0pOwoKICAgIHNldENhY2hlZCgnZml4dHVyZXMnLCBlbnJpY2hlZCk7CiAgICByZXR1cm4gcmVzLnN0YXR1cygyMDApLmpzb24oZW5yaWNoZWQpOwogIH0gY2F0Y2ggKGVycikgewogICAgY29uc29sZS5lcnJvcignZml4dHVyZXMgZXJyb3I6JywgZXJyKTsKICAgIHJldHVybiByZXMuc3RhdHVzKDUwMCkuanNvbih7IGVycm9yOiBlcnIubWVzc2FnZSB9KTsKICB9Cn0K'))"

REM ============================================================
REM api\teams.js
REM ============================================================
powershell -NoProfile -Command "[IO.File]::WriteAllBytes('api\teams.js', [Convert]::FromBase64String('aW1wb3J0IHsgZmV0Y2hBcGlGb290YmFsbEhpc3RvcmljYWwgfSBmcm9tICcuL19saWIvcHJvdmlkZXJzLmpzJzsKaW1wb3J0IHsgY29tcHV0ZUVsb1JhdGluZ3MsIGV4dHJhY3RGb3JtIH0gZnJvbSAnLi9fbGliL2Vsby5qcyc7CmltcG9ydCB7IGdldENhY2hlZCwgc2V0Q2FjaGVkIH0gZnJvbSAnLi9fbGliL2NhY2hlLmpzJzsKaW1wb3J0IHsgc2V0Q29ycyB9IGZyb20gJy4vX2xpYi9jb3JzLmpzJzsKCmV4cG9ydCBkZWZhdWx0IGFzeW5jIGZ1bmN0aW9uIGhhbmRsZXIocmVxLCByZXMpIHsKICBzZXRDb3JzKHJlcyk7CiAgaWYgKHJlcS5tZXRob2QgPT09ICdPUFRJT05TJykgcmV0dXJuIHJlcy5zdGF0dXMoMjAwKS5lbmQoKTsKCiAgdHJ5IHsKICAgIGNvbnN0IGNhY2hlZCA9IGdldENhY2hlZCgndGVhbXMnKTsKICAgIGlmIChjYWNoZWQpIHJldHVybiByZXMuc3RhdHVzKDIwMCkuanNvbihjYWNoZWQpOwoKICAgIGNvbnN0IGxlYWd1ZUlkID0gcGFyc2VJbnQocHJvY2Vzcy5lbnYuTEVBR1VFX0lEIHx8ICczOScsIDEwKTsKICAgIGNvbnN0IHByZXZTZWFzb25OdW0gPSBwYXJzZUludChwcm9jZXNzLmVudi5QUkVWSU9VU19TRUFTT04gfHwgJzIwMjQnLCAxMCk7CiAgICBjb25zdCBjdXJyU2Vhc29uTnVtID0gcGFyc2VJbnQocHJvY2Vzcy5lbnYuQ1VSUkVOVF9TRUFTT04gfHwgJzIwMjUnLCAxMCk7CgogICAgY29uc3QgcHJldlNlYXNvbiA9IGF3YWl0IGZldGNoQXBpRm9vdGJhbGxIaXN0b3JpY2FsKGxlYWd1ZUlkLCBwcmV2U2Vhc29uTnVtKTsKICAgIGNvbnN0IGN1cnJlbnRTZWFzb24gPSBhd2FpdCBmZXRjaEFwaUZvb3RiYWxsSGlzdG9yaWNhbChsZWFndWVJZCwgY3VyclNlYXNvbk51bSk7CiAgICBjb25zdCBhbGxNYXRjaGVzID0gWy4uLnByZXZTZWFzb24sIC4uLmN1cnJlbnRTZWFzb25dOwoKICAgIGlmIChhbGxNYXRjaGVzLmxlbmd0aCA9PT0gMCkgcmV0dXJuIHJlcy5zdGF0dXMoMjAwKS5qc29uKFtdKTsKCiAgICBjb25zdCBlbG9SYXRpbmdzID0gY29tcHV0ZUVsb1JhdGluZ3MoYWxsTWF0Y2hlcyk7CgogICAgY29uc3QgdGVhbU1hcCA9IHt9OwogICAgZm9yIChjb25zdCBtIG9mIGFsbE1hdGNoZXMpIHsKICAgICAgaWYgKCF0ZWFtTWFwW20uaG9tZUlkXSkgdGVhbU1hcFttLmhvbWVJZF0gPSB7IGlkOiBtLmhvbWVJZCwgbmFtZTogbS5ob21lTmFtZSwgc3BvcnQ6ICdmb290YmFsbCcgfTsKICAgICAgaWYgKCF0ZWFtTWFwW20uYXdheUlkXSkgdGVhbU1hcFttLmF3YXlJZF0gPSB7IGlkOiBtLmF3YXlJZCwgbmFtZTogbS5hd2F5TmFtZSwgc3BvcnQ6ICdmb290YmFsbCcgfTsKICAgIH0KCiAgICBjb25zdCB0ZWFtcyA9IE9iamVjdC52YWx1ZXModGVhbU1hcCkubWFwKHQgPT4gKHsKICAgICAgLi4udCwKICAgICAgZWxvOiBlbG9SYXRpbmdzW3QuaWRdIHx8IDE1MDAsCiAgICAgIGZvcm06IGV4dHJhY3RGb3JtKHQuaWQsIGFsbE1hdGNoZXMsIDEwKSwKICAgICAgaW5qdXJpZXM6IDAsCiAgICB9KSk7CgogICAgc2V0Q2FjaGVkKCd0ZWFtcycsIHRlYW1zKTsKICAgIHJldHVybiByZXMuc3RhdHVzKDIwMCkuanNvbih0ZWFtcyk7CiAgfSBjYXRjaCAoZXJyKSB7CiAgICBjb25zb2xlLmVycm9yKCd0ZWFtcyBlcnJvcjonLCBlcnIpOwogICAgcmV0dXJuIHJlcy5zdGF0dXMoNTAwKS5qc29uKHsgZXJyb3I6IGVyci5tZXNzYWdlIH0pOwogIH0KfQo='))"

REM ============================================================
REM api\historical.js
REM ============================================================
powershell -NoProfile -Command "[IO.File]::WriteAllBytes('api\historical.js', [Convert]::FromBase64String('aW1wb3J0IHsgZmV0Y2hBcGlGb290YmFsbEhpc3RvcmljYWwgfSBmcm9tICcuL19saWIvcHJvdmlkZXJzLmpzJzsKaW1wb3J0IHsgZ2V0Q2FjaGVkLCBzZXRDYWNoZWQgfSBmcm9tICcuL19saWIvY2FjaGUuanMnOwppbXBvcnQgeyBzZXRDb3JzIH0gZnJvbSAnLi9fbGliL2NvcnMuanMnOwoKZXhwb3J0IGRlZmF1bHQgYXN5bmMgZnVuY3Rpb24gaGFuZGxlcihyZXEsIHJlcykgewogIHNldENvcnMocmVzKTsKICBpZiAocmVxLm1ldGhvZCA9PT0gJ09QVElPTlMnKSByZXR1cm4gcmVzLnN0YXR1cygyMDApLmVuZCgpOwoKICB0cnkgewogICAgY29uc3QgY2FjaGVkID0gZ2V0Q2FjaGVkKCdoaXN0b3JpY2FsJyk7CiAgICBpZiAoY2FjaGVkKSByZXR1cm4gcmVzLnN0YXR1cygyMDApLmpzb24oY2FjaGVkKTsKCiAgICBjb25zdCBsZWFndWVJZCA9IHBhcnNlSW50KHByb2Nlc3MuZW52LkxFQUdVRV9JRCB8fCAnMzknLCAxMCk7CiAgICBjb25zdCBzZWFzb25OdW0gPSBwYXJzZUludChwcm9jZXNzLmVudi5QUkVWSU9VU19TRUFTT04gfHwgJzIwMjQnLCAxMCk7CgogICAgY29uc3QgbWF0Y2hlcyA9IGF3YWl0IGZldGNoQXBpRm9vdGJhbGxIaXN0b3JpY2FsKGxlYWd1ZUlkLCBzZWFzb25OdW0pOwoKICAgIGNvbnN0IHNpbXBsaWZpZWQgPSBtYXRjaGVzLm1hcChtID0+ICh7CiAgICAgIGlkOiBtLmlkLAogICAgICBob21lOiBtLmhvbWVJZCwKICAgICAgYXdheTogbS5hd2F5SWQsCiAgICAgIGhvbWVXb246IG0uaG9tZVdvbiwKICAgICAgZGF0ZTogbS5kYXRlLAogICAgfSkpOwoKICAgIHNldENhY2hlZCgnaGlzdG9yaWNhbCcsIHNpbXBsaWZpZWQpOwogICAgcmV0dXJuIHJlcy5zdGF0dXMoMjAwKS5qc29uKHNpbXBsaWZpZWQpOwogIH0gY2F0Y2ggKGVycikgewogICAgY29uc29sZS5lcnJvcignaGlzdG9yaWNhbCBlcnJvcjonLCBlcnIpOwogICAgcmV0dXJuIHJlcy5zdGF0dXMoNTAwKS5qc29uKHsgZXJyb3I6IGVyci5tZXNzYWdlIH0pOwogIH0KfQo='))"

echo.
echo === Done! ===
echo.
echo Files created:
echo   - package.json, vercel.json, .env.example, .gitignore, README.md
echo   - api\fixtures.js, api\teams.js, api\historical.js
echo   - api\_lib\cache.js, api\_lib\cors.js, api\_lib\elo.js, api\_lib\providers.js
echo.
echo Next: create empty repo on GitHub, then:
echo   git init
echo   git add .
echo   git commit -m "initial commit"
echo   git branch -M main
echo   git remote add origin https://github.com/shpin2006-lang/betinsight-api.git
echo   git push -u origin main
echo.
pause