-- ---------------------------------------------------------------------
-- 1) DISTRICTS
-- Sehrin ilceleri/bolgeleri. Hem vatandaslar hem altyapi varliklari bir
-- ilceye baglidir. Ilce bazli istatistik sorgularinin temeli.
-- ---------------------------------------------------------------------
CREATE TABLE districts (
    district_id   SERIAL PRIMARY KEY,
    district_name VARCHAR(80)  NOT NULL UNIQUE,
    area_sq_km    NUMERIC(8,2) NOT NULL CHECK (area_sq_km > 0),
    population    INTEGER      NOT NULL CHECK (population >= 0)
);


-- ---------------------------------------------------------------------
-- 2) CITIZENS
-- Sisteme kayitli vatandaslar. Ariza bildirimini yapan kisi.
-- Her vatandas bir ilceye baglidir. E-posta tekil olmak zorunda.
-- ---------------------------------------------------------------------
CREATE TABLE citizens (
    citizen_id    SERIAL PRIMARY KEY,
    district_id   INTEGER      NOT NULL REFERENCES districts(district_id) ON DELETE RESTRICT,
    full_name     VARCHAR(100) NOT NULL,
    email         VARCHAR(120) NOT NULL UNIQUE,
    phone         VARCHAR(25)  NOT NULL,
    registered_at TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP
);


-- ---------------------------------------------------------------------
-- 3) INFRASTRUCTURE_ASSETS  (ISA UST TIP)
-- Sehirdeki tum fiziksel varliklarin ortak bilgileri: nerede, ne zaman
-- kuruldu, durumu ne. Tipe ozel bilgiler alt tablolarda (street_lights,
-- traffic_sensors).
-- asset_type = ayirici kolon (discriminator), hangi alt tabloya ait oldugunu soyler.
-- UNIQUE (asset_id, asset_type): alt tablolarin composite FK hedefi.
-- ---------------------------------------------------------------------
CREATE TABLE infrastructure_assets (
    asset_id         SERIAL PRIMARY KEY,
    district_id      INTEGER     NOT NULL REFERENCES districts(district_id) ON DELETE RESTRICT,
    asset_type       VARCHAR(30) NOT NULL CHECK (asset_type IN ('STREET_LIGHT', 'TRAFFIC_SENSOR')),
    location_code    VARCHAR(50) NOT NULL UNIQUE,
    installed_date   DATE        NOT NULL,
    condition_status VARCHAR(20) NOT NULL DEFAULT 'OPERATIONAL'
        CHECK (condition_status IN ('OPERATIONAL', 'FAULTY', 'MAINTENANCE', 'DECOMMISSIONED')),
    CONSTRAINT uq_asset_id_type UNIQUE (asset_id, asset_type)
);


-- ---------------------------------------------------------------------
-- 4) STREET_LIGHTS  (ISA ALT TIP 1)
-- Sadece sokak lambalarina ozel bilgiler: guc, ampul tipi, otomatik kisma.
-- asset_id hem PK hem FK. Composite FK sayesinde buraya sadece
-- asset_type = 'STREET_LIGHT' olan varlik eklenebilir.
-- ---------------------------------------------------------------------
CREATE TABLE street_lights (
    asset_id     INTEGER PRIMARY KEY,
    asset_type   VARCHAR(30) NOT NULL DEFAULT 'STREET_LIGHT' CHECK (asset_type = 'STREET_LIGHT'),
    wattage      INTEGER     NOT NULL CHECK (wattage > 0),
    bulb_type    VARCHAR(30) NOT NULL CHECK (bulb_type IN ('LED', 'HALOGEN', 'SODIUM_VAPOR', 'SOLAR_LED')),
    auto_dimming BOOLEAN     NOT NULL DEFAULT TRUE,
    FOREIGN KEY (asset_id, asset_type)
        REFERENCES infrastructure_assets(asset_id, asset_type) ON DELETE CASCADE
);


-- ---------------------------------------------------------------------
-- 5) TRAFFIC_SENSORS  (ISA ALT TIP 2)
-- Sadece trafik sensorlerine ozel bilgiler: yol adi, serit sayisi, menzil.
-- has_accident_detection = bu sensor kaza algilayabiliyor mu?
-- Composite FK: sadece asset_type = 'TRAFFIC_SENSOR' olan varlik eklenebilir.
-- ---------------------------------------------------------------------
CREATE TABLE traffic_sensors (
    asset_id               INTEGER PRIMARY KEY,
    asset_type             VARCHAR(30)  NOT NULL DEFAULT 'TRAFFIC_SENSOR' CHECK (asset_type = 'TRAFFIC_SENSOR'),
    road_name              VARCHAR(100) NOT NULL,
    lane_count             INTEGER      NOT NULL CHECK (lane_count BETWEEN 1 AND 12),
    detection_range_m      NUMERIC(6,2) NOT NULL CHECK (detection_range_m > 0),
    has_accident_detection BOOLEAN      NOT NULL DEFAULT FALSE,
    FOREIGN KEY (asset_id, asset_type)
        REFERENCES infrastructure_assets(asset_id, asset_type) ON DELETE CASCADE
);


-- ---------------------------------------------------------------------
-- 6) ASSET_TELEMETRY
-- Varliklarin yolladigi olcumler (ornek: sicaklik, guc tuketimi, arac sayisi).
-- Cok kayit icerir (en buyuk tablo). is_threshold_exceeded = esik asildi mi.
-- Varlik silinirse olcumleri de silinir (CASCADE).
-- ---------------------------------------------------------------------
CREATE TABLE asset_telemetry (
    reading_id            SERIAL PRIMARY KEY,
    asset_id              INTEGER       NOT NULL REFERENCES infrastructure_assets(asset_id) ON DELETE CASCADE,
    recorded_at           TIMESTAMP     NOT NULL DEFAULT CURRENT_TIMESTAMP,
    metric_name           VARCHAR(50)   NOT NULL,
    metric_value          NUMERIC(10,2) NOT NULL,
    unit                  VARCHAR(20)   NOT NULL,
    is_threshold_exceeded BOOLEAN       NOT NULL DEFAULT FALSE
);


-- ---------------------------------------------------------------------
-- 7) FIELD_TEAMS
-- Sahaya cikan ekipler. specialization = ekibin uzmanligi.
-- EMERGENCY_RESPONSE = kaza gibi acil durumlara bakan ekip.
-- is_available = su an musait mi.
-- ---------------------------------------------------------------------
CREATE TABLE field_teams (
    team_id        SERIAL PRIMARY KEY,
    team_name      VARCHAR(80) NOT NULL UNIQUE,
    specialization VARCHAR(40) NOT NULL
        CHECK (specialization IN ('LIGHTING', 'TRAFFIC_SYSTEMS', 'GENERAL_MAINTENANCE', 'EMERGENCY_RESPONSE')),
    member_count   INTEGER     NOT NULL CHECK (member_count >= 1),
    is_available   BOOLEAN     NOT NULL DEFAULT TRUE
);


-- ---------------------------------------------------------------------
-- 8) SERVICE_INCIDENTS
-- Ariza/kaza bildirimleri. Iki kaynaktan gelebilir:
--   report_source = 'CITIZEN' -> vatandas bildirdi, citizen_id DOLU olmak zorunda
--   report_source = 'SENSOR'  -> sensor otomatik bildirdi, citizen_id NULL olmak zorunda
-- chk_source_consistency bu tutarliligi veritabani seviyesinde zorlar.
-- asset_id = olayin ilgili oldugu varlik. ACCIDENT = kaza kategorisi.
-- ---------------------------------------------------------------------
CREATE TABLE service_incidents (
    incident_id   SERIAL PRIMARY KEY,
    citizen_id    INTEGER NULL REFERENCES citizens(citizen_id) ON DELETE RESTRICT,
    asset_id      INTEGER NOT NULL REFERENCES infrastructure_assets(asset_id) ON DELETE RESTRICT,
    report_source VARCHAR(15) NOT NULL DEFAULT 'CITIZEN' CHECK (report_source IN ('CITIZEN', 'SENSOR')),
    category      VARCHAR(40) NOT NULL
        CHECK (category IN ('POWER_OUTAGE', 'SENSOR_MALFUNCTION', 'PHYSICAL_DAMAGE', 'NETWORK_DROP', 'ACCIDENT')),
    priority      VARCHAR(15) NOT NULL DEFAULT 'MEDIUM' CHECK (priority IN ('LOW', 'MEDIUM', 'HIGH', 'CRITICAL')),
    description   TEXT        NOT NULL,
    reported_at   TIMESTAMP   NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status        VARCHAR(20) NOT NULL DEFAULT 'OPEN' CHECK (status IN ('OPEN', 'IN_PROGRESS', 'RESOLVED', 'CLOSED')),
    CONSTRAINT chk_source_consistency CHECK (
        (report_source = 'CITIZEN' AND citizen_id IS NOT NULL)
        OR (report_source = 'SENSOR' AND citizen_id IS NULL))
);


-- ---------------------------------------------------------------------
-- 9) WORK_ORDERS
-- Bir olaya bir ekibin atanmasi (is emri). Ne zaman atandi, ne zaman bitti,
-- isci maliyeti ne kadar. completed_at NULL = is henuz bitmedi.
-- Tablo seviyesi CHECK: bitis tarihi atama tarihinden once olamaz.
-- Mudahale suresi = completed_at - assigned_at (sorgularda kullanilir).
-- ---------------------------------------------------------------------
CREATE TABLE work_orders (
    work_order_id SERIAL PRIMARY KEY,
    incident_id   INTEGER       NOT NULL REFERENCES service_incidents(incident_id) ON DELETE RESTRICT,
    team_id       INTEGER       NOT NULL REFERENCES field_teams(team_id) ON DELETE RESTRICT,
    assigned_at   TIMESTAMP     NOT NULL DEFAULT CURRENT_TIMESTAMP,
    completed_at  TIMESTAMP     NULL,
    labor_cost    NUMERIC(10,2) NOT NULL DEFAULT 0 CHECK (labor_cost >= 0),
    work_notes    TEXT          NULL,
    CHECK (completed_at IS NULL OR completed_at >= assigned_at)
);


-- ---------------------------------------------------------------------
-- 10) WORK_ORDER_MATERIALS
-- Bir is emrinde kullanilan malzemeler (ampul, kablo, sensor parcasi vs.).
-- Toplam is maliyeti = labor_cost + SUM(quantity * unit_cost).
-- Is emri silinirse malzeme kayitlari da silinir (CASCADE).
-- ---------------------------------------------------------------------
CREATE TABLE work_order_materials (
    usage_id      SERIAL PRIMARY KEY,
    work_order_id INTEGER       NOT NULL REFERENCES work_orders(work_order_id) ON DELETE CASCADE,
    material_name VARCHAR(80)   NOT NULL,
    quantity      INTEGER       NOT NULL CHECK (quantity > 0),
    unit_cost     NUMERIC(10,2) NOT NULL CHECK (unit_cost >= 0)
);


-- =====================================================================
-- OPSIYONEL (SEÇENEK B): OTOMATIK KAZA TRIGGER'I
-- Sadece derste trigger/PL islendiyse acin. Yoksa yorum satiri kalsin
-- ve sensor olaylarini DML'de report_source = 'SENSOR' ile elle girin.
--
-- asset_telemetry'ye ACCIDENT_DETECTED = 1 satiri girilince, sensor kaza
-- algilayabiliyorsa ve ayni sensorde acik bir kaza olayi yoksa otomatik
-- CRITICAL bir olay acar.
-- =====================================================================
-- CREATE OR REPLACE FUNCTION fn_auto_accident_incident() RETURNS TRIGGER AS $$
-- BEGIN
--     IF NEW.metric_name = 'ACCIDENT_DETECTED' AND NEW.metric_value = 1
--        AND EXISTS (SELECT 1 FROM traffic_sensors
--                    WHERE asset_id = NEW.asset_id AND has_accident_detection)
--        AND NOT EXISTS (SELECT 1 FROM service_incidents
--                        WHERE asset_id = NEW.asset_id AND category = 'ACCIDENT'
--                          AND status IN ('OPEN', 'IN_PROGRESS'))
--     THEN
--         INSERT INTO service_incidents (citizen_id, asset_id, report_source, category, priority, description)
--         VALUES (NULL, NEW.asset_id, 'SENSOR', 'ACCIDENT', 'CRITICAL', 'Automatic accident detection by sensor');
--     END IF;
--     RETURN NEW;
-- END;
-- $$ LANGUAGE plpgsql;
--
-- CREATE TRIGGER trg_auto_accident
-- AFTER INSERT ON asset_telemetry
-- FOR EACH ROW EXECUTE FUNCTION fn_auto_accident_incident();