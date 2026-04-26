import type { TRPCRouterRecord } from "@trpc/server";
import { TRPCError } from "@trpc/server";
import { z } from "zod";

import type { TRPCContext } from "../trpc";
import { protectedProcedure, publicProcedure } from "../trpc";

const API_BASE_URL = "http://localhost:8080";

export const studySetRouter = {
  popular: publicProcedure.query(async ({ ctx }) => {
    try {
      const res = await fetch(`${API_BASE_URL}/api/studysets/popular`);
      if (!res.ok) throw new Error("Failed to fetch");
      return await res.json();
    } catch (error) {
      console.error("Error fetching popular:", error);
      return [];
    }
  }),

  latest: publicProcedure.query(async ({ ctx }) => {
    try {
      const res = await fetch(`${API_BASE_URL}/api/studysets/latest`);
      if (!res.ok) throw new Error("Failed to fetch");
      return await res.json();
    } catch (error) {
      console.error("Error fetching latest:", error);
      return [];
    }
  }),

  allByUser: publicProcedure
    .input(z.object({ userId: z.string() }))
    .query(async ({ input, ctx }) => {
      try {
        const res = await fetch(
          `${API_BASE_URL}/api/studysets/user/${input.userId}`,
        );
        if (!res.ok) throw new Error("Failed to fetch");
        return await res.json();
      } catch (error) {
        console.error("Error:", error);
        return [];
      }
    }),

  byId: publicProcedure
    .input(z.object({ id: z.string() }))
    .query(async ({ input, ctx }) => {
      try {
        console.log(
          `[studySet.byId] Fetching study set ${input.id} from ${API_BASE_URL}/api/studysets/${input.id}`,
        );
        const res = await fetch(`${API_BASE_URL}/api/studysets/${input.id}`);

        console.log(
          `[studySet.byId] Response status: ${res.status} ${res.statusText}`,
        );

        if (!res.ok) {
          console.error(
            `[studySet.byId] Failed to fetch study set ${input.id}: ${res.status} ${res.statusText}`,
          );

          if (res.status === 404) {
            throw new TRPCError({
              code: "NOT_FOUND",
              message: "Study set not found",
            });
          }

          if (res.status === 403 || res.status === 401) {
            throw new TRPCError({
              code: "UNAUTHORIZED",
              message: "Unauthorized to access this study set",
            });
          }

          throw new TRPCError({
            code: "INTERNAL_SERVER_ERROR",
            message: `Failed to fetch study set: ${res.status}`,
          });
        }

        const data = await res.json();
        console.log(
          `[studySet.byId] Received raw data for study set ${input.id}:`,
          {
            id: data?.id,
            title: data?.title,
            hasUser: !!data?.user,
            hasUserId: "userId" in data,
            hasFlashcards: !!data?.flashcards,
            flashcardsCount: Array.isArray(data?.flashcards)
              ? data.flashcards.length
              : 0,
          },
        );

        if (!data?.id) {
          console.error(
            `[studySet.byId] Invalid data returned for study set ${input.id}:`,
            data,
          );
          throw new TRPCError({
            code: "NOT_FOUND",
            message: "Study set not found",
          });
        }

        // Transform flashcards để loại bỏ nested studySet object (circular reference)
        // Đảm bảo flashcards là array và có data
        let flashcards: any[] = [];

        if (Array.isArray(data.flashcards) && data.flashcards.length > 0) {
          flashcards = data.flashcards.map((fc: any, index: number) => {
            // Log từng flashcard để debug (chỉ log 2 flashcard đầu)
            if (index < 2) {
              console.log(`[studySet.byId] Flashcard ${index} structure:`, {
                id: fc?.id,
                hasTerm: "term" in (fc || {}),
                term: fc?.term,
                hasDefinition: "definition" in (fc || {}),
                definition: fc?.definition,
                hasStudySet: "studySet" in (fc || {}),
                keys: Object.keys(fc || {}),
              });
            }

            // Đảm bảo lấy term và definition đúng cách, bỏ qua nested studySet
            // Backend có thể trả về nested studySet object, cần extract đúng field
            // Ưu tiên lấy từ field trực tiếp, không cần check type quá strict
            const term = fc.term ?? fc.termText ?? "";
            const definition = fc.definition ?? fc.definitionText ?? "";

            // Convert sang string nếu không phải string
            const termStr =
              typeof term === "string" ? term : String(term || "");
            const definitionStr =
              typeof definition === "string"
                ? definition
                : String(definition || "");

            // Log nếu thiếu term hoặc definition
            if (!termStr || !definitionStr) {
              console.warn(
                `[studySet.byId] ⚠️ Flashcard ${fc?.id} missing term or definition:`,
                {
                  id: fc?.id,
                  term: termStr,
                  definition: definitionStr,
                  originalTerm: fc?.term,
                  originalDefinition: fc?.definition,
                  termType: typeof fc?.term,
                  definitionType: typeof fc?.definition,
                  allKeys: Object.keys(fc || {}),
                },
              );
            }

            // Loại bỏ nested studySet object và chỉ lấy các field cần thiết
            // Đảm bảo không include nested studySet object
            const transformedFlashcard = {
              id: fc.id,
              term: termStr,
              definition: definitionStr,
              imageUrl: fc.imageUrl || null,
              position: fc.position || 0,
              isStarred: fc.isStarred || false,
              starred: fc.isStarred || false,
              createdAt: fc.createdAt,
              updatedAt: fc.updatedAt,
            };

            // Validate: đảm bảo không có nested studySet
            if ("studySet" in transformedFlashcard) {
              delete (transformedFlashcard as any).studySet;
            }

            return transformedFlashcard;
          });

          // Filter out flashcards không có term hoặc definition (chỉ filter nếu cả hai đều empty)
          // Không filter quá strict, chỉ filter nếu cả term và definition đều rỗng
          const beforeFilter = flashcards.length;
          flashcards = flashcards.filter((fc: any) => {
            const hasTerm =
              fc.term && typeof fc.term === "string" && fc.term.trim() !== "";
            const hasDefinition =
              fc.definition &&
              typeof fc.definition === "string" &&
              fc.definition.trim() !== "";
            return hasTerm || hasDefinition; // Chỉ cần có ít nhất một trong hai
          });

          if (flashcards.length !== beforeFilter) {
            console.warn(
              `[studySet.byId] ⚠️ Filtered out ${beforeFilter - flashcards.length} flashcards without term/definition`,
            );
          }

          // Log chi tiết nếu không có flashcards sau filter
          if (flashcards.length === 0 && data.flashcards.length > 0) {
            console.error(`[studySet.byId] ❌ All flashcards filtered out!`, {
              originalCount: data.flashcards.length,
              firstFlashcard: data.flashcards[0],
              transformedFirst: data.flashcards[0]
                ? {
                    id: data.flashcards[0].id,
                    term: data.flashcards[0].term,
                    definition: data.flashcards[0].definition,
                    termType: typeof data.flashcards[0].term,
                    definitionType: typeof data.flashcards[0].definition,
                  }
                : null,
            });
          }
        } else {
          console.warn(
            `[studySet.byId] ⚠️ Flashcards is not an array or is empty:`,
            {
              isArray: Array.isArray(data.flashcards),
              type: typeof data.flashcards,
              value: data.flashcards,
            },
          );
        }

        // Log transformed flashcards để debug
        console.log(
          `[studySet.byId] Transformed ${flashcards.length} flashcards`,
        );
        if (flashcards.length > 0) {
          console.log(`[studySet.byId] First transformed flashcard:`, {
            id: flashcards[0].id,
            term: flashcards[0].term,
            definition: flashcards[0].definition,
          });
        }

        // Đảm bảo có userId và user object
        let userId: number | string | null = data.userId || null;
        let user: any = data.user || null;

        // Nếu không có user trong response, thử extract từ flashcards hoặc set null
        if (!user && !userId) {
          // Có thể study set không có user (anonymous)
          userId = null;
          user = null;
        }

        // Build response object với format đúng
        const transformedData = {
          id: data.id,
          title: data.title || "",
          description: data.description || "",
          userId: userId,
          user: user,
          flashcards: flashcards,
          viewCount: data.viewCount || 0,
          createdAt: data.createdAt,
          updatedAt: data.updatedAt,
        };

        console.log(
          `[studySet.byId] Transformed data for study set ${input.id}:`,
          {
            id: transformedData.id,
            title: transformedData.title,
            hasUser: !!transformedData.user,
            userId: transformedData.userId,
            flashcardsCount: transformedData.flashcards.length,
          },
        );

        return transformedData;
      } catch (error) {
        if (error instanceof TRPCError) {
          throw error;
        }

        console.error(
          `[studySet.byId] Error fetching study set ${input.id}:`,
          error,
        );
        throw new TRPCError({
          code: "NOT_FOUND",
          message: "Study set not found",
        });
      }
    }),

  testCards: publicProcedure
    .input(z.object({ id: z.string() }))
    .query(async ({ input, ctx }) => {
      try {
        const res = await fetch(`${API_BASE_URL}/api/studysets/${input.id}`);

        if (!res.ok) {
          if (res.status === 404) {
            throw new TRPCError({
              code: "NOT_FOUND",
              message: "Study set not found",
            });
          }
          throw new TRPCError({
            code: "INTERNAL_SERVER_ERROR",
            message: `Failed to fetch study set: ${res.status}`,
          });
        }

        const data = await res.json();
        const flashcards = data.flashcards || [];

        // Transform flashcards into test format
        const multipleChoice: any[] = [];
        const trueOrFalse: any[] = [];
        const written: any[] = [];

        flashcards.forEach((flashcard: any) => {
          // For now, put all flashcards in written array
          // You can add logic to categorize them later
          written.push({
            id: flashcard.id,
            term: flashcard.term || "",
            definition: flashcard.definition || "",
            answer: flashcard.term || "", // For true/false
          });
        });

        // Đảm bảo luôn trả về object với các array, không bao giờ undefined
        return {
          multipleChoice: multipleChoice || [],
          trueOrFalse: trueOrFalse || [],
          written: written || [],
        };
      } catch (error) {
        if (error instanceof TRPCError) {
          throw error;
        }
        throw new TRPCError({
          code: "NOT_FOUND",
          message: "Study set not found",
        });
      }
    }),

  matchCards: publicProcedure
    .input(z.object({ id: z.string() }))
    .query(async ({ input, ctx }) => {
      try {
        const res = await fetch(`${API_BASE_URL}/api/studysets/${input.id}`);

        if (!res.ok) {
          if (res.status === 404) {
            throw new TRPCError({
              code: "NOT_FOUND",
              message: "Study set not found",
            });
          }
          throw new TRPCError({
            code: "INTERNAL_SERVER_ERROR",
            message: `Failed to fetch study set: ${res.status}`,
          });
        }

        const data = await res.json();
        const rawFlashcards = data.flashcards || [];

        // Transform flashcards để đảm bảo có term và definition
        const flashcards =
          Array.isArray(rawFlashcards) && rawFlashcards.length > 0
            ? rawFlashcards.map((fc: any) => ({
                id: fc.id,
                term: fc.term || fc.termText || "",
                definition: fc.definition || fc.definitionText || "",
              }))
            : [];

        console.log(
          `[matchCards] Transformed ${flashcards.length} flashcards for study set ${input.id}`,
        );

        if (flashcards.length === 0) {
          console.warn(
            `[matchCards] ⚠️ No flashcards found for study set ${input.id}`,
          );
          return [];
        }

        // Transform flashcards into match cards (term and definition pairs)
        const cards: any[] = [];

        flashcards.forEach((flashcard: any) => {
          // Chỉ tạo cards nếu có term và definition
          if (flashcard.term && flashcard.definition) {
            // Create term card
            cards.push({
              id: `term-${flashcard.id}`,
              flashcardId: flashcard.id,
              content: flashcard.term,
              type: "term",
            });

            // Create definition card
            cards.push({
              id: `definition-${flashcard.id}`,
              flashcardId: flashcard.id,
              content: flashcard.definition,
              type: "definition",
            });
          }
        });

        console.log(`[matchCards] Created ${cards.length} match cards`);

        // Shuffle cards
        for (let i = cards.length - 1; i > 0; i--) {
          const j = Math.floor(Math.random() * (i + 1));
          [cards[i], cards[j]] = [cards[j], cards[i]];
        }

        return cards;
      } catch (error) {
        if (error instanceof TRPCError) {
          throw error;
        }
        throw new TRPCError({
          code: "NOT_FOUND",
          message: "Study set not found",
        });
      }
    }),

  learnCards: publicProcedure
    .input(z.object({ id: z.string() }))
    .query(async ({ input, ctx }) => {
      try {
        const res = await fetch(`${API_BASE_URL}/api/studysets/${input.id}`);

        if (!res.ok) {
          if (res.status === 404) {
            throw new TRPCError({
              code: "NOT_FOUND",
              message: "Study set not found",
            });
          }
          throw new TRPCError({
            code: "INTERNAL_SERVER_ERROR",
            message: `Failed to fetch study set: ${res.status}`,
          });
        }

        const data = await res.json();
        const rawFlashcards = data.flashcards || [];

        // Transform flashcards để đảm bảo có term và definition
        const flashcards =
          Array.isArray(rawFlashcards) && rawFlashcards.length > 0
            ? rawFlashcards.map((fc: any) => ({
                id: fc.id,
                term: fc.term || fc.termText || "",
                definition: fc.definition || fc.definitionText || "",
              }))
            : [];

        console.log(
          `[learnCards] Transformed ${flashcards.length} flashcards for study set ${input.id}`,
        );

        if (flashcards.length === 0) {
          console.warn(
            `[learnCards] ⚠️ No flashcards found for study set ${input.id}`,
          );
          return [];
        }

        // Transform flashcards into learn mode format with answers
        const learnCards = flashcards.map((flashcard: any) => {
          // Get all definitions as wrong answers
          const allDefinitions = flashcards
            .map((f: any) => f.definition)
            .filter((def: string) => def && def !== flashcard.definition);

          // Shuffle and take 3 wrong answers
          const wrongAnswers = allDefinitions
            .sort(() => Math.random() - 0.5)
            .slice(0, 3);

          // Combine correct answer with wrong answers and shuffle
          const answers = [flashcard.definition, ...wrongAnswers].sort(
            () => Math.random() - 0.5,
          );

          return {
            id: flashcard.id,
            term: flashcard.term || "",
            definition: flashcard.definition || "",
            answers,
          };
        });

        console.log(`[learnCards] Created ${learnCards.length} learn cards`);
        return learnCards;
      } catch (error) {
        if (error instanceof TRPCError) {
          throw error;
        }
        throw new TRPCError({
          code: "NOT_FOUND",
          message: "Study set not found",
        });
      }
    }),

  search: publicProcedure
    .input(z.object({ query: z.string() }))
    .query(async ({ input, ctx }) => {
      try {
        const res = await fetch(
          `${API_BASE_URL}/api/studysets/search?q=${encodeURIComponent(
            input.query,
          )}`,
        );
        if (!res.ok) throw new Error("Failed to fetch");
        return await res.json();
      } catch (error) {
        return [];
      }
    }),

  create: protectedProcedure
    .input(
      z.object({
        title: z.string(),
        description: z.string().optional(),
        flashcards: z.array(
          z.object({ term: z.string(), definition: z.string() }),
        ),
      }),
    )
    .mutation(async ({ input, ctx }) => {
      try {
        const headers: HeadersInit = { "Content-Type": "application/json" };
        if (ctx.token) {
          headers.Authorization = ctx.token;
        }

        const res = await fetch(`${API_BASE_URL}/api/studysets`, {
          method: "POST",
          headers,
          body: JSON.stringify(input),
        });
        if (!res.ok) throw new Error("Failed to create");
        return await res.json();
      } catch (error) {
        throw new TRPCError({
          code: "INTERNAL_SERVER_ERROR",
          message: "Failed to create study set",
        });
      }
    }),

  update: protectedProcedure
    .input(
      z.object({
        id: z.string(),
        data: z.object({
          title: z.string().optional(),
          description: z.string().optional(),
          flashcards: z
            .array(
              z.object({
                term: z.string(),
                definition: z.string(),
                position: z.number().optional(),
              }),
            )
            .optional(),
        }),
      }),
    )
    .mutation(async ({ input, ctx }) => {
      try {
        const headers: HeadersInit = { "Content-Type": "application/json" };
        if (ctx.token) {
          headers.Authorization = ctx.token;
        }

        const requestBody = {
          title: input.data.title,
          description: input.data.description || null,
          flashcards:
            input.data.flashcards?.map((fc, index) => ({
              term: fc.term,
              definition: fc.definition,
              position: fc.position ?? index,
            })) || [],
        };

        console.log("[studySet.update] Request:", {
          url: `${API_BASE_URL}/api/studysets/${input.id}`,
          method: "PUT",
          hasToken: !!ctx.token,
          body: requestBody,
        });

        const res = await fetch(`${API_BASE_URL}/api/studysets/${input.id}`, {
          method: "PUT",
          headers,
          body: JSON.stringify(requestBody),
        });

        console.log("[studySet.update] Response:", {
          status: res.status,
          statusText: res.statusText,
          ok: res.ok,
        });

        if (!res.ok) {
          const errorText = await res.text();
          console.error("[studySet.update] Error response:", errorText);
          throw new Error(`Failed to update: ${res.status} ${errorText}`);
        }

        const result = await res.json();
        console.log("[studySet.update] Success:", result);
        return result;
      } catch (error) {
        console.error("[studySet.update] Exception:", error);
        throw new TRPCError({
          code: "INTERNAL_SERVER_ERROR",
          message:
            error instanceof Error
              ? error.message
              : "Failed to update study set",
        });
      }
    }),

  delete: protectedProcedure
    .input(z.object({ id: z.string() }))
    .mutation(async ({ input, ctx }) => {
      try {
        const headers: HeadersInit = {};
        if (ctx.token) {
          headers.Authorization = ctx.token;
        }

        const res = await fetch(`${API_BASE_URL}/api/studysets/${input.id}`, {
          method: "DELETE",
          headers,
        });
        if (!res.ok) throw new Error("Failed to delete");
        return { success: true };
      } catch (error) {
        throw new TRPCError({
          code: "INTERNAL_SERVER_ERROR",
          message: "Failed to delete study set",
        });
      }
    }),
} satisfies TRPCRouterRecord;
