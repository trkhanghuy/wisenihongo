import { drizzle } from "drizzle-orm/neon-serverless";
import { Pool } from "@neondatabase/serverless";
import * as schema from "./packages/db/src/schema";

const connectionString = "dummy";
const pool = new Pool({ connectionString });

export const __db = drizzle({ client: pool, schema, casing: "snake_case" });
export type Database = typeof __db;
