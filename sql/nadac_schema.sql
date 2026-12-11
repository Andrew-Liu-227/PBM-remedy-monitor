BEGIN TRANSACTION;
CREATE TABLE IF NOT EXISTS "drugs" (
	"drug_id"	INTEGER,
	"ndc_description"	TEXT UNIQUE,
	"is_otc"	INTEGER,
	"rate_classification"	TEXT,
	PRIMARY KEY("drug_id" AUTOINCREMENT)
);
CREATE TABLE IF NOT EXISTS "manufacturers" (
	"labeler_code"	TEXT,
	"manufacturer_name"	TEXT,
	PRIMARY KEY("labeler_code")
);
CREATE TABLE IF NOT EXISTS "nadac_prices" (
	"price_id"	INTEGER,
	"ndc"	TEXT,
	"nadac_per_unit"	REAL,
	"effective_date"	TEXT,
	PRIMARY KEY("price_id" AUTOINCREMENT),
	FOREIGN KEY("ndc") REFERENCES "ndc_packages"("ndc")
);
CREATE TABLE IF NOT EXISTS "ndc_packages" (
	"ndc"	TEXT,
	"labeler_code"	TEXT NOT NULL,
	"drug_id"	INTEGER NOT NULL,
	"pricing_unit"	TEXT,
	PRIMARY KEY("ndc"),
	FOREIGN KEY("drug_id") REFERENCES "drugs"("drug_id"),
	FOREIGN KEY("labeler_code") REFERENCES "manufacturers"("labeler_code")
);
COMMIT;
