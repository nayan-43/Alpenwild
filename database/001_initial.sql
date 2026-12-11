--
-- PostgreSQL database dump
--

-- Dumped from database version 18.6
-- Dumped by pg_dump version 18.6

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: public; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA IF NOT EXISTS public;


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: alpenwild_activity_tbl; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.alpenwild_activity_tbl (
    activity_id integer NOT NULL,
    activity_name character varying(255),
    activity_status character varying(8)
);


--
-- Name: alpenwild_activity_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.alpenwild_activity_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: alpenwild_activity_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.alpenwild_activity_id_seq OWNED BY public.alpenwild_activity_tbl.activity_id;


--
-- Name: alpenwild_administrator_tbl; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.alpenwild_administrator_tbl (
    administrator_id integer NOT NULL,
    administrator_username character varying(255),
    administrator_password character varying(255),
    administrator_name character varying(255)
);


--
-- Name: alpenwild_attribute_type_tbl; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.alpenwild_attribute_type_tbl (
    attribute_type_id integer NOT NULL,
    attribute_type_name character varying(255),
    attribute_type_status character varying(8)
);


--
-- Name: alpenwild_attribute_type_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.alpenwild_attribute_type_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: alpenwild_attribute_type_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.alpenwild_attribute_type_id_seq OWNED BY public.alpenwild_attribute_type_tbl.attribute_type_id;


--
-- Name: alpenwild_attribute_value_tbl; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.alpenwild_attribute_value_tbl (
    attribute_value_id integer NOT NULL,
    attribute_type_id integer NOT NULL,
    attribute_value character varying(11),
    attribute_value_order integer NOT NULL,
    attribute_value_status character varying(8)
);


--
-- Name: alpenwild_attribute_value_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.alpenwild_attribute_value_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: alpenwild_attribute_value_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.alpenwild_attribute_value_id_seq OWNED BY public.alpenwild_attribute_value_tbl.attribute_value_id;


--
-- Name: alpenwild_banner_tbl; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.alpenwild_banner_tbl (
    banner_id integer NOT NULL,
    banner_title character varying(255),
    banner_sub_heading character varying(255),
    banner_tooltip_text character varying(255),
    banner_link character varying(255),
    banner_image character varying(255),
    banner_alt character varying(255),
    button_label text,
    button_link character varying(150),
    banner_order integer NOT NULL,
    banner_status character varying(8)
);


--
-- Name: alpenwild_banner_tbl_banner_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.alpenwild_banner_tbl_banner_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: alpenwild_banner_tbl_banner_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.alpenwild_banner_tbl_banner_id_seq OWNED BY public.alpenwild_banner_tbl.banner_id;


--
-- Name: alpenwild_category_box_image_tbl; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.alpenwild_category_box_image_tbl (
    category_box_image_id integer NOT NULL,
    category_id integer NOT NULL,
    category_box_image character varying(255),
    category_box_image_title character varying(255),
    category_box_image_link character varying(255)
);


--
-- Name: alpenwild_category_box_image_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.alpenwild_category_box_image_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: alpenwild_category_box_image_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.alpenwild_category_box_image_id_seq OWNED BY public.alpenwild_category_box_image_tbl.category_box_image_id;


--
-- Name: alpenwild_category_tbl; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.alpenwild_category_tbl (
    category_id integer NOT NULL,
    category_parent_id integer NOT NULL,
    category_name character varying(255),
    category_slug character varying(255),
    category_menu_name character varying(255),
    category_meta_title character varying(255),
    category_meta_keywords text,
    category_meta_descriptions text,
    category_description text,
    category_banner character varying(255),
    category_banner_title character varying(255),
    category_banner_sub_title character varying(255),
    category_tooltip_text character varying(255),
    category_listing_image character varying(255),
    category_order integer NOT NULL,
    category_status character varying(8)
);


--
-- Name: alpenwild_category_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.alpenwild_category_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: alpenwild_category_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.alpenwild_category_id_seq OWNED BY public.alpenwild_category_tbl.category_id;


--
-- Name: alpenwild_contest_emails; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.alpenwild_contest_emails (
    id integer NOT NULL,
    contest_submissions_user character varying(1500),
    contest_submissions_admin character varying(1500),
    contest_approval_user character varying(1500),
    contest_approval_admin character varying(1500),
    contest_disapproval_user character varying(1500),
    contest_disapproval_admin character varying(1500),
    contest_winner_user character varying(1500),
    contest_winner_admin character varying(1500)
);


--
-- Name: alpenwild_contest_tbl; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.alpenwild_contest_tbl (
    id integer NOT NULL,
    display_in_home character varying(3),
    contest_title character varying(255),
    contest_start_date timestamp without time zone,
    contest_end_date timestamp without time zone,
    contest_image_min_width integer NOT NULL,
    contest_image_max_width integer NOT NULL,
    contest_image_min_height integer NOT NULL,
    contest_image_max_height integer NOT NULL,
    contest_image_min_size integer NOT NULL,
    contest_image_max_size integer NOT NULL,
    contest_status character varying(8),
    created_at timestamp without time zone,
    updated_at timestamp without time zone
);


--
-- Name: alpenwild_contest_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.alpenwild_contest_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: alpenwild_contest_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.alpenwild_contest_id_seq OWNED BY public.alpenwild_contest_tbl.id;


--
-- Name: alpenwild_contest_submission; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.alpenwild_contest_submission (
    submission_id integer NOT NULL,
    user_id integer NOT NULL,
    contest_id integer NOT NULL,
    submission_image character varying(255),
    submission_image_title character varying(255),
    submission_image_description character varying(255),
    submission_winner character varying(3),
    submission_image_likes integer NOT NULL,
    submission_status character varying(11),
    created_at timestamp without time zone,
    updated_at timestamp without time zone
);


--
-- Name: alpenwild_contest_users; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.alpenwild_contest_users (
    user_id integer NOT NULL,
    contest_id integer NOT NULL,
    user_name character varying(255),
    user_email character varying(50),
    user_phone character varying(15),
    user_address character varying(255),
    user_city character varying(255),
    user_state character varying(255),
    user_zip character varying(10),
    user_status character varying(8),
    created_at timestamp without time zone,
    updated_at timestamp without time zone
);


--
-- Name: alpenwild_discount_tbl; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.alpenwild_discount_tbl (
    discount_id integer NOT NULL,
    discount_name character varying(255),
    discount_code character varying(255),
    discount_start_date date,
    discount_end_date date,
    discount_type character varying(10),
    discount_value integer NOT NULL,
    discount_status character varying(8)
);


--
-- Name: alpenwild_discount_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.alpenwild_discount_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: alpenwild_discount_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.alpenwild_discount_id_seq OWNED BY public.alpenwild_discount_tbl.discount_id;


--
-- Name: alpenwild_email_template_tbl; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.alpenwild_email_template_tbl (
    email_template_id integer NOT NULL,
    email_template_for character varying(255),
    email_template_subject character varying(255),
    email_template_message text
);


--
-- Name: alpenwild_faq_page_tbl; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.alpenwild_faq_page_tbl (
    id integer NOT NULL,
    question text,
    answer text,
    static_page_id character varying(50),
    faq_order integer NOT NULL
);


--
-- Name: alpenwild_faq_page_tbl_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.alpenwild_faq_page_tbl_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: alpenwild_faq_page_tbl_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.alpenwild_faq_page_tbl_id_seq OWNED BY public.alpenwild_faq_page_tbl.id;


--
-- Name: alpenwild_footer_menu_tbl; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.alpenwild_footer_menu_tbl (
    footer_menu_id integer NOT NULL,
    footer_menu_title character varying(255),
    footer_menu_under character varying(255),
    footer_menu_link character varying(255),
    footer_menu_link_target character varying(255),
    footer_menu_order integer NOT NULL,
    footer_menu_status character varying(8)
);


--
-- Name: alpenwild_footer_menu_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.alpenwild_footer_menu_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: alpenwild_footer_menu_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.alpenwild_footer_menu_id_seq OWNED BY public.alpenwild_footer_menu_tbl.footer_menu_id;


--
-- Name: alpenwild_invoice_tbl; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.alpenwild_invoice_tbl (
    invoice_id integer NOT NULL,
    first_name character varying(255),
    last_name character varying(255),
    user_email_address character varying(255),
    street_address character varying(255),
    street_address1 character varying(255),
    postal_code character varying(255),
    city character varying(255),
    country character varying(255),
    state character varying(255),
    day_phone character varying(255),
    product_name text,
    product_price text,
    deposit_amount double precision NOT NULL,
    party_number text,
    due_date date,
    invoice_date date,
    due_amount double precision NOT NULL,
    created_at timestamp without time zone
);


--
-- Name: alpenwild_invoice_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.alpenwild_invoice_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: alpenwild_invoice_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.alpenwild_invoice_id_seq OWNED BY public.alpenwild_invoice_tbl.invoice_id;


--
-- Name: alpenwild_location_tbl; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.alpenwild_location_tbl (
    location_id integer NOT NULL,
    location_name character varying(255),
    location_status character varying(8)
);


--
-- Name: alpenwild_location_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.alpenwild_location_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: alpenwild_location_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.alpenwild_location_id_seq OWNED BY public.alpenwild_location_tbl.location_id;


--
-- Name: alpenwild_mailing_list_tbl; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.alpenwild_mailing_list_tbl (
    mailing_list_id integer NOT NULL,
    first_name character varying(255),
    last_name character varying(255),
    email_address character varying(255),
    newsletter_signup_option character varying(255),
    user_type character varying(255),
    source_of_inquiry character varying(255),
    date_of_inquiry date
);


--
-- Name: alpenwild_mailing_list_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.alpenwild_mailing_list_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: alpenwild_mailing_list_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.alpenwild_mailing_list_id_seq OWNED BY public.alpenwild_mailing_list_tbl.mailing_list_id;


--
-- Name: alpenwild_makepayment_tbl; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.alpenwild_makepayment_tbl (
    pid integer NOT NULL,
    name_on_card character varying(255),
    bill_address text,
    city character varying(155),
    state character varying(155),
    zip_code character varying(25),
    amount integer NOT NULL,
    credit_card_number character varying(55),
    card_expire_mnth character varying(155),
    card_expire_year character varying(55),
    card_cvv_no integer NOT NULL,
    email_address character varying(155),
    status character varying(25)
);


--
-- Name: alpenwild_offers_promotions_tbl; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.alpenwild_offers_promotions_tbl (
    offers_promotions_id integer NOT NULL,
    offers_promotions_title character varying(255),
    offers_promotions_text text,
    offers_promotions_link character varying(255),
    offers_promotions_image character varying(255),
    offers_promotions_image_alt character varying(255),
    offers_promotions_order integer CONSTRAINT alpenwild_offers_promotions_tb_offers_promotions_order_not_null NOT NULL,
    offers_promotions_status character varying(8)
);


--
-- Name: alpenwild_offers_promotions_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.alpenwild_offers_promotions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: alpenwild_offers_promotions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.alpenwild_offers_promotions_id_seq OWNED BY public.alpenwild_offers_promotions_tbl.offers_promotions_id;


--
-- Name: alpenwild_order_attribute_details_tbl; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.alpenwild_order_attribute_details_tbl (
    order_attribute_details_id integer CONSTRAINT alpenwild_order_attribute_d_order_attribute_details_id_not_null NOT NULL,
    order_id integer NOT NULL,
    product_id integer NOT NULL,
    product_attribute_id text,
    product_attribute_type_id integer CONSTRAINT alpenwild_order_attribute_de_product_attribute_type_id_not_null NOT NULL,
    product_attribute_value_id integer CONSTRAINT alpenwild_order_attribute_d_product_attribute_value_id_not_null NOT NULL
);


--
-- Name: alpenwild_order_attribute_details_tbl_order_attribute_details_i; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.alpenwild_order_attribute_details_tbl_order_attribute_details_i
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: alpenwild_order_attribute_details_tbl_order_attribute_details_i; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.alpenwild_order_attribute_details_tbl_order_attribute_details_i OWNED BY public.alpenwild_order_attribute_details_tbl.order_attribute_details_id;


--
-- Name: alpenwild_order_details_tbl; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.alpenwild_order_details_tbl (
    order_details_id integer NOT NULL,
    order_id integer NOT NULL,
    product_id integer NOT NULL,
    product_attribute_id text NOT NULL,
    product_quantity integer NOT NULL,
    product_price double precision NOT NULL,
    product_total_price double precision NOT NULL
);


--
-- Name: alpenwild_order_details_tbl_order_details_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.alpenwild_order_details_tbl_order_details_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: alpenwild_order_details_tbl_order_details_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.alpenwild_order_details_tbl_order_details_id_seq OWNED BY public.alpenwild_order_details_tbl.order_details_id;


--
-- Name: alpenwild_order_tbl; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.alpenwild_order_tbl (
    order_id integer NOT NULL,
    user_id integer NOT NULL,
    order_total_price double precision NOT NULL,
    order_discount_price double precision NOT NULL,
    order_shipping_price double precision NOT NULL,
    order_date date,
    order_status character varying(17) DEFAULT 'Paid'::character varying NOT NULL
);


--
-- Name: alpenwild_order_tbl_order_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.alpenwild_order_tbl_order_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: alpenwild_order_tbl_order_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.alpenwild_order_tbl_order_id_seq OWNED BY public.alpenwild_order_tbl.order_id;


--
-- Name: alpenwild_product_additional_image_tbl; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.alpenwild_product_additional_image_tbl (
    product_additional_image_id integer CONSTRAINT alpenwild_product_additiona_product_additional_image_i_not_null NOT NULL,
    product_id integer NOT NULL,
    additional_image character varying(255)
);


--
-- Name: alpenwild_product_additional_image_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.alpenwild_product_additional_image_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: alpenwild_product_additional_image_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.alpenwild_product_additional_image_id_seq OWNED BY public.alpenwild_product_additional_image_tbl.product_additional_image_id;


--
-- Name: alpenwild_product_attribute_tbl; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.alpenwild_product_attribute_tbl (
    product_attribute_id integer NOT NULL,
    product_id integer NOT NULL,
    attribute_type_id integer NOT NULL,
    attribute_value_id integer NOT NULL,
    product_attribute_price double precision CONSTRAINT alpenwild_product_attribute_tb_product_attribute_price_not_null NOT NULL,
    product_attribute_quantity integer CONSTRAINT alpenwild_product_attribute_product_attribute_quantity_not_null NOT NULL,
    product_attribute_status character varying(8)
);


--
-- Name: alpenwild_product_attribute_value_tbl; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.alpenwild_product_attribute_value_tbl (
    product_attribute_value_id integer CONSTRAINT alpenwild_product_attribute_product_attribute_value_id_not_null NOT NULL,
    product_id integer NOT NULL,
    attribute_type_id integer CONSTRAINT alpenwild_product_attribute_value_tb_attribute_type_id_not_null NOT NULL,
    attribute_value_id integer CONSTRAINT alpenwild_product_attribute_value_t_attribute_value_id_not_null NOT NULL,
    product_attribute_value_status character varying(20) DEFAULT 'Active'::character varying CONSTRAINT alpenwild_product_attribute_product_attribute_value_st_not_null NOT NULL
);


--
-- Name: alpenwild_product_attribute_value_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.alpenwild_product_attribute_value_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: alpenwild_product_attribute_value_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.alpenwild_product_attribute_value_id_seq OWNED BY public.alpenwild_product_attribute_value_tbl.product_attribute_value_id;


--
-- Name: alpenwild_product_box_image_tbl; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.alpenwild_product_box_image_tbl (
    product_box_image_id integer NOT NULL,
    product_id integer NOT NULL,
    product_box_image character varying(255),
    product_box_image_image_alt character varying(255),
    product_box_image_title character varying(255),
    product_box_image_link character varying(255)
);


--
-- Name: alpenwild_product_box_image_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.alpenwild_product_box_image_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: alpenwild_product_box_image_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.alpenwild_product_box_image_id_seq OWNED BY public.alpenwild_product_box_image_tbl.product_box_image_id;


--
-- Name: alpenwild_product_tbl; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.alpenwild_product_tbl (
    product_id integer NOT NULL,
    product_name character varying(255),
    product_slug character varying(255),
    category_id integer NOT NULL,
    product_menu_name character varying(255),
    product_meta_title character varying(255),
    product_meta_descriptions text,
    product_meta_keywords text,
    product_short_descriptions text,
    product_description text,
    product_price double precision NOT NULL,
    product_banner_title character varying(255),
    product_banner_sub_title character varying(255),
    product_tooltip_text character varying(255),
    product_banner character varying(255),
    product_banner_alt character varying(255),
    product_listing_image_alt character varying(255),
    product_listing_image character varying(255),
    product_order integer NOT NULL,
    product_creation_date date,
    product_status character varying(8)
);


--
-- Name: alpenwild_product_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.alpenwild_product_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: alpenwild_product_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.alpenwild_product_id_seq OWNED BY public.alpenwild_product_tbl.product_id;


--
-- Name: alpenwild_public_trip_payment_request_tbl; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.alpenwild_public_trip_payment_request_tbl (
    request_id uuid NOT NULL,
    booking_id bigint NOT NULL,
    request_fingerprint text CONSTRAINT alpenwild_public_trip_payment_requ_request_fingerprint_not_null NOT NULL,
    status text NOT NULL,
    payment_id bigint,
    transaction_id text,
    response_message text,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT alpenwild_public_trip_payment_request_tbl_status_check CHECK ((status = ANY (ARRAY['processing'::text, 'paid'::text, 'declined'::text])))
);


--
-- Name: alpenwild_redirection_tbl; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.alpenwild_redirection_tbl (
    redirection_id integer NOT NULL,
    old_redirection_url character varying(255),
    new_redirection_url character varying(255)
);


--
-- Name: alpenwild_redirection_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.alpenwild_redirection_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: alpenwild_redirection_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.alpenwild_redirection_id_seq OWNED BY public.alpenwild_redirection_tbl.redirection_id;


--
-- Name: alpenwild_site_configuration_tbl; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.alpenwild_site_configuration_tbl (
    site_configuration_id integer NOT NULL,
    site_configuration_name character varying(255),
    site_configuration_value text
);


--
-- Name: alpenwild_special_feature_tbl; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.alpenwild_special_feature_tbl (
    special_feature_id integer NOT NULL,
    special_feature_title character varying(255),
    special_feature_text text,
    special_feature_link character varying(255),
    special_feature_image character varying(255),
    special_feature_image_alt character varying(255),
    special_feature_order integer NOT NULL,
    special_feature_status character varying(8)
);


--
-- Name: alpenwild_special_feature_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.alpenwild_special_feature_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: alpenwild_special_feature_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.alpenwild_special_feature_id_seq OWNED BY public.alpenwild_special_feature_tbl.special_feature_id;


--
-- Name: alpenwild_static_page_box_image_tbl; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.alpenwild_static_page_box_image_tbl (
    static_page_box_image_id integer CONSTRAINT alpenwild_static_page_box_ima_static_page_box_image_id_not_null NOT NULL,
    static_page_id integer NOT NULL,
    static_page_box_image character varying(255),
    static_page_box_image_alt character varying(255),
    static_page_box_image_title character varying(255),
    static_page_box_image_link character varying(255),
    static_page_box_image_order integer CONSTRAINT alpenwild_static_page_box_i_static_page_box_image_orde_not_null NOT NULL
);


--
-- Name: alpenwild_static_page_box_image_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.alpenwild_static_page_box_image_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: alpenwild_static_page_box_image_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.alpenwild_static_page_box_image_id_seq OWNED BY public.alpenwild_static_page_box_image_tbl.static_page_box_image_id;


--
-- Name: alpenwild_static_page_description_tbl; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.alpenwild_static_page_description_tbl (
    description_id integer NOT NULL,
    description_image character varying(255),
    image_ratio character varying(155),
    image_proportion character varying(6),
    image_width integer NOT NULL,
    image_height integer NOT NULL,
    description_image_align character varying(6),
    description_image_caption character varying(255),
    description_image_alt character varying(255),
    text_wrap character varying(3),
    new_description_text text,
    new_description_order integer CONSTRAINT alpenwild_static_page_descriptio_new_description_order_not_null NOT NULL,
    static_page_id integer NOT NULL
);


--
-- Name: alpenwild_static_page_description_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.alpenwild_static_page_description_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: alpenwild_static_page_description_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.alpenwild_static_page_description_id_seq OWNED BY public.alpenwild_static_page_description_tbl.description_id;


--
-- Name: alpenwild_static_page_tbl; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.alpenwild_static_page_tbl (
    static_page_id bigint NOT NULL,
    static_page_display_as_page character varying(255),
    static_page_social_sharing_display character varying(3),
    static_page_description text,
    static_page_description_type character varying(15),
    static_page_name text,
    static_page_status character varying(8),
    static_page_slug character varying(200),
    static_page_menu_name character varying(255),
    static_page_menu_assign character varying(255),
    static_page_meta_title character varying(255),
    static_page_meta_keywords text,
    static_page_meta_descriptions text,
    static_page_parent_id bigint NOT NULL,
    static_page_banner character varying(255),
    static_page_banner_title character varying(255),
    static_page_banner_sub_title character varying(255),
    static_page_tooltip_text character varying(255),
    static_page_order integer NOT NULL
);


--
-- Name: alpenwild_static_page_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.alpenwild_static_page_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: alpenwild_static_page_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.alpenwild_static_page_id_seq OWNED BY public.alpenwild_static_page_tbl.static_page_id;


--
-- Name: alpenwild_testimonial_tbl; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.alpenwild_testimonial_tbl (
    testimonial_id integer NOT NULL,
    trips_id integer NOT NULL,
    testimonial_client_details character varying(255),
    testimonial_content text,
    testimonial_order integer NOT NULL,
    testimonial_status character varying(8)
);


--
-- Name: alpenwild_testimonial_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.alpenwild_testimonial_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: alpenwild_testimonial_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.alpenwild_testimonial_id_seq OWNED BY public.alpenwild_testimonial_tbl.testimonial_id;


--
-- Name: alpenwild_trip_leader_description_tbl; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.alpenwild_trip_leader_description_tbl (
    description_id integer NOT NULL,
    description_image character varying(255),
    image_ratio character varying(155),
    image_proportion character varying(6),
    image_width integer NOT NULL,
    image_height integer NOT NULL,
    description_image_align character varying(6),
    description_image_caption character varying(255),
    description_image_alt character varying(255),
    text_wrap character varying(3),
    new_description_text text,
    new_description_order integer CONSTRAINT alpenwild_trip_leader_descriptio_new_description_order_not_null NOT NULL,
    trip_leader_id integer NOT NULL
);


--
-- Name: alpenwild_trip_leader_description_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.alpenwild_trip_leader_description_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: alpenwild_trip_leader_description_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.alpenwild_trip_leader_description_id_seq OWNED BY public.alpenwild_trip_leader_description_tbl.description_id;


--
-- Name: alpenwild_trip_leader_tbl; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.alpenwild_trip_leader_tbl (
    trip_leader_id integer NOT NULL,
    trip_leader_name character varying(255),
    trip_leader_guide_name character varying(255),
    trip_leader_slug character varying(255),
    trip_leader_meta_title character varying(11),
    trip_leader_meta_description character varying(255),
    trip_leader_meta_keywords character varying(255),
    trip_leader_short_descriptions text,
    trip_leader_description text,
    trip_leader_listing_image character varying(255),
    trip_leader_type character varying(12),
    trip_leader_alps_hiking_author integer CONSTRAINT alpenwild_trip_leader_tbl_trip_leader_alps_hiking_auth_not_null NOT NULL,
    trip_leader_switzerlandtravel_author integer CONSTRAINT alpenwild_trip_leader_tbl_trip_leader_switzerlandtrave_not_null NOT NULL,
    trip_leader_myswisskitchennew_author integer CONSTRAINT alpenwild_trip_leader_tbl_trip_leader_myswisskitchenne_not_null NOT NULL,
    trip_leader_order integer NOT NULL,
    trip_leader_status character varying(8),
    trip_leader_created_at date
);


--
-- Name: alpenwild_trip_leader_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.alpenwild_trip_leader_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: alpenwild_trip_leader_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.alpenwild_trip_leader_id_seq OWNED BY public.alpenwild_trip_leader_tbl.trip_leader_id;


--
-- Name: alpenwild_trip_posts_tbl; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.alpenwild_trip_posts_tbl (
    id integer NOT NULL,
    trips_id integer NOT NULL,
    post_name character varying(512),
    post_url character varying(512),
    post_image character varying(512)
);


--
-- Name: alpenwild_trip_type_box_image_tbl; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.alpenwild_trip_type_box_image_tbl (
    trip_type_box_image_id integer CONSTRAINT alpenwild_trip_type_box_image_t_trip_type_box_image_id_not_null NOT NULL,
    trip_type_id integer NOT NULL,
    trip_type_box_image character varying(255),
    trip_type_box_image_alt character varying(255),
    trip_type_box_image_title character varying(255),
    trip_type_box_image_link character varying(255)
);


--
-- Name: alpenwild_trip_type_box_image_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.alpenwild_trip_type_box_image_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: alpenwild_trip_type_box_image_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.alpenwild_trip_type_box_image_id_seq OWNED BY public.alpenwild_trip_type_box_image_tbl.trip_type_box_image_id;


--
-- Name: alpenwild_trip_type_box_image_tbl_trip_type_box_image_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.alpenwild_trip_type_box_image_tbl ALTER COLUMN trip_type_box_image_id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.alpenwild_trip_type_box_image_tbl_trip_type_box_image_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: alpenwild_trip_type_tbl; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.alpenwild_trip_type_tbl (
    trip_type_id integer NOT NULL,
    trip_type_name character varying(255),
    trip_type_slug character varying(255),
    trip_type_menu_name character varying(255),
    trip_type_display_under character varying(3),
    trip_type_meta_title character varying(255),
    trip_type_meta_descriptions text,
    trip_type_meta_keywords text,
    trip_type_short_description text,
    trip_type_description text,
    trip_type_banner character varying(255),
    trip_type_tooltip_text character varying(255),
    trip_type_listing_image character varying(255),
    trip_type_banner_alt character varying(255),
    trip_type_listing_image_alt character varying(255),
    trip_type_order integer NOT NULL,
    trip_type_status character varying(8)
);


--
-- Name: alpenwild_trip_type_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.alpenwild_trip_type_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: alpenwild_trip_type_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.alpenwild_trip_type_id_seq OWNED BY public.alpenwild_trip_type_tbl.trip_type_id;


--
-- Name: alpenwild_trips_activity_tbl; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.alpenwild_trips_activity_tbl (
    trips_acitivity_id integer NOT NULL,
    trips_id integer NOT NULL,
    activity_id integer NOT NULL
);


--
-- Name: alpenwild_trips_additional_booking_user_tbl; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.alpenwild_trips_additional_booking_user_tbl (
    trips_additional_booking_user_id integer CONSTRAINT alpenwild_trips_additional__trips_additional_booking_u_not_null NOT NULL,
    trips_user_id integer DEFAULT 0 CONSTRAINT alpenwild_trips_additional_booking_user__trips_user_id_not_null NOT NULL,
    trips_booking_id integer CONSTRAINT alpenwild_trips_additional_booking_us_trips_booking_id_not_null NOT NULL,
    first_name character varying(250),
    last_name character varying(250),
    preferred_name character varying(250),
    day_phone character varying(250),
    mobile_phone character varying(250),
    email_address character varying(250),
    date_of_birth character varying(250),
    gender character varying(250)
);


--
-- Name: alpenwild_trips_additional_booking_user_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.alpenwild_trips_additional_booking_user_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: alpenwild_trips_additional_booking_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.alpenwild_trips_additional_booking_user_id_seq OWNED BY public.alpenwild_trips_additional_booking_user_tbl.trips_additional_booking_user_id;


--
-- Name: alpenwild_trips_additional_price_tbl; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.alpenwild_trips_additional_price_tbl (
    trips_additional_price_id bigint CONSTRAINT alpenwild_trips_additional_p_trips_additional_price_id_not_null NOT NULL,
    trips_booking_id bigint NOT NULL,
    description text,
    price numeric(10,2),
    quantity integer DEFAULT 1 NOT NULL,
    sign character varying(1) DEFAULT '+'::character varying NOT NULL
);


--
-- Name: alpenwild_trips_additional_price_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.alpenwild_trips_additional_price_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: alpenwild_trips_additional_price_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.alpenwild_trips_additional_price_id_seq OWNED BY public.alpenwild_trips_additional_price_tbl.trips_additional_price_id;


--
-- Name: alpenwild_trips_booking_tbl; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.alpenwild_trips_booking_tbl (
    trips_booking_id integer NOT NULL,
    trips_id integer NOT NULL,
    user_id integer NOT NULL,
    user_first_name character varying(255),
    user_last_name character varying(255),
    user_preferred_name character varying(255),
    user_street_address character varying(255),
    user_street_address1 character varying(255),
    user_city character varying(255),
    user_state character varying(255),
    user_postal_code character varying(255),
    user_country character varying(255),
    user_day_phone character varying(255),
    user_mobile_phone character varying(255),
    user_date_of_birth date,
    user_gender character varying(255),
    user_shipping_email_address character varying(255),
    user_shipping_first_name character varying(255),
    user_shipping_last_name character varying(255),
    user_shipping_street_address character varying(255),
    user_shipping_street_address1 character varying(255),
    user_shipping_city character varying(255),
    user_shipping_state character varying(255),
    user_shipping_country character varying(255),
    user_shipping_postal_code character varying(255),
    additional_user_id integer NOT NULL,
    trips_date_id integer NOT NULL,
    billing_address_id integer NOT NULL,
    party_number character varying(250),
    rooming_preference character varying(250),
    bed_preference character varying(250),
    physical_medical_conditions text,
    dietary_restrictions text,
    special_dietary_requirements text,
    hear_about_us character varying(250),
    special_comments text,
    admin_notes text,
    flight_arrival_details text,
    flight_departure_details text,
    trips_booking_date date,
    booking_start_date date,
    booking_end_date date,
    payment_due_date date,
    trip_total_payment integer NOT NULL,
    trip_additional_payment integer NOT NULL,
    trip_payment_due numeric(10,2),
    trips_booking_status character varying(8) DEFAULT 'Active'::character varying NOT NULL
);


--
-- Name: alpenwild_trips_booking_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.alpenwild_trips_booking_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: alpenwild_trips_booking_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.alpenwild_trips_booking_id_seq OWNED BY public.alpenwild_trips_booking_tbl.trips_booking_id;


--
-- Name: alpenwild_trips_booking_tbl_new; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.alpenwild_trips_booking_tbl_new (
    trips_booking_id integer NOT NULL,
    trips_id integer NOT NULL,
    user_id integer NOT NULL,
    additional_user_id integer NOT NULL,
    trips_date_id integer NOT NULL,
    billing_address_id integer NOT NULL,
    party_number character varying(250),
    rooming_preference character varying(250),
    bed_preference character varying(250),
    physical_medical_conditions text,
    special_dietary_requirements text,
    hear_about_us character varying(250),
    special_comments text,
    agent_notes text,
    flight_arrival_details text,
    flight_departure_details text,
    trips_booking_date date,
    booking_start_date date,
    booking_end_date date,
    trip_total_payment integer NOT NULL,
    trip_additional_payment integer CONSTRAINT alpenwild_trips_booking_tbl_ne_trip_additional_payment_not_null NOT NULL,
    trip_payment_due integer NOT NULL,
    trips_booking_status integer
);


--
-- Name: alpenwild_trips_box_image_tbl; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.alpenwild_trips_box_image_tbl (
    trips_box_image_id integer NOT NULL,
    trips_id integer NOT NULL,
    trips_box_image character varying(255),
    trips_box_image_alt character varying(255),
    trips_box_image_title character varying(255),
    trips_box_image_link character varying(255),
    trips_box_image_order integer NOT NULL
);


--
-- Name: alpenwild_trips_date_tbl; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.alpenwild_trips_date_tbl (
    trips_date_id integer NOT NULL,
    trips_id integer NOT NULL,
    trips_start_date date,
    trips_end_date date,
    trips_date_range integer NOT NULL,
    trips_price double precision NOT NULL,
    trips_single_price double precision NOT NULL,
    trips_date_status character varying(11)
);


--
-- Name: alpenwild_trips_date_tbl1; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.alpenwild_trips_date_tbl1 (
    trips_date_id integer NOT NULL,
    trips_id integer NOT NULL,
    trips_start_date date,
    trips_end_date date,
    trips_date_range integer,
    trips_price double precision NOT NULL,
    trips_single_price double precision NOT NULL,
    trips_date_status character varying(8)
);


--
-- Name: alpenwild_trips_gallery_tbl; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.alpenwild_trips_gallery_tbl (
    trips_gallery_id integer NOT NULL,
    trips_id integer NOT NULL,
    youtube_video_url character varying(255),
    trips_gallery_image character varying(255),
    trips_gallery_image_alt character varying(255),
    trips_gallery_order integer NOT NULL,
    display_in_static_page character varying(1),
    display_in_trip_page character varying(1),
    trips_gallery_status character varying(8)
);


--
-- Name: alpenwild_trips_gallery_tbl_trips_gallery_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.alpenwild_trips_gallery_tbl ALTER COLUMN trips_gallery_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.alpenwild_trips_gallery_tbl_trips_gallery_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: alpenwild_trips_tbl; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.alpenwild_trips_tbl (
    trips_id integer NOT NULL,
    trips_name character varying(255),
    trips_slug character varying(255),
    trips_type_id integer NOT NULL,
    location_id integer NOT NULL,
    trips_activity_level character varying(255),
    blog_post_display character varying(255),
    blog_post_category character varying(512),
    blog_post_post character varying(512),
    trip_table_id character varying(512),
    trips_menu_name character varying(255),
    trips_meta_title character varying(255),
    trips_meta_descriptions text,
    trips_meta_keywords text,
    trips_short_descriptions text,
    trips_description text,
    trip_days character varying(10),
    trip_nights character varying(10),
    trips_deposit_amount double precision NOT NULL,
    trips_deposit_amount_text character varying(255),
    trips_price double precision NOT NULL,
    trips_price_text character varying(255),
    trips_single_price double precision NOT NULL,
    trips_available_for text,
    trips_included text,
    trips_excluded text,
    trips_highlight text,
    trips_youtube_content text,
    trips_activity text,
    trips_arrival text,
    trips_departure text,
    trips_pre_post_tour_travel text,
    trips_accomodations text,
    trips_meals text,
    trips_banner_title character varying(255),
    trips_banner_sub_title character varying(255),
    trips_tooltip_text character varying(255),
    trips_banner character varying(255),
    trips_map character varying(255),
    trips_listing_image character varying(255),
    trips_banner_alt character varying(255),
    trips_listing_image_alt character varying(255),
    trips_order integer NOT NULL,
    trips_creation_date date,
    trips_status character varying(8)
);


--
-- Name: alpenwild_trips_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.alpenwild_trips_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: alpenwild_trips_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.alpenwild_trips_id_seq OWNED BY public.alpenwild_trips_tbl.trips_id;


--
-- Name: alpenwild_trips_itinerary_tbl; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.alpenwild_trips_itinerary_tbl (
    trips_itinerary_id integer NOT NULL,
    trips_id integer NOT NULL,
    trips_itinerary_title character varying(255),
    trips_itinerary_description text,
    trips_itinerary_day integer NOT NULL
);


--
-- Name: alpenwild_trips_itinerary_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.alpenwild_trips_itinerary_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: alpenwild_trips_itinerary_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.alpenwild_trips_itinerary_id_seq OWNED BY public.alpenwild_trips_itinerary_tbl.trips_itinerary_id;


--
-- Name: alpenwild_trips_payment_tbl; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.alpenwild_trips_payment_tbl (
    trips_payment_id integer NOT NULL,
    trips_booking_id integer,
    name_on_credit_card character varying(250),
    credit_card_number character varying(250),
    card_expiration_month character varying(250),
    card_expiration_year character varying(250),
    cvc_code character varying(250),
    payment_price double precision NOT NULL,
    payment_date date,
    payment_status character varying(250),
    transaction_id character varying(50),
    gateway character varying(20),
    refunded_amount double precision,
    refund_status character varying(7)
);


--
-- Name: alpenwild_trips_payment_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.alpenwild_trips_payment_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: alpenwild_trips_payment_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.alpenwild_trips_payment_id_seq OWNED BY public.alpenwild_trips_payment_tbl.trips_payment_id;


--
-- Name: alpenwild_trips_payment_refund_tbl; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.alpenwild_trips_payment_refund_tbl (
    refund_id integer NOT NULL,
    trips_payment_id integer,
    refund_transaction_id character varying(50),
    amount numeric(10,2),
    status character varying(8),
    created_at timestamp without time zone
);


--
-- Name: alpenwild_user_tbl; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.alpenwild_user_tbl (
    user_id integer NOT NULL,
    user_first_name character varying(255),
    user_last_name character varying(255),
    user_preferred_name character varying(255),
    user_street_address character varying(255),
    user_street_address1 character varying(255),
    user_city character varying(255),
    user_state character varying(255),
    user_postal_code character varying(255),
    user_country character varying(255),
    user_day_phone character varying(255),
    user_mobile_phone character varying(255),
    user_email_address character varying(255),
    user_date_of_birth date,
    user_gender character varying(255),
    user_shipping_email_address character varying(255),
    user_shipping_first_name character varying(255),
    user_shipping_last_name character varying(255),
    user_shipping_street_address character varying(255),
    user_shipping_street_address1 character varying(255),
    user_shipping_city character varying(255),
    user_shipping_state character varying(255),
    user_shipping_country character varying(255),
    user_shipping_postal_code character varying(255),
    user_creation_date date,
    user_status character varying(8)
);


--
-- Name: alpenwild_user_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.alpenwild_user_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: alpenwild_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.alpenwild_user_id_seq OWNED BY public.alpenwild_user_tbl.user_id;


--
-- Name: alpenwild_activity_tbl activity_id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_activity_tbl ALTER COLUMN activity_id SET DEFAULT nextval('public.alpenwild_activity_id_seq'::regclass);


--
-- Name: alpenwild_attribute_type_tbl attribute_type_id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_attribute_type_tbl ALTER COLUMN attribute_type_id SET DEFAULT nextval('public.alpenwild_attribute_type_id_seq'::regclass);


--
-- Name: alpenwild_attribute_value_tbl attribute_value_id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_attribute_value_tbl ALTER COLUMN attribute_value_id SET DEFAULT nextval('public.alpenwild_attribute_value_id_seq'::regclass);


--
-- Name: alpenwild_banner_tbl banner_id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_banner_tbl ALTER COLUMN banner_id SET DEFAULT nextval('public.alpenwild_banner_tbl_banner_id_seq'::regclass);


--
-- Name: alpenwild_category_box_image_tbl category_box_image_id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_category_box_image_tbl ALTER COLUMN category_box_image_id SET DEFAULT nextval('public.alpenwild_category_box_image_id_seq'::regclass);


--
-- Name: alpenwild_category_tbl category_id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_category_tbl ALTER COLUMN category_id SET DEFAULT nextval('public.alpenwild_category_id_seq'::regclass);


--
-- Name: alpenwild_contest_tbl id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_contest_tbl ALTER COLUMN id SET DEFAULT nextval('public.alpenwild_contest_id_seq'::regclass);


--
-- Name: alpenwild_discount_tbl discount_id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_discount_tbl ALTER COLUMN discount_id SET DEFAULT nextval('public.alpenwild_discount_id_seq'::regclass);


--
-- Name: alpenwild_faq_page_tbl id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_faq_page_tbl ALTER COLUMN id SET DEFAULT nextval('public.alpenwild_faq_page_tbl_id_seq'::regclass);


--
-- Name: alpenwild_footer_menu_tbl footer_menu_id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_footer_menu_tbl ALTER COLUMN footer_menu_id SET DEFAULT nextval('public.alpenwild_footer_menu_id_seq'::regclass);


--
-- Name: alpenwild_invoice_tbl invoice_id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_invoice_tbl ALTER COLUMN invoice_id SET DEFAULT nextval('public.alpenwild_invoice_id_seq'::regclass);


--
-- Name: alpenwild_location_tbl location_id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_location_tbl ALTER COLUMN location_id SET DEFAULT nextval('public.alpenwild_location_id_seq'::regclass);


--
-- Name: alpenwild_mailing_list_tbl mailing_list_id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_mailing_list_tbl ALTER COLUMN mailing_list_id SET DEFAULT nextval('public.alpenwild_mailing_list_id_seq'::regclass);


--
-- Name: alpenwild_offers_promotions_tbl offers_promotions_id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_offers_promotions_tbl ALTER COLUMN offers_promotions_id SET DEFAULT nextval('public.alpenwild_offers_promotions_id_seq'::regclass);


--
-- Name: alpenwild_order_attribute_details_tbl order_attribute_details_id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_order_attribute_details_tbl ALTER COLUMN order_attribute_details_id SET DEFAULT nextval('public.alpenwild_order_attribute_details_tbl_order_attribute_details_i'::regclass);


--
-- Name: alpenwild_order_details_tbl order_details_id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_order_details_tbl ALTER COLUMN order_details_id SET DEFAULT nextval('public.alpenwild_order_details_tbl_order_details_id_seq'::regclass);


--
-- Name: alpenwild_order_tbl order_id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_order_tbl ALTER COLUMN order_id SET DEFAULT nextval('public.alpenwild_order_tbl_order_id_seq'::regclass);


--
-- Name: alpenwild_product_additional_image_tbl product_additional_image_id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_product_additional_image_tbl ALTER COLUMN product_additional_image_id SET DEFAULT nextval('public.alpenwild_product_additional_image_id_seq'::regclass);


--
-- Name: alpenwild_product_attribute_value_tbl product_attribute_value_id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_product_attribute_value_tbl ALTER COLUMN product_attribute_value_id SET DEFAULT nextval('public.alpenwild_product_attribute_value_id_seq'::regclass);


--
-- Name: alpenwild_product_box_image_tbl product_box_image_id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_product_box_image_tbl ALTER COLUMN product_box_image_id SET DEFAULT nextval('public.alpenwild_product_box_image_id_seq'::regclass);


--
-- Name: alpenwild_product_tbl product_id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_product_tbl ALTER COLUMN product_id SET DEFAULT nextval('public.alpenwild_product_id_seq'::regclass);


--
-- Name: alpenwild_redirection_tbl redirection_id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_redirection_tbl ALTER COLUMN redirection_id SET DEFAULT nextval('public.alpenwild_redirection_id_seq'::regclass);


--
-- Name: alpenwild_special_feature_tbl special_feature_id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_special_feature_tbl ALTER COLUMN special_feature_id SET DEFAULT nextval('public.alpenwild_special_feature_id_seq'::regclass);


--
-- Name: alpenwild_static_page_box_image_tbl static_page_box_image_id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_static_page_box_image_tbl ALTER COLUMN static_page_box_image_id SET DEFAULT nextval('public.alpenwild_static_page_box_image_id_seq'::regclass);


--
-- Name: alpenwild_static_page_description_tbl description_id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_static_page_description_tbl ALTER COLUMN description_id SET DEFAULT nextval('public.alpenwild_static_page_description_id_seq'::regclass);


--
-- Name: alpenwild_static_page_tbl static_page_id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_static_page_tbl ALTER COLUMN static_page_id SET DEFAULT nextval('public.alpenwild_static_page_id_seq'::regclass);


--
-- Name: alpenwild_testimonial_tbl testimonial_id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_testimonial_tbl ALTER COLUMN testimonial_id SET DEFAULT nextval('public.alpenwild_testimonial_id_seq'::regclass);


--
-- Name: alpenwild_trip_leader_description_tbl description_id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_trip_leader_description_tbl ALTER COLUMN description_id SET DEFAULT nextval('public.alpenwild_trip_leader_description_id_seq'::regclass);


--
-- Name: alpenwild_trip_leader_tbl trip_leader_id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_trip_leader_tbl ALTER COLUMN trip_leader_id SET DEFAULT nextval('public.alpenwild_trip_leader_id_seq'::regclass);


--
-- Name: alpenwild_trip_type_tbl trip_type_id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_trip_type_tbl ALTER COLUMN trip_type_id SET DEFAULT nextval('public.alpenwild_trip_type_id_seq'::regclass);


--
-- Name: alpenwild_trips_additional_booking_user_tbl trips_additional_booking_user_id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_trips_additional_booking_user_tbl ALTER COLUMN trips_additional_booking_user_id SET DEFAULT nextval('public.alpenwild_trips_additional_booking_user_id_seq'::regclass);


--
-- Name: alpenwild_trips_additional_price_tbl trips_additional_price_id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_trips_additional_price_tbl ALTER COLUMN trips_additional_price_id SET DEFAULT nextval('public.alpenwild_trips_additional_price_id_seq'::regclass);


--
-- Name: alpenwild_trips_booking_tbl trips_booking_id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_trips_booking_tbl ALTER COLUMN trips_booking_id SET DEFAULT nextval('public.alpenwild_trips_booking_id_seq'::regclass);


--
-- Name: alpenwild_trips_itinerary_tbl trips_itinerary_id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_trips_itinerary_tbl ALTER COLUMN trips_itinerary_id SET DEFAULT nextval('public.alpenwild_trips_itinerary_id_seq'::regclass);


--
-- Name: alpenwild_trips_payment_tbl trips_payment_id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_trips_payment_tbl ALTER COLUMN trips_payment_id SET DEFAULT nextval('public.alpenwild_trips_payment_id_seq'::regclass);


--
-- Name: alpenwild_trips_tbl trips_id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_trips_tbl ALTER COLUMN trips_id SET DEFAULT nextval('public.alpenwild_trips_id_seq'::regclass);


--
-- Name: alpenwild_user_tbl user_id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_user_tbl ALTER COLUMN user_id SET DEFAULT nextval('public.alpenwild_user_id_seq'::regclass);


--
-- Name: alpenwild_activity_tbl alpenwild_activity_tbl_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_activity_tbl
    ADD CONSTRAINT alpenwild_activity_tbl_pkey PRIMARY KEY (activity_id);


--
-- Name: alpenwild_administrator_tbl alpenwild_administrator_tbl_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_administrator_tbl
    ADD CONSTRAINT alpenwild_administrator_tbl_pkey PRIMARY KEY (administrator_id);


--
-- Name: alpenwild_attribute_type_tbl alpenwild_attribute_type_tbl_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_attribute_type_tbl
    ADD CONSTRAINT alpenwild_attribute_type_tbl_pkey PRIMARY KEY (attribute_type_id);


--
-- Name: alpenwild_attribute_value_tbl alpenwild_attribute_value_tbl_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_attribute_value_tbl
    ADD CONSTRAINT alpenwild_attribute_value_tbl_pkey PRIMARY KEY (attribute_value_id);


--
-- Name: alpenwild_banner_tbl alpenwild_banner_tbl_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_banner_tbl
    ADD CONSTRAINT alpenwild_banner_tbl_pkey PRIMARY KEY (banner_id);


--
-- Name: alpenwild_category_box_image_tbl alpenwild_category_box_image_tbl_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_category_box_image_tbl
    ADD CONSTRAINT alpenwild_category_box_image_tbl_pkey PRIMARY KEY (category_box_image_id);


--
-- Name: alpenwild_category_tbl alpenwild_category_tbl_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_category_tbl
    ADD CONSTRAINT alpenwild_category_tbl_pkey PRIMARY KEY (category_id);


--
-- Name: alpenwild_contest_emails alpenwild_contest_emails_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_contest_emails
    ADD CONSTRAINT alpenwild_contest_emails_pkey PRIMARY KEY (id);


--
-- Name: alpenwild_contest_submission alpenwild_contest_submission_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_contest_submission
    ADD CONSTRAINT alpenwild_contest_submission_pkey PRIMARY KEY (submission_id);


--
-- Name: alpenwild_contest_tbl alpenwild_contest_tbl_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_contest_tbl
    ADD CONSTRAINT alpenwild_contest_tbl_pkey PRIMARY KEY (id);


--
-- Name: alpenwild_contest_users alpenwild_contest_users_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_contest_users
    ADD CONSTRAINT alpenwild_contest_users_pkey PRIMARY KEY (user_id);


--
-- Name: alpenwild_discount_tbl alpenwild_discount_tbl_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_discount_tbl
    ADD CONSTRAINT alpenwild_discount_tbl_pkey PRIMARY KEY (discount_id);


--
-- Name: alpenwild_email_template_tbl alpenwild_email_template_tbl_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_email_template_tbl
    ADD CONSTRAINT alpenwild_email_template_tbl_pkey PRIMARY KEY (email_template_id);


--
-- Name: alpenwild_faq_page_tbl alpenwild_faq_page_tbl_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_faq_page_tbl
    ADD CONSTRAINT alpenwild_faq_page_tbl_pkey PRIMARY KEY (id);


--
-- Name: alpenwild_footer_menu_tbl alpenwild_footer_menu_tbl_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_footer_menu_tbl
    ADD CONSTRAINT alpenwild_footer_menu_tbl_pkey PRIMARY KEY (footer_menu_id);


--
-- Name: alpenwild_invoice_tbl alpenwild_invoice_tbl_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_invoice_tbl
    ADD CONSTRAINT alpenwild_invoice_tbl_pkey PRIMARY KEY (invoice_id);


--
-- Name: alpenwild_location_tbl alpenwild_location_tbl_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_location_tbl
    ADD CONSTRAINT alpenwild_location_tbl_pkey PRIMARY KEY (location_id);


--
-- Name: alpenwild_mailing_list_tbl alpenwild_mailing_list_tbl_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_mailing_list_tbl
    ADD CONSTRAINT alpenwild_mailing_list_tbl_pkey PRIMARY KEY (mailing_list_id);


--
-- Name: alpenwild_makepayment_tbl alpenwild_makepayment_tbl_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_makepayment_tbl
    ADD CONSTRAINT alpenwild_makepayment_tbl_pkey PRIMARY KEY (pid);


--
-- Name: alpenwild_offers_promotions_tbl alpenwild_offers_promotions_tbl_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_offers_promotions_tbl
    ADD CONSTRAINT alpenwild_offers_promotions_tbl_pkey PRIMARY KEY (offers_promotions_id);


--
-- Name: alpenwild_order_attribute_details_tbl alpenwild_order_attribute_details_tbl_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_order_attribute_details_tbl
    ADD CONSTRAINT alpenwild_order_attribute_details_tbl_pkey PRIMARY KEY (order_attribute_details_id);


--
-- Name: alpenwild_order_details_tbl alpenwild_order_details_tbl_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_order_details_tbl
    ADD CONSTRAINT alpenwild_order_details_tbl_pkey PRIMARY KEY (order_details_id);


--
-- Name: alpenwild_order_tbl alpenwild_order_tbl_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_order_tbl
    ADD CONSTRAINT alpenwild_order_tbl_pkey PRIMARY KEY (order_id);


--
-- Name: alpenwild_product_additional_image_tbl alpenwild_product_additional_image_tbl_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_product_additional_image_tbl
    ADD CONSTRAINT alpenwild_product_additional_image_tbl_pkey PRIMARY KEY (product_additional_image_id);


--
-- Name: alpenwild_product_attribute_tbl alpenwild_product_attribute_tbl_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_product_attribute_tbl
    ADD CONSTRAINT alpenwild_product_attribute_tbl_pkey PRIMARY KEY (product_attribute_id);


--
-- Name: alpenwild_product_attribute_value_tbl alpenwild_product_attribute_value_tbl_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_product_attribute_value_tbl
    ADD CONSTRAINT alpenwild_product_attribute_value_tbl_pkey PRIMARY KEY (product_attribute_value_id);


--
-- Name: alpenwild_product_box_image_tbl alpenwild_product_box_image_tbl_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_product_box_image_tbl
    ADD CONSTRAINT alpenwild_product_box_image_tbl_pkey PRIMARY KEY (product_box_image_id);


--
-- Name: alpenwild_product_tbl alpenwild_product_tbl_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_product_tbl
    ADD CONSTRAINT alpenwild_product_tbl_pkey PRIMARY KEY (product_id);


--
-- Name: alpenwild_public_trip_payment_request_tbl alpenwild_public_trip_payment_request_tbl_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_public_trip_payment_request_tbl
    ADD CONSTRAINT alpenwild_public_trip_payment_request_tbl_pkey PRIMARY KEY (request_id);


--
-- Name: alpenwild_redirection_tbl alpenwild_redirection_tbl_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_redirection_tbl
    ADD CONSTRAINT alpenwild_redirection_tbl_pkey PRIMARY KEY (redirection_id);


--
-- Name: alpenwild_site_configuration_tbl alpenwild_site_configuration_tbl_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_site_configuration_tbl
    ADD CONSTRAINT alpenwild_site_configuration_tbl_pkey PRIMARY KEY (site_configuration_id);


--
-- Name: alpenwild_special_feature_tbl alpenwild_special_feature_tbl_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_special_feature_tbl
    ADD CONSTRAINT alpenwild_special_feature_tbl_pkey PRIMARY KEY (special_feature_id);


--
-- Name: alpenwild_static_page_box_image_tbl alpenwild_static_page_box_image_tbl_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_static_page_box_image_tbl
    ADD CONSTRAINT alpenwild_static_page_box_image_tbl_pkey PRIMARY KEY (static_page_box_image_id);


--
-- Name: alpenwild_static_page_description_tbl alpenwild_static_page_description_tbl_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_static_page_description_tbl
    ADD CONSTRAINT alpenwild_static_page_description_tbl_pkey PRIMARY KEY (description_id);


--
-- Name: alpenwild_static_page_tbl alpenwild_static_page_tbl_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_static_page_tbl
    ADD CONSTRAINT alpenwild_static_page_tbl_pkey PRIMARY KEY (static_page_id);


--
-- Name: alpenwild_testimonial_tbl alpenwild_testimonial_tbl_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_testimonial_tbl
    ADD CONSTRAINT alpenwild_testimonial_tbl_pkey PRIMARY KEY (testimonial_id);


--
-- Name: alpenwild_trip_leader_description_tbl alpenwild_trip_leader_description_tbl_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_trip_leader_description_tbl
    ADD CONSTRAINT alpenwild_trip_leader_description_tbl_pkey PRIMARY KEY (description_id);


--
-- Name: alpenwild_trip_leader_tbl alpenwild_trip_leader_tbl_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_trip_leader_tbl
    ADD CONSTRAINT alpenwild_trip_leader_tbl_pkey PRIMARY KEY (trip_leader_id);


--
-- Name: alpenwild_trip_posts_tbl alpenwild_trip_posts_tbl_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_trip_posts_tbl
    ADD CONSTRAINT alpenwild_trip_posts_tbl_pkey PRIMARY KEY (id);


--
-- Name: alpenwild_trip_type_box_image_tbl alpenwild_trip_type_box_image_tbl_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_trip_type_box_image_tbl
    ADD CONSTRAINT alpenwild_trip_type_box_image_tbl_pkey PRIMARY KEY (trip_type_box_image_id);


--
-- Name: alpenwild_trip_type_tbl alpenwild_trip_type_tbl_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_trip_type_tbl
    ADD CONSTRAINT alpenwild_trip_type_tbl_pkey PRIMARY KEY (trip_type_id);


--
-- Name: alpenwild_trips_activity_tbl alpenwild_trips_activity_tbl_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_trips_activity_tbl
    ADD CONSTRAINT alpenwild_trips_activity_tbl_pkey PRIMARY KEY (trips_acitivity_id);


--
-- Name: alpenwild_trips_additional_booking_user_tbl alpenwild_trips_additional_booking_user_tbl_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_trips_additional_booking_user_tbl
    ADD CONSTRAINT alpenwild_trips_additional_booking_user_tbl_pkey PRIMARY KEY (trips_additional_booking_user_id);


--
-- Name: alpenwild_trips_additional_price_tbl alpenwild_trips_additional_price_tbl_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_trips_additional_price_tbl
    ADD CONSTRAINT alpenwild_trips_additional_price_tbl_pkey PRIMARY KEY (trips_additional_price_id);


--
-- Name: alpenwild_trips_booking_tbl_new alpenwild_trips_booking_tbl_new_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_trips_booking_tbl_new
    ADD CONSTRAINT alpenwild_trips_booking_tbl_new_pkey PRIMARY KEY (trips_booking_id);


--
-- Name: alpenwild_trips_booking_tbl alpenwild_trips_booking_tbl_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_trips_booking_tbl
    ADD CONSTRAINT alpenwild_trips_booking_tbl_pkey PRIMARY KEY (trips_booking_id);


--
-- Name: alpenwild_trips_box_image_tbl alpenwild_trips_box_image_tbl_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_trips_box_image_tbl
    ADD CONSTRAINT alpenwild_trips_box_image_tbl_pkey PRIMARY KEY (trips_box_image_id);


--
-- Name: alpenwild_trips_date_tbl1 alpenwild_trips_date_tbl1_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_trips_date_tbl1
    ADD CONSTRAINT alpenwild_trips_date_tbl1_pkey PRIMARY KEY (trips_date_id);


--
-- Name: alpenwild_trips_date_tbl alpenwild_trips_date_tbl_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_trips_date_tbl
    ADD CONSTRAINT alpenwild_trips_date_tbl_pkey PRIMARY KEY (trips_date_id);


--
-- Name: alpenwild_trips_gallery_tbl alpenwild_trips_gallery_tbl_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_trips_gallery_tbl
    ADD CONSTRAINT alpenwild_trips_gallery_tbl_pkey PRIMARY KEY (trips_gallery_id);


--
-- Name: alpenwild_trips_itinerary_tbl alpenwild_trips_itinerary_tbl_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_trips_itinerary_tbl
    ADD CONSTRAINT alpenwild_trips_itinerary_tbl_pkey PRIMARY KEY (trips_itinerary_id);


--
-- Name: alpenwild_trips_payment_refund_tbl alpenwild_trips_payment_refund_tbl_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_trips_payment_refund_tbl
    ADD CONSTRAINT alpenwild_trips_payment_refund_tbl_pkey PRIMARY KEY (refund_id);


--
-- Name: alpenwild_trips_payment_tbl alpenwild_trips_payment_tbl_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_trips_payment_tbl
    ADD CONSTRAINT alpenwild_trips_payment_tbl_pkey PRIMARY KEY (trips_payment_id);


--
-- Name: alpenwild_user_tbl alpenwild_user_tbl_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alpenwild_user_tbl
    ADD CONSTRAINT alpenwild_user_tbl_pkey PRIMARY KEY (user_id);


--
-- Name: alpenwild_order_user_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX alpenwild_order_user_idx ON public.alpenwild_order_tbl USING btree (user_id, order_id);


--
-- Name: alpenwild_testimonial_order_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX alpenwild_testimonial_order_idx ON public.alpenwild_testimonial_tbl USING btree (testimonial_order, testimonial_id);


--
-- Name: alpenwild_testimonial_status_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX alpenwild_testimonial_status_idx ON public.alpenwild_testimonial_tbl USING btree (testimonial_status);


--
-- Name: alpenwild_user_email_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX alpenwild_user_email_idx ON public.alpenwild_user_tbl USING btree (user_email_address);


--
-- Name: alpenwild_user_status_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX alpenwild_user_status_idx ON public.alpenwild_user_tbl USING btree (user_status);


--
-- Name: attribute_type_status_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX attribute_type_status_idx ON public.alpenwild_attribute_type_tbl USING btree (attribute_type_status);


--
-- Name: category_box_image_category_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX category_box_image_category_idx ON public.alpenwild_category_box_image_tbl USING btree (category_id, category_box_image_id);


--
-- Name: category_order_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX category_order_idx ON public.alpenwild_category_tbl USING btree (category_order, category_id);


--
-- Name: category_status_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX category_status_idx ON public.alpenwild_category_tbl USING btree (category_status);


--
-- Name: legacy_redirections_old_url_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX legacy_redirections_old_url_idx ON public.alpenwild_redirection_tbl USING btree (old_redirection_url);


--
-- Name: legacy_static_pages_parent_order_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX legacy_static_pages_parent_order_idx ON public.alpenwild_static_page_tbl USING btree (static_page_parent_id, static_page_order, static_page_id);


--
-- Name: product_attribute_value_product_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX product_attribute_value_product_idx ON public.alpenwild_product_attribute_value_tbl USING btree (product_id, product_attribute_value_id);


--
-- Name: trips_booking_trip_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX trips_booking_trip_idx ON public.alpenwild_trips_booking_tbl USING btree (trips_id, trips_booking_id DESC);


--
-- PostgreSQL database dump complete
--


