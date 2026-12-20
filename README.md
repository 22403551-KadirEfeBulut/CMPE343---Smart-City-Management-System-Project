# CMPE343 Smart City Management System Project

## Smart City Management System ERD
<img width="5063" height="3470" alt="ER diagram" src="https://github.com/user-attachments/assets/832794a9-84a7-46b7-8d78-485cce31fbf3" />

This Entity-Relationship Diagram (Chen notation) shows the 10-table database structure for the Smart City Management System[cite: 3]. It connects districts, citizens, city infrastructure, telemetry data, incidents, and maintenance operations[cite: 3].

**Entities:**
- **`districts`**: Stores city districts with their name, area, and population[cite: 3].
- **`citizens`**: Keeps registered citizen contact details and registration dates[cite: 3].
- **`infrastructure_assets`**: Main entity for city assets (supertype), storing location code, type, installation date, and condition status[cite: 3].
  - **`street_lights`** *(ISA subtype)*: Stores bulb type, wattage, and auto-dimming info[cite: 3].
  - **`traffic_sensors`** *(ISA subtype)*: Stores road name, lane count, detection range, and accident detection info[cite: 3].
- **`asset_telemetry`**: Logs metric readings, units, threshold flags, and timestamps from assets[cite: 3].
- **`service_incidents`**: Tracks reported issues (from citizens or sensors) with category, priority, description, and status[cite: 3].
- **`work_orders`**: Records maintenance tasks, assigned/completed dates, labor cost, and notes[cite: 3].
- **`field_teams`**: Holds maintenance team names, specializations, member counts, and availability[cite: 3].
- **`work_order_materials`**: Tracks materials, quantities, and unit costs used in work orders[cite: 3].

**Main Relationships:**
- A **district** has many **citizens** (`1:N`) and contains many **infrastructure assets** (`1:N`)[cite: 3].
- **Infrastructure assets** specialize into **street lights** and **traffic sensors** (`ISA`)[cite: 3].
- An **asset** generates many **telemetry readings** (`1:N`) and can be concerned in many **service incidents** (`1:N`)[cite: 3].
- A **citizen** can report many **service incidents** (`1:N`)[cite: 3].
- A **service incident** triggers many **work orders** (`1:N`)[cite: 3].
- A **field teams** performs many **work orders** (`1:N`)[cite: 3].
- A **work orders** uses many **material usage** records (`1:N`)[cite: 3].

## Create Table Code
<img width="487" height="113" alt="image" src="https://github.com/user-attachments/assets/6a4aebc7-16ae-42b3-8925-c813357d7a96" />
<img width="690" height="161" alt="image" src="https://github.com/user-attachments/assets/a13166ae-c31d-4987-ae1c-95d7df2d1378" />
<img width="747" height="197" alt="image" src="https://github.com/user-attachments/assets/121d19e3-250c-4597-8b8a-149c2d16452b" />
<img width="808" height="172" alt="image" src="https://github.com/user-attachments/assets/e5c0e9da-e78b-4731-8db7-63ec489d9128" />
<img width="833" height="187" alt="image" src="https://github.com/user-attachments/assets/5bd1d453-e0cd-4240-8149-2aa4fafdda1a" />
<img width="821" height="179" alt="image" src="https://github.com/user-attachments/assets/595fce6b-8d6e-4383-8063-495665266092" />
<img width="1049" height="145" alt="image" src="https://github.com/user-attachments/assets/f410caf4-1aec-41d8-be2f-8729093b7cd1" />
<img width="1059" height="266" alt="image" src="https://github.com/user-attachments/assets/753687db-c6e2-488e-846a-a3e3af83942c" />
<img width="770" height="197" alt="image" src="https://github.com/user-attachments/assets/069479a7-7ce1-4984-9cdd-0a3462181001" />
<img width="738" height="149" alt="image" src="https://github.com/user-attachments/assets/6a748197-bc63-4cb7-8124-95824df73b52" />





## Inserts
<img width="771" height="169" alt="image" src="https://github.com/user-attachments/assets/4edffc26-416e-4f9b-9def-02d8bb028104" />
<img width="1392" height="442" alt="image" src="https://github.com/user-attachments/assets/9dd037db-2cbb-4b6b-b462-98424c999a56" />
<img width="583" height="141" alt="image" src="https://github.com/user-attachments/assets/985a160e-127d-46a3-96b8-302ad186ee04" />
<img width="1273" height="346" alt="image" src="https://github.com/user-attachments/assets/18d63f4c-6290-4f3d-b7e1-15a014dcdee8" />
<img width="544" height="123" alt="image" src="https://github.com/user-attachments/assets/e0fcb6b3-f494-4c6a-8c8d-b1b294de2539" />
<img width="724" height="324" alt="image" src="https://github.com/user-attachments/assets/cb123431-e485-40ab-91b1-36c6a69200a7" />
<img width="733" height="128" alt="image" src="https://github.com/user-attachments/assets/5012df39-f7ee-46d1-940d-15c66e4c25ce" />
<img width="971" height="320" alt="image" src="https://github.com/user-attachments/assets/b4f2aaf6-3a30-4001-8d89-2454b5bf148c" />
<img width="859" height="175" alt="image" src="https://github.com/user-attachments/assets/1afd24ed-aaa2-4bd7-9e86-fd281a358101" />

<img width="1240" height="409" alt="image" src="https://github.com/user-attachments/assets/7d2d85d0-2b33-48eb-babf-01d1ccae4696" />
<img width="851" height="142" alt="image" src="https://github.com/user-attachments/assets/afdf3690-da67-4f19-9c77-4885b1d49772" />

<img width="1861" height="355" alt="image" src="https://github.com/user-attachments/assets/7f7d1f49-a3b7-4b23-9ac3-edf34509e7a1" />
<img width="708" height="104" alt="image" src="https://github.com/user-attachments/assets/ec4cc85f-e683-4de8-b473-192687f11fe2" />

<img width="953" height="271" alt="image" src="https://github.com/user-attachments/assets/7915cce1-7c0c-4cd2-9b95-aa112795616d" />
<img width="901" height="106" alt="image" src="https://github.com/user-attachments/assets/1db79d5d-69e0-435c-94a3-08d9cec36e1b" />

<img width="1270" height="268" alt="image" src="https://github.com/user-attachments/assets/ca1a273a-0e80-4842-9ba7-812e8c5c392c" />
<img width="707" height="145" alt="image" src="https://github.com/user-attachments/assets/2faf9f79-9327-4909-a1e7-a34ea6bdd968" />

<img width="853" height="340" alt="image" src="https://github.com/user-attachments/assets/a04a053e-57d3-4ed2-990b-77b4e99f50e1" />
<img width="802" height="147" alt="image" src="https://github.com/user-attachments/assets/3675cc24-f21e-4988-b705-03c35eddceba" />

<img width="1249" height="349" alt="image" src="https://github.com/user-attachments/assets/b1735e84-ee3b-41e8-86cd-dbcab799e2e1" />

## SQL Queries (Part 1)

## Query 1
<img width="1470" height="838" alt="Screenshot 2026-12-19 at 20 30 41" src="https://github.com/user-attachments/assets/c44b35a6-e90e-4446-9aaa-0a081a8ce05e" />

## Query 2
<img width="1470" height="838" alt="Screenshot 2026-12-19 at 20 44 05" src="https://github.com/user-attachments/assets/e0270325-f798-4540-ba09-8dc5199592a0" />

## Query 3
<img width="1470" height="838" alt="Screenshot 2026-12-19 at 20 44 38" src="https://github.com/user-attachments/assets/ff24c0f6-7226-4998-ae6c-182ae6f8fab3" />

## Query 4
<img width="1470" height="838" alt="Screenshot 2026-12-19 at 20 45 06" src="https://github.com/user-attachments/assets/211032e4-ea96-47c5-962d-eed625593f54" />

## Query 5
<img width="1470" height="838" alt="Screenshot 2026-12-19 at 20 45 25" src="https://github.com/user-attachments/assets/eb3ceda7-4206-4969-ae14-ed3165e138fd" />

## Query 6
<img width="1470" height="838" alt="Screenshot 2026-12-19 at 20 45 48" src="https://github.com/user-attachments/assets/4892b9c3-91db-4c8f-8040-9c24a1970b3b" />

## Query 7
<img width="1470" height="838" alt="Screenshot 2026-12-19 at 20 46 05" src="https://github.com/user-attachments/assets/21783556-da2c-41eb-8663-8a9171d84b50" />

## Query 8
<img width="1470" height="838" alt="Screenshot 2026-12-19 at 20 46 29" src="https://github.com/user-attachments/assets/94ffd790-857d-4339-9a7c-0def483d1383" />

## SQL Queries (Part 2)

## Query 9
<img width="1920" height="1020" alt="Screenshot 2026-12-20 112147" src="https://github.com/user-attachments/assets/66a685d9-59d3-407c-9d94-c46cafad2094" />

## Query 10
<img width="1920" height="1020" alt="Screenshot 2026-12-20 112204" src="https://github.com/user-attachments/assets/6449eca7-cb25-4f59-aa75-715ef3926e73" />

## Query 11
<img width="1920" height="1020" alt="Screenshot 2026-12-20 112223" src="https://github.com/user-attachments/assets/14eb95ce-3530-4ed0-a914-21b28de26789" />

## Query 12
<img width="1920" height="1020" alt="Screenshot 2026-12-20 112242" src="https://github.com/user-attachments/assets/2c56bebf-aaa0-476f-a678-98184121cf1f" />

## Query 13 
<img width="1920" height="1020" alt="Screenshot 2026-12-20 112258" src="https://github.com/user-attachments/assets/96ea999c-2058-4406-bad3-68ea3ae3c72c" />

## Query 14
<img width="1920" height="1020" alt="Screenshot 2026-12-20 112311" src="https://github.com/user-attachments/assets/784859f1-b79e-4309-aae9-f106961a0749" />

## Query 15
<img width="1920" height="1020" alt="Screenshot 2026-12-20 112325" src="https://github.com/user-attachments/assets/ef3a41f7-3b54-4b13-b7d7-75f81569aed1" />

## Query 16 
<img width="1920" height="1020" alt="Screenshot 2026-12-20 112338" src="https://github.com/user-attachments/assets/8a3fbe1e-88a2-4d63-97b0-35d0e2fb2409" />








