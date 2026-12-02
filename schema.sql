


SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;


COMMENT ON SCHEMA "public" IS 'standard public schema';



CREATE EXTENSION IF NOT EXISTS "pg_stat_statements" WITH SCHEMA "extensions";






CREATE EXTENSION IF NOT EXISTS "pgcrypto" WITH SCHEMA "extensions";






CREATE EXTENSION IF NOT EXISTS "supabase_vault" WITH SCHEMA "vault";






CREATE EXTENSION IF NOT EXISTS "uuid-ossp" WITH SCHEMA "extensions";






CREATE TYPE "public"."batch_status_enum" AS ENUM (
    'growing',
    'in_stock',
    'sold_out'
);


ALTER TYPE "public"."batch_status_enum" OWNER TO "postgres";


CREATE TYPE "public"."complaint_reason_enum" AS ENUM (
    'damaged',
    'wrong_item',
    'missing_quantity',
    'expired_or_spoiled',
    'late_delivery',
    'other'
);


ALTER TYPE "public"."complaint_reason_enum" OWNER TO "postgres";


CREATE TYPE "public"."complaint_status_enum" AS ENUM (
    'pending',
    'approved',
    'rejected',
    'resolved'
);


ALTER TYPE "public"."complaint_status_enum" OWNER TO "postgres";


CREATE TYPE "public"."disposal_reason_enum" AS ENUM (
    'damaged',
    'rotten',
    'expired',
    'quality_failed',
    'other'
);


ALTER TYPE "public"."disposal_reason_enum" OWNER TO "postgres";


CREATE TYPE "public"."farming_stage_enum" AS ENUM (
    'sowing',
    'fertilizing',
    'watering',
    'pest_control',
    'harvesting',
    'packaging'
);


ALTER TYPE "public"."farming_stage_enum" OWNER TO "postgres";


CREATE TYPE "public"."media_type_enum" AS ENUM (
    'image',
    'video'
);


ALTER TYPE "public"."media_type_enum" OWNER TO "postgres";


CREATE TYPE "public"."notification_level_enum" AS ENUM (
    'info',
    'warning',
    'danger'
);


ALTER TYPE "public"."notification_level_enum" OWNER TO "postgres";


CREATE TYPE "public"."order_status_enum" AS ENUM (
    'pending',
    'confirmed',
    'preparing',
    'shipping',
    'delivered',
    'cancelled'
);


ALTER TYPE "public"."order_status_enum" OWNER TO "postgres";


CREATE TYPE "public"."order_type_enum" AS ENUM (
    'retail',
    'subscription',
    'replacement'
);


ALTER TYPE "public"."order_type_enum" OWNER TO "postgres";


CREATE TYPE "public"."payment_method_enum" AS ENUM (
    'payos',
    'cod'
);


ALTER TYPE "public"."payment_method_enum" OWNER TO "postgres";


CREATE TYPE "public"."payment_status_enum" AS ENUM (
    'pending',
    'paid',
    'failed',
    'refunded'
);


ALTER TYPE "public"."payment_status_enum" OWNER TO "postgres";


CREATE TYPE "public"."payment_type_enum" AS ENUM (
    'order_payment',
    'subscription_payment',
    'refund'
);


ALTER TYPE "public"."payment_type_enum" OWNER TO "postgres";


CREATE TYPE "public"."resolution_enum" AS ENUM (
    'refund',
    'replacement'
);


ALTER TYPE "public"."resolution_enum" OWNER TO "postgres";


CREATE TYPE "public"."schedule_status_enum" AS ENUM (
    'pending',
    'generated',
    'skipped',
    'cancelled'
);


ALTER TYPE "public"."schedule_status_enum" OWNER TO "postgres";


CREATE TYPE "public"."subscription_status_enum" AS ENUM (
    'pending_payment',
    'active',
    'paused',
    'completed',
    'cancelled'
);


ALTER TYPE "public"."subscription_status_enum" OWNER TO "postgres";


CREATE TYPE "public"."user_role_enum" AS ENUM (
    'customer',
    'farm_staff',
    'sales',
    'admin'
);


ALTER TYPE "public"."user_role_enum" OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."allocate_fefo"("p_order_id" integer) RETURNS "void"
    LANGUAGE "plpgsql"
    AS $$
DECLARE
    v_item RECORD;
    v_batch RECORD;
    v_remaining DECIMAL(10,2);
    v_take DECIMAL(10,2);
BEGIN
    FOR v_item IN
        SELECT id, product_id, product_name, quantity
        FROM order_items
        WHERE order_id = p_order_id
        ORDER BY id ASC
    LOOP
        v_remaining := v_item.quantity;

        FOR v_batch IN
            SELECT id, current_quantity
            FROM batches
            WHERE product_id = v_item.product_id
              AND status = 'in_stock'::batch_status_enum
              AND current_quantity > 0
              AND exp_date > CURRENT_DATE
            ORDER BY exp_date ASC, created_at ASC
            FOR UPDATE
        LOOP
            EXIT WHEN v_remaining <= 0;

            v_take := LEAST(v_remaining, v_batch.current_quantity);

            UPDATE batches
            SET current_quantity = current_quantity - v_take,
                status = CASE
                    WHEN (current_quantity - v_take) = 0 THEN 'sold_out'::batch_status_enum
                    ELSE 'in_stock'::batch_status_enum
                END
            WHERE id = v_batch.id;

            INSERT INTO order_details (order_item_id, batch_id, quantity)
            VALUES (v_item.id, v_batch.id, v_take);

            v_remaining := v_remaining - v_take;
        END LOOP;

        IF v_remaining > 0 THEN
            RAISE EXCEPTION 'Không đủ tồn kho khả dụng cho sản phẩm "%" (thiếu % đơn vị)', v_item.product_name, v_remaining;
        END IF;
    END LOOP;
END;
$$;


ALTER FUNCTION "public"."allocate_fefo"("p_order_id" integer) OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."check_order_detail_batch_product"() RETURNS "trigger"
    LANGUAGE "plpgsql"
    AS $$
DECLARE
    v_item_product_id INT;
    v_batch_product_id INT;
BEGIN
    SELECT product_id INTO v_item_product_id FROM order_items WHERE id = NEW.order_item_id;
    SELECT product_id INTO v_batch_product_id FROM batches WHERE id = NEW.batch_id;

    IF v_item_product_id IS NULL OR v_batch_product_id IS NULL OR v_item_product_id <> v_batch_product_id THEN
        RAISE EXCEPTION 'Toàn vẹn dữ liệu: Lô hàng (%) không thuộc sản phẩm của dòng đơn hàng (%)', NEW.batch_id, NEW.order_item_id;
    END IF;
    RETURN NEW;
END;
$$;


ALTER FUNCTION "public"."check_order_detail_batch_product"() OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."current_user_role"() RETURNS "public"."user_role_enum"
    LANGUAGE "sql" STABLE SECURITY DEFINER
    AS $$
    SELECT role FROM public.profiles WHERE id = auth.uid();
$$;


ALTER FUNCTION "public"."current_user_role"() OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."handle_inventory_disposal"() RETURNS "trigger"
    LANGUAGE "plpgsql"
    AS $$
DECLARE
    v_current DECIMAL(10,2);
BEGIN
    SELECT current_quantity INTO v_current
    FROM batches
    WHERE id = NEW.batch_id
    FOR UPDATE;

    IF v_current < NEW.quantity_disposed THEN
        RAISE EXCEPTION 'Số lượng xuất hủy (%) vượt quá tồn kho hiện tại (%) của lô %', NEW.quantity_disposed, v_current, NEW.batch_id;
    END IF;

    UPDATE batches
    SET current_quantity = current_quantity - NEW.quantity_disposed,
        disposed_quantity = disposed_quantity + NEW.quantity_disposed,
        status = CASE
            WHEN (current_quantity - NEW.quantity_disposed) = 0 THEN 'sold_out'::batch_status_enum
            ELSE status
        END
    WHERE id = NEW.batch_id;

    RETURN NEW;
END;
$$;


ALTER FUNCTION "public"."handle_inventory_disposal"() OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."handle_new_auth_user"() RETURNS "trigger"
    LANGUAGE "plpgsql" SECURITY DEFINER
    SET "search_path" TO 'public'
    AS $$
BEGIN
    INSERT INTO public.profiles (id, email, full_name, role)
    VALUES (
        NEW.id,
        NEW.email,
        COALESCE(NULLIF(NEW.raw_user_meta_data->>'full_name', ''), split_part(NEW.email, '@', 1)),
        COALESCE(NULLIF(NEW.raw_user_meta_data->>'role', '')::public.user_role_enum, 'customer'::public.user_role_enum)
    );
    RETURN NEW;
END;
$$;


ALTER FUNCTION "public"."handle_new_auth_user"() OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."set_updated_at"() RETURNS "trigger"
    LANGUAGE "plpgsql"
    AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$;


ALTER FUNCTION "public"."set_updated_at"() OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."soft_delete_record"() RETURNS "trigger"
    LANGUAGE "plpgsql"
    AS $_$
BEGIN
    EXECUTE format('UPDATE %I.%I SET deleted_at = NOW() WHERE id = $1', TG_TABLE_SCHEMA, TG_TABLE_NAME)
    USING OLD.id;
    RETURN NULL;
END;
$_$;


ALTER FUNCTION "public"."soft_delete_record"() OWNER TO "postgres";

SET default_tablespace = '';

SET default_table_access_method = "heap";


CREATE TABLE IF NOT EXISTS "public"."activity_logs" (
    "id" integer NOT NULL,
    "user_id" "uuid",
    "action" character varying(50) NOT NULL,
    "entity_type" character varying(50) NOT NULL,
    "entity_id" "text" NOT NULL,
    "old_data" "jsonb",
    "new_data" "jsonb",
    "created_at" timestamp with time zone DEFAULT "now"() NOT NULL
);


ALTER TABLE "public"."activity_logs" OWNER TO "postgres";


CREATE SEQUENCE IF NOT EXISTS "public"."activity_logs_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE "public"."activity_logs_id_seq" OWNER TO "postgres";


ALTER SEQUENCE "public"."activity_logs_id_seq" OWNED BY "public"."activity_logs"."id";



CREATE TABLE IF NOT EXISTS "public"."addresses" (
    "id" integer NOT NULL,
    "user_id" "uuid" NOT NULL,
    "recipient_name" character varying(150) NOT NULL,
    "phone" character varying(20) NOT NULL,
    "address_line" character varying(255) NOT NULL,
    "ward" character varying(100) NOT NULL,
    "province" character varying(100) NOT NULL,
    "is_default" boolean DEFAULT false NOT NULL,
    "created_at" timestamp with time zone DEFAULT "now"() NOT NULL,
    "updated_at" timestamp with time zone DEFAULT "now"() NOT NULL,
    "deleted_at" timestamp with time zone
);


ALTER TABLE "public"."addresses" OWNER TO "postgres";


CREATE SEQUENCE IF NOT EXISTS "public"."addresses_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE "public"."addresses_id_seq" OWNER TO "postgres";


ALTER SEQUENCE "public"."addresses_id_seq" OWNED BY "public"."addresses"."id";



CREATE TABLE IF NOT EXISTS "public"."batches" (
    "id" integer NOT NULL,
    "batch_code" character varying(100) NOT NULL,
    "product_id" integer NOT NULL,
    "sowing_date" "date",
    "harvest_date" "date",
    "exp_date" "date",
    "initial_quantity" numeric(10,2) NOT NULL,
    "current_quantity" numeric(10,2) NOT NULL,
    "disposed_quantity" numeric(10,2) DEFAULT 0 NOT NULL,
    "qr_code" "text",
    "qr_scan_count" integer DEFAULT 0 NOT NULL,
    "status" "public"."batch_status_enum" DEFAULT 'growing'::"public"."batch_status_enum" NOT NULL,
    "flash_sale_price" numeric(12,2),
    "flash_sale_ends_at" timestamp with time zone,
    "created_at" timestamp with time zone DEFAULT "now"() NOT NULL,
    "updated_at" timestamp with time zone DEFAULT "now"() NOT NULL,
    CONSTRAINT "batches_current_quantity_check" CHECK (("current_quantity" >= (0)::numeric)),
    CONSTRAINT "batches_disposed_quantity_check" CHECK (("disposed_quantity" >= (0)::numeric)),
    CONSTRAINT "batches_flash_sale_price_check" CHECK ((("flash_sale_price" IS NULL) OR ("flash_sale_price" >= (0)::numeric))),
    CONSTRAINT "batches_initial_quantity_check" CHECK (("initial_quantity" > (0)::numeric)),
    CONSTRAINT "batches_qr_scan_count_check" CHECK (("qr_scan_count" >= 0)),
    CONSTRAINT "chk_batch_dates" CHECK (((("sowing_date" IS NULL) OR ("harvest_date" IS NULL) OR ("sowing_date" <= "harvest_date")) AND (("harvest_date" IS NULL) OR ("exp_date" IS NULL) OR ("harvest_date" <= "exp_date")))),
    CONSTRAINT "chk_batch_harvest_state" CHECK (((("status" = 'growing'::"public"."batch_status_enum") AND ("harvest_date" IS NULL) AND ("qr_code" IS NULL)) OR (("status" = ANY (ARRAY['in_stock'::"public"."batch_status_enum", 'sold_out'::"public"."batch_status_enum"])) AND ("harvest_date" IS NOT NULL) AND ("exp_date" IS NOT NULL)))),
    CONSTRAINT "chk_batch_quantities" CHECK ((("current_quantity" + "disposed_quantity") <= "initial_quantity"))
);


ALTER TABLE "public"."batches" OWNER TO "postgres";


CREATE SEQUENCE IF NOT EXISTS "public"."batches_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE "public"."batches_id_seq" OWNER TO "postgres";


ALTER SEQUENCE "public"."batches_id_seq" OWNED BY "public"."batches"."id";



CREATE TABLE IF NOT EXISTS "public"."cart_items" (
    "id" integer NOT NULL,
    "cart_id" integer NOT NULL,
    "product_id" integer NOT NULL,
    "quantity" numeric(10,2) NOT NULL,
    "created_at" timestamp with time zone DEFAULT "now"() NOT NULL,
    CONSTRAINT "cart_items_quantity_check" CHECK (("quantity" > (0)::numeric))
);


ALTER TABLE "public"."cart_items" OWNER TO "postgres";


CREATE SEQUENCE IF NOT EXISTS "public"."cart_items_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE "public"."cart_items_id_seq" OWNER TO "postgres";


ALTER SEQUENCE "public"."cart_items_id_seq" OWNED BY "public"."cart_items"."id";



CREATE TABLE IF NOT EXISTS "public"."carts" (
    "id" integer NOT NULL,
    "user_id" "uuid",
    "guest_token" character varying(64),
    "created_at" timestamp with time zone DEFAULT "now"() NOT NULL,
    "updated_at" timestamp with time zone DEFAULT "now"() NOT NULL,
    CONSTRAINT "chk_cart_owner" CHECK (((("user_id" IS NOT NULL) AND ("guest_token" IS NULL)) OR (("user_id" IS NULL) AND ("guest_token" IS NOT NULL))))
);


ALTER TABLE "public"."carts" OWNER TO "postgres";


CREATE SEQUENCE IF NOT EXISTS "public"."carts_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE "public"."carts_id_seq" OWNER TO "postgres";


ALTER SEQUENCE "public"."carts_id_seq" OWNED BY "public"."carts"."id";



CREATE TABLE IF NOT EXISTS "public"."categories" (
    "id" integer NOT NULL,
    "name" character varying(100) NOT NULL,
    "slug" character varying(120) NOT NULL,
    "description" "text",
    "image_url" "text",
    "allow_subscription" boolean DEFAULT true NOT NULL,
    "is_active" boolean DEFAULT true NOT NULL,
    "created_at" timestamp with time zone DEFAULT "now"() NOT NULL,
    "updated_at" timestamp with time zone DEFAULT "now"() NOT NULL,
    "deleted_at" timestamp with time zone
);


ALTER TABLE "public"."categories" OWNER TO "postgres";


CREATE SEQUENCE IF NOT EXISTS "public"."categories_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE "public"."categories_id_seq" OWNER TO "postgres";


ALTER SEQUENCE "public"."categories_id_seq" OWNED BY "public"."categories"."id";



CREATE TABLE IF NOT EXISTS "public"."complaint_media" (
    "id" integer NOT NULL,
    "complaint_id" integer NOT NULL,
    "media_type" "public"."media_type_enum" NOT NULL,
    "url" "text" NOT NULL,
    "size_kb" integer NOT NULL,
    "created_at" timestamp with time zone DEFAULT "now"() NOT NULL,
    CONSTRAINT "complaint_media_check" CHECK (((("media_type" = 'image'::"public"."media_type_enum") AND ("size_kb" > 0) AND ("size_kb" <= 5120)) OR (("media_type" = 'video'::"public"."media_type_enum") AND ("size_kb" > 0) AND ("size_kb" <= 51200))))
);


ALTER TABLE "public"."complaint_media" OWNER TO "postgres";


CREATE SEQUENCE IF NOT EXISTS "public"."complaint_media_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE "public"."complaint_media_id_seq" OWNER TO "postgres";


ALTER SEQUENCE "public"."complaint_media_id_seq" OWNED BY "public"."complaint_media"."id";



CREATE TABLE IF NOT EXISTS "public"."complaints" (
    "id" integer NOT NULL,
    "order_item_id" integer NOT NULL,
    "quantity_affected" numeric(10,2) NOT NULL,
    "reason" "public"."complaint_reason_enum" NOT NULL,
    "description" "text",
    "requested_resolution" "public"."resolution_enum" NOT NULL,
    "status" "public"."complaint_status_enum" DEFAULT 'pending'::"public"."complaint_status_enum" NOT NULL,
    "refund_amount" numeric(12,2),
    "replacement_order_id" integer,
    "sales_note" "text",
    "handled_by" "uuid",
    "created_at" timestamp with time zone DEFAULT "now"() NOT NULL,
    "updated_at" timestamp with time zone DEFAULT "now"() NOT NULL,
    CONSTRAINT "chk_complaint_reject_note" CHECK ((("status" <> 'rejected'::"public"."complaint_status_enum") OR (("sales_note" IS NOT NULL) AND ("length"(TRIM(BOTH FROM "sales_note")) > 0)))),
    CONSTRAINT "complaints_quantity_affected_check" CHECK (("quantity_affected" > (0)::numeric)),
    CONSTRAINT "complaints_refund_amount_check" CHECK ((("refund_amount" IS NULL) OR ("refund_amount" >= (0)::numeric)))
);


ALTER TABLE "public"."complaints" OWNER TO "postgres";


CREATE SEQUENCE IF NOT EXISTS "public"."complaints_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE "public"."complaints_id_seq" OWNER TO "postgres";


ALTER SEQUENCE "public"."complaints_id_seq" OWNED BY "public"."complaints"."id";



CREATE TABLE IF NOT EXISTS "public"."delivery_schedules" (
    "id" integer NOT NULL,
    "subscription_id" integer NOT NULL,
    "delivery_date" "date" NOT NULL,
    "status" "public"."schedule_status_enum" DEFAULT 'pending'::"public"."schedule_status_enum" NOT NULL,
    "order_id" integer,
    "created_at" timestamp with time zone DEFAULT "now"() NOT NULL
);


ALTER TABLE "public"."delivery_schedules" OWNER TO "postgres";


CREATE SEQUENCE IF NOT EXISTS "public"."delivery_schedules_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE "public"."delivery_schedules_id_seq" OWNER TO "postgres";


ALTER SEQUENCE "public"."delivery_schedules_id_seq" OWNED BY "public"."delivery_schedules"."id";



CREATE TABLE IF NOT EXISTS "public"."farming_logs" (
    "id" integer NOT NULL,
    "batch_id" integer NOT NULL,
    "performed_by" "uuid" NOT NULL,
    "stage" "public"."farming_stage_enum" NOT NULL,
    "title" character varying(200) NOT NULL,
    "description" "text",
    "evidence_image_url" "text",
    "logged_at" timestamp with time zone DEFAULT "now"() NOT NULL,
    "created_at" timestamp with time zone DEFAULT "now"() NOT NULL
);


ALTER TABLE "public"."farming_logs" OWNER TO "postgres";


CREATE SEQUENCE IF NOT EXISTS "public"."farming_logs_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE "public"."farming_logs_id_seq" OWNER TO "postgres";


ALTER SEQUENCE "public"."farming_logs_id_seq" OWNED BY "public"."farming_logs"."id";



CREATE TABLE IF NOT EXISTS "public"."inventory_disposals" (
    "id" integer NOT NULL,
    "batch_id" integer NOT NULL,
    "quantity_disposed" numeric(10,2) NOT NULL,
    "reason" "public"."disposal_reason_enum" NOT NULL,
    "note" "text",
    "image_url" "text" NOT NULL,
    "disposed_by" "uuid" NOT NULL,
    "created_at" timestamp with time zone DEFAULT "now"() NOT NULL,
    CONSTRAINT "inventory_disposals_quantity_disposed_check" CHECK (("quantity_disposed" > (0)::numeric))
);


ALTER TABLE "public"."inventory_disposals" OWNER TO "postgres";


CREATE SEQUENCE IF NOT EXISTS "public"."inventory_disposals_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE "public"."inventory_disposals_id_seq" OWNER TO "postgres";


ALTER SEQUENCE "public"."inventory_disposals_id_seq" OWNED BY "public"."inventory_disposals"."id";



CREATE TABLE IF NOT EXISTS "public"."notifications" (
    "id" integer NOT NULL,
    "user_id" "uuid" NOT NULL,
    "type" character varying(50) NOT NULL,
    "title" character varying(150) NOT NULL,
    "body" "text" NOT NULL,
    "level" "public"."notification_level_enum" DEFAULT 'info'::"public"."notification_level_enum" NOT NULL,
    "read_at" timestamp with time zone,
    "created_at" timestamp with time zone DEFAULT "now"() NOT NULL
);


ALTER TABLE "public"."notifications" OWNER TO "postgres";


CREATE SEQUENCE IF NOT EXISTS "public"."notifications_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE "public"."notifications_id_seq" OWNER TO "postgres";


ALTER SEQUENCE "public"."notifications_id_seq" OWNED BY "public"."notifications"."id";



CREATE TABLE IF NOT EXISTS "public"."order_details" (
    "id" integer NOT NULL,
    "order_item_id" integer NOT NULL,
    "batch_id" integer NOT NULL,
    "quantity" numeric(10,2) NOT NULL,
    "created_at" timestamp with time zone DEFAULT "now"() NOT NULL,
    CONSTRAINT "order_details_quantity_check" CHECK (("quantity" > (0)::numeric))
);


ALTER TABLE "public"."order_details" OWNER TO "postgres";


CREATE SEQUENCE IF NOT EXISTS "public"."order_details_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE "public"."order_details_id_seq" OWNER TO "postgres";


ALTER SEQUENCE "public"."order_details_id_seq" OWNED BY "public"."order_details"."id";



CREATE TABLE IF NOT EXISTS "public"."order_items" (
    "id" integer NOT NULL,
    "order_id" integer NOT NULL,
    "product_id" integer NOT NULL,
    "product_name" character varying(200) NOT NULL,
    "unit_price" numeric(12,2) NOT NULL,
    "quantity" numeric(10,2) NOT NULL,
    CONSTRAINT "order_items_quantity_check" CHECK (("quantity" > (0)::numeric)),
    CONSTRAINT "order_items_unit_price_check" CHECK (("unit_price" >= (0)::numeric))
);


ALTER TABLE "public"."order_items" OWNER TO "postgres";


CREATE SEQUENCE IF NOT EXISTS "public"."order_items_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE "public"."order_items_id_seq" OWNER TO "postgres";


ALTER SEQUENCE "public"."order_items_id_seq" OWNED BY "public"."order_items"."id";



CREATE TABLE IF NOT EXISTS "public"."orders" (
    "id" integer NOT NULL,
    "order_number" character varying(100) NOT NULL,
    "customer_id" "uuid" NOT NULL,
    "subscription_id" integer,
    "confirmed_by" "uuid",
    "order_type" "public"."order_type_enum" DEFAULT 'retail'::"public"."order_type_enum" NOT NULL,
    "status" "public"."order_status_enum" DEFAULT 'pending'::"public"."order_status_enum" NOT NULL,
    "customer_name" character varying(150) NOT NULL,
    "customer_phone" character varying(20) NOT NULL,
    "shipping_address" "text" NOT NULL,
    "distance_km" numeric(6,2) DEFAULT 0 NOT NULL,
    "shipping_fee" numeric(12,2) DEFAULT 0 NOT NULL,
    "total_amount" numeric(12,2) NOT NULL,
    "customer_note" "text",
    "expected_delivery_date" "date",
    "delivered_at" timestamp with time zone,
    "cancel_reason" "text",
    "created_at" timestamp with time zone DEFAULT "now"() NOT NULL,
    "updated_at" timestamp with time zone DEFAULT "now"() NOT NULL,
    CONSTRAINT "orders_distance_km_check" CHECK (("distance_km" >= (0)::numeric)),
    CONSTRAINT "orders_shipping_fee_check" CHECK (("shipping_fee" >= (0)::numeric)),
    CONSTRAINT "orders_total_amount_check" CHECK (("total_amount" >= (0)::numeric))
);


ALTER TABLE "public"."orders" OWNER TO "postgres";


CREATE SEQUENCE IF NOT EXISTS "public"."orders_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE "public"."orders_id_seq" OWNER TO "postgres";


ALTER SEQUENCE "public"."orders_id_seq" OWNED BY "public"."orders"."id";



CREATE TABLE IF NOT EXISTS "public"."payments" (
    "id" integer NOT NULL,
    "order_id" integer,
    "subscription_id" integer,
    "payment_method" "public"."payment_method_enum" NOT NULL,
    "payment_type" "public"."payment_type_enum" DEFAULT 'order_payment'::"public"."payment_type_enum" NOT NULL,
    "transaction_id" character varying(100),
    "payos_order_code" bigint,
    "amount" numeric(12,2) NOT NULL,
    "status" "public"."payment_status_enum" DEFAULT 'pending'::"public"."payment_status_enum" NOT NULL,
    "qr_code_url" "text",
    "gateway_response" "jsonb",
    "expires_at" timestamp with time zone,
    "paid_at" timestamp with time zone,
    "created_at" timestamp with time zone DEFAULT "now"() NOT NULL,
    CONSTRAINT "chk_payment_target" CHECK (((("order_id" IS NOT NULL) AND ("subscription_id" IS NULL)) OR (("order_id" IS NULL) AND ("subscription_id" IS NOT NULL)))),
    CONSTRAINT "payments_amount_check" CHECK (("amount" >= (0)::numeric))
);


ALTER TABLE "public"."payments" OWNER TO "postgres";


CREATE SEQUENCE IF NOT EXISTS "public"."payments_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE "public"."payments_id_seq" OWNER TO "postgres";


ALTER SEQUENCE "public"."payments_id_seq" OWNED BY "public"."payments"."id";



CREATE TABLE IF NOT EXISTS "public"."product_images" (
    "id" integer NOT NULL,
    "product_id" integer NOT NULL,
    "image_url" "text" NOT NULL,
    "is_primary" boolean DEFAULT false NOT NULL,
    "display_order" integer DEFAULT 0 NOT NULL,
    "created_at" timestamp with time zone DEFAULT "now"() NOT NULL,
    "deleted_at" timestamp with time zone
);


ALTER TABLE "public"."product_images" OWNER TO "postgres";


CREATE SEQUENCE IF NOT EXISTS "public"."product_images_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE "public"."product_images_id_seq" OWNER TO "postgres";


ALTER SEQUENCE "public"."product_images_id_seq" OWNED BY "public"."product_images"."id";



CREATE TABLE IF NOT EXISTS "public"."products" (
    "id" integer NOT NULL,
    "category_id" integer,
    "name" character varying(200) NOT NULL,
    "slug" character varying(220) NOT NULL,
    "unit" character varying(50) DEFAULT 'kg'::character varying NOT NULL,
    "base_price" numeric(12,2) NOT NULL,
    "short_description" "text",
    "description" "text",
    "preservation_days" integer DEFAULT 5 NOT NULL,
    "is_active" boolean DEFAULT true NOT NULL,
    "created_at" timestamp with time zone DEFAULT "now"() NOT NULL,
    "updated_at" timestamp with time zone DEFAULT "now"() NOT NULL,
    "deleted_at" timestamp with time zone,
    CONSTRAINT "products_base_price_check" CHECK (("base_price" >= (0)::numeric)),
    CONSTRAINT "products_preservation_days_check" CHECK (("preservation_days" > 0))
);


ALTER TABLE "public"."products" OWNER TO "postgres";


CREATE SEQUENCE IF NOT EXISTS "public"."products_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE "public"."products_id_seq" OWNER TO "postgres";


ALTER SEQUENCE "public"."products_id_seq" OWNED BY "public"."products"."id";



CREATE TABLE IF NOT EXISTS "public"."profiles" (
    "id" "uuid" NOT NULL,
    "email" character varying(255) NOT NULL,
    "full_name" character varying(150) NOT NULL,
    "phone" character varying(20),
    "avatar_url" "text",
    "role" "public"."user_role_enum" DEFAULT 'customer'::"public"."user_role_enum" NOT NULL,
    "created_at" timestamp with time zone DEFAULT "now"() NOT NULL,
    "updated_at" timestamp with time zone DEFAULT "now"() NOT NULL,
    "deleted_at" timestamp with time zone
);


ALTER TABLE "public"."profiles" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."quality_certifications" (
    "id" integer NOT NULL,
    "product_id" integer NOT NULL,
    "cert_name" character varying(150) NOT NULL,
    "cert_number" character varying(100),
    "issued_by" character varying(200),
    "issue_date" "date",
    "expiry_date" "date",
    "file_url" "text" NOT NULL,
    "created_at" timestamp with time zone DEFAULT "now"() NOT NULL,
    "deleted_at" timestamp with time zone
);


ALTER TABLE "public"."quality_certifications" OWNER TO "postgres";


CREATE SEQUENCE IF NOT EXISTS "public"."quality_certifications_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE "public"."quality_certifications_id_seq" OWNER TO "postgres";


ALTER SEQUENCE "public"."quality_certifications_id_seq" OWNED BY "public"."quality_certifications"."id";



CREATE TABLE IF NOT EXISTS "public"."reviews" (
    "id" integer NOT NULL,
    "user_id" "uuid" NOT NULL,
    "product_id" integer NOT NULL,
    "order_item_id" integer NOT NULL,
    "rating" smallint NOT NULL,
    "comment" "text",
    "created_at" timestamp with time zone DEFAULT "now"() NOT NULL,
    "deleted_at" timestamp with time zone,
    CONSTRAINT "reviews_rating_check" CHECK ((("rating" >= 1) AND ("rating" <= 5)))
);


ALTER TABLE "public"."reviews" OWNER TO "postgres";


CREATE SEQUENCE IF NOT EXISTS "public"."reviews_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE "public"."reviews_id_seq" OWNER TO "postgres";


ALTER SEQUENCE "public"."reviews_id_seq" OWNED BY "public"."reviews"."id";



CREATE TABLE IF NOT EXISTS "public"."settings" (
    "key" character varying(100) NOT NULL,
    "value" "text" NOT NULL,
    "updated_at" timestamp with time zone DEFAULT "now"() NOT NULL
);


ALTER TABLE "public"."settings" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."subscription_items" (
    "id" integer NOT NULL,
    "subscription_id" integer NOT NULL,
    "product_id" integer NOT NULL,
    "quantity" numeric(10,2) NOT NULL,
    "unit_price" numeric(12,2) NOT NULL,
    CONSTRAINT "subscription_items_quantity_check" CHECK (("quantity" > (0)::numeric)),
    CONSTRAINT "subscription_items_unit_price_check" CHECK (("unit_price" >= (0)::numeric))
);


ALTER TABLE "public"."subscription_items" OWNER TO "postgres";


CREATE SEQUENCE IF NOT EXISTS "public"."subscription_items_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE "public"."subscription_items_id_seq" OWNER TO "postgres";


ALTER SEQUENCE "public"."subscription_items_id_seq" OWNED BY "public"."subscription_items"."id";



CREATE TABLE IF NOT EXISTS "public"."subscriptions" (
    "id" integer NOT NULL,
    "customer_id" "uuid" NOT NULL,
    "package_name" character varying(150) NOT NULL,
    "status" "public"."subscription_status_enum" DEFAULT 'pending_payment'::"public"."subscription_status_enum" NOT NULL,
    "start_date" "date" NOT NULL,
    "end_date" "date" NOT NULL,
    "shipping_address" "text" NOT NULL,
    "total_amount" numeric(12,2) NOT NULL,
    "created_at" timestamp with time zone DEFAULT "now"() NOT NULL,
    "updated_at" timestamp with time zone DEFAULT "now"() NOT NULL,
    CONSTRAINT "subscriptions_check" CHECK (("end_date" >= "start_date")),
    CONSTRAINT "subscriptions_total_amount_check" CHECK (("total_amount" >= (0)::numeric))
);


ALTER TABLE "public"."subscriptions" OWNER TO "postgres";


CREATE SEQUENCE IF NOT EXISTS "public"."subscriptions_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE "public"."subscriptions_id_seq" OWNER TO "postgres";


ALTER SEQUENCE "public"."subscriptions_id_seq" OWNED BY "public"."subscriptions"."id";



ALTER TABLE ONLY "public"."activity_logs" ALTER COLUMN "id" SET DEFAULT "nextval"('"public"."activity_logs_id_seq"'::"regclass");



ALTER TABLE ONLY "public"."addresses" ALTER COLUMN "id" SET DEFAULT "nextval"('"public"."addresses_id_seq"'::"regclass");



ALTER TABLE ONLY "public"."batches" ALTER COLUMN "id" SET DEFAULT "nextval"('"public"."batches_id_seq"'::"regclass");



ALTER TABLE ONLY "public"."cart_items" ALTER COLUMN "id" SET DEFAULT "nextval"('"public"."cart_items_id_seq"'::"regclass");



ALTER TABLE ONLY "public"."carts" ALTER COLUMN "id" SET DEFAULT "nextval"('"public"."carts_id_seq"'::"regclass");



ALTER TABLE ONLY "public"."categories" ALTER COLUMN "id" SET DEFAULT "nextval"('"public"."categories_id_seq"'::"regclass");



ALTER TABLE ONLY "public"."complaint_media" ALTER COLUMN "id" SET DEFAULT "nextval"('"public"."complaint_media_id_seq"'::"regclass");



ALTER TABLE ONLY "public"."complaints" ALTER COLUMN "id" SET DEFAULT "nextval"('"public"."complaints_id_seq"'::"regclass");



ALTER TABLE ONLY "public"."delivery_schedules" ALTER COLUMN "id" SET DEFAULT "nextval"('"public"."delivery_schedules_id_seq"'::"regclass");



ALTER TABLE ONLY "public"."farming_logs" ALTER COLUMN "id" SET DEFAULT "nextval"('"public"."farming_logs_id_seq"'::"regclass");



ALTER TABLE ONLY "public"."inventory_disposals" ALTER COLUMN "id" SET DEFAULT "nextval"('"public"."inventory_disposals_id_seq"'::"regclass");



ALTER TABLE ONLY "public"."notifications" ALTER COLUMN "id" SET DEFAULT "nextval"('"public"."notifications_id_seq"'::"regclass");



ALTER TABLE ONLY "public"."order_details" ALTER COLUMN "id" SET DEFAULT "nextval"('"public"."order_details_id_seq"'::"regclass");



ALTER TABLE ONLY "public"."order_items" ALTER COLUMN "id" SET DEFAULT "nextval"('"public"."order_items_id_seq"'::"regclass");



ALTER TABLE ONLY "public"."orders" ALTER COLUMN "id" SET DEFAULT "nextval"('"public"."orders_id_seq"'::"regclass");



ALTER TABLE ONLY "public"."payments" ALTER COLUMN "id" SET DEFAULT "nextval"('"public"."payments_id_seq"'::"regclass");



ALTER TABLE ONLY "public"."product_images" ALTER COLUMN "id" SET DEFAULT "nextval"('"public"."product_images_id_seq"'::"regclass");



ALTER TABLE ONLY "public"."products" ALTER COLUMN "id" SET DEFAULT "nextval"('"public"."products_id_seq"'::"regclass");



ALTER TABLE ONLY "public"."quality_certifications" ALTER COLUMN "id" SET DEFAULT "nextval"('"public"."quality_certifications_id_seq"'::"regclass");



ALTER TABLE ONLY "public"."reviews" ALTER COLUMN "id" SET DEFAULT "nextval"('"public"."reviews_id_seq"'::"regclass");



ALTER TABLE ONLY "public"."subscription_items" ALTER COLUMN "id" SET DEFAULT "nextval"('"public"."subscription_items_id_seq"'::"regclass");



ALTER TABLE ONLY "public"."subscriptions" ALTER COLUMN "id" SET DEFAULT "nextval"('"public"."subscriptions_id_seq"'::"regclass");



ALTER TABLE ONLY "public"."activity_logs"
    ADD CONSTRAINT "activity_logs_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."addresses"
    ADD CONSTRAINT "addresses_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."batches"
    ADD CONSTRAINT "batches_batch_code_key" UNIQUE ("batch_code");



ALTER TABLE ONLY "public"."batches"
    ADD CONSTRAINT "batches_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."batches"
    ADD CONSTRAINT "batches_qr_code_key" UNIQUE ("qr_code");



ALTER TABLE ONLY "public"."cart_items"
    ADD CONSTRAINT "cart_items_cart_id_product_id_key" UNIQUE ("cart_id", "product_id");



ALTER TABLE ONLY "public"."cart_items"
    ADD CONSTRAINT "cart_items_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."carts"
    ADD CONSTRAINT "carts_guest_token_key" UNIQUE ("guest_token");



ALTER TABLE ONLY "public"."carts"
    ADD CONSTRAINT "carts_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."carts"
    ADD CONSTRAINT "carts_user_id_key" UNIQUE ("user_id");



ALTER TABLE ONLY "public"."categories"
    ADD CONSTRAINT "categories_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."complaint_media"
    ADD CONSTRAINT "complaint_media_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."complaints"
    ADD CONSTRAINT "complaints_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."delivery_schedules"
    ADD CONSTRAINT "delivery_schedules_order_id_key" UNIQUE ("order_id");



ALTER TABLE ONLY "public"."delivery_schedules"
    ADD CONSTRAINT "delivery_schedules_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."delivery_schedules"
    ADD CONSTRAINT "delivery_schedules_subscription_id_delivery_date_key" UNIQUE ("subscription_id", "delivery_date");



ALTER TABLE ONLY "public"."farming_logs"
    ADD CONSTRAINT "farming_logs_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."inventory_disposals"
    ADD CONSTRAINT "inventory_disposals_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."notifications"
    ADD CONSTRAINT "notifications_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."order_details"
    ADD CONSTRAINT "order_details_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."order_items"
    ADD CONSTRAINT "order_items_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."orders"
    ADD CONSTRAINT "orders_order_number_key" UNIQUE ("order_number");



ALTER TABLE ONLY "public"."orders"
    ADD CONSTRAINT "orders_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."payments"
    ADD CONSTRAINT "payments_payos_order_code_key" UNIQUE ("payos_order_code");



ALTER TABLE ONLY "public"."payments"
    ADD CONSTRAINT "payments_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."payments"
    ADD CONSTRAINT "payments_transaction_id_key" UNIQUE ("transaction_id");



ALTER TABLE ONLY "public"."product_images"
    ADD CONSTRAINT "product_images_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."products"
    ADD CONSTRAINT "products_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."profiles"
    ADD CONSTRAINT "profiles_email_key" UNIQUE ("email");



ALTER TABLE ONLY "public"."profiles"
    ADD CONSTRAINT "profiles_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."quality_certifications"
    ADD CONSTRAINT "quality_certifications_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."reviews"
    ADD CONSTRAINT "reviews_order_item_id_key" UNIQUE ("order_item_id");



ALTER TABLE ONLY "public"."reviews"
    ADD CONSTRAINT "reviews_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."settings"
    ADD CONSTRAINT "settings_pkey" PRIMARY KEY ("key");



ALTER TABLE ONLY "public"."subscription_items"
    ADD CONSTRAINT "subscription_items_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."subscription_items"
    ADD CONSTRAINT "subscription_items_subscription_id_product_id_key" UNIQUE ("subscription_id", "product_id");



ALTER TABLE ONLY "public"."subscriptions"
    ADD CONSTRAINT "subscriptions_pkey" PRIMARY KEY ("id");



CREATE INDEX "idx_activity_logs_entity" ON "public"."activity_logs" USING "btree" ("entity_type", "entity_id");



CREATE INDEX "idx_activity_logs_user" ON "public"."activity_logs" USING "btree" ("user_id", "created_at" DESC);



CREATE INDEX "idx_addresses_user" ON "public"."addresses" USING "btree" ("user_id") WHERE ("deleted_at" IS NULL);



CREATE INDEX "idx_batches_exp_date" ON "public"."batches" USING "btree" ("exp_date") WHERE ("status" = 'in_stock'::"public"."batch_status_enum");



CREATE INDEX "idx_batches_fefo" ON "public"."batches" USING "btree" ("product_id", "exp_date", "created_at") WHERE (("status" = 'in_stock'::"public"."batch_status_enum") AND ("current_quantity" > (0)::numeric));



CREATE INDEX "idx_batches_product" ON "public"."batches" USING "btree" ("product_id");



CREATE INDEX "idx_cart_items_cart" ON "public"."cart_items" USING "btree" ("cart_id");



CREATE INDEX "idx_certifications_product" ON "public"."quality_certifications" USING "btree" ("product_id") WHERE ("deleted_at" IS NULL);



CREATE INDEX "idx_complaint_media_complaint" ON "public"."complaint_media" USING "btree" ("complaint_id");



CREATE INDEX "idx_complaints_item" ON "public"."complaints" USING "btree" ("order_item_id");



CREATE INDEX "idx_complaints_status_created" ON "public"."complaints" USING "btree" ("status", "created_at");



CREATE INDEX "idx_disposals_batch" ON "public"."inventory_disposals" USING "btree" ("batch_id");



CREATE INDEX "idx_disposals_staff" ON "public"."inventory_disposals" USING "btree" ("disposed_by");



CREATE INDEX "idx_farming_logs_batch_time" ON "public"."farming_logs" USING "btree" ("batch_id", "logged_at");



CREATE INDEX "idx_farming_logs_staff" ON "public"."farming_logs" USING "btree" ("performed_by");



CREATE INDEX "idx_notifications_unread" ON "public"."notifications" USING "btree" ("user_id", "created_at" DESC) WHERE ("read_at" IS NULL);



CREATE INDEX "idx_order_details_batch" ON "public"."order_details" USING "btree" ("batch_id");



CREATE INDEX "idx_order_details_item" ON "public"."order_details" USING "btree" ("order_item_id");



CREATE INDEX "idx_order_items_order" ON "public"."order_items" USING "btree" ("order_id");



CREATE INDEX "idx_order_items_product" ON "public"."order_items" USING "btree" ("product_id");



CREATE INDEX "idx_orders_customer_created" ON "public"."orders" USING "btree" ("customer_id", "created_at" DESC);



CREATE INDEX "idx_orders_status_created" ON "public"."orders" USING "btree" ("status", "created_at" DESC);



CREATE INDEX "idx_orders_subscription" ON "public"."orders" USING "btree" ("subscription_id");



CREATE INDEX "idx_payments_order" ON "public"."payments" USING "btree" ("order_id");



CREATE INDEX "idx_payments_status" ON "public"."payments" USING "btree" ("status");



CREATE INDEX "idx_payments_subscription" ON "public"."payments" USING "btree" ("subscription_id");



CREATE INDEX "idx_product_images_product" ON "public"."product_images" USING "btree" ("product_id") WHERE ("deleted_at" IS NULL);



CREATE INDEX "idx_products_category" ON "public"."products" USING "btree" ("category_id") WHERE ("deleted_at" IS NULL);



CREATE INDEX "idx_reviews_product" ON "public"."reviews" USING "btree" ("product_id") WHERE ("deleted_at" IS NULL);



CREATE INDEX "idx_schedules_pending_date" ON "public"."delivery_schedules" USING "btree" ("delivery_date") WHERE ("status" = 'pending'::"public"."schedule_status_enum");



CREATE INDEX "idx_schedules_sub" ON "public"."delivery_schedules" USING "btree" ("subscription_id");



CREATE INDEX "idx_sub_items_sub" ON "public"."subscription_items" USING "btree" ("subscription_id");



CREATE INDEX "idx_subscriptions_customer" ON "public"."subscriptions" USING "btree" ("customer_id");



CREATE UNIQUE INDEX "uq_categories_slug_alive" ON "public"."categories" USING "btree" ("slug") WHERE ("deleted_at" IS NULL);



CREATE UNIQUE INDEX "uq_products_slug_alive" ON "public"."products" USING "btree" ("slug") WHERE ("deleted_at" IS NULL);



CREATE OR REPLACE TRIGGER "trg_addresses_updated" BEFORE UPDATE ON "public"."addresses" FOR EACH ROW EXECUTE FUNCTION "public"."set_updated_at"();



CREATE OR REPLACE TRIGGER "trg_after_inventory_disposal" AFTER INSERT ON "public"."inventory_disposals" FOR EACH ROW EXECUTE FUNCTION "public"."handle_inventory_disposal"();



CREATE OR REPLACE TRIGGER "trg_batches_updated" BEFORE UPDATE ON "public"."batches" FOR EACH ROW EXECUTE FUNCTION "public"."set_updated_at"();



CREATE OR REPLACE TRIGGER "trg_categories_updated" BEFORE UPDATE ON "public"."categories" FOR EACH ROW EXECUTE FUNCTION "public"."set_updated_at"();



CREATE OR REPLACE TRIGGER "trg_check_order_detail_batch_product" BEFORE INSERT OR UPDATE ON "public"."order_details" FOR EACH ROW EXECUTE FUNCTION "public"."check_order_detail_batch_product"();



CREATE OR REPLACE TRIGGER "trg_complaints_updated" BEFORE UPDATE ON "public"."complaints" FOR EACH ROW EXECUTE FUNCTION "public"."set_updated_at"();



CREATE OR REPLACE TRIGGER "trg_orders_updated" BEFORE UPDATE ON "public"."orders" FOR EACH ROW EXECUTE FUNCTION "public"."set_updated_at"();



CREATE OR REPLACE TRIGGER "trg_products_updated" BEFORE UPDATE ON "public"."products" FOR EACH ROW EXECUTE FUNCTION "public"."set_updated_at"();



CREATE OR REPLACE TRIGGER "trg_profiles_updated" BEFORE UPDATE ON "public"."profiles" FOR EACH ROW EXECUTE FUNCTION "public"."set_updated_at"();



CREATE OR REPLACE TRIGGER "trg_soft_delete_categories" BEFORE DELETE ON "public"."categories" FOR EACH ROW EXECUTE FUNCTION "public"."soft_delete_record"();



CREATE OR REPLACE TRIGGER "trg_soft_delete_certifications" BEFORE DELETE ON "public"."quality_certifications" FOR EACH ROW EXECUTE FUNCTION "public"."soft_delete_record"();



CREATE OR REPLACE TRIGGER "trg_soft_delete_product_images" BEFORE DELETE ON "public"."product_images" FOR EACH ROW EXECUTE FUNCTION "public"."soft_delete_record"();



CREATE OR REPLACE TRIGGER "trg_soft_delete_products" BEFORE DELETE ON "public"."products" FOR EACH ROW EXECUTE FUNCTION "public"."soft_delete_record"();



CREATE OR REPLACE TRIGGER "trg_subscriptions_updated" BEFORE UPDATE ON "public"."subscriptions" FOR EACH ROW EXECUTE FUNCTION "public"."set_updated_at"();



ALTER TABLE ONLY "public"."activity_logs"
    ADD CONSTRAINT "activity_logs_user_id_fkey" FOREIGN KEY ("user_id") REFERENCES "public"."profiles"("id") ON DELETE SET NULL;



ALTER TABLE ONLY "public"."addresses"
    ADD CONSTRAINT "addresses_user_id_fkey" FOREIGN KEY ("user_id") REFERENCES "public"."profiles"("id") ON DELETE CASCADE;



ALTER TABLE ONLY "public"."batches"
    ADD CONSTRAINT "batches_product_id_fkey" FOREIGN KEY ("product_id") REFERENCES "public"."products"("id") ON DELETE RESTRICT;



ALTER TABLE ONLY "public"."cart_items"
    ADD CONSTRAINT "cart_items_cart_id_fkey" FOREIGN KEY ("cart_id") REFERENCES "public"."carts"("id") ON DELETE CASCADE;



ALTER TABLE ONLY "public"."cart_items"
    ADD CONSTRAINT "cart_items_product_id_fkey" FOREIGN KEY ("product_id") REFERENCES "public"."products"("id") ON DELETE CASCADE;



ALTER TABLE ONLY "public"."carts"
    ADD CONSTRAINT "carts_user_id_fkey" FOREIGN KEY ("user_id") REFERENCES "public"."profiles"("id") ON DELETE CASCADE;



ALTER TABLE ONLY "public"."complaint_media"
    ADD CONSTRAINT "complaint_media_complaint_id_fkey" FOREIGN KEY ("complaint_id") REFERENCES "public"."complaints"("id") ON DELETE CASCADE;



ALTER TABLE ONLY "public"."complaints"
    ADD CONSTRAINT "complaints_handled_by_fkey" FOREIGN KEY ("handled_by") REFERENCES "public"."profiles"("id") ON DELETE SET NULL;



ALTER TABLE ONLY "public"."complaints"
    ADD CONSTRAINT "complaints_order_item_id_fkey" FOREIGN KEY ("order_item_id") REFERENCES "public"."order_items"("id") ON DELETE RESTRICT;



ALTER TABLE ONLY "public"."complaints"
    ADD CONSTRAINT "complaints_replacement_order_id_fkey" FOREIGN KEY ("replacement_order_id") REFERENCES "public"."orders"("id") ON DELETE SET NULL;



ALTER TABLE ONLY "public"."delivery_schedules"
    ADD CONSTRAINT "delivery_schedules_order_id_fkey" FOREIGN KEY ("order_id") REFERENCES "public"."orders"("id") ON DELETE SET NULL;



ALTER TABLE ONLY "public"."delivery_schedules"
    ADD CONSTRAINT "delivery_schedules_subscription_id_fkey" FOREIGN KEY ("subscription_id") REFERENCES "public"."subscriptions"("id") ON DELETE CASCADE;



ALTER TABLE ONLY "public"."farming_logs"
    ADD CONSTRAINT "farming_logs_batch_id_fkey" FOREIGN KEY ("batch_id") REFERENCES "public"."batches"("id") ON DELETE CASCADE;



ALTER TABLE ONLY "public"."farming_logs"
    ADD CONSTRAINT "farming_logs_performed_by_fkey" FOREIGN KEY ("performed_by") REFERENCES "public"."profiles"("id") ON DELETE RESTRICT;



ALTER TABLE ONLY "public"."inventory_disposals"
    ADD CONSTRAINT "inventory_disposals_batch_id_fkey" FOREIGN KEY ("batch_id") REFERENCES "public"."batches"("id") ON DELETE RESTRICT;



ALTER TABLE ONLY "public"."inventory_disposals"
    ADD CONSTRAINT "inventory_disposals_disposed_by_fkey" FOREIGN KEY ("disposed_by") REFERENCES "public"."profiles"("id") ON DELETE RESTRICT;



ALTER TABLE ONLY "public"."notifications"
    ADD CONSTRAINT "notifications_user_id_fkey" FOREIGN KEY ("user_id") REFERENCES "public"."profiles"("id") ON DELETE CASCADE;



ALTER TABLE ONLY "public"."order_details"
    ADD CONSTRAINT "order_details_batch_id_fkey" FOREIGN KEY ("batch_id") REFERENCES "public"."batches"("id") ON DELETE RESTRICT;



ALTER TABLE ONLY "public"."order_details"
    ADD CONSTRAINT "order_details_order_item_id_fkey" FOREIGN KEY ("order_item_id") REFERENCES "public"."order_items"("id") ON DELETE CASCADE;



ALTER TABLE ONLY "public"."order_items"
    ADD CONSTRAINT "order_items_order_id_fkey" FOREIGN KEY ("order_id") REFERENCES "public"."orders"("id") ON DELETE CASCADE;



ALTER TABLE ONLY "public"."order_items"
    ADD CONSTRAINT "order_items_product_id_fkey" FOREIGN KEY ("product_id") REFERENCES "public"."products"("id") ON DELETE RESTRICT;



ALTER TABLE ONLY "public"."orders"
    ADD CONSTRAINT "orders_confirmed_by_fkey" FOREIGN KEY ("confirmed_by") REFERENCES "public"."profiles"("id") ON DELETE SET NULL;



ALTER TABLE ONLY "public"."orders"
    ADD CONSTRAINT "orders_customer_id_fkey" FOREIGN KEY ("customer_id") REFERENCES "public"."profiles"("id") ON DELETE RESTRICT;



ALTER TABLE ONLY "public"."orders"
    ADD CONSTRAINT "orders_subscription_id_fkey" FOREIGN KEY ("subscription_id") REFERENCES "public"."subscriptions"("id") ON DELETE SET NULL;



ALTER TABLE ONLY "public"."payments"
    ADD CONSTRAINT "payments_order_id_fkey" FOREIGN KEY ("order_id") REFERENCES "public"."orders"("id") ON DELETE RESTRICT;



ALTER TABLE ONLY "public"."payments"
    ADD CONSTRAINT "payments_subscription_id_fkey" FOREIGN KEY ("subscription_id") REFERENCES "public"."subscriptions"("id") ON DELETE RESTRICT;



ALTER TABLE ONLY "public"."product_images"
    ADD CONSTRAINT "product_images_product_id_fkey" FOREIGN KEY ("product_id") REFERENCES "public"."products"("id") ON DELETE CASCADE;



ALTER TABLE ONLY "public"."products"
    ADD CONSTRAINT "products_category_id_fkey" FOREIGN KEY ("category_id") REFERENCES "public"."categories"("id") ON DELETE SET NULL;



ALTER TABLE ONLY "public"."profiles"
    ADD CONSTRAINT "profiles_id_fkey" FOREIGN KEY ("id") REFERENCES "auth"."users"("id") ON DELETE CASCADE;



ALTER TABLE ONLY "public"."quality_certifications"
    ADD CONSTRAINT "quality_certifications_product_id_fkey" FOREIGN KEY ("product_id") REFERENCES "public"."products"("id") ON DELETE CASCADE;



ALTER TABLE ONLY "public"."reviews"
    ADD CONSTRAINT "reviews_order_item_id_fkey" FOREIGN KEY ("order_item_id") REFERENCES "public"."order_items"("id") ON DELETE CASCADE;



ALTER TABLE ONLY "public"."reviews"
    ADD CONSTRAINT "reviews_product_id_fkey" FOREIGN KEY ("product_id") REFERENCES "public"."products"("id") ON DELETE CASCADE;



ALTER TABLE ONLY "public"."reviews"
    ADD CONSTRAINT "reviews_user_id_fkey" FOREIGN KEY ("user_id") REFERENCES "public"."profiles"("id") ON DELETE CASCADE;



ALTER TABLE ONLY "public"."subscription_items"
    ADD CONSTRAINT "subscription_items_product_id_fkey" FOREIGN KEY ("product_id") REFERENCES "public"."products"("id") ON DELETE RESTRICT;



ALTER TABLE ONLY "public"."subscription_items"
    ADD CONSTRAINT "subscription_items_subscription_id_fkey" FOREIGN KEY ("subscription_id") REFERENCES "public"."subscriptions"("id") ON DELETE CASCADE;



ALTER TABLE ONLY "public"."subscriptions"
    ADD CONSTRAINT "subscriptions_customer_id_fkey" FOREIGN KEY ("customer_id") REFERENCES "public"."profiles"("id") ON DELETE RESTRICT;



CREATE POLICY "Admin full access categories" ON "public"."categories" USING (("public"."current_user_role"() = 'admin'::"public"."user_role_enum"));



CREATE POLICY "Admin full access products" ON "public"."products" USING (("public"."current_user_role"() = 'admin'::"public"."user_role_enum"));



CREATE POLICY "Admin full access settings" ON "public"."settings" USING (("public"."current_user_role"() = 'admin'::"public"."user_role_enum"));



CREATE POLICY "Farm staff manage batches" ON "public"."batches" USING (("public"."current_user_role"() = ANY (ARRAY['farm_staff'::"public"."user_role_enum", 'admin'::"public"."user_role_enum"])));



CREATE POLICY "Farm staff manage disposals" ON "public"."inventory_disposals" USING (("public"."current_user_role"() = ANY (ARRAY['farm_staff'::"public"."user_role_enum", 'admin'::"public"."user_role_enum"])));



CREATE POLICY "Farm staff manage logs" ON "public"."farming_logs" USING (("public"."current_user_role"() = ANY (ARRAY['farm_staff'::"public"."user_role_enum", 'admin'::"public"."user_role_enum"])));



CREATE POLICY "Public read batches for QR" ON "public"."batches" FOR SELECT USING (true);



CREATE POLICY "Public read categories" ON "public"."categories" FOR SELECT USING ((("deleted_at" IS NULL) AND ("is_active" = true)));



CREATE POLICY "Public read certifications" ON "public"."quality_certifications" FOR SELECT USING (("deleted_at" IS NULL));



CREATE POLICY "Public read farming_logs for QR" ON "public"."farming_logs" FOR SELECT USING (true);



CREATE POLICY "Public read product_images" ON "public"."product_images" FOR SELECT USING (("deleted_at" IS NULL));



CREATE POLICY "Public read products" ON "public"."products" FOR SELECT USING ((("deleted_at" IS NULL) AND ("is_active" = true)));



CREATE POLICY "Public read reviews" ON "public"."reviews" FOR SELECT USING (("deleted_at" IS NULL));



CREATE POLICY "Users manage own addresses" ON "public"."addresses" USING (("user_id" = "auth"."uid"()));



CREATE POLICY "Users manage own notifications" ON "public"."notifications" USING (("user_id" = "auth"."uid"()));



CREATE POLICY "Users manage own orders" ON "public"."orders" FOR SELECT USING ((("customer_id" = "auth"."uid"()) OR ("public"."current_user_role"() = ANY (ARRAY['sales'::"public"."user_role_enum", 'admin'::"public"."user_role_enum"]))));



CREATE POLICY "Users manage own profile" ON "public"."profiles" USING ((("id" = "auth"."uid"()) OR ("public"."current_user_role"() = 'admin'::"public"."user_role_enum")));



ALTER TABLE "public"."activity_logs" ENABLE ROW LEVEL SECURITY;


ALTER TABLE "public"."addresses" ENABLE ROW LEVEL SECURITY;


ALTER TABLE "public"."batches" ENABLE ROW LEVEL SECURITY;


ALTER TABLE "public"."cart_items" ENABLE ROW LEVEL SECURITY;


ALTER TABLE "public"."carts" ENABLE ROW LEVEL SECURITY;


ALTER TABLE "public"."categories" ENABLE ROW LEVEL SECURITY;


ALTER TABLE "public"."complaint_media" ENABLE ROW LEVEL SECURITY;


ALTER TABLE "public"."complaints" ENABLE ROW LEVEL SECURITY;


ALTER TABLE "public"."delivery_schedules" ENABLE ROW LEVEL SECURITY;


ALTER TABLE "public"."farming_logs" ENABLE ROW LEVEL SECURITY;


ALTER TABLE "public"."inventory_disposals" ENABLE ROW LEVEL SECURITY;


ALTER TABLE "public"."notifications" ENABLE ROW LEVEL SECURITY;


ALTER TABLE "public"."order_details" ENABLE ROW LEVEL SECURITY;


ALTER TABLE "public"."order_items" ENABLE ROW LEVEL SECURITY;


ALTER TABLE "public"."orders" ENABLE ROW LEVEL SECURITY;


ALTER TABLE "public"."payments" ENABLE ROW LEVEL SECURITY;


ALTER TABLE "public"."product_images" ENABLE ROW LEVEL SECURITY;


ALTER TABLE "public"."products" ENABLE ROW LEVEL SECURITY;


ALTER TABLE "public"."profiles" ENABLE ROW LEVEL SECURITY;


ALTER TABLE "public"."quality_certifications" ENABLE ROW LEVEL SECURITY;


ALTER TABLE "public"."reviews" ENABLE ROW LEVEL SECURITY;


ALTER TABLE "public"."settings" ENABLE ROW LEVEL SECURITY;


ALTER TABLE "public"."subscription_items" ENABLE ROW LEVEL SECURITY;


ALTER TABLE "public"."subscriptions" ENABLE ROW LEVEL SECURITY;




ALTER PUBLICATION "supabase_realtime" OWNER TO "postgres";


GRANT USAGE ON SCHEMA "public" TO "postgres";
GRANT USAGE ON SCHEMA "public" TO "anon";
GRANT USAGE ON SCHEMA "public" TO "authenticated";
GRANT USAGE ON SCHEMA "public" TO "service_role";






















































































































































GRANT ALL ON FUNCTION "public"."allocate_fefo"("p_order_id" integer) TO "anon";
GRANT ALL ON FUNCTION "public"."allocate_fefo"("p_order_id" integer) TO "authenticated";
GRANT ALL ON FUNCTION "public"."allocate_fefo"("p_order_id" integer) TO "service_role";



GRANT ALL ON FUNCTION "public"."check_order_detail_batch_product"() TO "anon";
GRANT ALL ON FUNCTION "public"."check_order_detail_batch_product"() TO "authenticated";
GRANT ALL ON FUNCTION "public"."check_order_detail_batch_product"() TO "service_role";



GRANT ALL ON FUNCTION "public"."current_user_role"() TO "anon";
GRANT ALL ON FUNCTION "public"."current_user_role"() TO "authenticated";
GRANT ALL ON FUNCTION "public"."current_user_role"() TO "service_role";



GRANT ALL ON FUNCTION "public"."handle_inventory_disposal"() TO "anon";
GRANT ALL ON FUNCTION "public"."handle_inventory_disposal"() TO "authenticated";
GRANT ALL ON FUNCTION "public"."handle_inventory_disposal"() TO "service_role";



GRANT ALL ON FUNCTION "public"."handle_new_auth_user"() TO "anon";
GRANT ALL ON FUNCTION "public"."handle_new_auth_user"() TO "authenticated";
GRANT ALL ON FUNCTION "public"."handle_new_auth_user"() TO "service_role";



GRANT ALL ON FUNCTION "public"."set_updated_at"() TO "anon";
GRANT ALL ON FUNCTION "public"."set_updated_at"() TO "authenticated";
GRANT ALL ON FUNCTION "public"."set_updated_at"() TO "service_role";



GRANT ALL ON FUNCTION "public"."soft_delete_record"() TO "anon";
GRANT ALL ON FUNCTION "public"."soft_delete_record"() TO "authenticated";
GRANT ALL ON FUNCTION "public"."soft_delete_record"() TO "service_role";


















GRANT ALL ON TABLE "public"."activity_logs" TO "anon";
GRANT ALL ON TABLE "public"."activity_logs" TO "authenticated";
GRANT ALL ON TABLE "public"."activity_logs" TO "service_role";



GRANT ALL ON SEQUENCE "public"."activity_logs_id_seq" TO "anon";
GRANT ALL ON SEQUENCE "public"."activity_logs_id_seq" TO "authenticated";
GRANT ALL ON SEQUENCE "public"."activity_logs_id_seq" TO "service_role";



GRANT ALL ON TABLE "public"."addresses" TO "anon";
GRANT ALL ON TABLE "public"."addresses" TO "authenticated";
GRANT ALL ON TABLE "public"."addresses" TO "service_role";



GRANT ALL ON SEQUENCE "public"."addresses_id_seq" TO "anon";
GRANT ALL ON SEQUENCE "public"."addresses_id_seq" TO "authenticated";
GRANT ALL ON SEQUENCE "public"."addresses_id_seq" TO "service_role";



GRANT ALL ON TABLE "public"."batches" TO "anon";
GRANT ALL ON TABLE "public"."batches" TO "authenticated";
GRANT ALL ON TABLE "public"."batches" TO "service_role";



GRANT ALL ON SEQUENCE "public"."batches_id_seq" TO "anon";
GRANT ALL ON SEQUENCE "public"."batches_id_seq" TO "authenticated";
GRANT ALL ON SEQUENCE "public"."batches_id_seq" TO "service_role";



GRANT ALL ON TABLE "public"."cart_items" TO "anon";
GRANT ALL ON TABLE "public"."cart_items" TO "authenticated";
GRANT ALL ON TABLE "public"."cart_items" TO "service_role";



GRANT ALL ON SEQUENCE "public"."cart_items_id_seq" TO "anon";
GRANT ALL ON SEQUENCE "public"."cart_items_id_seq" TO "authenticated";
GRANT ALL ON SEQUENCE "public"."cart_items_id_seq" TO "service_role";



GRANT ALL ON TABLE "public"."carts" TO "anon";
GRANT ALL ON TABLE "public"."carts" TO "authenticated";
GRANT ALL ON TABLE "public"."carts" TO "service_role";



GRANT ALL ON SEQUENCE "public"."carts_id_seq" TO "anon";
GRANT ALL ON SEQUENCE "public"."carts_id_seq" TO "authenticated";
GRANT ALL ON SEQUENCE "public"."carts_id_seq" TO "service_role";



GRANT ALL ON TABLE "public"."categories" TO "anon";
GRANT ALL ON TABLE "public"."categories" TO "authenticated";
GRANT ALL ON TABLE "public"."categories" TO "service_role";



GRANT ALL ON SEQUENCE "public"."categories_id_seq" TO "anon";
GRANT ALL ON SEQUENCE "public"."categories_id_seq" TO "authenticated";
GRANT ALL ON SEQUENCE "public"."categories_id_seq" TO "service_role";



GRANT ALL ON TABLE "public"."complaint_media" TO "anon";
GRANT ALL ON TABLE "public"."complaint_media" TO "authenticated";
GRANT ALL ON TABLE "public"."complaint_media" TO "service_role";



GRANT ALL ON SEQUENCE "public"."complaint_media_id_seq" TO "anon";
GRANT ALL ON SEQUENCE "public"."complaint_media_id_seq" TO "authenticated";
GRANT ALL ON SEQUENCE "public"."complaint_media_id_seq" TO "service_role";



GRANT ALL ON TABLE "public"."complaints" TO "anon";
GRANT ALL ON TABLE "public"."complaints" TO "authenticated";
GRANT ALL ON TABLE "public"."complaints" TO "service_role";



GRANT ALL ON SEQUENCE "public"."complaints_id_seq" TO "anon";
GRANT ALL ON SEQUENCE "public"."complaints_id_seq" TO "authenticated";
GRANT ALL ON SEQUENCE "public"."complaints_id_seq" TO "service_role";



GRANT ALL ON TABLE "public"."delivery_schedules" TO "anon";
GRANT ALL ON TABLE "public"."delivery_schedules" TO "authenticated";
GRANT ALL ON TABLE "public"."delivery_schedules" TO "service_role";



GRANT ALL ON SEQUENCE "public"."delivery_schedules_id_seq" TO "anon";
GRANT ALL ON SEQUENCE "public"."delivery_schedules_id_seq" TO "authenticated";
GRANT ALL ON SEQUENCE "public"."delivery_schedules_id_seq" TO "service_role";



GRANT ALL ON TABLE "public"."farming_logs" TO "anon";
GRANT ALL ON TABLE "public"."farming_logs" TO "authenticated";
GRANT ALL ON TABLE "public"."farming_logs" TO "service_role";



GRANT ALL ON SEQUENCE "public"."farming_logs_id_seq" TO "anon";
GRANT ALL ON SEQUENCE "public"."farming_logs_id_seq" TO "authenticated";
GRANT ALL ON SEQUENCE "public"."farming_logs_id_seq" TO "service_role";



GRANT ALL ON TABLE "public"."inventory_disposals" TO "anon";
GRANT ALL ON TABLE "public"."inventory_disposals" TO "authenticated";
GRANT ALL ON TABLE "public"."inventory_disposals" TO "service_role";



GRANT ALL ON SEQUENCE "public"."inventory_disposals_id_seq" TO "anon";
GRANT ALL ON SEQUENCE "public"."inventory_disposals_id_seq" TO "authenticated";
GRANT ALL ON SEQUENCE "public"."inventory_disposals_id_seq" TO "service_role";



GRANT ALL ON TABLE "public"."notifications" TO "anon";
GRANT ALL ON TABLE "public"."notifications" TO "authenticated";
GRANT ALL ON TABLE "public"."notifications" TO "service_role";



GRANT ALL ON SEQUENCE "public"."notifications_id_seq" TO "anon";
GRANT ALL ON SEQUENCE "public"."notifications_id_seq" TO "authenticated";
GRANT ALL ON SEQUENCE "public"."notifications_id_seq" TO "service_role";



GRANT ALL ON TABLE "public"."order_details" TO "anon";
GRANT ALL ON TABLE "public"."order_details" TO "authenticated";
GRANT ALL ON TABLE "public"."order_details" TO "service_role";



GRANT ALL ON SEQUENCE "public"."order_details_id_seq" TO "anon";
GRANT ALL ON SEQUENCE "public"."order_details_id_seq" TO "authenticated";
GRANT ALL ON SEQUENCE "public"."order_details_id_seq" TO "service_role";



GRANT ALL ON TABLE "public"."order_items" TO "anon";
GRANT ALL ON TABLE "public"."order_items" TO "authenticated";
GRANT ALL ON TABLE "public"."order_items" TO "service_role";



GRANT ALL ON SEQUENCE "public"."order_items_id_seq" TO "anon";
GRANT ALL ON SEQUENCE "public"."order_items_id_seq" TO "authenticated";
GRANT ALL ON SEQUENCE "public"."order_items_id_seq" TO "service_role";



GRANT ALL ON TABLE "public"."orders" TO "anon";
GRANT ALL ON TABLE "public"."orders" TO "authenticated";
GRANT ALL ON TABLE "public"."orders" TO "service_role";



GRANT ALL ON SEQUENCE "public"."orders_id_seq" TO "anon";
GRANT ALL ON SEQUENCE "public"."orders_id_seq" TO "authenticated";
GRANT ALL ON SEQUENCE "public"."orders_id_seq" TO "service_role";



GRANT ALL ON TABLE "public"."payments" TO "anon";
GRANT ALL ON TABLE "public"."payments" TO "authenticated";
GRANT ALL ON TABLE "public"."payments" TO "service_role";



GRANT ALL ON SEQUENCE "public"."payments_id_seq" TO "anon";
GRANT ALL ON SEQUENCE "public"."payments_id_seq" TO "authenticated";
GRANT ALL ON SEQUENCE "public"."payments_id_seq" TO "service_role";



GRANT ALL ON TABLE "public"."product_images" TO "anon";
GRANT ALL ON TABLE "public"."product_images" TO "authenticated";
GRANT ALL ON TABLE "public"."product_images" TO "service_role";



GRANT ALL ON SEQUENCE "public"."product_images_id_seq" TO "anon";
GRANT ALL ON SEQUENCE "public"."product_images_id_seq" TO "authenticated";
GRANT ALL ON SEQUENCE "public"."product_images_id_seq" TO "service_role";



GRANT ALL ON TABLE "public"."products" TO "anon";
GRANT ALL ON TABLE "public"."products" TO "authenticated";
GRANT ALL ON TABLE "public"."products" TO "service_role";



GRANT ALL ON SEQUENCE "public"."products_id_seq" TO "anon";
GRANT ALL ON SEQUENCE "public"."products_id_seq" TO "authenticated";
GRANT ALL ON SEQUENCE "public"."products_id_seq" TO "service_role";



GRANT ALL ON TABLE "public"."profiles" TO "anon";
GRANT ALL ON TABLE "public"."profiles" TO "authenticated";
GRANT ALL ON TABLE "public"."profiles" TO "service_role";



GRANT ALL ON TABLE "public"."quality_certifications" TO "anon";
GRANT ALL ON TABLE "public"."quality_certifications" TO "authenticated";
GRANT ALL ON TABLE "public"."quality_certifications" TO "service_role";



GRANT ALL ON SEQUENCE "public"."quality_certifications_id_seq" TO "anon";
GRANT ALL ON SEQUENCE "public"."quality_certifications_id_seq" TO "authenticated";
GRANT ALL ON SEQUENCE "public"."quality_certifications_id_seq" TO "service_role";



GRANT ALL ON TABLE "public"."reviews" TO "anon";
GRANT ALL ON TABLE "public"."reviews" TO "authenticated";
GRANT ALL ON TABLE "public"."reviews" TO "service_role";



GRANT ALL ON SEQUENCE "public"."reviews_id_seq" TO "anon";
GRANT ALL ON SEQUENCE "public"."reviews_id_seq" TO "authenticated";
GRANT ALL ON SEQUENCE "public"."reviews_id_seq" TO "service_role";



GRANT ALL ON TABLE "public"."settings" TO "anon";
GRANT ALL ON TABLE "public"."settings" TO "authenticated";
GRANT ALL ON TABLE "public"."settings" TO "service_role";



GRANT ALL ON TABLE "public"."subscription_items" TO "anon";
GRANT ALL ON TABLE "public"."subscription_items" TO "authenticated";
GRANT ALL ON TABLE "public"."subscription_items" TO "service_role";



GRANT ALL ON SEQUENCE "public"."subscription_items_id_seq" TO "anon";
GRANT ALL ON SEQUENCE "public"."subscription_items_id_seq" TO "authenticated";
GRANT ALL ON SEQUENCE "public"."subscription_items_id_seq" TO "service_role";



GRANT ALL ON TABLE "public"."subscriptions" TO "anon";
GRANT ALL ON TABLE "public"."subscriptions" TO "authenticated";
GRANT ALL ON TABLE "public"."subscriptions" TO "service_role";



GRANT ALL ON SEQUENCE "public"."subscriptions_id_seq" TO "anon";
GRANT ALL ON SEQUENCE "public"."subscriptions_id_seq" TO "authenticated";
GRANT ALL ON SEQUENCE "public"."subscriptions_id_seq" TO "service_role";









ALTER DEFAULT PRIVILEGES FOR ROLE "postgres" IN SCHEMA "public" GRANT ALL ON SEQUENCES TO "postgres";
ALTER DEFAULT PRIVILEGES FOR ROLE "postgres" IN SCHEMA "public" GRANT ALL ON SEQUENCES TO "anon";
ALTER DEFAULT PRIVILEGES FOR ROLE "postgres" IN SCHEMA "public" GRANT ALL ON SEQUENCES TO "authenticated";
ALTER DEFAULT PRIVILEGES FOR ROLE "postgres" IN SCHEMA "public" GRANT ALL ON SEQUENCES TO "service_role";






ALTER DEFAULT PRIVILEGES FOR ROLE "postgres" IN SCHEMA "public" GRANT ALL ON FUNCTIONS TO "postgres";
ALTER DEFAULT PRIVILEGES FOR ROLE "postgres" IN SCHEMA "public" GRANT ALL ON FUNCTIONS TO "anon";
ALTER DEFAULT PRIVILEGES FOR ROLE "postgres" IN SCHEMA "public" GRANT ALL ON FUNCTIONS TO "authenticated";
ALTER DEFAULT PRIVILEGES FOR ROLE "postgres" IN SCHEMA "public" GRANT ALL ON FUNCTIONS TO "service_role";






ALTER DEFAULT PRIVILEGES FOR ROLE "postgres" IN SCHEMA "public" GRANT ALL ON TABLES TO "postgres";
ALTER DEFAULT PRIVILEGES FOR ROLE "postgres" IN SCHEMA "public" GRANT ALL ON TABLES TO "anon";
ALTER DEFAULT PRIVILEGES FOR ROLE "postgres" IN SCHEMA "public" GRANT ALL ON TABLES TO "authenticated";
ALTER DEFAULT PRIVILEGES FOR ROLE "postgres" IN SCHEMA "public" GRANT ALL ON TABLES TO "service_role";































