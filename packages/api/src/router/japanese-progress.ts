import type { TRPCRouterRecord } from "@trpc/server";
import { TRPCError } from "@trpc/server";
import { z } from "zod";

import { isomorphicProtectedProcedure } from "../trpc";

const API_BASE_URL = "http://localhost:8080";

export const japaneseProgressRouter = {
  // ===== USER STATS =====
  stats: isomorphicProtectedProcedure
    .input(z.object({ userId: z.string() }))
    .query(async ({ input }) => {
      try {
        const res = await fetch(
          `${API_BASE_URL}/api/japanese/progress/stats/${input.userId}`,
        );
        if (!res.ok) throw new Error("Failed to fetch progress stats");
        return await res.json();
      } catch (error) {
        console.error("[japaneseProgress.stats]", error);
        // Trả về default nếu lỗi thay vì crash
        return {
          kanjiLearned: 0,
          totalXp: 0,
          currentStreak: 0,
          dueCount: 0,
          lastStudyDate: null,
        };
      }
    }),

  // ===== HISTORY =====
  history: isomorphicProtectedProcedure
    .input(z.object({ userId: z.string() }))
    .query(async ({ input }) => {
      try {
        const res = await fetch(
          `${API_BASE_URL}/api/japanese/progress/history/${input.userId}`,
        );
        if (!res.ok) throw new Error("Failed to fetch history");
        return await res.json();
      } catch (error) {
        console.error("[japaneseProgress.history]", error);
        return [];
      }
    }),

  // ===== RESET KANJI =====
  resetKanji: isomorphicProtectedProcedure
    .input(z.object({ userId: z.string(), kanjiId: z.number() }))
    .mutation(async ({ input, ctx }) => {
      try {
        const headers: HeadersInit = {};
        if (ctx.token) headers.Authorization = ctx.token;

        const res = await fetch(
          `${API_BASE_URL}/api/japanese/progress/${input.userId}/kanji/${input.kanjiId}`,
          { method: "DELETE", headers },
        );
        if (res.status === 404) {
          throw new TRPCError({
            code: "NOT_FOUND",
            message: "Progress record not found",
          });
        }
        if (!res.ok) throw new Error("Failed to reset progress");
        return await res.json();
      } catch (error) {
        if (error instanceof TRPCError) throw error;
        throw new TRPCError({
          code: "INTERNAL_SERVER_ERROR",
          message: "Failed to reset kanji progress",
        });
      }
    }),
} satisfies TRPCRouterRecord;
