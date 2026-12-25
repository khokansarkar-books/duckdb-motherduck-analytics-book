-- Mastering DuckDB and MotherDuck, Section 6.5 Cloud object storage
-- Listing 2 of 2 in this section, as printed in the book.

-- S3, using your existing AWS configuration
CREATE SECRET marigold_s3 (
    TYPE s3,
    PROVIDER credential_chain,
    REGION 'eu-west-1'
);

-- Azure, using your Azure login
CREATE SECRET marigold_azure (
    TYPE azure,
    PROVIDER credential_chain,
    ACCOUNT_NAME 'marigolddata'
);

-- Cloudflare R2, with explicit keys
CREATE SECRET marigold_r2 (
    TYPE r2,
    KEY_ID 'my_key_id',
    SECRET 'my_secret_key',
    ACCOUNT_ID 'my_account_id'
);
