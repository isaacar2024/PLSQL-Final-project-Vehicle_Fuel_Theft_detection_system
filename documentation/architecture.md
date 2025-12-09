# System Architecture

## Entity Relationship Diagram (ERD)
The system uses a relational model centering on the `VEHICLES` entity. 
*(See `er_diagram.jpg` in this folder)*

## Logic Flow
1.  User inserts data into `FUEL_LOGS`.
2.  `TRG_CHECK_OVER_REFUEL` fires BEFORE INSERT.
3.  Logic checks `Fuel + Current > Capacity`.
4.  If True -> Insert into `ALERTS` and RAISE ERROR.
5.  If False -> Commit to Database.