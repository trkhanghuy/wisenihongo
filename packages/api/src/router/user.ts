import type { TRPCRouterRecord } from "@trpc/server";
import { TRPCError } from "@trpc/server";
import { z } from "zod";

import { deleteUser, updateUser } from "@wisequiz/db/mutations";
import { getUserQuery } from "@wisequiz/db/queries";

import { protectedProcedure, publicProcedure } from "../trpc";

const API_BASE_URL = "http://localhost:8080";

export const userRouter = {
  byId: publicProcedure
    .input(z.object({ id: z.string() }))
    .query(async ({ input, ctx }) => {
      try {
        // Lấy token từ context nếu có
        const token = ctx.token;
        const headers: HeadersInit = {
          "Content-Type": "application/json",
        };

        if (token) {
          headers.Authorization = token.startsWith("Bearer ")
            ? token
            : `Bearer ${token}`;
        }

        // Gọi API backend để lấy user
        const response = await fetch(`${API_BASE_URL}/api/users/${input.id}`, {
          method: "GET",
          headers,
        });

        if (!response.ok) {
          if (response.status === 404) {
            throw new TRPCError({
              code: "NOT_FOUND",
              message: "User with provided id not found",
            });
          }
          if (response.status === 403 || response.status === 401) {
            throw new TRPCError({
              code: "UNAUTHORIZED",
              message: "Unauthorized to access this user",
            });
          }
          throw new TRPCError({
            code: "INTERNAL_SERVER_ERROR",
            message: `Failed to fetch user: ${response.status}`,
          });
        }

        const data = await response.json();

        // Transform backend user data to frontend format
        return {
          id: data.id?.toString() || input.id,
          username: data.username || "",
          email: data.email || "",
          name:
            data.firstname && data.lastname
              ? `${data.firstname} ${data.lastname}`
              : data.username || "",
          firstname: data.firstname || "",
          lastname: data.lastname || "",
          image: data.image || null,
        };
      } catch (error) {
        if (error instanceof TRPCError) {
          throw error;
        }
        throw new TRPCError({
          code: "INTERNAL_SERVER_ERROR",
          message: "Failed to fetch user",
        });
      }
    }),
  update: protectedProcedure
    .input(z.object({ image: z.string() }))
    .mutation(async ({ input, ctx }) => {
      const user = await updateUser(ctx.db, {
        ...input,
        id: ctx.session.user.id,
      });

      if (!user) {
        throw new TRPCError({
          code: "INTERNAL_SERVER_ERROR",
        });
      }

      return user;
    }),
  delete: protectedProcedure
    .input(z.object({ id: z.string() }))
    .mutation(async ({ input, ctx }) => {
      return await deleteUser(ctx.db, input.id);
    }),
} satisfies TRPCRouterRecord;
