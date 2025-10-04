DO $$
BEGIN 
    CREATE ROLE "post-vault-user" WITH LOGIN PASSWORD 'post-vault-password';
EXCEPTION WHEN DUPLICATE_OBJECT THEN
    RAISE NOTICE 'Role post-vault-user already exists, skipping';
END
$$;

GRANT CONNECT ON DATABASE "post-db" TO "post-vault-user";
GRANT ALL PRIVILEGES ON DATABASE "post-db" TO "post-vault-user";

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO "post-vault-user";
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO "post-vault-user";
GRANT USAGE ON SCHEMA public TO "post-vault-user";

ALTER DEFAULT PRIVILEGES IN SCHEMA public 
GRANT ALL ON TABLES TO "post-vault-user";

ALTER ROLE "post-vault-user" CREATEROLE;

