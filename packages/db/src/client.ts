import type { ExtractTablesWithRelations } from "drizzle-orm";
import type { NeonQueryResultHKT } from "drizzle-orm/neon-serverless";
import type { PgTransaction } from "drizzle-orm/pg-core";
import { Pool } from "@neondatabase/serverless";
import { drizzle } from "drizzle-orm/neon-serverless";

import * as schema from "./schema";

const connectionString = process.env.POSTGRES_URL;
const pool = connectionString ? new Pool({ connectionString }) : undefined;

export const db = pool
  ? drizzle({ client: pool, schema, casing: "snake_case" })
  : (undefined as unknown as ReturnType<typeof drizzle>);

export type Schema = typeof schema;

export type Database = typeof db;

export type Transaction = PgTransaction<
  NeonQueryResultHKT,
  Schema,
  ExtractTablesWithRelations<Schema>
>;
