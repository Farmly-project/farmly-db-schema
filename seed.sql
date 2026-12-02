SET session_replication_role = replica;

--
-- PostgreSQL database dump
--

-- \restrict ZPdij1HZH4JWb4t7uNzzRpcobDnjZw8y6fcCzdtZVtWDcAxRaTphgwL9gPBYb2k

-- Dumped from database version 17.11
-- Dumped by pg_dump version 17.12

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
-- Data for Name: audit_log_entries; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--



--
-- Data for Name: custom_oauth_providers; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--



--
-- Data for Name: flow_state; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--



--
-- Data for Name: users; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

INSERT INTO "auth"."users" ("instance_id", "id", "aud", "role", "email", "encrypted_password", "email_confirmed_at", "invited_at", "confirmation_token", "confirmation_sent_at", "recovery_token", "recovery_sent_at", "email_change_token_new", "email_change", "email_change_sent_at", "last_sign_in_at", "raw_app_meta_data", "raw_user_meta_data", "is_super_admin", "created_at", "updated_at", "phone", "phone_confirmed_at", "phone_change", "phone_change_token", "phone_change_sent_at", "email_change_token_current", "email_change_confirm_status", "banned_until", "reauthentication_token", "reauthentication_sent_at", "is_sso_user", "deleted_at", "is_anonymous") VALUES
	('00000000-0000-0000-0000-000000000000', 'a4d63a9b-4338-45d1-9b04-6d03c73c6314', 'authenticated', 'authenticated', 'getmycombo2211@gmail.com', '$2a$10$coIuNKHYCzsvY1pf80MH4emUeo4CaqiKeUUJ5MPVitci541FJOBaW', '2026-11-12 14:59:30.175364+00', NULL, '', NULL, '', NULL, '', '', NULL, NULL, '{"provider": "email", "providers": ["email"]}', '{"email_verified": true}', NULL, '2026-11-12 14:59:30.150415+00', '2026-11-12 14:59:30.17647+00', NULL, NULL, '', '', NULL, '', 0, NULL, '', NULL, false, NULL, false),
	('00000000-0000-0000-0000-000000000000', 'c9b8aac8-ea26-4cc3-8518-105732f3c5c1', 'authenticated', 'authenticated', 'getmycombo@gmail.com', '$2a$10$XHk6mn3yW.OzMe0rF9YudekxEjf3kkyCQtaebzZ9qP4AFY5RoHgYS', '2026-11-27 10:01:27.195514+00', NULL, '', NULL, '', NULL, '', '', NULL, '2026-12-02 11:49:14.617572+00', '{"provider": "email", "providers": ["email"]}', '{"sub": "c9b8aac8-ea26-4cc3-8518-105732f3c5c1", "role": "customer", "email": "getmycombo@gmail.com", "full_name": "Bùi Thành Đạt", "email_verified": true, "phone_verified": false}', NULL, '2026-11-27 10:01:27.177573+00', '2026-12-02 11:49:14.631022+00', NULL, NULL, '', '', NULL, '', 0, NULL, '', NULL, false, NULL, false),
	('00000000-0000-0000-0000-000000000000', '11111111-1111-1111-1111-111111111101', 'authenticated', 'authenticated', 'admin1@farmly.vn', '$2a$06$rXC4tFgxOCaDoVtwQXNIme3kc5JOJl.wc56bTjNvcqlRr6zOjLWSq', '2026-11-27 09:59:37.929953+00', NULL, '', NULL, '', NULL, '', '', NULL, NULL, '{"provider": "email", "providers": ["email"]}', '{"role": "admin", "full_name": "Trần Văn Quản Trị"}', NULL, '2026-11-27 09:59:37.929953+00', '2026-11-27 18:55:17.254279+00', NULL, NULL, '', '', NULL, '', 0, NULL, '', NULL, false, NULL, false),
	('00000000-0000-0000-0000-000000000000', '11111111-1111-1111-1111-111111111102', 'authenticated', 'authenticated', 'staff1@farmly.vn', '$2a$06$7GCjm6FGcPncSLWHkX0CCOIRobPKDacqVrPe7s22W1MkuVB/xTj42', '2026-11-27 09:59:37.929953+00', NULL, '', NULL, '', NULL, '', '', NULL, NULL, '{"provider": "email", "providers": ["email"]}', '{"role": "farm_staff", "full_name": "Nguyễn Hữu Nông"}', NULL, '2026-11-27 09:59:37.929953+00', '2026-11-27 18:55:17.254279+00', NULL, NULL, '', '', NULL, '', 0, NULL, '', NULL, false, NULL, false),
	('00000000-0000-0000-0000-000000000000', '11111111-1111-1111-1111-111111111103', 'authenticated', 'authenticated', 'staff2@farmly.vn', '$2a$06$Xu6B0wmaV5tkGCT0x4LBJe3Rv3sbK0ZdHpWurkBNMTFLZLuLJLam.', '2026-11-27 09:59:37.929953+00', NULL, '', NULL, '', NULL, '', '', NULL, NULL, '{"provider": "email", "providers": ["email"]}', '{"role": "farm_staff", "full_name": "Lê Thị Vườn Xanh"}', NULL, '2026-11-27 09:59:37.929953+00', '2026-11-27 18:55:17.254279+00', NULL, NULL, '', '', NULL, '', 0, NULL, '', NULL, false, NULL, false),
	('00000000-0000-0000-0000-000000000000', 'c3891b68-21a6-4e58-b3d0-759a93f609b9', 'authenticated', 'authenticated', 'tanthuan8255@gmail.com', '$2a$10$z51ZGyemke8tgWIs/22U6OUopm9k.6KfHSSZnn9iEVXLIcDVbG32G', '2026-11-27 12:30:32.478957+00', NULL, '', NULL, '', NULL, '', '', NULL, '2026-11-27 12:30:32.494489+00', '{"provider": "email", "providers": ["email"]}', '{"sub": "c3891b68-21a6-4e58-b3d0-759a93f609b9", "role": "customer", "email": "tanthuan8255@gmail.com", "full_name": "thuan tan", "email_verified": true, "phone_verified": false}', NULL, '2026-11-27 12:30:32.40848+00', '2026-11-27 12:30:32.527918+00', NULL, NULL, '', '', NULL, '', 0, NULL, '', NULL, false, NULL, false),
	('00000000-0000-0000-0000-000000000000', '051177ae-5f90-45a1-aede-04b3981bbc7f', 'authenticated', 'authenticated', 'customer@farmly.vn', '$2a$06$.drifaY95AFwNbirYKiTzuZE.z4KwieOZEeuyK4Q.XOqU.idDPPEu', '2026-11-25 11:10:38.272186+00', NULL, '', NULL, '', NULL, '', '', NULL, '2026-11-28 00:30:59.733411+00', '{"provider": "email", "providers": ["email"]}', '{"email_verified": true}', NULL, '2026-11-25 11:10:38.267128+00', '2026-11-28 00:30:59.745225+00', NULL, NULL, '', '', NULL, '', 0, NULL, '', NULL, false, NULL, false),
	('00000000-0000-0000-0000-000000000000', '11111111-1111-1111-1111-111111111104', 'authenticated', 'authenticated', 'sales1@farmly.vn', '$2a$06$lTgkRcVmroa7AT6ScY5xmOUNoAc4XNBZsJqHqNJh3Lvp/QRZQYvuS', '2026-11-27 09:59:37.929953+00', NULL, '', NULL, '', NULL, '', '', NULL, NULL, '{"provider": "email", "providers": ["email"]}', '{"role": "sales", "full_name": "Phạm Minh Chăm Sóc"}', NULL, '2026-11-27 09:59:37.929953+00', '2026-11-27 18:55:17.254279+00', NULL, NULL, '', '', NULL, '', 0, NULL, '', NULL, false, NULL, false),
	('00000000-0000-0000-0000-000000000000', '11111111-1111-1111-1111-111111111105', 'authenticated', 'authenticated', 'sales2@farmly.vn', '$2a$06$2R8lyPPuzA6jA1gCFfHx7eT7L5PNhfD4w03ghpoXJdjLvdSseTEPW', '2026-11-27 09:59:37.929953+00', NULL, '', NULL, '', NULL, '', '', NULL, NULL, '{"provider": "email", "providers": ["email"]}', '{"role": "sales", "full_name": "Hoàng Thu Thảo"}', NULL, '2026-11-27 09:59:37.929953+00', '2026-11-27 18:55:17.254279+00', NULL, NULL, '', '', NULL, '', 0, NULL, '', NULL, false, NULL, false),
	('00000000-0000-0000-0000-000000000000', '11111111-1111-1111-1111-111111111106', 'authenticated', 'authenticated', 'khach1@farmly.vn', '$2a$06$.KgJWPSh3.D22jm4v50P1O1vGH41Z4v.iaHoP9PebFylMvxzUEUYO', '2026-11-27 09:59:37.929953+00', NULL, '', NULL, '', NULL, '', '', NULL, NULL, '{"provider": "email", "providers": ["email"]}', '{"role": "customer", "full_name": "Nguyễn Văn An"}', NULL, '2026-11-27 09:59:37.929953+00', '2026-11-27 18:55:17.254279+00', NULL, NULL, '', '', NULL, '', 0, NULL, '', NULL, false, NULL, false),
	('00000000-0000-0000-0000-000000000000', '11111111-1111-1111-1111-111111111107', 'authenticated', 'authenticated', 'khach2@farmly.vn', '$2a$06$SwueqGKzlvy1UMWLh7O1YeJVUNzkXRy7qCEbveMALknjhrYq.oqIa', '2026-11-27 09:59:37.929953+00', NULL, '', NULL, '', NULL, '', '', NULL, NULL, '{"provider": "email", "providers": ["email"]}', '{"role": "customer", "full_name": "Trần Thị Bình"}', NULL, '2026-11-27 09:59:37.929953+00', '2026-11-27 18:55:17.254279+00', NULL, NULL, '', '', NULL, '', 0, NULL, '', NULL, false, NULL, false),
	('00000000-0000-0000-0000-000000000000', '11111111-1111-1111-1111-111111111108', 'authenticated', 'authenticated', 'khach3@farmly.vn', '$2a$06$pvkuZabKRS4BLMMmUGNmLOIrRQ59hlwJnpAmZaOqO44vK7xbLCKZa', '2026-11-27 09:59:37.929953+00', NULL, '', NULL, '', NULL, '', '', NULL, NULL, '{"provider": "email", "providers": ["email"]}', '{"role": "customer", "full_name": "Lê Hoàng Cường"}', NULL, '2026-11-27 09:59:37.929953+00', '2026-11-27 18:55:17.254279+00', NULL, NULL, '', '', NULL, '', 0, NULL, '', NULL, false, NULL, false),
	('00000000-0000-0000-0000-000000000000', '11111111-1111-1111-1111-111111111109', 'authenticated', 'authenticated', 'khach4@farmly.vn', '$2a$06$NpfydyHnP5BI9SrbzOXzZ.KbOmA7yh.7XTCDoxUZDgRSHRPG5mDP6', '2026-11-27 09:59:37.929953+00', NULL, '', NULL, '', NULL, '', '', NULL, NULL, '{"provider": "email", "providers": ["email"]}', '{"role": "customer", "full_name": "Võ Thị Dung"}', NULL, '2026-11-27 09:59:37.929953+00', '2026-11-27 18:55:17.254279+00', NULL, NULL, '', '', NULL, '', 0, NULL, '', NULL, false, NULL, false),
	('00000000-0000-0000-0000-000000000000', '11111111-1111-1111-1111-111111111110', 'authenticated', 'authenticated', 'khach5@farmly.vn', '$2a$06$WhZq.BWJSgmKyxnj6UySze0mwSzlahbwNuRQguU0clPZ4NU8LJbby', '2026-11-27 09:59:37.929953+00', NULL, '', NULL, '', NULL, '', '', NULL, NULL, '{"provider": "email", "providers": ["email"]}', '{"role": "customer", "full_name": "Đặng Quốc Em"}', NULL, '2026-11-27 09:59:37.929953+00', '2026-11-27 18:55:17.254279+00', NULL, NULL, '', '', NULL, '', 0, NULL, '', NULL, false, NULL, false),
	('00000000-0000-0000-0000-000000000000', 'd81905ca-fcea-4bf0-84e4-e7393365da2e', 'authenticated', 'authenticated', 'tanthuan855@gmail.com', '$2a$10$2hXdmTHN2oSr8aAGxAHu2uCcS6RTIcOlOHitEoMguCv6eaa6v28OC', '2026-11-27 12:33:02.108164+00', NULL, '', NULL, '', NULL, '', '', NULL, '2026-11-28 02:05:33.127077+00', '{"provider": "email", "providers": ["email"]}', '{"sub": "d81905ca-fcea-4bf0-84e4-e7393365da2e", "role": "customer", "email": "tanthuan855@gmail.com", "full_name": "thuan tan", "email_verified": true, "phone_verified": false}', NULL, '2026-11-27 12:33:02.074798+00', '2026-11-28 02:05:33.1524+00', NULL, NULL, '', '', NULL, '', 0, NULL, '', NULL, false, NULL, false),
	('00000000-0000-0000-0000-000000000000', 'ede3a83d-8dd8-476c-9175-a54ed66b2de4', 'authenticated', 'authenticated', 'sales@farmly.vn', '$2a$06$/kRnlhgXAJS6j9UNUjlzlOr707pPrk9A/SxS4BOcjENlDXsAQzhXa', '2026-11-25 11:10:20.945186+00', NULL, '', NULL, '', NULL, '', '', NULL, '2026-12-02 11:06:50.114224+00', '{"provider": "email", "providers": ["email"]}', '{"email_verified": true}', NULL, '2026-11-25 11:10:20.93902+00', '2026-12-02 11:06:50.116425+00', NULL, NULL, '', '', NULL, '', 0, NULL, '', NULL, false, NULL, false),
	('00000000-0000-0000-0000-000000000000', '8a8c4d59-ba48-452f-97d5-9893bf21a070', 'authenticated', 'authenticated', 'staff@farmly.vn', '$2a$06$TIisN1z1L3BVdehbcqj3qOpD1VAmur9ogny2hMnf/PL70//5y2m6G', '2026-11-25 11:09:47.600802+00', NULL, '', NULL, '', NULL, '', '', NULL, '2026-12-02 11:17:07.040215+00', '{"provider": "email", "providers": ["email"]}', '{"email_verified": true}', NULL, '2026-11-25 11:09:47.593893+00', '2026-12-02 11:17:07.04214+00', NULL, NULL, '', '', NULL, '', 0, NULL, '', NULL, false, NULL, false),
	('00000000-0000-0000-0000-000000000000', 'd27a7741-b75b-441c-98a9-6379ceb09b9f', 'authenticated', 'authenticated', 'admin@farmly.vn', '$2a$06$jWygPiqnzvAVoHqDXd1QQ.xyU7j/TAUfl/3cuo0IBcsybqPwiNugO', '2026-11-25 11:09:24.603347+00', NULL, '', NULL, '', NULL, '', '', NULL, '2026-12-02 12:09:27.177666+00', '{"provider": "email", "providers": ["email"]}', '{"email_verified": true}', NULL, '2026-11-25 11:09:24.580297+00', '2026-12-02 12:09:27.206101+00', NULL, NULL, '', '', NULL, '', 0, NULL, '', NULL, false, NULL, false);


--
-- Data for Name: identities; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

INSERT INTO "auth"."identities" ("provider_id", "user_id", "identity_data", "provider", "last_sign_in_at", "created_at", "updated_at", "id") VALUES
	('a4d63a9b-4338-45d1-9b04-6d03c73c6314', 'a4d63a9b-4338-45d1-9b04-6d03c73c6314', '{"sub": "a4d63a9b-4338-45d1-9b04-6d03c73c6314", "email": "getmycombo2211@gmail.com", "email_verified": false, "phone_verified": false}', 'email', '2026-11-12 14:59:30.166927+00', '2026-11-12 14:59:30.166981+00', '2026-11-12 14:59:30.166981+00', 'd3372795-a51b-47ca-9906-6b327c2c6b34'),
	('d27a7741-b75b-441c-98a9-6379ceb09b9f', 'd27a7741-b75b-441c-98a9-6379ceb09b9f', '{"sub": "d27a7741-b75b-441c-98a9-6379ceb09b9f", "email": "admin@farmly.vn", "email_verified": false, "phone_verified": false}', 'email', '2026-11-25 11:09:24.59374+00', '2026-11-25 11:09:24.593796+00', '2026-11-25 11:09:24.593796+00', '87073395-f605-445b-aa5b-13819e1d1b14'),
	('8a8c4d59-ba48-452f-97d5-9893bf21a070', '8a8c4d59-ba48-452f-97d5-9893bf21a070', '{"sub": "8a8c4d59-ba48-452f-97d5-9893bf21a070", "email": "staff@farmly.vn", "email_verified": false, "phone_verified": false}', 'email', '2026-11-25 11:09:47.598467+00', '2026-11-25 11:09:47.598517+00', '2026-11-25 11:09:47.598517+00', 'ffc873e3-c3d7-493d-b40f-a324397aed8b'),
	('ede3a83d-8dd8-476c-9175-a54ed66b2de4', 'ede3a83d-8dd8-476c-9175-a54ed66b2de4', '{"sub": "ede3a83d-8dd8-476c-9175-a54ed66b2de4", "email": "sales@farmly.vn", "email_verified": false, "phone_verified": false}', 'email', '2026-11-25 11:10:20.942853+00', '2026-11-25 11:10:20.942904+00', '2026-11-25 11:10:20.942904+00', '64ac6f86-bd4c-4e50-a43b-90198badf77b'),
	('051177ae-5f90-45a1-aede-04b3981bbc7f', '051177ae-5f90-45a1-aede-04b3981bbc7f', '{"sub": "051177ae-5f90-45a1-aede-04b3981bbc7f", "email": "customer@farmly.vn", "email_verified": false, "phone_verified": false}', 'email', '2026-11-25 11:10:38.268547+00', '2026-11-25 11:10:38.268593+00', '2026-11-25 11:10:38.268593+00', 'c4849fae-1b7c-4d2e-9c50-a6ee3088e163'),
	('11111111-1111-1111-1111-111111111101', '11111111-1111-1111-1111-111111111101', '{"sub": "11111111-1111-1111-1111-111111111101", "email": "admin1@farmly.vn"}', 'email', '2026-11-27 09:59:37.929953+00', '2026-11-27 09:59:37.929953+00', '2026-11-27 09:59:37.929953+00', 'f1ef3e48-d6d2-4027-86a6-e451284dcc6a'),
	('11111111-1111-1111-1111-111111111102', '11111111-1111-1111-1111-111111111102', '{"sub": "11111111-1111-1111-1111-111111111102", "email": "staff1@farmly.vn"}', 'email', '2026-11-27 09:59:37.929953+00', '2026-11-27 09:59:37.929953+00', '2026-11-27 09:59:37.929953+00', 'beac4f5a-60ae-4554-9631-019b514f0928'),
	('11111111-1111-1111-1111-111111111103', '11111111-1111-1111-1111-111111111103', '{"sub": "11111111-1111-1111-1111-111111111103", "email": "staff2@farmly.vn"}', 'email', '2026-11-27 09:59:37.929953+00', '2026-11-27 09:59:37.929953+00', '2026-11-27 09:59:37.929953+00', '4f1818d1-3cbf-4134-aa01-adfaa738572f'),
	('11111111-1111-1111-1111-111111111104', '11111111-1111-1111-1111-111111111104', '{"sub": "11111111-1111-1111-1111-111111111104", "email": "sales1@farmly.vn"}', 'email', '2026-11-27 09:59:37.929953+00', '2026-11-27 09:59:37.929953+00', '2026-11-27 09:59:37.929953+00', '2a30896f-8739-4264-a07d-d469ed29b70e'),
	('11111111-1111-1111-1111-111111111105', '11111111-1111-1111-1111-111111111105', '{"sub": "11111111-1111-1111-1111-111111111105", "email": "sales2@farmly.vn"}', 'email', '2026-11-27 09:59:37.929953+00', '2026-11-27 09:59:37.929953+00', '2026-11-27 09:59:37.929953+00', 'd5ad2fcc-f030-4287-a513-fc73531257ae'),
	('11111111-1111-1111-1111-111111111106', '11111111-1111-1111-1111-111111111106', '{"sub": "11111111-1111-1111-1111-111111111106", "email": "khach1@farmly.vn"}', 'email', '2026-11-27 09:59:37.929953+00', '2026-11-27 09:59:37.929953+00', '2026-11-27 09:59:37.929953+00', 'c93b715c-15e3-4b6b-a3ed-1e3653f0078a'),
	('11111111-1111-1111-1111-111111111107', '11111111-1111-1111-1111-111111111107', '{"sub": "11111111-1111-1111-1111-111111111107", "email": "khach2@farmly.vn"}', 'email', '2026-11-27 09:59:37.929953+00', '2026-11-27 09:59:37.929953+00', '2026-11-27 09:59:37.929953+00', '531254fe-6147-4857-a383-78c06d312dd2'),
	('11111111-1111-1111-1111-111111111108', '11111111-1111-1111-1111-111111111108', '{"sub": "11111111-1111-1111-1111-111111111108", "email": "khach3@farmly.vn"}', 'email', '2026-11-27 09:59:37.929953+00', '2026-11-27 09:59:37.929953+00', '2026-11-27 09:59:37.929953+00', 'd07f6792-8fc0-4baa-80ce-491e2fbd4f38'),
	('11111111-1111-1111-1111-111111111109', '11111111-1111-1111-1111-111111111109', '{"sub": "11111111-1111-1111-1111-111111111109", "email": "khach4@farmly.vn"}', 'email', '2026-11-27 09:59:37.929953+00', '2026-11-27 09:59:37.929953+00', '2026-11-27 09:59:37.929953+00', 'b106d8a3-ec0d-4b93-b73c-bc9cf5dd69f2'),
	('11111111-1111-1111-1111-111111111110', '11111111-1111-1111-1111-111111111110', '{"sub": "11111111-1111-1111-1111-111111111110", "email": "khach5@farmly.vn"}', 'email', '2026-11-27 09:59:37.929953+00', '2026-11-27 09:59:37.929953+00', '2026-11-27 09:59:37.929953+00', 'f63472f0-67b9-49bb-a329-b0393f11a57f'),
	('c9b8aac8-ea26-4cc3-8518-105732f3c5c1', 'c9b8aac8-ea26-4cc3-8518-105732f3c5c1', '{"sub": "c9b8aac8-ea26-4cc3-8518-105732f3c5c1", "role": "customer", "email": "getmycombo@gmail.com", "full_name": "Bùi Thành Đạt", "email_verified": false, "phone_verified": false}', 'email', '2026-11-27 10:01:27.191571+00', '2026-11-27 10:01:27.191616+00', '2026-11-27 10:01:27.191616+00', '1e3c4d8d-4011-4aa6-8c5b-d508617b9e08'),
	('c3891b68-21a6-4e58-b3d0-759a93f609b9', 'c3891b68-21a6-4e58-b3d0-759a93f609b9', '{"sub": "c3891b68-21a6-4e58-b3d0-759a93f609b9", "role": "customer", "email": "tanthuan8255@gmail.com", "full_name": "thuan tan", "email_verified": false, "phone_verified": false}', 'email', '2026-11-27 12:30:32.469578+00', '2026-11-27 12:30:32.469642+00', '2026-11-27 12:30:32.469642+00', 'e26b6622-b443-4f2f-967a-44c6fcb63721'),
	('d81905ca-fcea-4bf0-84e4-e7393365da2e', 'd81905ca-fcea-4bf0-84e4-e7393365da2e', '{"sub": "d81905ca-fcea-4bf0-84e4-e7393365da2e", "role": "customer", "email": "tanthuan855@gmail.com", "full_name": "thuan tan", "email_verified": false, "phone_verified": false}', 'email', '2026-11-27 12:33:02.104095+00', '2026-11-27 12:33:02.104141+00', '2026-11-27 12:33:02.104141+00', 'c6620890-e9cd-4883-a293-94a4bdb4788f');


--
-- Data for Name: instances; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--



--
-- Data for Name: oauth_clients; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--



--
-- Data for Name: sessions; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

INSERT INTO "auth"."sessions" ("id", "user_id", "created_at", "updated_at", "factor_id", "aal", "not_after", "refreshed_at", "user_agent", "ip", "tag", "oauth_client_id", "refresh_token_hmac_key", "refresh_token_counter", "scopes") VALUES
	('07f2a3b1-0889-4c20-a51b-95ad942b9ecb', 'c3891b68-21a6-4e58-b3d0-759a93f609b9', '2026-11-27 12:30:32.494589+00', '2026-11-27 12:30:32.494589+00', NULL, 'aal1', NULL, NULL, 'node', '171.232.82.115', NULL, NULL, NULL, NULL, NULL),
	('0f793cdd-9a43-4d64-ad80-cbf7ecd48071', 'd81905ca-fcea-4bf0-84e4-e7393365da2e', '2026-11-28 02:05:33.127788+00', '2026-11-28 02:05:33.127788+00', NULL, 'aal1', NULL, NULL, 'node', '115.79.202.156', NULL, NULL, NULL, NULL, NULL),
	('852d6e7d-77b3-4886-be3b-450ecfa017eb', 'd27a7741-b75b-441c-98a9-6379ceb09b9f', '2026-12-02 12:09:27.177757+00', '2026-12-02 12:09:27.177757+00', NULL, 'aal1', NULL, NULL, 'node', '171.251.232.147', NULL, NULL, NULL, NULL, NULL);


--
-- Data for Name: mfa_amr_claims; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

INSERT INTO "auth"."mfa_amr_claims" ("session_id", "created_at", "updated_at", "authentication_method", "id") VALUES
	('0f793cdd-9a43-4d64-ad80-cbf7ecd48071', '2026-11-28 02:05:33.156738+00', '2026-11-28 02:05:33.156738+00', 'password', '043bd76f-4aad-407d-8a8a-8054ec08f71a'),
	('07f2a3b1-0889-4c20-a51b-95ad942b9ecb', '2026-11-27 12:30:32.528642+00', '2026-11-27 12:30:32.528642+00', 'password', 'd290a858-3b11-418f-a39a-e2ca4e30ac61'),
	('852d6e7d-77b3-4886-be3b-450ecfa017eb', '2026-12-02 12:09:27.212884+00', '2026-12-02 12:09:27.212884+00', 'password', '514e58fa-98e4-4631-9b91-2545a60e399c');


--
-- Data for Name: mfa_factors; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--



--
-- Data for Name: mfa_challenges; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--



--
-- Data for Name: mfa_recovery_code_sets; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--



--
-- Data for Name: mfa_recovery_codes; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--



--
-- Data for Name: oauth_authorizations; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--



--
-- Data for Name: oauth_client_states; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--



--
-- Data for Name: oauth_consents; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--



--
-- Data for Name: one_time_tokens; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--



--
-- Data for Name: refresh_tokens; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

INSERT INTO "auth"."refresh_tokens" ("instance_id", "id", "token", "user_id", "revoked", "created_at", "updated_at", "parent", "session_id") VALUES
	('00000000-0000-0000-0000-000000000000', 5, 'ctmsb3txgrpl', 'c3891b68-21a6-4e58-b3d0-759a93f609b9', false, '2026-11-27 12:30:32.511152+00', '2026-11-27 12:30:32.511152+00', NULL, '07f2a3b1-0889-4c20-a51b-95ad942b9ecb'),
	('00000000-0000-0000-0000-000000000000', 61, 'vzz7hadw37lz', 'd81905ca-fcea-4bf0-84e4-e7393365da2e', false, '2026-11-28 02:05:33.144119+00', '2026-11-28 02:05:33.144119+00', NULL, '0f793cdd-9a43-4d64-ad80-cbf7ecd48071'),
	('00000000-0000-0000-0000-000000000000', 75, 'opvdwydvdmcj', 'd27a7741-b75b-441c-98a9-6379ceb09b9f', false, '2026-12-02 12:09:27.196321+00', '2026-12-02 12:09:27.196321+00', NULL, '852d6e7d-77b3-4886-be3b-450ecfa017eb');


--
-- Data for Name: sso_providers; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--



--
-- Data for Name: saml_providers; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--



--
-- Data for Name: saml_relay_states; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--



--
-- Data for Name: scim_tokens; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--



--
-- Data for Name: scim_users; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--



--
-- Data for Name: sso_domains; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--



--
-- Data for Name: webauthn_challenges; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--



--
-- Data for Name: webauthn_credentials; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--



--
-- Data for Name: profiles; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO "public"."profiles" ("id", "email", "full_name", "phone", "avatar_url", "role", "created_at", "updated_at", "deleted_at") VALUES
	('051177ae-5f90-45a1-aede-04b3981bbc7f', 'customer@farmly.vn', 'customer', NULL, NULL, 'customer', '2026-11-25 11:10:38.266784+00', '2026-11-25 11:10:38.266784+00', NULL),
	('8a8c4d59-ba48-452f-97d5-9893bf21a070', 'staff@farmly.vn', 'staff', NULL, NULL, 'farm_staff', '2026-11-25 11:09:47.593509+00', '2026-11-25 11:11:20.647914+00', NULL),
	('d27a7741-b75b-441c-98a9-6379ceb09b9f', 'admin@farmly.vn', 'admin', NULL, NULL, 'admin', '2026-11-25 11:09:24.579946+00', '2026-11-25 11:11:22.91344+00', NULL),
	('ede3a83d-8dd8-476c-9175-a54ed66b2de4', 'sales@farmly.vn', 'sales', NULL, NULL, 'sales', '2026-11-25 11:10:20.938663+00', '2026-11-25 11:11:26.011154+00', NULL),
	('11111111-1111-1111-1111-111111111101', 'admin1@farmly.vn', 'Trần Văn Quản Trị', '0901000001', 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=200', 'admin', '2026-11-27 09:59:37.929953+00', '2026-11-27 09:59:37.929953+00', NULL),
	('11111111-1111-1111-1111-111111111102', 'staff1@farmly.vn', 'Nguyễn Hữu Nông', '0901000002', 'https://images.unsplash.com/photo-1599566150163-29194dcaad36?w=200', 'farm_staff', '2026-11-27 09:59:37.929953+00', '2026-11-27 09:59:37.929953+00', NULL),
	('11111111-1111-1111-1111-111111111103', 'staff2@farmly.vn', 'Lê Thị Vườn Xanh', '0901000003', 'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=200', 'farm_staff', '2026-11-27 09:59:37.929953+00', '2026-11-27 09:59:37.929953+00', NULL),
	('11111111-1111-1111-1111-111111111104', 'sales1@farmly.vn', 'Phạm Minh Chăm Sóc', '0901000004', 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=200', 'sales', '2026-11-27 09:59:37.929953+00', '2026-11-27 09:59:37.929953+00', NULL),
	('11111111-1111-1111-1111-111111111105', 'sales2@farmly.vn', 'Hoàng Thu Thảo', '0901000005', 'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=200', 'sales', '2026-11-27 09:59:37.929953+00', '2026-11-27 09:59:37.929953+00', NULL),
	('11111111-1111-1111-1111-111111111106', 'khach1@farmly.vn', 'Nguyễn Văn An', '0901000006', 'https://images.unsplash.com/photo-1527980965255-d3b416303d12?w=200', 'customer', '2026-11-27 09:59:37.929953+00', '2026-11-27 09:59:37.929953+00', NULL),
	('11111111-1111-1111-1111-111111111107', 'khach2@farmly.vn', 'Trần Thị Bình', '0901000007', 'https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=200', 'customer', '2026-11-27 09:59:37.929953+00', '2026-11-27 09:59:37.929953+00', NULL),
	('11111111-1111-1111-1111-111111111108', 'khach3@farmly.vn', 'Lê Hoàng Cường', '0901000008', 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=200', 'customer', '2026-11-27 09:59:37.929953+00', '2026-11-27 09:59:37.929953+00', NULL),
	('11111111-1111-1111-1111-111111111109', 'khach4@farmly.vn', 'Võ Thị Dung', '0901000009', 'https://images.unsplash.com/photo-1554151228-14d9def656e4?w=200', 'customer', '2026-11-27 09:59:37.929953+00', '2026-11-27 09:59:37.929953+00', NULL),
	('11111111-1111-1111-1111-111111111110', 'khach5@farmly.vn', 'Đặng Quốc Em', '0901000010', 'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?w=200', 'customer', '2026-11-27 09:59:37.929953+00', '2026-11-27 09:59:37.929953+00', NULL),
	('c3891b68-21a6-4e58-b3d0-759a93f609b9', 'tanthuan8255@gmail.com', 'thuan tan', '0912345678', NULL, 'customer', '2026-11-27 12:30:32.406643+00', '2026-11-27 12:30:33.092558+00', NULL),
	('d81905ca-fcea-4bf0-84e4-e7393365da2e', 'tanthuan855@gmail.com', 'thuan tan', '0912345678', NULL, 'customer', '2026-11-27 12:33:02.07359+00', '2026-11-27 12:33:02.93049+00', NULL),
	('c9b8aac8-ea26-4cc3-8518-105732f3c5c1', 'getmycombo@gmail.com', 'Bùi Thành Đạt', '+84346560950', 'data:image/jpeg;base64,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jfHDDHY8ncAHPvX/AD7k+81z/wAvOQwNGhSDW4MuUsUVW6g4eA2kOEF/vzQ//v8A/j+7HDffrNdJBDDRre+tLxRhZX++/usspDDBF6/IUT/rbLv67bnvPjr1VrDDA8817TVTdp7+tWk8wBCgFQTP0cDjDvj7SX/vff8A9+0www8PDLLJFQXAxrEO5LiiQlNywcGEEwz+/wA/o/k/NtduaEEMMD9Zz+9bIA3zty+wfkMezUM+dUSvt/v/ALm33LT/AJ7NORJQ4off/wD/AHDDd+7f/wDzGI01wFYuc1C392665v8AvO/+/P8AmacDlC8Ayw+pvb81ASQdsDCci9oA2Mrzn7vni7rTv7XPvID3p20ALBDT+8N8TDDC8pDCIZ4KUoAzrnTP7i/jD/8A3836w656l/B3XvvvvvrKztNNwwgJS6sBAI3532/ws+z7/wD/AP3r3HBak1+++++++++++v8Auwx8UM+MBLP28/8APUrv/wDPXv8Ax5/y2wvPvvvvvvvvvvvvvrgxRdQ3fpTL9wf7/wBr9PtN8+N+8Mcmr77777777777777zIMTFcfz2luu8NU+OL9u/+d+f/v8AjuT02++++++++++++dIDwJp90qsEw3n73rWP/wD2970z+408g170c/PvvvvvvvO+KQ2AZvlcHPGT/wANsP5/+v8A/wD+zizzxgww7acXdfsseFt3PAwzg9sXPeuCw733/wDrd/s+/wDmujBH/CYCHTLjrbC//wD40rwwrI+1OCfQh74x/wDs7fffv9fbpfNt7UUpZ8//AACn0TcCYoBDBDSiM75U7/fb7/2LT/blof8Auy2+8UyFjQhbsCPDsY9XVg3RwPzx+Yt/x73/AP7c8t5rJb7hvdhslAmoFj0sV6GN35UZHYCitfMVYNf/APX7Cf7Guy+e+Wjn/jkLZsl9qVQYA899pVtdaZPfH9aPzU7Xx+/f06+Oe+E4zvzCu+6f8NW5u8+995ac951UvXZ6vfRP7fOf7Uua2W+1L4/T429+yJ8Pii8sf95u9994ZvTxaz3fPffiX5sq6yeh/wDTtO9anfrQxhTAMv6fX/ffeQho070q5zzx9xry38+o5ffffWtn1vfTNlrGEPE7LbPffeiPf41Qm685/wB8Ledf/vBX33333iV2017SbyviBvNpD332suDweVb+98+POpc8ftv1L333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', 'customer', '2026-11-27 10:01:27.177228+00', '2026-11-27 17:12:11.933409+00', NULL);


--
-- Data for Name: activity_logs; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO "public"."activity_logs" ("id", "user_id", "action", "entity_type", "entity_id", "old_data", "new_data", "created_at") VALUES
	(1, '051177ae-5f90-45a1-aede-04b3981bbc7f', 'LOGIN', 'profiles', '051177ae-5f90-45a1-aede-04b3981bbc7f', NULL, '{"role": "customer", "email": "customer@farmly.vn"}', '2026-11-27 09:37:15.692719+00'),
	(2, 'd27a7741-b75b-441c-98a9-6379ceb09b9f', 'LOGIN', 'profiles', 'd27a7741-b75b-441c-98a9-6379ceb09b9f', NULL, '{"role": "admin", "email": "admin@farmly.vn"}', '2026-11-27 09:39:21.643322+00'),
	(3, 'c9b8aac8-ea26-4cc3-8518-105732f3c5c1', 'LOGIN', 'profiles', 'c9b8aac8-ea26-4cc3-8518-105732f3c5c1', NULL, '{"role": "customer", "email": "getmycombo@gmail.com"}', '2026-11-27 11:59:12.879069+00'),
	(4, 'd27a7741-b75b-441c-98a9-6379ceb09b9f', 'LOGIN', 'profiles', 'd27a7741-b75b-441c-98a9-6379ceb09b9f', NULL, '{"role": "admin", "email": "admin@farmly.vn"}', '2026-11-27 12:39:28.583425+00'),
	(5, 'c9b8aac8-ea26-4cc3-8518-105732f3c5c1', 'LOGIN', 'profiles', 'c9b8aac8-ea26-4cc3-8518-105732f3c5c1', NULL, '{"role": "customer", "email": "getmycombo@gmail.com"}', '2026-11-27 12:41:30.689524+00'),
	(6, 'd81905ca-fcea-4bf0-84e4-e7393365da2e', 'LOGIN', 'profiles', 'd81905ca-fcea-4bf0-84e4-e7393365da2e', NULL, '{"role": "customer", "email": "tanthuan855@gmail.com"}', '2026-11-27 12:42:20.088715+00'),
	(7, 'd81905ca-fcea-4bf0-84e4-e7393365da2e', 'LOGIN', 'profiles', 'd81905ca-fcea-4bf0-84e4-e7393365da2e', NULL, '{"role": "customer", "email": "tanthuan855@gmail.com"}', '2026-11-27 12:48:23.877852+00'),
	(8, '051177ae-5f90-45a1-aede-04b3981bbc7f', 'LOGIN', 'profiles', '051177ae-5f90-45a1-aede-04b3981bbc7f', NULL, '{"role": "customer", "email": "customer@farmly.vn"}', '2026-11-27 12:54:00.534115+00'),
	(9, 'd81905ca-fcea-4bf0-84e4-e7393365da2e', 'LOGIN', 'profiles', 'd81905ca-fcea-4bf0-84e4-e7393365da2e', NULL, '{"role": "customer", "email": "tanthuan855@gmail.com"}', '2026-11-27 13:04:08.711222+00'),
	(10, 'd27a7741-b75b-441c-98a9-6379ceb09b9f', 'LOGIN', 'profiles', 'd27a7741-b75b-441c-98a9-6379ceb09b9f', NULL, '{"role": "admin", "email": "admin@farmly.vn"}', '2026-11-27 13:56:53.5788+00'),
	(11, 'c9b8aac8-ea26-4cc3-8518-105732f3c5c1', 'LOGIN', 'profiles', 'c9b8aac8-ea26-4cc3-8518-105732f3c5c1', NULL, '{"role": "customer", "email": "getmycombo@gmail.com"}', '2026-11-27 13:57:44.44618+00'),
	(12, 'd81905ca-fcea-4bf0-84e4-e7393365da2e', 'LOGIN', 'profiles', 'd81905ca-fcea-4bf0-84e4-e7393365da2e', NULL, '{"role": "customer", "email": "tanthuan855@gmail.com"}', '2026-11-27 15:05:27.908178+00'),
	(13, 'd81905ca-fcea-4bf0-84e4-e7393365da2e', 'LOGIN', 'profiles', 'd81905ca-fcea-4bf0-84e4-e7393365da2e', NULL, '{"role": "customer", "email": "tanthuan855@gmail.com"}', '2026-11-27 15:08:52.731999+00'),
	(14, 'd81905ca-fcea-4bf0-84e4-e7393365da2e', 'LOGIN', 'profiles', 'd81905ca-fcea-4bf0-84e4-e7393365da2e', NULL, '{"role": "customer", "email": "tanthuan855@gmail.com"}', '2026-11-27 15:14:19.197724+00'),
	(15, 'd81905ca-fcea-4bf0-84e4-e7393365da2e', 'CANCEL_ORDER', 'orders', '10', '{"status": "pending"}', '{"status": "cancelled", "cancel_reason": "Khách hàng chủ động hủy đơn"}', '2026-11-27 15:56:28.686526+00'),
	(16, 'd81905ca-fcea-4bf0-84e4-e7393365da2e', 'LOGIN', 'profiles', 'd81905ca-fcea-4bf0-84e4-e7393365da2e', NULL, '{"role": "customer", "email": "tanthuan855@gmail.com"}', '2026-11-27 16:21:09.614753+00'),
	(17, 'c9b8aac8-ea26-4cc3-8518-105732f3c5c1', 'LOGIN', 'profiles', 'c9b8aac8-ea26-4cc3-8518-105732f3c5c1', NULL, '{"role": "customer", "email": "getmycombo@gmail.com"}', '2026-11-27 17:06:08.414305+00'),
	(18, 'd81905ca-fcea-4bf0-84e4-e7393365da2e', 'LOGIN', 'profiles', 'd81905ca-fcea-4bf0-84e4-e7393365da2e', NULL, '{"role": "customer", "email": "tanthuan855@gmail.com"}', '2026-11-27 17:10:00.205309+00'),
	(19, 'c9b8aac8-ea26-4cc3-8518-105732f3c5c1', 'LOGIN', 'profiles', 'c9b8aac8-ea26-4cc3-8518-105732f3c5c1', NULL, '{"role": "customer", "email": "getmycombo@gmail.com"}', '2026-11-27 17:32:05.306493+00'),
	(20, '8a8c4d59-ba48-452f-97d5-9893bf21a070', 'LOGIN', 'profiles', '8a8c4d59-ba48-452f-97d5-9893bf21a070', NULL, '{"role": "farm_staff", "email": "staff@farmly.vn"}', '2026-11-27 17:35:11.464564+00'),
	(21, 'd27a7741-b75b-441c-98a9-6379ceb09b9f', 'LOGIN', 'profiles', 'd27a7741-b75b-441c-98a9-6379ceb09b9f', NULL, '{"role": "admin", "email": "admin@farmly.vn"}', '2026-11-27 17:35:48.466672+00'),
	(22, 'd81905ca-fcea-4bf0-84e4-e7393365da2e', 'LOGIN', 'profiles', 'd81905ca-fcea-4bf0-84e4-e7393365da2e', NULL, '{"role": "customer", "email": "tanthuan855@gmail.com"}', '2026-11-27 18:24:51.796885+00'),
	(23, '8a8c4d59-ba48-452f-97d5-9893bf21a070', 'LOGIN', 'profiles', '8a8c4d59-ba48-452f-97d5-9893bf21a070', NULL, '{"role": "farm_staff", "email": "staff@farmly.vn"}', '2026-11-27 18:38:14.741145+00'),
	(24, '8a8c4d59-ba48-452f-97d5-9893bf21a070', 'LOGIN', 'profiles', '8a8c4d59-ba48-452f-97d5-9893bf21a070', NULL, '{"role": "farm_staff", "email": "staff@farmly.vn"}', '2026-11-27 18:39:41.206018+00'),
	(25, 'ede3a83d-8dd8-476c-9175-a54ed66b2de4', 'LOGIN', 'profiles', 'ede3a83d-8dd8-476c-9175-a54ed66b2de4', NULL, '{"role": "sales", "email": "sales@farmly.vn"}', '2026-11-27 19:01:20.511643+00'),
	(26, 'ede3a83d-8dd8-476c-9175-a54ed66b2de4', 'LOGIN', 'profiles', 'ede3a83d-8dd8-476c-9175-a54ed66b2de4', NULL, '{"role": "sales", "email": "sales@farmly.vn"}', '2026-11-27 19:09:22.371902+00'),
	(27, 'ede3a83d-8dd8-476c-9175-a54ed66b2de4', 'LOGIN', 'profiles', 'ede3a83d-8dd8-476c-9175-a54ed66b2de4', NULL, '{"role": "sales", "email": "sales@farmly.vn"}', '2026-11-27 19:13:35.428913+00'),
	(28, 'ede3a83d-8dd8-476c-9175-a54ed66b2de4', 'UPDATE_ORDER_STATUS', 'orders', '2', '{"status": "confirmed"}', '{"status": "preparing"}', '2026-11-27 19:18:04.757448+00'),
	(29, 'd81905ca-fcea-4bf0-84e4-e7393365da2e', 'LOGIN', 'profiles', 'd81905ca-fcea-4bf0-84e4-e7393365da2e', NULL, '{"role": "customer", "email": "tanthuan855@gmail.com"}', '2026-11-27 19:24:51.284314+00'),
	(30, 'ede3a83d-8dd8-476c-9175-a54ed66b2de4', 'LOGIN', 'profiles', 'ede3a83d-8dd8-476c-9175-a54ed66b2de4', NULL, '{"role": "sales", "email": "sales@farmly.vn"}', '2026-11-27 19:26:36.947573+00'),
	(31, 'ede3a83d-8dd8-476c-9175-a54ed66b2de4', 'CONFIRM_ORDER_FEFO', 'orders', '16', '{"status": "pending"}', '{"status": "confirmed", "confirmed_by": "ede3a83d-8dd8-476c-9175-a54ed66b2de4"}', '2026-11-27 19:38:11.169262+00'),
	(32, 'ede3a83d-8dd8-476c-9175-a54ed66b2de4', 'LOGIN', 'profiles', 'ede3a83d-8dd8-476c-9175-a54ed66b2de4', NULL, '{"role": "sales", "email": "sales@farmly.vn"}', '2026-11-27 19:50:44.378952+00'),
	(33, 'c9b8aac8-ea26-4cc3-8518-105732f3c5c1', 'LOGIN', 'profiles', 'c9b8aac8-ea26-4cc3-8518-105732f3c5c1', NULL, '{"role": "customer", "email": "getmycombo@gmail.com"}', '2026-11-27 21:16:11.139279+00'),
	(34, 'c9b8aac8-ea26-4cc3-8518-105732f3c5c1', 'LOGIN', 'profiles', 'c9b8aac8-ea26-4cc3-8518-105732f3c5c1', NULL, '{"role": "customer", "email": "getmycombo@gmail.com"}', '2026-11-27 21:22:27.270829+00'),
	(35, 'd27a7741-b75b-441c-98a9-6379ceb09b9f', 'LOGIN', 'profiles', 'd27a7741-b75b-441c-98a9-6379ceb09b9f', NULL, '{"role": "admin", "email": "admin@farmly.vn"}', '2026-11-27 22:58:55.623428+00'),
	(36, 'd27a7741-b75b-441c-98a9-6379ceb09b9f', 'CONFIRM_ORDER_FEFO', 'orders', '17', '{"status": "pending"}', '{"status": "confirmed", "confirmed_by": "d27a7741-b75b-441c-98a9-6379ceb09b9f"}', '2026-11-27 23:12:00.946783+00'),
	(37, 'd27a7741-b75b-441c-98a9-6379ceb09b9f', 'LOGIN', 'profiles', 'd27a7741-b75b-441c-98a9-6379ceb09b9f', NULL, '{"role": "admin", "email": "admin@farmly.vn"}', '2026-11-27 23:24:36.650492+00'),
	(38, '8a8c4d59-ba48-452f-97d5-9893bf21a070', 'LOGIN', 'profiles', '8a8c4d59-ba48-452f-97d5-9893bf21a070', NULL, '{"role": "farm_staff", "email": "staff@farmly.vn"}', '2026-11-27 23:51:06.203033+00'),
	(39, '051177ae-5f90-45a1-aede-04b3981bbc7f', 'LOGIN', 'profiles', '051177ae-5f90-45a1-aede-04b3981bbc7f', NULL, '{"role": "customer", "email": "customer@farmly.vn"}', '2026-11-27 23:51:31.259324+00'),
	(40, 'ede3a83d-8dd8-476c-9175-a54ed66b2de4', 'LOGIN', 'profiles', 'ede3a83d-8dd8-476c-9175-a54ed66b2de4', NULL, '{"role": "sales", "email": "sales@farmly.vn"}', '2026-11-27 23:51:47.321266+00'),
	(41, 'd27a7741-b75b-441c-98a9-6379ceb09b9f', 'LOGIN', 'profiles', 'd27a7741-b75b-441c-98a9-6379ceb09b9f', NULL, '{"role": "admin", "email": "admin@farmly.vn"}', '2026-11-28 00:29:39.452856+00'),
	(42, '051177ae-5f90-45a1-aede-04b3981bbc7f', 'LOGIN', 'profiles', '051177ae-5f90-45a1-aede-04b3981bbc7f', NULL, '{"role": "customer", "email": "customer@farmly.vn"}', '2026-11-28 00:31:00.194552+00'),
	(43, 'd27a7741-b75b-441c-98a9-6379ceb09b9f', 'LOGIN', 'profiles', 'd27a7741-b75b-441c-98a9-6379ceb09b9f', NULL, '{"role": "admin", "email": "admin@farmly.vn"}', '2026-11-28 00:38:03.526838+00'),
	(44, 'd27a7741-b75b-441c-98a9-6379ceb09b9f', 'CONFIRM_ORDER_FEFO', 'orders', '15', '{"status": "pending"}', '{"status": "confirmed", "confirmed_by": "d27a7741-b75b-441c-98a9-6379ceb09b9f"}', '2026-11-28 00:40:04.132592+00'),
	(45, 'd27a7741-b75b-441c-98a9-6379ceb09b9f', 'RESOLVE_COMPLAINT_REFUND', 'complaints', '1', '{"status": "pending"}', '{"status": "resolved", "refund_amount": 22500, "refund_transaction_id": "REFUND-CMP-1-1795826843221"}', '2026-11-28 00:47:25.106326+00'),
	(46, 'ede3a83d-8dd8-476c-9175-a54ed66b2de4', 'LOGIN', 'profiles', 'ede3a83d-8dd8-476c-9175-a54ed66b2de4', NULL, '{"role": "sales", "email": "sales@farmly.vn"}', '2026-11-28 01:15:21.15778+00'),
	(47, '8a8c4d59-ba48-452f-97d5-9893bf21a070', 'LOGIN', 'profiles', '8a8c4d59-ba48-452f-97d5-9893bf21a070', NULL, '{"role": "farm_staff", "email": "staff@farmly.vn"}', '2026-11-28 01:15:35.380543+00'),
	(48, 'ede3a83d-8dd8-476c-9175-a54ed66b2de4', 'LOGIN', 'profiles', 'ede3a83d-8dd8-476c-9175-a54ed66b2de4', NULL, '{"role": "sales", "email": "sales@farmly.vn"}', '2026-11-28 01:17:31.846748+00'),
	(49, 'd27a7741-b75b-441c-98a9-6379ceb09b9f', 'LOGIN', 'profiles', 'd27a7741-b75b-441c-98a9-6379ceb09b9f', NULL, '{"role": "admin", "email": "admin@farmly.vn"}', '2026-11-28 01:18:19.14223+00'),
	(50, 'd81905ca-fcea-4bf0-84e4-e7393365da2e', 'LOGIN', 'profiles', 'd81905ca-fcea-4bf0-84e4-e7393365da2e', NULL, '{"role": "customer", "email": "tanthuan855@gmail.com"}', '2026-11-28 01:22:39.787412+00'),
	(51, '8a8c4d59-ba48-452f-97d5-9893bf21a070', 'LOGIN', 'profiles', '8a8c4d59-ba48-452f-97d5-9893bf21a070', NULL, '{"role": "farm_staff", "email": "staff@farmly.vn"}', '2026-11-28 01:23:38.112864+00'),
	(52, 'ede3a83d-8dd8-476c-9175-a54ed66b2de4', 'LOGIN', 'profiles', 'ede3a83d-8dd8-476c-9175-a54ed66b2de4', NULL, '{"role": "sales", "email": "sales@farmly.vn"}', '2026-11-28 01:24:43.385862+00'),
	(53, 'd27a7741-b75b-441c-98a9-6379ceb09b9f', 'LOGIN', 'profiles', 'd27a7741-b75b-441c-98a9-6379ceb09b9f', NULL, '{"role": "admin", "email": "admin@farmly.vn"}', '2026-11-28 01:26:54.352264+00'),
	(54, 'd27a7741-b75b-441c-98a9-6379ceb09b9f', 'LOGIN', 'profiles', 'd27a7741-b75b-441c-98a9-6379ceb09b9f', NULL, '{"role": "admin", "email": "admin@farmly.vn"}', '2026-11-28 01:30:17.539136+00'),
	(55, '8a8c4d59-ba48-452f-97d5-9893bf21a070', 'LOGIN', 'profiles', '8a8c4d59-ba48-452f-97d5-9893bf21a070', NULL, '{"role": "farm_staff", "email": "staff@farmly.vn"}', '2026-11-28 01:32:06.084205+00'),
	(56, '8a8c4d59-ba48-452f-97d5-9893bf21a070', 'LOGIN', 'profiles', '8a8c4d59-ba48-452f-97d5-9893bf21a070', NULL, '{"role": "farm_staff", "email": "staff@farmly.vn"}', '2026-11-28 01:46:00.626245+00'),
	(57, 'd27a7741-b75b-441c-98a9-6379ceb09b9f', 'LOGIN', 'profiles', 'd27a7741-b75b-441c-98a9-6379ceb09b9f', NULL, '{"role": "admin", "email": "admin@farmly.vn"}', '2026-11-28 01:46:26.085288+00'),
	(58, 'c9b8aac8-ea26-4cc3-8518-105732f3c5c1', 'LOGIN', 'profiles', 'c9b8aac8-ea26-4cc3-8518-105732f3c5c1', NULL, '{"role": "customer", "email": "getmycombo@gmail.com"}', '2026-11-28 01:48:32.499602+00'),
	(59, 'd27a7741-b75b-441c-98a9-6379ceb09b9f', 'LOGIN', 'profiles', 'd27a7741-b75b-441c-98a9-6379ceb09b9f', NULL, '{"role": "admin", "email": "admin@farmly.vn"}', '2026-11-28 01:51:23.043365+00'),
	(60, 'c9b8aac8-ea26-4cc3-8518-105732f3c5c1', 'LOGIN', 'profiles', 'c9b8aac8-ea26-4cc3-8518-105732f3c5c1', NULL, '{"role": "customer", "email": "getmycombo@gmail.com"}', '2026-11-28 01:54:11.385498+00'),
	(61, 'd27a7741-b75b-441c-98a9-6379ceb09b9f', 'LOGIN', 'profiles', 'd27a7741-b75b-441c-98a9-6379ceb09b9f', NULL, '{"role": "admin", "email": "admin@farmly.vn"}', '2026-11-28 02:00:07.301061+00'),
	(62, 'd81905ca-fcea-4bf0-84e4-e7393365da2e', 'LOGIN', 'profiles', 'd81905ca-fcea-4bf0-84e4-e7393365da2e', NULL, '{"role": "customer", "email": "tanthuan855@gmail.com"}', '2026-11-28 02:05:33.674689+00'),
	(63, '8a8c4d59-ba48-452f-97d5-9893bf21a070', 'LOGIN', 'profiles', '8a8c4d59-ba48-452f-97d5-9893bf21a070', NULL, '{"role": "farm_staff", "email": "staff@farmly.vn"}', '2026-12-02 10:36:51.222162+00'),
	(64, 'c9b8aac8-ea26-4cc3-8518-105732f3c5c1', 'LOGIN', 'profiles', 'c9b8aac8-ea26-4cc3-8518-105732f3c5c1', NULL, '{"role": "customer", "email": "getmycombo@gmail.com"}', '2026-12-02 10:37:25.661233+00'),
	(65, 'c9b8aac8-ea26-4cc3-8518-105732f3c5c1', 'LOGIN', 'profiles', 'c9b8aac8-ea26-4cc3-8518-105732f3c5c1', NULL, '{"role": "customer", "email": "getmycombo@gmail.com"}', '2026-12-02 10:52:21.570457+00'),
	(66, 'd27a7741-b75b-441c-98a9-6379ceb09b9f', 'LOGIN', 'profiles', 'd27a7741-b75b-441c-98a9-6379ceb09b9f', NULL, '{"role": "admin", "email": "admin@farmly.vn"}', '2026-12-02 10:53:37.815743+00'),
	(67, 'ede3a83d-8dd8-476c-9175-a54ed66b2de4', 'LOGIN', 'profiles', 'ede3a83d-8dd8-476c-9175-a54ed66b2de4', NULL, '{"role": "sales", "email": "sales@farmly.vn"}', '2026-12-02 11:02:41.502707+00'),
	(68, '8a8c4d59-ba48-452f-97d5-9893bf21a070', 'LOGIN', 'profiles', '8a8c4d59-ba48-452f-97d5-9893bf21a070', NULL, '{"role": "farm_staff", "email": "staff@farmly.vn"}', '2026-12-02 11:06:29.160206+00'),
	(69, 'ede3a83d-8dd8-476c-9175-a54ed66b2de4', 'LOGIN', 'profiles', 'ede3a83d-8dd8-476c-9175-a54ed66b2de4', NULL, '{"role": "sales", "email": "sales@farmly.vn"}', '2026-12-02 11:06:50.621244+00'),
	(70, 'ede3a83d-8dd8-476c-9175-a54ed66b2de4', 'CONFIRM_ORDER_FEFO', 'orders', '19', '{"status": "pending"}', '{"status": "confirmed", "confirmed_by": "ede3a83d-8dd8-476c-9175-a54ed66b2de4"}', '2026-12-02 11:08:09.586717+00'),
	(71, 'ede3a83d-8dd8-476c-9175-a54ed66b2de4', 'CANCEL_ORDER', 'orders', '11', '{"status": "pending"}', '{"status": "cancelled", "cancel_reason": "Nhân viên hủy đơn"}', '2026-12-02 11:08:24.822627+00'),
	(72, 'ede3a83d-8dd8-476c-9175-a54ed66b2de4', 'UPDATE_ORDER_STATUS', 'orders', '19', '{"status": "confirmed"}', '{"status": "preparing"}', '2026-12-02 11:08:32.979566+00'),
	(73, 'ede3a83d-8dd8-476c-9175-a54ed66b2de4', 'UPDATE_ORDER_STATUS', 'orders', '19', '{"status": "preparing"}', '{"status": "shipping"}', '2026-12-02 11:08:45.330001+00'),
	(74, '8a8c4d59-ba48-452f-97d5-9893bf21a070', 'LOGIN', 'profiles', '8a8c4d59-ba48-452f-97d5-9893bf21a070', NULL, '{"role": "farm_staff", "email": "staff@farmly.vn"}', '2026-12-02 11:08:58.994975+00'),
	(75, 'd27a7741-b75b-441c-98a9-6379ceb09b9f', 'LOGIN', 'profiles', 'd27a7741-b75b-441c-98a9-6379ceb09b9f', NULL, '{"role": "admin", "email": "admin@farmly.vn"}', '2026-12-02 11:09:13.22804+00'),
	(76, '8a8c4d59-ba48-452f-97d5-9893bf21a070', 'LOGIN', 'profiles', '8a8c4d59-ba48-452f-97d5-9893bf21a070', NULL, '{"role": "farm_staff", "email": "staff@farmly.vn"}', '2026-12-02 11:16:49.010203+00'),
	(77, '8a8c4d59-ba48-452f-97d5-9893bf21a070', 'LOGIN', 'profiles', '8a8c4d59-ba48-452f-97d5-9893bf21a070', NULL, '{"role": "farm_staff", "email": "staff@farmly.vn"}', '2026-12-02 11:17:07.83908+00'),
	(78, 'd27a7741-b75b-441c-98a9-6379ceb09b9f', 'LOGIN', 'profiles', 'd27a7741-b75b-441c-98a9-6379ceb09b9f', NULL, '{"role": "admin", "email": "admin@farmly.vn"}', '2026-12-02 11:48:55.286309+00'),
	(79, 'c9b8aac8-ea26-4cc3-8518-105732f3c5c1', 'LOGIN', 'profiles', 'c9b8aac8-ea26-4cc3-8518-105732f3c5c1', NULL, '{"role": "customer", "email": "getmycombo@gmail.com"}', '2026-12-02 11:49:16.559607+00'),
	(80, 'd27a7741-b75b-441c-98a9-6379ceb09b9f', 'LOGIN', 'profiles', 'd27a7741-b75b-441c-98a9-6379ceb09b9f', NULL, '{"role": "admin", "email": "admin@farmly.vn"}', '2026-12-02 12:09:28.229495+00');


--
-- Data for Name: addresses; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO "public"."addresses" ("id", "user_id", "recipient_name", "phone", "address_line", "ward", "province", "is_default", "created_at", "updated_at", "deleted_at") VALUES
	(1, '11111111-1111-1111-1111-111111111106', 'Nguyễn Văn An', '0901000006', '123 Nguyễn Huệ', 'Phường Bến Nghé', 'TP. Hồ Chí Minh', true, '2026-11-27 09:59:37.929953+00', '2026-11-27 09:59:37.929953+00', NULL),
	(2, '11111111-1111-1111-1111-111111111106', 'Nguyễn Văn An', '0901000006', '45 Lê Lợi', 'Phường Bến Thành', 'TP. Hồ Chí Minh', false, '2026-11-27 09:59:37.929953+00', '2026-11-27 09:59:37.929953+00', NULL),
	(3, '11111111-1111-1111-1111-111111111107', 'Trần Thị Bình', '0901000007', '88 Pasteur', 'Phường Võ Thị Sáu', 'TP. Hồ Chí Minh', true, '2026-11-27 09:59:37.929953+00', '2026-11-27 09:59:37.929953+00', NULL),
	(4, '11111111-1111-1111-1111-111111111108', 'Lê Hoàng Cường', '0901000008', '210 Điện Biên Phủ', 'Phường 17', 'TP. Hồ Chí Minh', true, '2026-11-27 09:59:37.929953+00', '2026-11-27 09:59:37.929953+00', NULL),
	(5, '11111111-1111-1111-1111-111111111109', 'Võ Thị Dung', '0901000009', '56 Nguyễn Thị Minh Khai', 'Phường Đa Kao', 'TP. Hồ Chí Minh', true, '2026-11-27 09:59:37.929953+00', '2026-11-27 09:59:37.929953+00', NULL),
	(6, '051177ae-5f90-45a1-aede-04b3981bbc7f', 'Bùi Thành Đạt', '0346560950', '177A , đường tỉnh 826 , Ấp Xóm Chùa , Xã Tân Lân , Huyện Cần Đước , Tỉnh Long An', '14', 'HMC', false, '2026-11-27 12:55:11.173419+00', '2026-11-27 12:55:11.173419+00', NULL),
	(7, 'd81905ca-fcea-4bf0-84e4-e7393365da2e', 'thuan tan', '0912345678', '31 Trần hưng đạo', 'Phường 15', 'TP. Hồ Chí Minh', true, '2026-11-27 15:08:25.236442+00', '2026-11-27 15:08:25.236442+00', NULL),
	(8, 'c9b8aac8-ea26-4cc3-8518-105732f3c5c1', 'Bùi Thành Đạt', '0346560950', 'vietnam', 'vietnam', 'TP. Hồ Chí Minh', true, '2026-11-27 17:07:31.943729+00', '2026-11-27 17:07:31.943729+00', NULL),
	(9, 'c9b8aac8-ea26-4cc3-8518-105732f3c5c1', 'Bùi Thành Đạt', '0346560950', 'vietnam', 'vietnam', 'Long An', false, '2026-11-27 17:09:34.933949+00', '2026-11-27 17:09:34.933949+00', NULL),
	(10, 'c9b8aac8-ea26-4cc3-8518-105732f3c5c1', 'Bùi Thành Đạt', '+84346560950', 'vietnam', 'Phường Bến Nghé', 'Hồ Chí Minh', false, '2026-11-27 21:17:24.787818+00', '2026-11-27 21:17:24.787818+00', NULL),
	(11, 'c9b8aac8-ea26-4cc3-8518-105732f3c5c1', 'Bùi Thành Đạt', '+84346560950', 'adasđa', 'ádadasd', 'Đà Lạt', false, '2026-11-28 01:54:43.291328+00', '2026-11-28 01:54:43.291328+00', NULL);


--
-- Data for Name: categories; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO "public"."categories" ("id", "name", "slug", "description", "image_url", "allow_subscription", "is_active", "created_at", "updated_at", "deleted_at") VALUES
	(1, 'Rau ăn lá hữu cơ', 'rau-an-la-huu-co', 'Rau xanh thu hoạch sáng sớm, không thuốc trừ sâu hóa học', 'https://images.unsplash.com/photo-1540420773420-3366772f4999?w=600', true, true, '2026-11-27 09:59:37.929953+00', '2026-11-27 09:59:37.929953+00', NULL),
	(2, 'Củ quả tươi sạch', 'cu-qua-tuoi-sach', 'Củ quả canh tác nhà màng đạt chuẩn VietGAP', 'https://images.unsplash.com/photo-1597362925123-77861d3fbac7?w=600', true, true, '2026-11-27 09:59:37.929953+00', '2026-11-27 09:59:37.929953+00', NULL),
	(3, 'Trái cây nhiệt đới', 'trai-cay-nhiet-doi', 'Trái cây chín cây tự nhiên tại vườn', 'https://images.unsplash.com/photo-1619566636858-adf3ef46400b?w=600', true, true, '2026-11-27 09:59:37.929953+00', '2026-11-27 09:59:37.929953+00', NULL),
	(4, 'Rau gia vị & Nấm sạch', 'rau-gia-vi-nam-sach', 'Các loại nấm hữu cơ và rau thơm dùng trong ngày', 'https://images.unsplash.com/photo-1504674900247-0877df9cc836?w=600', false, true, '2026-11-27 09:59:37.929953+00', '2026-11-27 09:59:37.929953+00', NULL);


--
-- Data for Name: products; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO "public"."products" ("id", "category_id", "name", "slug", "unit", "base_price", "short_description", "description", "preservation_days", "is_active", "created_at", "updated_at", "deleted_at") VALUES
	(1, 1, 'Cải bó xôi Đà Lạt', 'cai-bo-xoi-da-lat', 'kg', 38000.00, 'Cải bó xôi non mềm, giàu sắt và vitamin', 'Canh tác hữu cơ tại nhà kính, thu hoạch và đóng gói trong ngày.', 4, true, '2026-11-27 09:59:37.929953+00', '2026-11-27 09:59:37.929953+00', NULL),
	(2, 1, 'Xà lách Romaine thủy canh', 'xa-lach-romaine-thuy-canh', 'kg', 32000.00, 'Xà lách giòn ngọt, chuyên dùng trộn salad', 'Trồng thủy canh hồi lưu dinh dưỡng sạch, không dư lượng nitrat.', 5, true, '2026-11-27 09:59:37.929953+00', '2026-11-27 09:59:37.929953+00', NULL),
	(3, 1, 'Cải ngọt hữu cơ', 'cai-ngot-huu-co', 'kg', 25000.00, 'Cải ngọt lá xanh mướt, ngọt thanh tự nhiên', 'Bón phân hữu cơ vi sinh, tưới nước giếng khoan đã kiểm định.', 4, true, '2026-11-27 09:59:37.929953+00', '2026-11-27 09:59:37.929953+00', NULL),
	(4, 2, 'Cà chua bi hữu cơ', 'ca-chua-bi-huu-co', 'kg', 45000.00, 'Cà chua bi chín mọng, vị chua ngọt cân bằng', 'Giống cà chua bi Hà Lan trồng giá thể xơ dừa sạch bệnh.', 7, true, '2026-11-27 09:59:37.929953+00', '2026-11-27 09:59:37.929953+00', NULL),
	(5, 2, 'Cà rốt baby Đà Lạt', 'ca-rot-baby-da-lat', 'kg', 35000.00, 'Cà rốt củ nhỏ giòn ngọt, nhiều beta-carotene', 'Thu hoạch thủ công, rửa sạch bằng nước ozon trước khi đóng gói.', 10, true, '2026-11-27 09:59:37.929953+00', '2026-11-27 09:59:37.929953+00', NULL),
	(6, 2, 'Dưa leo baby giòn ngọt', 'dua-leo-baby-gion-ngot', 'kg', 28000.00, 'Dưa leo trái nhỏ ít hạt, vỏ mỏng ăn liền', 'Thụ phấn tự nhiên bằng ong mật trong nhà màng khép kín.', 6, true, '2026-11-27 09:59:37.929953+00', '2026-11-27 09:59:37.929953+00', NULL),
	(7, 3, 'Dâu tây giống Nhật', 'dau-tay-giong-nhat', 'hộp', 120000.00, 'Hộp 500g dâu tây chín đỏ mọng, thơm dịu', 'Canh tác giá thể treo cao cách mặt đất 1.2m đạt chuẩn GlobalGAP.', 3, true, '2026-11-27 09:59:37.929953+00', '2026-11-27 09:59:37.929953+00', NULL),
	(8, 4, 'Nấm đùi gà hữu cơ', 'nam-dui-ga-huu-co', 'kg', 65000.00, 'Nấm đùi gà thân trắng chắc, giòn sần sật', 'Nuôi trồng từ phôi mùn cưa cao su sạch trong phòng lạnh.', 7, true, '2026-11-27 09:59:37.929953+00', '2026-11-27 09:59:37.929953+00', NULL),
	(9, 1, '123123', '123123', 'kg', 2000.00, '', '', 5, true, '2026-11-27 13:57:25.385618+00', '2026-11-27 13:57:25.385618+00', NULL);


--
-- Data for Name: batches; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO "public"."batches" ("id", "batch_code", "product_id", "sowing_date", "harvest_date", "exp_date", "initial_quantity", "current_quantity", "disposed_quantity", "qr_code", "qr_scan_count", "status", "flash_sale_price", "flash_sale_ends_at", "created_at", "updated_at") VALUES
	(2, 'BATCH-2026-CBX02', 1, '2026-11-02', '2026-11-27', '2026-12-01', 30.00, 30.00, 0.00, 'https://farmly.vn/trace/BATCH-2026-CBX02', 3, 'in_stock', NULL, NULL, '2026-11-27 09:59:37.929953+00', '2026-11-27 09:59:37.929953+00'),
	(3, 'BATCH-2026-XLR01', 2, '2026-10-28', '2026-11-26', '2026-12-01', 25.00, 18.00, 0.00, 'https://farmly.vn/trace/BATCH-2026-XLR01', 8, 'in_stock', NULL, NULL, '2026-11-27 09:59:37.929953+00', '2026-11-27 09:59:37.929953+00'),
	(4, 'BATCH-2026-XLR02', 2, '2026-11-15', NULL, NULL, 40.00, 40.00, 0.00, NULL, 0, 'growing', NULL, NULL, '2026-11-27 09:59:37.929953+00', '2026-11-27 09:59:37.929953+00'),
	(5, 'BATCH-2026-CNG01', 3, '2026-10-26', '2026-11-23', '2026-11-27', 15.00, 0.00, 0.00, 'https://farmly.vn/trace/BATCH-2026-CNG01', 22, 'sold_out', NULL, NULL, '2026-11-27 09:59:37.929953+00', '2026-11-27 09:59:37.929953+00'),
	(6, 'BATCH-2026-CNG02', 3, '2026-11-01', '2026-11-27', '2026-12-01', 35.00, 35.00, 0.00, 'https://farmly.vn/trace/BATCH-2026-CNG02', 1, 'in_stock', NULL, NULL, '2026-11-27 09:59:37.929953+00', '2026-11-27 09:59:37.929953+00'),
	(7, 'BATCH-2026-CCB00', 4, '2026-09-23', '2026-11-18', '2026-11-26', 10.00, 3.00, 0.00, 'https://farmly.vn/trace/BATCH-2026-CCB00', 9, 'in_stock', NULL, NULL, '2026-11-27 09:59:37.929953+00', '2026-11-27 09:59:37.929953+00'),
	(8, 'BATCH-2026-CCB01', 4, '2026-09-28', '2026-11-24', '2026-12-01', 25.00, 12.00, 0.00, 'https://farmly.vn/trace/BATCH-2026-CCB01', 19, 'in_stock', NULL, NULL, '2026-11-27 09:59:37.929953+00', '2026-11-27 09:59:37.929953+00'),
	(9, 'BATCH-2026-CCB02', 4, '2026-10-03', '2026-11-27', '2026-12-04', 40.00, 40.00, 0.00, 'https://farmly.vn/trace/BATCH-2026-CCB02', 2, 'in_stock', NULL, NULL, '2026-11-27 09:59:37.929953+00', '2026-11-27 09:59:37.929953+00'),
	(12, 'BATCH-2026-DTN01', 7, '2026-09-08', '2026-11-27', '2026-11-29', 20.00, 15.00, 0.00, 'https://farmly.vn/trace/BATCH-2026-DTN01', 30, 'in_stock', 95000.00, '2026-11-28 03:59:37.929953+00', '2026-11-27 09:59:37.929953+00', '2026-11-27 09:59:37.929953+00'),
	(11, 'BATCH-2026-DLB01', 6, '2026-10-13', '2026-11-26', '2026-12-02', 30.00, 22.00, 1.00, 'https://farmly.vn/trace/BATCH-2026-DLB01', 11, 'in_stock', NULL, NULL, '2026-11-27 09:59:37.929953+00', '2026-11-27 23:12:00.273401+00'),
	(1, 'BATCH-2026-CBX01', 1, '2026-10-30', '2026-11-25', '2026-11-29', 20.00, 2.00, 0.00, 'https://farmly.vn/trace/BATCH-2026-CBX01', 19, 'in_stock', 25000.00, '2026-11-28 09:59:37.929953+00', '2026-11-27 09:59:37.929953+00', '2026-11-28 00:40:03.406376+00'),
	(10, 'BATCH-2026-CRB01', 5, '2026-09-18', '2026-11-26', '2026-12-06', 50.00, 38.00, 2.00, 'https://farmly.vn/trace/BATCH-2026-CRB01', 6, 'in_stock', NULL, NULL, '2026-11-27 09:59:37.929953+00', '2026-12-02 11:08:08.972462+00');


--
-- Data for Name: carts; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO "public"."carts" ("id", "user_id", "guest_token", "created_at", "updated_at") VALUES
	(1, '11111111-1111-1111-1111-111111111106', NULL, '2026-11-27 09:59:37.929953+00', '2026-11-27 09:59:37.929953+00'),
	(2, NULL, 'guest_token_demo_farmly_2026_abc123', '2026-11-27 09:59:37.929953+00', '2026-11-27 09:59:37.929953+00'),
	(3, NULL, '5bb2f61ff4394dd893679c348fc85a08', '2026-11-27 11:58:19.852389+00', '2026-11-27 11:58:19.852389+00'),
	(4, NULL, 'e7d17077fd80495498a4258a378137a5', '2026-11-27 11:58:27.186917+00', '2026-11-27 11:58:27.186917+00'),
	(5, 'c9b8aac8-ea26-4cc3-8518-105732f3c5c1', NULL, '2026-11-27 11:59:13.915285+00', '2026-11-27 11:59:13.915285+00'),
	(6, NULL, '1a269714d5d342b5a6657213b47407c4', '2026-11-27 12:35:19.846381+00', '2026-11-27 12:35:19.846381+00'),
	(7, 'd27a7741-b75b-441c-98a9-6379ceb09b9f', NULL, '2026-11-27 12:39:29.444255+00', '2026-11-27 12:39:29.444255+00'),
	(8, 'd81905ca-fcea-4bf0-84e4-e7393365da2e', NULL, '2026-11-27 12:47:17.009179+00', '2026-11-27 12:47:17.009179+00'),
	(9, '051177ae-5f90-45a1-aede-04b3981bbc7f', NULL, '2026-11-27 12:54:01.271836+00', '2026-11-27 12:54:01.271836+00'),
	(10, '8a8c4d59-ba48-452f-97d5-9893bf21a070', NULL, '2026-11-27 17:35:42.42462+00', '2026-11-27 17:35:42.42462+00'),
	(11, 'ede3a83d-8dd8-476c-9175-a54ed66b2de4', NULL, '2026-11-27 19:04:58.929541+00', '2026-11-27 19:04:58.929541+00');


--
-- Data for Name: cart_items; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO "public"."cart_items" ("id", "cart_id", "product_id", "quantity", "created_at") VALUES
	(1, 1, 2, 2.00, '2026-11-27 09:59:37.929953+00'),
	(2, 1, 5, 1.50, '2026-11-27 09:59:37.929953+00'),
	(3, 2, 4, 1.00, '2026-11-27 09:59:37.929953+00');


--
-- Data for Name: subscriptions; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO "public"."subscriptions" ("id", "customer_id", "package_name", "status", "start_date", "end_date", "shipping_address", "total_amount", "created_at", "updated_at") VALUES
	(1, '11111111-1111-1111-1111-111111111107', 'Gói Rau Củ Gia Đình 4 Tuần', 'active', '2026-11-20', '2026-12-18', '88 Pasteur, Phường Võ Thị Sáu, TP. Hồ Chí Minh', 960000.00, '2026-11-27 09:59:37.929953+00', '2026-11-27 09:59:37.929953+00'),
	(2, '11111111-1111-1111-1111-111111111106', 'Gói Salad Xanh Sạch 2 Tuần', 'active', '2026-11-24', '2026-12-08', '123 Nguyễn Huệ, Phường Bến Nghé, TP. Hồ Chí Minh', 440000.00, '2026-11-27 09:59:37.929953+00', '2026-11-27 09:59:37.929953+00'),
	(3, 'd81905ca-fcea-4bf0-84e4-e7393365da2e', 'Gói nông sản định kỳ (8 lần giao: 2026-11-28 → 2026-12-25)', 'pending_payment', '2026-11-28', '2026-12-25', 'Tp.HCM', 520000.00, '2026-11-27 17:48:28.057993+00', '2026-11-27 17:48:28.057993+00'),
	(4, 'd81905ca-fcea-4bf0-84e4-e7393365da2e', 'Gói nông sản định kỳ (8 lần giao: 2026-11-28 → 2026-12-25)', 'pending_payment', '2026-11-28', '2026-12-25', 'TP.hcm', 520000.00, '2026-11-27 17:55:59.945919+00', '2026-11-27 17:55:59.945919+00'),
	(5, 'd81905ca-fcea-4bf0-84e4-e7393365da2e', 'Gói nông sản định kỳ (8 lần giao: 2026-11-28 → 2026-12-25)', 'pending_payment', '2026-11-28', '2026-12-25', 'TP.hcm', 520000.00, '2026-11-27 18:08:05.289816+00', '2026-11-27 18:08:05.289816+00'),
	(6, 'd81905ca-fcea-4bf0-84e4-e7393365da2e', 'Gói nông sản định kỳ (8 lần giao: 2026-11-28 → 2026-12-25)', 'pending_payment', '2026-11-28', '2026-12-25', 'tphcm', 520000.00, '2026-11-27 18:25:26.15426+00', '2026-11-27 18:25:26.15426+00'),
	(7, 'd81905ca-fcea-4bf0-84e4-e7393365da2e', 'Gói nông sản định kỳ (8 lần giao: 2026-11-28 → 2026-12-25)', 'pending_payment', '2026-11-28', '2026-12-25', 'TP.hcm', 520000.00, '2026-11-27 18:27:31.842295+00', '2026-11-27 18:27:31.842295+00'),
	(8, 'd81905ca-fcea-4bf0-84e4-e7393365da2e', 'Gói nông sản định kỳ (8 lần giao: 2026-11-28 → 2026-12-25)', 'pending_payment', '2026-11-28', '2026-12-25', 'tphcm', 520000.00, '2026-11-27 18:28:28.822517+00', '2026-11-27 18:28:28.822517+00');


--
-- Data for Name: orders; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO "public"."orders" ("id", "order_number", "customer_id", "subscription_id", "confirmed_by", "order_type", "status", "customer_name", "customer_phone", "shipping_address", "distance_km", "shipping_fee", "total_amount", "customer_note", "expected_delivery_date", "delivered_at", "cancel_reason", "created_at", "updated_at") VALUES
	(1, 'ORD-20261127-001', '11111111-1111-1111-1111-111111111106', NULL, NULL, 'retail', 'pending', 'Nguyễn Văn An', '0901000006', '123 Nguyễn Huệ, Phường Bến Nghé, TP. Hồ Chí Minh', 2.40, 12000.00, 240000.00, 'Giao trước 10h sáng giúp mình', '2026-11-28', NULL, NULL, '2026-11-27 09:59:37.929953+00', '2026-11-27 09:59:37.929953+00'),
	(3, 'ORD-20261126-003', '11111111-1111-1111-1111-111111111108', NULL, '11111111-1111-1111-1111-111111111104', 'retail', 'shipping', 'Lê Hoàng Cường', '0901000008', '210 Điện Biên Phủ, Phường 17, TP. Hồ Chí Minh', 4.20, 21000.00, 261000.00, 'Gọi điện trước khi tới cổng', '2026-11-27', NULL, NULL, '2026-11-27 09:59:37.929953+00', '2026-11-27 09:59:37.929953+00'),
	(4, 'ORD-20261127-004', '11111111-1111-1111-1111-111111111106', NULL, '11111111-1111-1111-1111-111111111105', 'retail', 'delivered', 'Nguyễn Văn An', '0901000006', '123 Nguyễn Huệ, Phường Bến Nghé, TP. Hồ Chí Minh', 2.40, 12000.00, 177000.00, NULL, '2026-11-27', '2026-11-27 06:59:37.929953+00', NULL, '2026-11-27 09:59:37.929953+00', '2026-11-27 09:59:37.929953+00'),
	(5, 'ORD-20261127-005', '11111111-1111-1111-1111-111111111109', NULL, '11111111-1111-1111-1111-111111111104', 'retail', 'delivered', 'Võ Thị Dung', '0901000009', '56 Nguyễn Thị Minh Khai, Phường Đa Kao, TP. Hồ Chí Minh', 2.00, 10000.00, 100000.00, NULL, '2026-11-27', '2026-11-27 04:59:37.929953+00', NULL, '2026-11-27 09:59:37.929953+00', '2026-11-27 09:59:37.929953+00'),
	(6, 'ORD-20261127-7FCBB1', '051177ae-5f90-45a1-aede-04b3981bbc7f', NULL, NULL, 'retail', 'pending', 'Bùi Thành Đạt', '0346560950', '177A , đường tỉnh 826 , Ấp Xóm Chùa , Xã Tân Lân , Huyện Cần Đước , Tỉnh Long An, 14, HMC', 10.00, 50000.00, 140000.00, NULL, NULL, NULL, NULL, '2026-11-27 12:55:34.965986+00', '2026-11-27 12:55:34.965986+00'),
	(7, 'ORD-20261127-4375B8', '051177ae-5f90-45a1-aede-04b3981bbc7f', NULL, NULL, 'retail', 'pending', 'Bùi Thành Đạt', '0346560950', '177A , đường tỉnh 826 , Ấp Xóm Chùa , Xã Tân Lân , Huyện Cần Đước , Tỉnh Long An, 14, HMC', 1.00, 15000.00, 40000.00, NULL, NULL, NULL, NULL, '2026-11-27 13:00:37.882446+00', '2026-11-27 13:00:37.882446+00'),
	(8, 'ORD-20261127-33F30C', '051177ae-5f90-45a1-aede-04b3981bbc7f', NULL, NULL, 'retail', 'pending', 'Bùi Thành Đạt', '0346560950', '177A , đường tỉnh 826 , Ấp Xóm Chùa , Xã Tân Lân , Huyện Cần Đước , Tỉnh Long An, 14, HMC', 1.00, 15000.00, 50000.00, NULL, NULL, NULL, NULL, '2026-11-27 13:11:48.547402+00', '2026-11-27 13:11:48.547402+00'),
	(9, 'ORD-20261127-C3ABA5', 'd81905ca-fcea-4bf0-84e4-e7393365da2e', NULL, NULL, 'retail', 'pending', 'thuan tan', '0912345678', '31 Trần hưng đạo, Phường 15, TP. Hồ Chí Minh', 4.00, 20000.00, 290000.00, NULL, NULL, NULL, NULL, '2026-11-27 15:44:11.280587+00', '2026-11-27 15:44:11.280587+00'),
	(10, 'ORD-20261127-50DA97', 'd81905ca-fcea-4bf0-84e4-e7393365da2e', NULL, NULL, 'retail', 'cancelled', 'thuan tan', '0912345678', '31 Trần hưng đạo, Phường 15, TP. Hồ Chí Minh', 4.00, 20000.00, 45000.00, NULL, NULL, NULL, 'Khách hàng chủ động hủy đơn', '2026-11-27 15:48:42.336274+00', '2026-11-27 15:56:28.430799+00'),
	(12, 'ORD-20261127-31D21A', 'd81905ca-fcea-4bf0-84e4-e7393365da2e', NULL, NULL, 'retail', 'pending', 'thuan tan', '0912345678', '31 Trần hưng đạo, Phường 15, TP. Hồ Chí Minh', 4.00, 20000.00, 65000.00, NULL, NULL, NULL, NULL, '2026-11-27 16:01:14.470889+00', '2026-11-27 16:01:14.470889+00'),
	(13, 'ORD-20261127-2E3509', 'd81905ca-fcea-4bf0-84e4-e7393365da2e', NULL, NULL, 'retail', 'pending', 'thuan tan', '0912345678', '31 Trần hưng đạo, Phường 15, TP. Hồ Chí Minh', 4.00, 20000.00, 65000.00, NULL, NULL, NULL, NULL, '2026-11-27 16:06:17.155079+00', '2026-11-27 16:06:17.155079+00'),
	(14, 'ORD-20261127-EDF5B6', 'd81905ca-fcea-4bf0-84e4-e7393365da2e', NULL, NULL, 'retail', 'pending', 'thuan tan', '0912345678', '31 Trần hưng đạo, Phường 15, TP. Hồ Chí Minh', 4.00, 20000.00, 55000.00, NULL, NULL, NULL, NULL, '2026-11-27 16:23:44.520634+00', '2026-11-27 16:23:44.520634+00'),
	(2, 'ORD-20261127-002', '11111111-1111-1111-1111-111111111107', NULL, '11111111-1111-1111-1111-111111111104', 'retail', 'preparing', 'Trần Thị Bình', '0901000007', '88 Pasteur, Phường Võ Thị Sáu, TP. Hồ Chí Minh', 3.00, 15000.00, 150000.00, NULL, '2026-11-28', NULL, NULL, '2026-11-27 09:59:37.929953+00', '2026-11-27 19:18:04.348003+00'),
	(16, 'ORD-20261127-D9C30E', 'd81905ca-fcea-4bf0-84e4-e7393365da2e', NULL, 'ede3a83d-8dd8-476c-9175-a54ed66b2de4', 'retail', 'confirmed', 'thuan tan', '0912345678', '31 Trần hưng đạo, Phường 15, TP. Hồ Chí Minh', 4.00, 20000.00, 45000.00, NULL, NULL, NULL, NULL, '2026-11-27 17:52:25.425281+00', '2026-11-27 19:38:10.789328+00'),
	(17, 'ORD-20261127-703E4E', 'c9b8aac8-ea26-4cc3-8518-105732f3c5c1', NULL, 'd27a7741-b75b-441c-98a9-6379ceb09b9f', 'retail', 'confirmed', 'Bùi Thành Đạt', '0346560950', 'vietnam, vietnam, TP. Hồ Chí Minh', 4.00, 20000.00, 48000.00, NULL, NULL, NULL, NULL, '2026-11-27 21:17:55.527346+00', '2026-11-27 23:12:00.507739+00'),
	(15, 'ORD-20261127-C0CB58', 'c9b8aac8-ea26-4cc3-8518-105732f3c5c1', NULL, 'd27a7741-b75b-441c-98a9-6379ceb09b9f', 'retail', 'confirmed', 'Bùi Thành Đạt', '0346560950', 'vietnam, vietnam, TP. Hồ Chí Minh', 4.00, 20000.00, 80000.00, NULL, NULL, NULL, NULL, '2026-11-27 17:27:41.453752+00', '2026-11-28 00:40:03.706812+00'),
	(18, 'ORD-20261128-DCC682', 'd81905ca-fcea-4bf0-84e4-e7393365da2e', NULL, NULL, 'retail', 'pending', 'thuan tan', '0912345678', '31 Trần hưng đạo, Phường 15, TP. Hồ Chí Minh', 4.00, 20000.00, 45000.00, NULL, NULL, NULL, NULL, '2026-11-28 01:23:05.670238+00', '2026-11-28 01:23:05.670238+00'),
	(20, 'ORD-20261128-1C9CF5', 'd81905ca-fcea-4bf0-84e4-e7393365da2e', NULL, NULL, 'retail', 'pending', 'thuan tan', '0912345678', '31 Trần hưng đạo, Phường 15, TP. Hồ Chí Minh', 4.00, 20000.00, 45000.00, NULL, NULL, NULL, NULL, '2026-11-28 02:05:56.73138+00', '2026-11-28 02:05:56.73138+00'),
	(11, 'ORD-20261127-4BC9DD', 'd81905ca-fcea-4bf0-84e4-e7393365da2e', NULL, NULL, 'retail', 'cancelled', 'thuan tan', '0912345678', '31 Trần hưng đạo, Phường 15, TP. Hồ Chí Minh', 4.00, 20000.00, 45000.00, NULL, NULL, NULL, 'Nhân viên hủy đơn', '2026-11-27 15:57:49.593449+00', '2026-12-02 11:08:24.322102+00'),
	(19, 'ORD-20261128-B2B0F3', 'c9b8aac8-ea26-4cc3-8518-105732f3c5c1', NULL, 'ede3a83d-8dd8-476c-9175-a54ed66b2de4', 'retail', 'shipping', 'Bùi Thành Đạt', '0346560950', 'vietnam, vietnam, TP. Hồ Chí Minh', 4.00, 20000.00, 55000.00, NULL, NULL, NULL, NULL, '2026-11-28 01:49:37.2297+00', '2026-12-02 11:08:44.988635+00'),
	(21, 'ORD-20261202-170FDC', 'c9b8aac8-ea26-4cc3-8518-105732f3c5c1', NULL, NULL, 'retail', 'pending', 'Bùi Thành Đạt', '0346560950', 'vietnam, vietnam, TP. Hồ Chí Minh', 4.00, 20000.00, 265000.00, NULL, NULL, NULL, NULL, '2026-12-02 11:55:41.055682+00', '2026-12-02 11:55:41.055682+00');


--
-- Data for Name: order_items; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO "public"."order_items" ("id", "order_id", "product_id", "product_name", "unit_price", "quantity") VALUES
	(1, 1, 1, 'Cải bó xôi Đà Lạt', 38000.00, 6.00),
	(2, 2, 4, 'Cà chua bi hữu cơ', 45000.00, 3.00),
	(3, 3, 7, 'Dâu tây giống Nhật', 120000.00, 2.00),
	(4, 4, 4, 'Cà chua bi hữu cơ', 45000.00, 2.00),
	(5, 4, 5, 'Cà rốt baby Đà Lạt', 35000.00, 2.00),
	(6, 5, 4, 'Cà chua bi hữu cơ', 45000.00, 2.00),
	(7, 6, 4, 'Cà chua bi hữu cơ', 45000.00, 2.00),
	(8, 7, 3, 'Cải ngọt hữu cơ', 25000.00, 1.00),
	(9, 8, 5, 'Cà rốt baby Đà Lạt', 35000.00, 1.00),
	(10, 9, 4, 'Cà chua bi hữu cơ', 45000.00, 6.00),
	(11, 10, 1, 'Cải bó xôi Đà Lạt', 25000.00, 1.00),
	(12, 11, 1, 'Cải bó xôi Đà Lạt', 25000.00, 1.00),
	(13, 12, 4, 'Cà chua bi hữu cơ', 45000.00, 1.00),
	(14, 13, 4, 'Cà chua bi hữu cơ', 45000.00, 1.00),
	(15, 14, 5, 'Cà rốt baby Đà Lạt', 35000.00, 1.00),
	(16, 15, 1, 'Cải bó xôi Đà Lạt', 25000.00, 1.00),
	(17, 15, 5, 'Cà rốt baby Đà Lạt', 35000.00, 1.00),
	(18, 16, 1, 'Cải bó xôi Đà Lạt', 25000.00, 1.00),
	(19, 17, 6, 'Dưa leo baby giòn ngọt', 28000.00, 1.00),
	(20, 18, 1, 'Cải bó xôi Đà Lạt', 25000.00, 1.00),
	(21, 19, 5, 'Cà rốt baby Đà Lạt', 35000.00, 1.00),
	(22, 20, 1, 'Cải bó xôi Đà Lạt', 25000.00, 1.00),
	(23, 21, 5, 'Cà rốt baby Đà Lạt', 35000.00, 7.00);


--
-- Data for Name: complaints; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO "public"."complaints" ("id", "order_item_id", "quantity_affected", "reason", "description", "requested_resolution", "status", "refund_amount", "replacement_order_id", "sales_note", "handled_by", "created_at", "updated_at") VALUES
	(1, 6, 0.50, 'damaged', 'Có khoảng 0.5kg cà chua bi ở đáy hộp bị dập nát khi vận chuyển', 'replacement', 'resolved', 22500.00, NULL, 'Đã duyệt hoàn tiền qua PayOS', 'd27a7741-b75b-441c-98a9-6379ceb09b9f', '2026-11-27 09:59:37.929953+00', '2026-11-28 00:47:24.461699+00');


--
-- Data for Name: complaint_media; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO "public"."complaint_media" ("id", "complaint_id", "media_type", "url", "size_kb", "created_at") VALUES
	(1, 1, 'image', 'https://images.unsplash.com/photo-1592924357228-91a4daadcfea?w=600', 850, '2026-11-27 09:59:37.929953+00');


--
-- Data for Name: delivery_schedules; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO "public"."delivery_schedules" ("id", "subscription_id", "delivery_date", "status", "order_id", "created_at") VALUES
	(1, 1, '2026-11-28', 'pending', NULL, '2026-11-27 09:59:37.929953+00'),
	(2, 1, '2026-12-01', 'pending', NULL, '2026-11-27 09:59:37.929953+00'),
	(3, 2, '2026-11-28', 'pending', NULL, '2026-11-27 09:59:37.929953+00'),
	(4, 3, '2026-12-01', 'pending', NULL, '2026-11-27 17:48:28.476253+00'),
	(5, 3, '2026-12-04', 'pending', NULL, '2026-11-27 17:48:28.476253+00'),
	(6, 3, '2026-12-08', 'pending', NULL, '2026-11-27 17:48:28.476253+00'),
	(7, 3, '2026-12-11', 'pending', NULL, '2026-11-27 17:48:28.476253+00'),
	(8, 3, '2026-12-15', 'pending', NULL, '2026-11-27 17:48:28.476253+00'),
	(9, 3, '2026-12-18', 'pending', NULL, '2026-11-27 17:48:28.476253+00'),
	(10, 3, '2026-12-22', 'pending', NULL, '2026-11-27 17:48:28.476253+00'),
	(11, 3, '2026-12-25', 'pending', NULL, '2026-11-27 17:48:28.476253+00'),
	(12, 4, '2026-12-01', 'pending', NULL, '2026-11-27 17:56:00.32278+00'),
	(13, 4, '2026-12-04', 'pending', NULL, '2026-11-27 17:56:00.32278+00'),
	(14, 4, '2026-12-08', 'pending', NULL, '2026-11-27 17:56:00.32278+00'),
	(15, 4, '2026-12-11', 'pending', NULL, '2026-11-27 17:56:00.32278+00'),
	(16, 4, '2026-12-15', 'pending', NULL, '2026-11-27 17:56:00.32278+00'),
	(17, 4, '2026-12-18', 'pending', NULL, '2026-11-27 17:56:00.32278+00'),
	(18, 4, '2026-12-22', 'pending', NULL, '2026-11-27 17:56:00.32278+00'),
	(19, 4, '2026-12-25', 'pending', NULL, '2026-11-27 17:56:00.32278+00'),
	(20, 5, '2026-12-01', 'pending', NULL, '2026-11-27 18:08:05.654592+00'),
	(21, 5, '2026-12-04', 'pending', NULL, '2026-11-27 18:08:05.654592+00'),
	(22, 5, '2026-12-08', 'pending', NULL, '2026-11-27 18:08:05.654592+00'),
	(23, 5, '2026-12-11', 'pending', NULL, '2026-11-27 18:08:05.654592+00'),
	(24, 5, '2026-12-15', 'pending', NULL, '2026-11-27 18:08:05.654592+00'),
	(25, 5, '2026-12-18', 'pending', NULL, '2026-11-27 18:08:05.654592+00'),
	(26, 5, '2026-12-22', 'pending', NULL, '2026-11-27 18:08:05.654592+00'),
	(27, 5, '2026-12-25', 'pending', NULL, '2026-11-27 18:08:05.654592+00'),
	(28, 6, '2026-12-01', 'pending', NULL, '2026-11-27 18:25:26.523174+00'),
	(29, 6, '2026-12-04', 'pending', NULL, '2026-11-27 18:25:26.523174+00'),
	(30, 6, '2026-12-08', 'pending', NULL, '2026-11-27 18:25:26.523174+00'),
	(31, 6, '2026-12-11', 'pending', NULL, '2026-11-27 18:25:26.523174+00'),
	(32, 6, '2026-12-15', 'pending', NULL, '2026-11-27 18:25:26.523174+00'),
	(33, 6, '2026-12-18', 'pending', NULL, '2026-11-27 18:25:26.523174+00'),
	(34, 6, '2026-12-22', 'pending', NULL, '2026-11-27 18:25:26.523174+00'),
	(35, 6, '2026-12-25', 'pending', NULL, '2026-11-27 18:25:26.523174+00'),
	(36, 7, '2026-12-01', 'pending', NULL, '2026-11-27 18:27:32.210453+00'),
	(37, 7, '2026-12-04', 'pending', NULL, '2026-11-27 18:27:32.210453+00'),
	(38, 7, '2026-12-08', 'pending', NULL, '2026-11-27 18:27:32.210453+00'),
	(39, 7, '2026-12-11', 'pending', NULL, '2026-11-27 18:27:32.210453+00'),
	(40, 7, '2026-12-15', 'pending', NULL, '2026-11-27 18:27:32.210453+00'),
	(41, 7, '2026-12-18', 'pending', NULL, '2026-11-27 18:27:32.210453+00'),
	(42, 7, '2026-12-22', 'pending', NULL, '2026-11-27 18:27:32.210453+00'),
	(43, 7, '2026-12-25', 'pending', NULL, '2026-11-27 18:27:32.210453+00'),
	(44, 8, '2026-12-01', 'pending', NULL, '2026-11-27 18:28:29.185198+00'),
	(45, 8, '2026-12-04', 'pending', NULL, '2026-11-27 18:28:29.185198+00'),
	(46, 8, '2026-12-08', 'pending', NULL, '2026-11-27 18:28:29.185198+00'),
	(47, 8, '2026-12-11', 'pending', NULL, '2026-11-27 18:28:29.185198+00'),
	(48, 8, '2026-12-15', 'pending', NULL, '2026-11-27 18:28:29.185198+00'),
	(49, 8, '2026-12-18', 'pending', NULL, '2026-11-27 18:28:29.185198+00'),
	(50, 8, '2026-12-22', 'pending', NULL, '2026-11-27 18:28:29.185198+00'),
	(51, 8, '2026-12-25', 'pending', NULL, '2026-11-27 18:28:29.185198+00');


--
-- Data for Name: farming_logs; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO "public"."farming_logs" ("id", "batch_id", "performed_by", "stage", "title", "description", "evidence_image_url", "logged_at", "created_at") VALUES
	(1, 1, '11111111-1111-1111-1111-111111111102', 'sowing', 'Gieo hạt cải bó xôi F1', 'Gieo trên luống giá thể hữu cơ đã xử lý vôi bột', 'https://images.unsplash.com/photo-1523348837708-15d4a09cfac2?w=600', '2026-10-30 09:59:37.929953+00', '2026-11-27 09:59:37.929953+00'),
	(2, 1, '11111111-1111-1111-1111-111111111102', 'fertilizing', 'Bón thúc phân trùn quế', 'Bổ sung 15kg phân trùn quế vi sinh kết hợp tưới nhỏ giọt', 'https://images.unsplash.com/photo-1416879595882-3373a0480b5b?w=600', '2026-11-12 09:59:37.929953+00', '2026-11-27 09:59:37.929953+00'),
	(3, 1, '11111111-1111-1111-1111-111111111102', 'harvesting', 'Thu hoạch đạt chuẩn VietGAP', 'Cắt gốc lúc 5h30 sáng, làm mát sơ bộ ở 12°C', 'https://images.unsplash.com/photo-1592924357228-91a4daadcfea?w=600', '2026-11-25 09:59:37.929953+00', '2026-11-27 09:59:37.929953+00'),
	(4, 8, '11111111-1111-1111-1111-111111111103', 'sowing', 'Xuống giống cà chua bi Hà Lan', 'Trồng cây con 20 ngày tuổi vào bầu xơ dừa', 'https://images.unsplash.com/photo-1591857177580-dc82b9ac4e1e?w=600', '2026-09-28 09:59:37.929953+00', '2026-11-27 09:59:37.929953+00'),
	(5, 8, '11111111-1111-1111-1111-111111111103', 'pest_control', 'Bẫy dính vàng phòng côn trùng', 'Treo bẫy sinh học, tuyệt đối không phun thuốc hóa học', 'https://images.unsplash.com/photo-1464226184884-fa280b87c399?w=600', '2026-11-02 09:59:37.929953+00', '2026-11-27 09:59:37.929953+00'),
	(6, 8, '11111111-1111-1111-1111-111111111103', 'harvesting', 'Thu hoạch cà chua bi chín đỏ', 'Độ Brix đạt 8.2%, đóng hộp 500g và 1kg', 'https://images.unsplash.com/photo-1592924357228-91a4daadcfea?w=600', '2026-11-24 09:59:37.929953+00', '2026-11-27 09:59:37.929953+00');


--
-- Data for Name: inventory_disposals; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO "public"."inventory_disposals" ("id", "batch_id", "quantity_disposed", "reason", "note", "image_url", "disposed_by", "created_at") VALUES
	(1, 10, 2.00, 'damaged', 'Dập nát trong quá trình phân loại rửa củ', 'https://images.unsplash.com/photo-1584473457406-6240486418e9?w=600', '11111111-1111-1111-1111-111111111102', '2026-11-27 09:59:37.929953+00'),
	(2, 11, 1.00, 'rotten', 'Úng đầu cuống do độ ẩm kho lạnh cao', 'https://images.unsplash.com/photo-1584473457406-6240486418e9?w=600', '11111111-1111-1111-1111-111111111103', '2026-11-27 09:59:37.929953+00');


--
-- Data for Name: notifications; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO "public"."notifications" ("id", "user_id", "type", "title", "body", "level", "read_at", "created_at") VALUES
	(1, '11111111-1111-1111-1111-111111111104', 'NEAR_EXPIRY', 'Cảnh báo lô sắp hết hạn', 'Lô BATCH-2026-CBX01 (Cải bó xôi Đà Lạt) còn 4kg sẽ hết hạn sau 2 ngày.', 'danger', NULL, '2026-11-27 09:59:37.929953+00'),
	(2, '11111111-1111-1111-1111-111111111104', 'NEW_ORDER', 'Đơn hàng mới chờ duyệt', 'Đơn ORD-20261127-001 (240.000đ) đang chờ xác nhận xuất kho.', 'info', NULL, '2026-11-27 09:59:37.929953+00'),
	(3, '11111111-1111-1111-1111-111111111106', 'ORDER_DELIVERED', 'Giao hàng thành công', 'Đơn ORD-20261127-004 đã được giao thành công. Bạn có thể đánh giá sản phẩm ngay!', 'info', NULL, '2026-11-27 09:59:37.929953+00'),
	(4, '051177ae-5f90-45a1-aede-04b3981bbc7f', 'ORDER_CREATED', 'Đặt hàng thành công', 'Đơn hàng ORD-20261127-7FCBB1 trị giá 140.000đ đã được tiếp nhận và đang chờ xác nhận.', 'info', NULL, '2026-11-27 12:55:35.806346+00'),
	(5, '051177ae-5f90-45a1-aede-04b3981bbc7f', 'ORDER_CREATED', 'Đặt hàng thành công', 'Đơn hàng ORD-20261127-4375B8 trị giá 40.000đ đã được tiếp nhận và đang chờ xác nhận.', 'info', NULL, '2026-11-27 13:00:38.788268+00'),
	(6, '051177ae-5f90-45a1-aede-04b3981bbc7f', 'ORDER_CREATED', 'Đặt hàng thành công', 'Đơn hàng ORD-20261127-33F30C trị giá 50.000đ đã được tiếp nhận và đang chờ xác nhận.', 'info', NULL, '2026-11-27 13:11:49.331844+00'),
	(7, 'd81905ca-fcea-4bf0-84e4-e7393365da2e', 'ORDER_CREATED', 'Đặt hàng thành công', 'Đơn hàng ORD-20261127-C3ABA5 trị giá 290.000đ đã được tiếp nhận và đang chờ xác nhận.', 'info', NULL, '2026-11-27 15:44:12.250689+00'),
	(8, 'd81905ca-fcea-4bf0-84e4-e7393365da2e', 'ORDER_CREATED', 'Đặt hàng thành công', 'Đơn hàng ORD-20261127-50DA97 trị giá 45.000đ đã được tiếp nhận và đang chờ xác nhận.', 'info', NULL, '2026-11-27 15:48:43.6881+00'),
	(9, 'd81905ca-fcea-4bf0-84e4-e7393365da2e', 'ORDER_CREATED', 'Đặt hàng thành công', 'Đơn hàng ORD-20261127-4BC9DD trị giá 45.000đ đã được tiếp nhận và đang chờ xác nhận.', 'info', NULL, '2026-11-27 15:57:50.367783+00'),
	(10, 'd81905ca-fcea-4bf0-84e4-e7393365da2e', 'ORDER_CREATED', 'Đặt hàng thành công', 'Đơn hàng ORD-20261127-31D21A trị giá 65.000đ đã được tiếp nhận và đang chờ xác nhận.', 'info', NULL, '2026-11-27 16:01:15.617884+00'),
	(11, 'd81905ca-fcea-4bf0-84e4-e7393365da2e', 'ORDER_CREATED', 'Đặt hàng thành công', 'Đơn hàng ORD-20261127-2E3509 trị giá 65.000đ đã được tiếp nhận và đang chờ xác nhận.', 'info', NULL, '2026-11-27 16:06:17.860555+00'),
	(12, 'd81905ca-fcea-4bf0-84e4-e7393365da2e', 'ORDER_CREATED', 'Đặt hàng thành công', 'Đơn hàng ORD-20261127-EDF5B6 trị giá 55.000đ đã được tiếp nhận và đang chờ xác nhận.', 'info', NULL, '2026-11-27 16:23:45.266676+00'),
	(13, 'c9b8aac8-ea26-4cc3-8518-105732f3c5c1', 'ORDER_CREATED', 'Đặt hàng thành công', 'Đơn hàng ORD-20261127-C0CB58 trị giá 80.000đ đã được tiếp nhận và đang chờ xác nhận.', 'info', NULL, '2026-11-27 17:27:42.435817+00'),
	(14, 'd81905ca-fcea-4bf0-84e4-e7393365da2e', 'SUBSCRIPTION_CREATED', 'Khởi tạo gói định kỳ thành công', 'Gói "Gói nông sản định kỳ (8 lần giao: 2026-11-28 → 2026-12-25)" gồm 8 kỳ giao (tổng 520.000đ) đã được tạo. Vui lòng hoàn tất thanh toán qua VietQR để kích hoạt gói.', 'info', NULL, '2026-11-27 17:48:29.210488+00'),
	(15, 'd81905ca-fcea-4bf0-84e4-e7393365da2e', 'ORDER_CREATED', 'Đặt hàng thành công', 'Đơn hàng ORD-20261127-D9C30E trị giá 45.000đ đã được tiếp nhận và đang chờ xác nhận.', 'info', NULL, '2026-11-27 17:52:26.253822+00'),
	(16, 'd81905ca-fcea-4bf0-84e4-e7393365da2e', 'SUBSCRIPTION_CREATED', 'Khởi tạo gói định kỳ thành công', 'Gói "Gói nông sản định kỳ (8 lần giao: 2026-11-28 → 2026-12-25)" gồm 8 kỳ giao (tổng 520.000đ) đã được tạo. Vui lòng hoàn tất thanh toán qua VietQR để kích hoạt gói.', 'info', NULL, '2026-11-27 17:56:00.838879+00'),
	(17, 'd81905ca-fcea-4bf0-84e4-e7393365da2e', 'SUBSCRIPTION_CREATED', 'Khởi tạo gói định kỳ thành công', 'Gói "Gói nông sản định kỳ (8 lần giao: 2026-11-28 → 2026-12-25)" gồm 8 kỳ giao (tổng 520.000đ) đã được tạo. Vui lòng hoàn tất thanh toán qua VietQR để kích hoạt gói.', 'info', NULL, '2026-11-27 18:08:06.260462+00'),
	(18, 'd81905ca-fcea-4bf0-84e4-e7393365da2e', 'SUBSCRIPTION_CREATED', 'Khởi tạo gói định kỳ thành công', 'Gói "Gói nông sản định kỳ (8 lần giao: 2026-11-28 → 2026-12-25)" gồm 8 kỳ giao (tổng 520.000đ) đã được tạo. Vui lòng hoàn tất thanh toán qua VietQR để kích hoạt gói.', 'info', NULL, '2026-11-27 18:25:27.067231+00'),
	(19, 'd81905ca-fcea-4bf0-84e4-e7393365da2e', 'SUBSCRIPTION_CREATED', 'Khởi tạo gói định kỳ thành công', 'Gói "Gói nông sản định kỳ (8 lần giao: 2026-11-28 → 2026-12-25)" gồm 8 kỳ giao (tổng 520.000đ) đã được tạo. Vui lòng hoàn tất thanh toán qua VietQR để kích hoạt gói.', 'info', NULL, '2026-11-27 18:27:32.769606+00'),
	(20, 'd81905ca-fcea-4bf0-84e4-e7393365da2e', 'SUBSCRIPTION_CREATED', 'Khởi tạo gói định kỳ thành công', 'Gói "Gói nông sản định kỳ (8 lần giao: 2026-11-28 → 2026-12-25)" gồm 8 kỳ giao (tổng 520.000đ) đã được tạo. Vui lòng hoàn tất thanh toán qua VietQR để kích hoạt gói.', 'info', NULL, '2026-11-27 18:28:29.746898+00'),
	(21, 'd81905ca-fcea-4bf0-84e4-e7393365da2e', 'ORDER_CONFIRMED', 'Đơn hàng đã được xác nhận', 'Đơn hàng ORD-20261127-D9C30E đã được xác nhận và đang chuẩn bị đóng gói từ nông trại.', 'info', NULL, '2026-11-27 19:38:11.345024+00'),
	(22, 'c9b8aac8-ea26-4cc3-8518-105732f3c5c1', 'ORDER_CREATED', 'Đặt hàng thành công', 'Đơn hàng ORD-20261127-703E4E trị giá 48.000đ đã được tiếp nhận và đang chờ xác nhận.', 'info', NULL, '2026-11-27 21:17:56.646073+00'),
	(23, 'c9b8aac8-ea26-4cc3-8518-105732f3c5c1', 'ORDER_CONFIRMED', 'Đơn hàng đã được xác nhận', 'Đơn hàng ORD-20261127-703E4E đã được xác nhận và đang chuẩn bị đóng gói từ nông trại.', 'info', NULL, '2026-11-27 23:12:01.276914+00'),
	(24, 'c9b8aac8-ea26-4cc3-8518-105732f3c5c1', 'ORDER_CONFIRMED', 'Đơn hàng đã được xác nhận', 'Đơn hàng ORD-20261127-C0CB58 đã được xác nhận và đang chuẩn bị đóng gói từ nông trại.', 'info', NULL, '2026-11-28 00:40:04.471267+00'),
	(25, '11111111-1111-1111-1111-111111111109', 'COMPLAINT_REFUNDED', 'Đã duyệt hoàn tiền 22.500đ', 'Khiếu nại #1 cho "Cà chua bi hữu cơ" (đơn ORD-20261127-005) đã được duyệt hoàn 22.500đ (Mã GD: REFUND-CMP-1-1795826843221).', 'info', NULL, '2026-11-28 00:47:24.816279+00'),
	(26, 'd81905ca-fcea-4bf0-84e4-e7393365da2e', 'ORDER_CREATED', 'Đặt hàng thành công', 'Đơn hàng ORD-20261128-DCC682 trị giá 45.000đ đã được tiếp nhận và đang chờ xác nhận.', 'info', NULL, '2026-11-28 01:23:06.436454+00'),
	(27, 'c9b8aac8-ea26-4cc3-8518-105732f3c5c1', 'ORDER_CREATED', 'Đặt hàng thành công', 'Đơn hàng ORD-20261128-B2B0F3 trị giá 55.000đ đã được tiếp nhận và đang chờ xác nhận.', 'info', NULL, '2026-11-28 01:49:38.459758+00'),
	(28, 'd81905ca-fcea-4bf0-84e4-e7393365da2e', 'ORDER_CREATED', 'Đặt hàng thành công', 'Đơn hàng ORD-20261128-1C9CF5 trị giá 45.000đ đã được tiếp nhận và đang chờ xác nhận.', 'info', NULL, '2026-11-28 02:05:57.596639+00'),
	(29, 'c9b8aac8-ea26-4cc3-8518-105732f3c5c1', 'ORDER_CONFIRMED', 'Đơn hàng đã được xác nhận', 'Đơn hàng ORD-20261128-B2B0F3 đã được xác nhận và đang chuẩn bị đóng gói từ nông trại.', 'info', NULL, '2026-12-02 11:08:09.771436+00'),
	(30, 'c9b8aac8-ea26-4cc3-8518-105732f3c5c1', 'ORDER_CREATED', 'Đặt hàng thành công', 'Đơn hàng ORD-20261202-170FDC trị giá 265.000đ đã được tiếp nhận và đang chờ xác nhận.', 'info', NULL, '2026-12-02 11:55:46.965013+00');


--
-- Data for Name: order_details; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO "public"."order_details" ("id", "order_item_id", "batch_id", "quantity", "created_at") VALUES
	(1, 2, 8, 3.00, '2026-11-27 09:59:37.929953+00'),
	(2, 3, 12, 2.00, '2026-11-27 09:59:37.929953+00'),
	(3, 4, 8, 2.00, '2026-11-27 09:59:37.929953+00'),
	(4, 5, 10, 2.00, '2026-11-27 09:59:37.929953+00'),
	(5, 6, 8, 2.00, '2026-11-27 09:59:37.929953+00'),
	(6, 18, 1, 1.00, '2026-11-27 19:38:10.557988+00'),
	(7, 19, 11, 1.00, '2026-11-27 23:12:00.273401+00'),
	(8, 16, 1, 1.00, '2026-11-28 00:40:03.406376+00'),
	(9, 17, 10, 1.00, '2026-11-28 00:40:03.406376+00'),
	(10, 21, 10, 1.00, '2026-12-02 11:08:08.972462+00');


--
-- Data for Name: payments; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO "public"."payments" ("id", "order_id", "subscription_id", "payment_method", "payment_type", "transaction_id", "payos_order_code", "amount", "status", "qr_code_url", "gateway_response", "expires_at", "paid_at", "created_at") VALUES
	(1, 1, NULL, 'cod', 'order_payment', 'COD-20261127-001', NULL, 240000.00, 'pending', NULL, NULL, NULL, NULL, '2026-11-27 09:59:37.929953+00'),
	(2, 2, NULL, 'payos', 'order_payment', 'PAYOS-20261127-002', 20261127002, 150000.00, 'paid', NULL, NULL, NULL, '2026-11-27 05:59:37.929953+00', '2026-11-27 09:59:37.929953+00'),
	(3, 3, NULL, 'payos', 'order_payment', 'PAYOS-20261126-003', 20261126003, 261000.00, 'paid', NULL, NULL, NULL, '2026-11-26 09:59:37.929953+00', '2026-11-27 09:59:37.929953+00'),
	(4, 4, NULL, 'payos', 'order_payment', 'PAYOS-20261127-004', 20261127004, 177000.00, 'paid', NULL, NULL, NULL, '2026-11-27 03:59:37.929953+00', '2026-11-27 09:59:37.929953+00'),
	(5, 5, NULL, 'payos', 'order_payment', 'PAYOS-20261127-005', 20261127005, 100000.00, 'paid', NULL, NULL, NULL, '2026-11-27 01:59:37.929953+00', '2026-11-27 09:59:37.929953+00'),
	(6, NULL, 1, 'payos', 'subscription_payment', 'PAYOS-SUB-2026-001', 20261120001, 960000.00, 'paid', NULL, NULL, NULL, '2026-11-20 09:59:37.929953+00', '2026-11-27 09:59:37.929953+00'),
	(7, 6, NULL, 'cod', 'order_payment', NULL, NULL, 140000.00, 'pending', NULL, NULL, NULL, NULL, '2026-11-27 12:55:35.395791+00'),
	(8, 7, NULL, 'cod', 'order_payment', NULL, NULL, 40000.00, 'pending', NULL, NULL, NULL, NULL, '2026-11-27 13:00:38.328413+00'),
	(9, 8, NULL, 'cod', 'order_payment', NULL, NULL, 50000.00, 'pending', NULL, NULL, NULL, NULL, '2026-11-27 13:11:48.868961+00'),
	(10, 9, NULL, 'payos', 'order_payment', NULL, 179579424518943, 290000.00, 'pending', '00020101021238570010A000000727012700069704220113VQRQANYPT00500208QRIBFTTA530370454062900005802VN62150811FARMLY DH 96304E848', '{"bin": "970422", "amount": 290000, "qrCode": "00020101021238570010A000000727012700069704220113VQRQANYPT00500208QRIBFTTA530370454062900005802VN62150811FARMLY DH 96304E848", "status": "PENDING", "currency": "VND", "expiredAt": 1795795145, "orderCode": 179579424518943, "accountName": "BUI THANH DAT", "checkoutUrl": "https://pay.payos.vn/web/75f22291e38545c4808a5f8102717f97", "description": "FARMLY DH 9", "accountNumber": "VQRQANYPT0050", "paymentLinkId": "75f22291e38545c4808a5f8102717f97"}', '2026-11-27 15:59:05+00', NULL, '2026-11-27 15:44:11.768556+00'),
	(11, 10, NULL, 'payos', 'order_payment', NULL, 179579451668065, 45000.00, 'pending', '00020101021238570010A000000727012700069704220113VQRQANYPT53460208QRIBFTTA53037045405450005802VN62160812FARMLY DH 106304FA88', '{"bin": "970422", "amount": 45000, "qrCode": "00020101021238570010A000000727012700069704220113VQRQANYPT53460208QRIBFTTA53037045405450005802VN62160812FARMLY DH 106304FA88", "status": "PENDING", "currency": "VND", "expiredAt": 1795795416, "orderCode": 179579451668065, "accountName": "BUI THANH DAT", "checkoutUrl": "https://pay.payos.vn/web/6fc29260abf34a0396757e688d2c2d78", "description": "FARMLY DH 10", "accountNumber": "VQRQANYPT5346", "paymentLinkId": "6fc29260abf34a0396757e688d2c2d78"}', '2026-11-27 16:03:36+00', NULL, '2026-11-27 15:48:42.985317+00'),
	(12, 11, NULL, 'payos', 'order_payment', NULL, 179579506250423, 45000.00, 'pending', '00020101021238570010A000000727012700069704220113VQRQANYPU54160208QRIBFTTA53037045405450005802VN62160812FARMLY DH 116304A925', '{"bin": "970422", "amount": 45000, "qrCode": "00020101021238570010A000000727012700069704220113VQRQANYPU54160208QRIBFTTA53037045405450005802VN62160812FARMLY DH 116304A925", "status": "PENDING", "currency": "VND", "expiredAt": 1795795962, "orderCode": 179579506250423, "accountName": "BUI THANH DAT", "checkoutUrl": "https://pay.payos.vn/web/c3ff878d1d834e00825525adc8aa2d6e", "description": "FARMLY DH 11", "accountNumber": "VQRQANYPU5416", "paymentLinkId": "c3ff878d1d834e00825525adc8aa2d6e"}', '2026-11-27 16:12:42+00', NULL, '2026-11-27 15:57:49.998856+00'),
	(13, 12, NULL, 'payos', 'order_payment', NULL, 179579526790759, 65000.00, 'pending', '00020101021238570010A000000727012700069704220113VQRQANYPU85060208QRIBFTTA53037045405650005802VN62160812FARMLY DH 126304016C', '{"bin": "970422", "amount": 65000, "qrCode": "00020101021238570010A000000727012700069704220113VQRQANYPU85060208QRIBFTTA53037045405650005802VN62160812FARMLY DH 126304016C", "status": "PENDING", "currency": "VND", "expiredAt": 1795796167, "orderCode": 179579526790759, "accountName": "BUI THANH DAT", "checkoutUrl": "https://pay.payos.vn/web/7a5e403b5f89407f884081f2c8a14db1", "description": "FARMLY DH 12", "accountNumber": "VQRQANYPU8506", "paymentLinkId": "7a5e403b5f89407f884081f2c8a14db1"}', '2026-11-27 16:16:07+00', NULL, '2026-11-27 16:01:15.224845+00'),
	(14, 13, NULL, 'payos', 'order_payment', NULL, 179579557053498, 65000.00, 'pending', '00020101021238570010A000000727012700069704220113VQRQANYPV14900208QRIBFTTA53037045405650005802VN62160812FARMLY DH 1363048DE3', '{"bin": "970422", "amount": 65000, "qrCode": "00020101021238570010A000000727012700069704220113VQRQANYPV14900208QRIBFTTA53037045405650005802VN62160812FARMLY DH 1363048DE3", "status": "PENDING", "currency": "VND", "expiredAt": 1795796470, "orderCode": 179579557053498, "accountName": "BUI THANH DAT", "checkoutUrl": "https://pay.payos.vn/web/c8f7ee4843a6478f93ef078f0c1d5f81", "description": "FARMLY DH 13", "accountNumber": "VQRQANYPV1490", "paymentLinkId": "c8f7ee4843a6478f93ef078f0c1d5f81"}', '2026-11-27 16:21:10+00', NULL, '2026-11-27 16:06:17.501247+00'),
	(15, 14, NULL, 'payos', 'order_payment', NULL, 179579987262278, 55000.00, 'pending', '00020101021238570010A000000727012700069704220113VQRQANYQE41560208QRIBFTTA53037045405550005802VN62160812FARMLY DH 1463048507', '{"bin": "970422", "amount": 55000, "qrCode": "00020101021238570010A000000727012700069704220113VQRQANYQE41560208QRIBFTTA53037045405550005802VN62160812FARMLY DH 1463048507", "status": "PENDING", "currency": "VND", "expiredAt": 1795800772, "orderCode": 179579987262278, "accountName": "BUI THANH DAT", "checkoutUrl": "https://pay.payos.vn/web/0ff19002839842359ba4689158c87dc9", "description": "FARMLY DH 14", "accountNumber": "VQRQANYQE4156", "paymentLinkId": "0ff19002839842359ba4689158c87dc9"}', '2026-11-27 17:32:52+00', NULL, '2026-11-27 16:23:44.889982+00'),
	(16, 15, NULL, 'payos', 'order_payment', NULL, 179580046285146, 80000.00, 'pending', '00020101021238570010A000000727012700069704220113VQRQANYQE81480208QRIBFTTA53037045405800005802VN62160812FARMLY DH 1563043EC1', '{"bin": "970422", "amount": 80000, "qrCode": "00020101021238570010A000000727012700069704220113VQRQANYQE81480208QRIBFTTA53037045405800005802VN62160812FARMLY DH 1563043EC1", "status": "PENDING", "currency": "VND", "expiredAt": 1795801362, "orderCode": 179580046285146, "accountName": "BUI THANH DAT", "checkoutUrl": "https://pay.payos.vn/web/e63010514dd848018c03100caf973b67", "description": "FARMLY DH 15", "accountNumber": "VQRQANYQE8148", "paymentLinkId": "e63010514dd848018c03100caf973b67"}', '2026-11-27 17:42:42+00', NULL, '2026-11-27 17:27:42.016082+00'),
	(17, NULL, 3, 'payos', 'subscription_payment', NULL, NULL, 520000.00, 'pending', NULL, NULL, NULL, NULL, '2026-11-27 17:48:28.75091+00'),
	(18, 16, NULL, 'payos', 'order_payment', NULL, 179580193828539, 45000.00, 'pending', '00020101021238570010A000000727012700069704220113VQRQANYQD06380208QRIBFTTA53037045405450005802VN62160812FARMLY DH 166304E81E', '{"bin": "970422", "amount": 45000, "qrCode": "00020101021238570010A000000727012700069704220113VQRQANYQD06380208QRIBFTTA53037045405450005802VN62160812FARMLY DH 166304E81E", "status": "PENDING", "currency": "VND", "expiredAt": 1795802838, "orderCode": 179580193828539, "accountName": "BUI THANH DAT", "checkoutUrl": "https://pay.payos.vn/web/a2b5774cbc4a418c974c6f9f05194bb5", "description": "FARMLY DH 16", "accountNumber": "VQRQANYQD0638", "paymentLinkId": "a2b5774cbc4a418c974c6f9f05194bb5"}', '2026-11-27 18:07:18+00', NULL, '2026-11-27 17:52:25.89246+00'),
	(19, NULL, 4, 'payos', 'subscription_payment', NULL, NULL, 520000.00, 'pending', NULL, NULL, NULL, NULL, '2026-11-27 17:56:00.491986+00'),
	(20, NULL, 5, 'payos', 'subscription_payment', NULL, NULL, 520000.00, 'pending', NULL, NULL, NULL, NULL, '2026-11-27 18:08:05.845596+00'),
	(21, NULL, 6, 'payos', 'subscription_payment', NULL, NULL, 520000.00, 'pending', NULL, NULL, NULL, NULL, '2026-11-27 18:25:26.703579+00'),
	(22, NULL, 7, 'payos', 'subscription_payment', NULL, NULL, 520000.00, 'pending', NULL, NULL, NULL, NULL, '2026-11-27 18:27:32.395195+00'),
	(23, NULL, 8, 'payos', 'subscription_payment', NULL, 179580410266393, 520000.00, 'pending', '00020101021238570010A000000727012700069704220113VQRQANYQG38280208QRIBFTTA530370454065200005802VN62160812FARMLY GOI 8630457A8', '{"bin": "970422", "amount": 520000, "qrCode": "00020101021238570010A000000727012700069704220113VQRQANYQG38280208QRIBFTTA530370454065200005802VN62160812FARMLY GOI 8630457A8", "status": "PENDING", "currency": "VND", "expiredAt": 1795805002, "orderCode": 179580410266393, "accountName": "BUI THANH DAT", "checkoutUrl": "https://pay.payos.vn/web/940ef40b172f49808d2f3bfc60abb45c", "description": "FARMLY GOI 8", "accountNumber": "VQRQANYQG3828", "paymentLinkId": "940ef40b172f49808d2f3bfc60abb45c"}', '2026-11-27 18:43:22+00', NULL, '2026-11-27 18:28:29.36835+00'),
	(24, 17, NULL, 'payos', 'order_payment', NULL, 179581608941590, 48000.00, 'pending', '00020101021238570010A000000727012700069704220113VQRQANYQL83580208QRIBFTTA53037045405480005802VN62160812FARMLY DH 176304DAE3', '{"bin": "970422", "amount": 48000, "qrCode": "00020101021238570010A000000727012700069704220113VQRQANYQL83580208QRIBFTTA53037045405480005802VN62160812FARMLY DH 176304DAE3", "status": "PENDING", "currency": "VND", "expiredAt": 1795816989, "orderCode": 179581608941590, "accountName": "BUI THANH DAT", "checkoutUrl": "https://pay.payos.vn/web/742dc6833f094a98a5c815b60d94d339", "description": "FARMLY DH 17", "accountNumber": "VQRQANYQL8358", "paymentLinkId": "742dc6833f094a98a5c815b60d94d339"}', '2026-11-27 22:03:09+00', NULL, '2026-11-27 21:17:56.109695+00'),
	(25, 5, NULL, 'payos', 'refund', 'REFUND-CMP-1-1795826843221', NULL, 22500.00, 'refunded', NULL, '{"source": "complaint_resolution", "complaint_id": 1, "original_payos_order_code": 20261127005}', NULL, '2026-11-28 00:47:23.221+00', '2026-11-28 00:47:24.17069+00'),
	(26, 18, NULL, 'payos', 'order_payment', NULL, 179582897861928, 45000.00, 'pending', '00020101021238570010A000000727012700069704220113VQRQANYRR61600208QRIBFTTA53037045405450005802VN62160812FARMLY DH 1863048A34', '{"bin": "970422", "amount": 45000, "qrCode": "00020101021238570010A000000727012700069704220113VQRQANYRR61600208QRIBFTTA53037045405450005802VN62160812FARMLY DH 1863048A34", "status": "PENDING", "currency": "VND", "expiredAt": 1795829878, "orderCode": 179582897861928, "accountName": "BUI THANH DAT", "checkoutUrl": "https://pay.payos.vn/web/8d5c483df93e409a8ae6de243f2f1bf9", "description": "FARMLY DH 18", "accountNumber": "VQRQANYRR6160", "paymentLinkId": "8d5c483df93e409a8ae6de243f2f1bf9"}', '2026-11-28 01:37:58+00', NULL, '2026-11-28 01:23:06.097878+00'),
	(27, 19, NULL, 'payos', 'order_payment', NULL, 179583057940250, 55000.00, 'pending', '00020101021238570010A000000727012700069704220113VQRQANYSD71240208QRIBFTTA53037045405550005802VN62160812FARMLY DH 196304DD73', '{"bin": "970422", "amount": 55000, "qrCode": "00020101021238570010A000000727012700069704220113VQRQANYSD71240208QRIBFTTA53037045405550005802VN62160812FARMLY DH 196304DD73", "status": "PENDING", "currency": "VND", "expiredAt": 1795831479, "orderCode": 179583057940250, "accountName": "BUI THANH DAT", "checkoutUrl": "https://pay.payos.vn/web/47f4457d493243339b3fe1f90221f51e", "description": "FARMLY DH 19", "accountNumber": "VQRQANYSD7124", "paymentLinkId": "47f4457d493243339b3fe1f90221f51e"}', '2026-11-28 02:04:39+00', NULL, '2026-11-28 01:49:37.817284+00'),
	(28, 20, NULL, 'payos', 'order_payment', NULL, 179583155658845, 45000.00, 'pending', '00020101021238570010A000000727012700069704220113VQRQANYSL63720208QRIBFTTA53037045405450005802VN62160812FARMLY DH 2063041210', '{"bin": "970422", "amount": 45000, "qrCode": "00020101021238570010A000000727012700069704220113VQRQANYSL63720208QRIBFTTA53037045405450005802VN62160812FARMLY DH 2063041210", "status": "PENDING", "currency": "VND", "expiredAt": 1795832456, "orderCode": 179583155658845, "accountName": "BUI THANH DAT", "checkoutUrl": "https://pay.payos.vn/web/20903cb48ebc41108601286d42def3a5", "description": "FARMLY DH 20", "accountNumber": "VQRQANYSL6372", "paymentLinkId": "20903cb48ebc41108601286d42def3a5"}', '2026-11-28 02:20:56+00', NULL, '2026-11-28 02:05:57.224437+00'),
	(29, 21, NULL, 'cod', 'order_payment', NULL, NULL, 265000.00, 'pending', NULL, NULL, NULL, NULL, '2026-12-02 11:55:46.372414+00');


--
-- Data for Name: product_images; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO "public"."product_images" ("id", "product_id", "image_url", "is_primary", "display_order", "created_at", "deleted_at") VALUES
	(1, 1, 'https://images.unsplash.com/photo-1576045057995-568f588f82fb?w=600', true, 1, '2026-11-27 09:59:37.929953+00', NULL),
	(2, 2, 'https://images.unsplash.com/photo-1622206151226-18ca2c9ab4a1?w=600', true, 1, '2026-11-27 09:59:37.929953+00', NULL),
	(3, 3, 'https://images.unsplash.com/photo-1518977676601-b53f82aba655?w=600', true, 1, '2026-11-27 09:59:37.929953+00', NULL),
	(4, 4, 'https://images.unsplash.com/photo-1546094096-0df4bcaaa337?w=600', true, 1, '2026-11-27 09:59:37.929953+00', NULL),
	(5, 5, 'https://images.unsplash.com/photo-1598170845058-32b9d6a5da37?w=600', true, 1, '2026-11-27 09:59:37.929953+00', NULL),
	(6, 6, 'https://images.unsplash.com/photo-1449300079323-02e209d9d3a6?w=600', true, 1, '2026-11-27 09:59:37.929953+00', NULL),
	(7, 7, 'https://images.unsplash.com/photo-1464965911861-746a04b4bca6?w=600', true, 1, '2026-11-27 09:59:37.929953+00', NULL),
	(8, 8, 'https://images.unsplash.com/photo-1504545102780-26774c1bb073?w=600', true, 1, '2026-11-27 09:59:37.929953+00', NULL);


--
-- Data for Name: quality_certifications; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO "public"."quality_certifications" ("id", "product_id", "cert_name", "cert_number", "issued_by", "issue_date", "expiry_date", "file_url", "created_at", "deleted_at") VALUES
	(1, 1, 'Chứng nhận VietGAP Trồng trọt', 'VG-2026-00192', 'Trung tâm Chất lượng Nông lâm thủy sản', '2026-08-29', '2027-08-29', 'https://example.com/certs/vietgap-rau.pdf', '2026-11-27 09:59:37.929953+00', NULL),
	(2, 4, 'Chứng nhận VietGAP Rau quả', 'VG-2026-00205', 'Trung tâm Chất lượng Nông lâm thủy sản', '2026-09-28', '2027-09-28', 'https://example.com/certs/vietgap-cachua.pdf', '2026-11-27 09:59:37.929953+00', NULL),
	(3, 7, 'Chứng nhận GlobalGAP', 'GG-2026-88412', 'Tổ chức Control Union Việt Nam', '2026-10-13', '2027-10-13', 'https://example.com/certs/globalgap-dautay.pdf', '2026-11-27 09:59:37.929953+00', NULL);


--
-- Data for Name: reviews; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO "public"."reviews" ("id", "user_id", "product_id", "order_item_id", "rating", "comment", "created_at", "deleted_at") VALUES
	(1, '11111111-1111-1111-1111-111111111106', 4, 4, 5, 'Cà chua bi rất ngọt, trái tươi đều, quét QR xem được rõ ngày thu hoạch.', '2026-11-27 09:59:37.929953+00', NULL),
	(2, '11111111-1111-1111-1111-111111111106', 5, 5, 5, 'Cà rốt baby giòn, rửa sạch sẵn rất tiện nấu cho bé.', '2026-11-27 09:59:37.929953+00', NULL);


--
-- Data for Name: settings; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO "public"."settings" ("key", "value", "updated_at") VALUES
	('expiry_warning_days', '2', '2026-11-25 10:42:19.245639+00'),
	('shipping_fee_per_km', '5000', '2026-11-25 10:42:19.245639+00'),
	('farm_latitude', '10.7769', '2026-11-25 10:42:19.245639+00'),
	('farm_longitude', '106.7009', '2026-11-25 10:42:19.245639+00');


--
-- Data for Name: subscription_items; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO "public"."subscription_items" ("id", "subscription_id", "product_id", "quantity", "unit_price") VALUES
	(1, 1, 1, 1.50, 38000.00),
	(2, 1, 4, 1.00, 45000.00),
	(3, 2, 2, 2.00, 32000.00),
	(4, 2, 6, 1.00, 28000.00),
	(5, 3, 4, 1.00, 45000.00),
	(6, 4, 4, 1.00, 45000.00),
	(7, 5, 4, 1.00, 45000.00),
	(8, 6, 4, 1.00, 45000.00),
	(9, 7, 4, 1.00, 45000.00),
	(10, 8, 4, 1.00, 45000.00);


--
-- Data for Name: buckets; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--

INSERT INTO "storage"."buckets" ("id", "name", "owner", "created_at", "updated_at", "public", "avif_autodetection", "file_size_limit", "allowed_mime_types", "owner_id", "type", "versioning_status", "lifecycle_configuration", "lifecycle_configuration_generation") VALUES
	('products', 'products', NULL, '2026-11-25 10:46:35.800468+00', '2026-11-25 10:46:35.800468+00', true, false, NULL, NULL, NULL, 'STANDARD', 'DISABLED', NULL, NULL),
	('farming_logs', 'farming_logs', NULL, '2026-11-25 10:46:47.767027+00', '2026-11-25 10:46:47.767027+00', true, false, NULL, NULL, NULL, 'STANDARD', 'DISABLED', NULL, NULL),
	('complaints', 'complaints', NULL, '2026-11-25 10:47:03.010272+00', '2026-11-25 10:47:03.010272+00', true, false, NULL, NULL, NULL, 'STANDARD', 'DISABLED', NULL, NULL);


--
-- Data for Name: bucket_lifecycle_states; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--



--
-- Data for Name: buckets_analytics; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--



--
-- Data for Name: buckets_vectors; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--



--
-- Data for Name: lifecycle_abandoned_artifacts; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--



--
-- Data for Name: objects; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--



--
-- Data for Name: s3_multipart_uploads; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--



--
-- Data for Name: s3_multipart_uploads_parts; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--



--
-- Data for Name: vector_indexes; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--



--
-- Name: refresh_tokens_id_seq; Type: SEQUENCE SET; Schema: auth; Owner: supabase_auth_admin
--

SELECT pg_catalog.setval('"auth"."refresh_tokens_id_seq"', 75, true);


--
-- Name: activity_logs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('"public"."activity_logs_id_seq"', 80, true);


--
-- Name: addresses_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('"public"."addresses_id_seq"', 11, true);


--
-- Name: batches_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('"public"."batches_id_seq"', 12, true);


--
-- Name: cart_items_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('"public"."cart_items_id_seq"', 35, true);


--
-- Name: carts_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('"public"."carts_id_seq"', 11, true);


--
-- Name: categories_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('"public"."categories_id_seq"', 4, true);


--
-- Name: complaint_media_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('"public"."complaint_media_id_seq"', 1, true);


--
-- Name: complaints_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('"public"."complaints_id_seq"', 1, true);


--
-- Name: delivery_schedules_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('"public"."delivery_schedules_id_seq"', 51, true);


--
-- Name: farming_logs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('"public"."farming_logs_id_seq"', 6, true);


--
-- Name: inventory_disposals_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('"public"."inventory_disposals_id_seq"', 2, true);


--
-- Name: notifications_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('"public"."notifications_id_seq"', 30, true);


--
-- Name: order_details_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('"public"."order_details_id_seq"', 10, true);


--
-- Name: order_items_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('"public"."order_items_id_seq"', 23, true);


--
-- Name: orders_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('"public"."orders_id_seq"', 21, true);


--
-- Name: payments_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('"public"."payments_id_seq"', 29, true);


--
-- Name: product_images_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('"public"."product_images_id_seq"', 8, true);


--
-- Name: products_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('"public"."products_id_seq"', 9, true);


--
-- Name: quality_certifications_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('"public"."quality_certifications_id_seq"', 3, true);


--
-- Name: reviews_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('"public"."reviews_id_seq"', 2, true);


--
-- Name: subscription_items_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('"public"."subscription_items_id_seq"', 10, true);


--
-- Name: subscriptions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('"public"."subscriptions_id_seq"', 8, true);


--
-- PostgreSQL database dump complete
--

-- \unrestrict ZPdij1HZH4JWb4t7uNzzRpcobDnjZw8y6fcCzdtZVtWDcAxRaTphgwL9gPBYb2k

RESET ALL;
