import type { TRPCRouterRecord } from "@trpc/server";
import { TRPCError } from "@trpc/server";
import { z } from "zod";

import { isomorphicProtectedProcedure, publicProcedure } from "../trpc";

const API_BASE_URL = "http://localhost:8080";

export const japaneseKanjiRouter = {
  // ===== LIST / FILTER =====
  list: publicProcedure
    .input(
      z.object({
        level: z.enum(["N5", "N4", "N3", "N2", "N1"]).optional(),
        search: z.string().optional(),
      }),
    )
    .query(async ({ input }) => {
      try {
        const params = new URLSearchParams();
        if (input.level) params.set("level", input.level);
        if (input.search) params.set("search", input.search);

        const res = await fetch(
          `${API_BASE_URL}/api/japanese/kanji?${params.toString()}`,
        );
        if (!res.ok) throw new Error("Failed to fetch kanji list");
        return await res.json();
      } catch (error) {
        console.error("[japaneseKanji.list]", error);
        return [];
      }
    }),

  // ===== BY ID =====
  byId: publicProcedure
    .input(z.object({ id: z.number() }))
    .query(async ({ input }) => {
      try {
        const res = await fetch(
          `${API_BASE_URL}/api/japanese/kanji/${input.id}`,
        );
        if (res.status === 404)
          throw new TRPCError({
            code: "NOT_FOUND",
            message: "Kanji not found",
          });
        if (!res.ok) throw new Error("Failed to fetch kanji");
        return await res.json();
      } catch (error) {
        if (error instanceof TRPCError) throw error;
        throw new TRPCError({
          code: "INTERNAL_SERVER_ERROR",
          message: "Failed to fetch kanji",
        });
      }
    }),

  // ===== BY CHARACTER =====
  byCharacter: publicProcedure
    .input(z.object({ character: z.string() }))
    .query(async ({ input }) => {
      try {
        const res = await fetch(
          `${API_BASE_URL}/api/japanese/kanji/character/${encodeURIComponent(input.character)}`,
        );
        if (res.status === 404)
          throw new TRPCError({
            code: "NOT_FOUND",
            message: "Kanji not found",
          });
        if (!res.ok) throw new Error("Failed to fetch kanji");
        return await res.json();
      } catch (error) {
        if (error instanceof TRPCError) throw error;
        throw new TRPCError({
          code: "INTERNAL_SERVER_ERROR",
          message: "Failed to fetch kanji by character",
        });
      }
    }),

  // ===== DUE FOR REVIEW =====
  dueForReview: isomorphicProtectedProcedure
    .input(z.object({ userId: z.string() }))
    .query(async ({ input }) => {
      try {
        const res = await fetch(
          `${API_BASE_URL}/api/japanese/kanji/due?userId=${input.userId}`,
        );
        if (!res.ok) throw new Error("Failed to fetch due kanji");
        return await res.json();
      } catch (error) {
        console.error("[japaneseKanji.dueForReview]", error);
        return [];
      }
    }),

  // ===== SUBMIT REVIEW (SM-2) =====
  submitReview: isomorphicProtectedProcedure
    .input(
      z.object({
        userId: z.string(),
        kanjiId: z.number(),
        rating: z.number().min(0).max(3),
      }),
    )
    .mutation(async ({ input, ctx }) => {
      try {
        const headers: HeadersInit = { "Content-Type": "application/json" };
        if (ctx.token) headers.Authorization = ctx.token;

        const res = await fetch(`${API_BASE_URL}/api/japanese/kanji/review`, {
          method: "POST",
          headers,
          body: JSON.stringify(input),
        });
        if (!res.ok) throw new Error("Failed to submit review");
        return await res.json();
      } catch (error) {
        throw new TRPCError({
          code: "INTERNAL_SERVER_ERROR",
          message: "Failed to submit review",
        });
      }
    }),

  // ===== SUBMIT STROKE =====
  submitStroke: isomorphicProtectedProcedure
    .input(
      z.object({
        userId: z.string(),
        kanjiId: z.number(),
        score: z.number().min(0).max(1),
      }),
    )
    .mutation(async ({ input, ctx }) => {
      try {
        const headers: HeadersInit = { "Content-Type": "application/json" };
        if (ctx.token) headers.Authorization = ctx.token;

        const res = await fetch(`${API_BASE_URL}/api/japanese/kanji/stroke`, {
          method: "POST",
          headers,
          body: JSON.stringify(input),
        });
        if (!res.ok) throw new Error("Failed to submit stroke");
        return await res.json();
      } catch (error) {
        throw new TRPCError({
          code: "INTERNAL_SERVER_ERROR",
          message: "Failed to submit stroke score",
        });
      }
    }),

  // ===== SEED (admin) =====
  seed: isomorphicProtectedProcedure
    .input(z.array(z.unknown()))
    .mutation(async ({ input, ctx }) => {
      try {
        const headers: HeadersInit = { "Content-Type": "application/json" };
        if (ctx.token) headers.Authorization = ctx.token;

        const res = await fetch(`${API_BASE_URL}/api/japanese/kanji/seed`, {
          method: "POST",
          headers,
          body: JSON.stringify(input),
        });
        if (!res.ok) throw new Error("Failed to seed kanji");
        return await res.json();
      } catch (error) {
        throw new TRPCError({
          code: "INTERNAL_SERVER_ERROR",
          message: "Failed to seed kanji data",
        });
      }
    }),
} satisfies TRPCRouterRecord;
