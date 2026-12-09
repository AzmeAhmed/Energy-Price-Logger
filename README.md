# Swedish Electricity Price & Usage Logger

An application and database solution for logging and analyzing regional electricity prices (öre/kWh) and consumption (kWh) across Swedish bidding zones (SE1-SE4).

## Purpose & Target Audience
- Purpose: Collect and compare regional electricity prices between northern and southern Sweden (Luleå SE1, Stockholm SE3, Göteborg SE3, and Malmö SE4) and link usage to specific household appliances.
- Target Audience: Energy analysts, smart-home users, and households looking to track and optimize electricity costs.

## Tech Stack
- Language: Python 3.10+ (`mysql-connector-python`, `random`, `datetime`)
- Database: MySQL 8
- Containers & Cloud: Docker, Docker Compose, GitHub Actions

## Getting Started

1. Start the MySQL database using Docker Compose:
```bash
docker compose up -d
```

2. Install Python dependencies:
```bash
pip install -r requirements.txt
```

3. Run the CLI menu application:
```bash
python src/main.py
```

*(Optional)* To run the standalone Phase 1 simulation script without database integration:
```bash
python src/energy_logger.py
```

## Database and ER Diagram
- Tables: `grid_zones`, `cities`, `appliances`, `energy_logs`, `users`, `user_appliances`
- One-to-many: `grid_zones` to `cities`, `cities` to `energy_logs`, and `appliances` to `energy_logs`
- Many-to-many: `users` and `appliances` via `user_appliances`
- ER diagram: ![ER Diagram](er-diagram.png)

## SQL and Queries
- `schema.sql`: Creates the `energy_db` database, tables, constraints, and relations.
- `seed.sql`: Populates the database with initial grid zones, cities, appliances, energy logs, and users.
- `test_queries.sql`: Contains CRUD examples, `JOIN` queries, aggregations (`GROUP BY` / `HAVING`), and the `v_energy_summary` view.

## Security (Requirement 13)
- Database Permissions: In production, the app should use a limited MySQL user (`SELECT`, `INSERT`, `UPDATE`, `DELETE`) instead of `root`, so it cannot drop tables or change the schema.
- SQL Injection: All queries with user input use parameterized placeholders (`%s`) instead of string formatting to prevent SQL injection.
- Referential Integrity: Foreign keys (`FOREIGN KEY ... ON DELETE RESTRICT`) ensure logs only reference valid cities and appliances, and stop deletion of appliances already used in logs.

## Design Choices (Requirement 14)
- Normalization (3NF): Data is split into `grid_zones`, `cities`, `appliances`, and `energy_logs` to avoid repeating city names, zones, and wattages in every log.
- Data Types: `DECIMAL(10, 2)` is used for `energy_kwh` for exact decimal values, and `DATETIME` is used for `log_date` to sort and filter by date and time.
- View (`v_energy_summary`): Created to simplify recurring queries by combining log data, city, zone, appliance, and consumption level (`Low`, `Medium`, `High`).

## Project Roadmap
- [x] Phase 1: Python Core Logger (SE1-SE4 price and usage simulation)
- [x] Phase 2: MySQL database, ER diagram, views, and Python CLI integration
- [x] Phase 3: Docker and Docker Compose setup
- [ ] Phase 4: CI/CD pipeline with GitHub Actions and Azure
- [ ] Phase 5: Automated unit tests (`unittest`)
- [ ] Phase 6: Network security (VNet, NSG, and DNS)