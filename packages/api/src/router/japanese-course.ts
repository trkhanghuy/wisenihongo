import type { TRPCRouterRecord } from "@trpc/server";
import { TRPCError } from "@trpc/server";
import { z } from "zod";

import { isomorphicProtectedProcedure, publicProcedure } from "../trpc";

const API_BASE_URL = "http://localhost:8080";

export const japaneseCourseRouter = {
  // ===== LIST =====
  list: publicProcedure
    .input(z.object({ level: z.string().optional() }))
    .query(async ({ input }) => {
      try {
        const params = new URLSearchParams();
        if (input.level) params.set("level", input.level);

        const res = await fetch(
          `${API_BASE_URL}/api/japanese/courses?${params.toString()}`,
        );
        if (!res.ok) throw new Error("Failed to fetch courses");
        return await res.json();
      } catch (error) {
        console.error("[japaneseCourse.list]", error);
        return [];
      }
    }),

  // ===== BY ID =====
  byId: publicProcedure
    .input(z.object({ id: z.number() }))
    .query(async ({ input }) => {
      try {
        const res = await fetch(
          `${API_BASE_URL}/api/japanese/courses/${input.id}`,
        );
        if (res.status === 404)
          throw new TRPCError({
            code: "NOT_FOUND",
            message: "Course not found",
          });
        if (!res.ok) throw new Error("Failed to fetch course");
        return await res.json();
      } catch (error) {
        if (error instanceof TRPCError) throw error;
        throw new TRPCError({
          code: "INTERNAL_SERVER_ERROR",
          message: "Failed to fetch course",
        });
      }
    }),

  // ===== ENROLL =====
  enroll: isomorphicProtectedProcedure
    .input(z.object({ courseId: z.number(), userId: z.string() }))
    .mutation(async ({ input, ctx }) => {
      try {
        const headers: HeadersInit = { "Content-Type": "application/json" };
        if (ctx.token) headers.Authorization = ctx.token;

        const res = await fetch(
          `${API_BASE_URL}/api/japanese/courses/${input.courseId}/enroll`,
          {
            method: "POST",
            headers,
            body: JSON.stringify({ userId: input.userId }),
          },
        );

        if (res.status === 409) {
          // Already enrolled — trả về success thay vì throw
          return { enrolled: true, alreadyEnrolled: true };
        }
        if (!res.ok) throw new Error("Failed to enroll");
        return await res.json();
      } catch (error) {
        throw new TRPCError({
          code: "INTERNAL_SERVER_ERROR",
          message: "Failed to enroll in course",
        });
      }
    }),

  // ===== MY ENROLLMENTS =====
  myEnrollments: isomorphicProtectedProcedure
    .input(z.object({ userId: z.string() }))
    .query(async ({ input }) => {
      try {
        const res = await fetch(
          `${API_BASE_URL}/api/japanese/courses/my-enrollments?userId=${input.userId}`,
        );
        if (!res.ok) throw new Error("Failed to fetch enrollments");
        return await res.json();
      } catch (error) {
        console.error("[japaneseCourse.myEnrollments]", error);
        return [];
      }
    }),

  // ===== CHECK ACCESS =====
  checkAccess: isomorphicProtectedProcedure
    .input(z.object({ courseId: z.number(), userId: z.string() }))
    .query(async ({ input }) => {
      try {
        const res = await fetch(
          `${API_BASE_URL}/api/japanese/courses/${input.courseId}/access?userId=${input.userId}`,
        );
        if (!res.ok) throw new Error("Failed to check access");
        return await res.json();
      } catch (error) {
        console.error("[japaneseCourse.checkAccess]", error);
        return { hasAccess: false };
      }
    }),
} satisfies TRPCRouterRecord;
