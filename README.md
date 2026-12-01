# Swedish Electricity Price & Usage Logger

An application and database solution for logging and analyzing regional electricity prices (öre/kWh) and consumption (kWh) across Swedish bidding zones (SE1-SE4).

## Purpose & Target Audience

- Purpose: Collect and compare regional electricity prices between northern and southern Sweden (Luleå SE1, Stockholm SE3, Göteborg SE3, and Malmö SE4) and link usage to specific household appliances.
- Target Audience: Energy analysts, smart-home users, and households looking to track and optimize electricity costs.

## Tech Stack

- Language: Python 3.10+ (standard libraries `random` and `datetime`)
- Database: MySQL (Phase 2)
- Containers & Cloud: Docker, GitHub Actions, Azure (Phases 3-6)

## Getting Started

1. Navigate to the `src` directory:

```bash
cd src
```

2. Run the logger script:

```bash
python energy_logger.py
```

## Phase 1 (energy_logger.py)

- Simulates hourly readings for Malmö (SE4), Göteborg (SE3), Stockholm (SE3), and Luleå (SE1) with lower base price in SE1 than SE3/SE4, `price_ore`, `usage_kwh`, and timestamp.

## Database and ER Diagram

- Tables: `grid_zones`, `cities`, `appliances`, `energy_logs`, `users`, `user_appliances`.
- One-to-many: `grid_zones` to `cities`, `cities` to `energy_logs`, and `appliances` to `energy_logs`.
- Many-to-many: `users` and `appliances` via `user_appliances`.
- ER diagram: ![ER Diagram](er-diagram.png)

## SQL and Queries

- `schema.sql`: skapar databas och tabeller.
- `test_queries.sql`: testdata, CRUD, sök, JOIN, rapport och VIEW. 

## Python, Security and Design Choices

- Python-koppling: *(hur appen kopplar upp mot MySQL med `%s`)*
- Säkerhet: egen MySQL-användare utan root-rättigheter, parametriserade frågor och `FOREIGN KEY`.
- Designval: normalisering, `DECIMAL` för energivärden/priser och nycklar. 

## Project Roadmap
- [x] Phase 1: Python Core Logger (SE1-SE4 price and usage simulation)
- [ ] Phase 2: MySQL database, ER diagram, views, and Python integration
- [ ] Phase 3: Docker and Docker Compose setup
- [ ] Phase 4: CI/CD pipeline with GitHub Actions and Azure
- [ ] Phase 5: Automated unit tests (`unittest`)
- [ ] Phase 6: Network security (VNet, NSG, and DNS)
