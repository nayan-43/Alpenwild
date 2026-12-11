import test from "node:test";
import assert from "node:assert/strict";

test("migration does not create a duplicate banner table", async () => {
  const migration = await (
    await import("node:fs/promises")
  ).readFile(
    new URL("../../database/001_initial.sql", import.meta.url),
    "utf8",
  );
  assert.doesNotMatch(migration, /CREATE TABLE IF NOT EXISTS banners/);
});

test("admin auth does not require extra administrator columns", async () => {
  const migration = await (
    await import("node:fs/promises")
  ).readFile(
    new URL("../../database/001_initial.sql", import.meta.url),
    "utf8",
  );
  assert.doesNotMatch(migration, /CREATE TABLE IF NOT EXISTS admin_users/);
  assert.doesNotMatch(
    migration,
    /administrator_password_hash|administrator_recovery_email|administrator_reset_token/,
  );
});

test("migration contains the complete imported schema without data", async () => {
  const migration = await (
    await import("node:fs/promises")
  ).readFile(
    new URL("../../database/001_initial.sql", import.meta.url),
    "utf8",
  );
  const tables = migration.match(/^CREATE TABLE public\.alpenwild_/gm) || [];
  assert.equal(tables.length, 55);
  assert.doesNotMatch(migration, /^COPY |^INSERT INTO /m);
  assert.match(migration, /CREATE SCHEMA IF NOT EXISTS public/);
  assert.match(migration, /CREATE TABLE public\.alpenwild_trips_tbl/);
  assert.match(migration, /CREATE TABLE public\.alpenwild_trips_payment_tbl/);
  assert.match(migration, /CREATE TABLE public\.alpenwild_contest_tbl/);
  assert.match(migration, /CREATE TABLE public\.alpenwild_invoice_tbl/);
});

test("category migration matches the legacy PHP shop category form", async () => {
  const migration = await (
    await import("node:fs/promises")
  ).readFile(
    new URL("../../database/001_initial.sql", import.meta.url),
    "utf8",
  );
  assert.match(migration, /CREATE TABLE public\.alpenwild_category_tbl/);
  assert.match(migration, /category_parent_id/);
  assert.match(migration, /category_banner_title/);
  assert.match(migration, /category_banner_sub_title/);
  assert.match(migration, /category_tooltip_text/);
  assert.match(migration, /category_order/);
  assert.match(
    migration,
    /CREATE TABLE public\.alpenwild_category_box_image_tbl/,
  );
  assert.match(migration, /category_box_image_title/);
  assert.match(migration, /category_box_image_link/);
});

test("attribute type migration matches the legacy PHP admin form", async () => {
  const migration = await (
    await import("node:fs/promises")
  ).readFile(
    new URL("../../database/001_initial.sql", import.meta.url),
    "utf8",
  );
  assert.match(migration, /CREATE TABLE public\.alpenwild_attribute_type_tbl/);
  assert.match(migration, /attribute_type_name/);
  assert.match(migration, /attribute_type_status/);
});

test("database operations are configured to use PHP-prefixed tables", async () => {
  const { config } = await import("../src/config.js");
  for (const key of [
    "bannerTable",
    "promotionsTable",
    "specialFeatureTable",
    "footerMenuTable",
    "tripTypeTable",
    "tripTypeBoxImageTable",
    "tripTable",
    "tripBoxImageTable",
    "tripDateTable",
    "tripActivityTable",
    "tripLeaderTable",
    "testimonialTable",
    "locationTable",
    "activityTable",
    "discountTable",
    "attributeTypeTable",
    "attributeValueTable",
    "productAttributeTable",
    "categoryTable",
    "staticPageTable",
    "redirectionTable",
    "productTable",
    "userTable",
    "userOrderTable",
  ]) {
    assert.match(config[key], /^alpenwild_/);
  }
});

test("attribute value migration matches the legacy PHP admin form", async () => {
  const migration = await (
    await import("node:fs/promises")
  ).readFile(
    new URL("../../database/001_initial.sql", import.meta.url),
    "utf8",
  );
  assert.match(migration, /CREATE TABLE public\.alpenwild_attribute_value_tbl/);
  assert.match(migration, /attribute_type_id integer NOT NULL/);
  assert.match(migration, /attribute_value_order/);
  assert.match(migration, /attribute_value_status/);
});

test("product migration matches the legacy PHP product form", async () => {
  const migration = await (
    await import("node:fs/promises")
  ).readFile(
    new URL("../../database/001_initial.sql", import.meta.url),
    "utf8",
  );
  assert.match(migration, /CREATE TABLE public\.alpenwild_product_tbl/);
  assert.match(migration, /category_id integer NOT NULL/);
  assert.match(migration, /product_short_descriptions/);
  assert.match(migration, /product_listing_image/);
  assert.match(
    migration,
    /CREATE TABLE public\.alpenwild_product_additional_image_tbl/,
  );
  assert.match(
    migration,
    /CREATE TABLE public\.alpenwild_product_box_image_tbl/,
  );
});

test("redirection migration matches the legacy PHP redirection form", async () => {
  const migration = await (
    await import("node:fs/promises")
  ).readFile(
    new URL("../../database/001_initial.sql", import.meta.url),
    "utf8",
  );
  assert.match(migration, /CREATE TABLE public\.alpenwild_redirection_tbl/);
  assert.match(migration, /old_redirection_url/);
  assert.match(migration, /new_redirection_url/);
});
