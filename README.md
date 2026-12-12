# DealFlow

A local, full-stack B2B matching MVP. DealFlow keeps company profiles and connection requests in SQLite, uses a deterministic C++ scoring engine, and serves a responsive vanilla-JS frontend from the same C++ HTTP server.

**Demo data is fictional and is not independently verified.** The intake extractor is explicitly rule-based, not AI.

## Run on Windows

The project vendors `cpp-httplib`, `nlohmann/json`, and the SQLite amalgamation, so no package download is required. It needs the MSYS2 UCRT64 compiler installed at `C:\msys64\ucrt64\bin` (GCC/G++ 16.2 was detected while building this project).

1. Double-click `build.bat` (or run `./build.bat` in PowerShell).
2. Run `./start.bat` from PowerShell, or launch `backend/server.exe` from the project root.
3. Open http://localhost:8081. Stop the server with Ctrl+C.

The build compiles SQLite as C and links it into the C++ server. `dealflow.db` is created in the project root and seeded with 30 synthetic companies on first start; later starts preserve profiles and requests. To reset demo data, stop the server and remove `dealflow.db`.

### Manual compile

From the project root:

```powershell
$env:PATH='C:\msys64\ucrt64\bin;'+$env:PATH
C:\msys64\ucrt64\bin\gcc.exe -O2 -c backend\sqlite3.c -o backend\sqlite3.o
C:\msys64\ucrt64\bin\g++.exe -std=c++17 -O2 -static -static-libgcc -static-libstdc++ -Ibackend backend\main.cpp backend\sqlite3.o -lws2_32 -o backend\server.exe
backend\server.exe
```

The original `C:\MinGW\bin\g++.exe` was present but failed to launch due to a Windows DLL relocation error. The working MSYS2 UCRT64 compiler is used instead. Vendored library sources: [cpp-httplib](https://github.com/yhirose/cpp-httplib), [nlohmann/json](https://github.com/nlohmann/json), and [SQLite amalgamation](https://www.sqlite.org/download.html).

## Demo walkthrough

- Start with Sharma Foods (Bhopal) selected.
- Enter the pouch requirement in the intake box. Rule based extraction detects the first quantity, an explicit FSSAI mention, and Madhya Pradesh. Product, quantity, budget, and region fields can be entered directly; the extraction summary shows what the rules derived.
- Review qualified matches and their score components/reasons. The API also supports reverse matching for businesses seeking your offers.
- Send an editable connection introduction. Select the receiver in the company dropdown to accept or decline it.
- Add a company profile with **Add company**. Selecting it switches the active workspace to the newly saved profile.

## Matching

The transparent score weights are capability/product 35%, quantity 25%, location 15%, budget 15%, and preference 10%. A simple token overlap determines product compatibility. Hard filters exclude a supplier without a requested certificate, delivery coverage, sufficient capacity, or compatible stated budget. Reasons and component scores are returned with every result. This hackathon implementation uses a straightforward text overlap, not semantic AI; review results before commercial use.

`GET /api/requirements` response includes actual elapsed engine milliseconds and a constraint pass count summary. Since returned companies are filtered before scoring, 100% constraint accuracy here means every returned record passed the implemented checks, not an independently audited business fit. Intake correctness has not been independently benchmarked.

## API

All API bodies/responses use JSON. The server serves the static frontend and API on port 8081.

| Method | Path | Purpose |
|---|---|---|
| GET | `/api/health` | Server/database health |
| GET | `/api/companies` | List profiles |
| GET | `/api/companies/{id}` | Read one profile |
| POST | `/api/companies` | Create a profile |
| GET | `/api/matches/{id}` | Forward matches based on profile requirements |
| GET | `/api/reverse-matches/{id}` | Find companies needing this profile’s offers |
| POST | `/api/requirements` | Rule-based intake and ranked matches; body accepts `company_id`, `text`, `product`, `quantity`, `certification`, `delivery_region`, `budget_min`, `budget_max` |
| GET | `/api/connections/{company_id}` | View sent and received requests |
| POST | `/api/connections` | Create request; accepts sender/receiver ids and editable introduction |
| PUT | `/api/connections/{id}` | Set status to `accepted` or `rejected` |

## Limitations

- Demo login is company selection, with no authentication or access control; use only on a trusted local machine.
- Rule based intake is intentionally small and reviewable. It is not a general language understanding system.
- Synthetic capability and trust signals are demonstrations, not verified business claims. No independent verification or review system exists.
- The match score is a deterministic heuristic. Business owners should confirm terms and compliance directly.
- This build targets Windows/MSYS2 UCRT64. For another environment, use the included dependency headers/sources and adjust compiler/linker flags.



