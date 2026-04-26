"use strict";
var __awaiter = (this && this.__awaiter) || function (thisArg, _arguments, P, generator) {
    function adopt(value) { return value instanceof P ? value : new P(function (resolve) { resolve(value); }); }
    return new (P || (P = Promise))(function (resolve, reject) {
        function fulfilled(value) { try { step(generator.next(value)); } catch (e) { reject(e); } }
        function rejected(value) { try { step(generator["throw"](value)); } catch (e) { reject(e); } }
        function step(result) { result.done ? resolve(result.value) : adopt(result.value).then(fulfilled, rejected); }
        step((generator = generator.apply(thisArg, _arguments || [])).next());
    });
};
var __generator = (this && this.__generator) || function (thisArg, body) {
    var _ = { label: 0, sent: function() { if (t[0] & 1) throw t[1]; return t[1]; }, trys: [], ops: [] }, f, y, t, g = Object.create((typeof Iterator === "function" ? Iterator : Object).prototype);
    return g.next = verb(0), g["throw"] = verb(1), g["return"] = verb(2), typeof Symbol === "function" && (g[Symbol.iterator] = function() { return this; }), g;
    function verb(n) { return function (v) { return step([n, v]); }; }
    function step(op) {
        if (f) throw new TypeError("Generator is already executing.");
        while (g && (g = 0, op[0] && (_ = 0)), _) try {
            if (f = 1, y && (t = op[0] & 2 ? y["return"] : op[0] ? y["throw"] || ((t = y["return"]) && t.call(y), 0) : y.next) && !(t = t.call(y, op[1])).done) return t;
            if (y = 0, t) op = [op[0] & 2, t.value];
            switch (op[0]) {
                case 0: case 1: t = op; break;
                case 4: _.label++; return { value: op[1], done: false };
                case 5: _.label++; y = op[1]; op = [0]; continue;
                case 7: op = _.ops.pop(); _.trys.pop(); continue;
                default:
                    if (!(t = _.trys, t = t.length > 0 && t[t.length - 1]) && (op[0] === 6 || op[0] === 2)) { _ = 0; continue; }
                    if (op[0] === 3 && (!t || (op[1] > t[0] && op[1] < t[3]))) { _.label = op[1]; break; }
                    if (op[0] === 6 && _.label < t[1]) { _.label = t[1]; t = op; break; }
                    if (t && _.label < t[2]) { _.label = t[2]; _.ops.push(op); break; }
                    if (t[2]) _.ops.pop();
                    _.trys.pop(); continue;
            }
            op = body.call(thisArg, _);
        } catch (e) { op = [6, e]; y = 0; } finally { f = t = 0; }
        if (op[0] & 5) throw op[1]; return { value: op[0] ? op[1] : void 0, done: true };
    }
};
Object.defineProperty(exports, "__esModule", { value: true });
exports.studySetRouter = void 0;
var server_1 = require("@trpc/server");
var zod_1 = require("zod");
var trpc_1 = require("../trpc");
var API_BASE_URL = "http://localhost:8080";
exports.studySetRouter = {
    popular: trpc_1.publicProcedure.query(function (_a) { return __awaiter(void 0, [_a], void 0, function (_b) {
        var res, error_1;
        var ctx = _b.ctx;
        return __generator(this, function (_c) {
            switch (_c.label) {
                case 0:
                    _c.trys.push([0, 3, , 4]);
                    return [4 /*yield*/, fetch("".concat(API_BASE_URL, "/api/studysets/popular"))];
                case 1:
                    res = _c.sent();
                    if (!res.ok)
                        throw new Error("Failed to fetch");
                    return [4 /*yield*/, res.json()];
                case 2: return [2 /*return*/, _c.sent()];
                case 3:
                    error_1 = _c.sent();
                    console.error("Error fetching popular:", error_1);
                    return [2 /*return*/, []];
                case 4: return [2 /*return*/];
            }
        });
    }); }),
    latest: trpc_1.publicProcedure.query(function (_a) { return __awaiter(void 0, [_a], void 0, function (_b) {
        var res, error_2;
        var ctx = _b.ctx;
        return __generator(this, function (_c) {
            switch (_c.label) {
                case 0:
                    _c.trys.push([0, 3, , 4]);
                    return [4 /*yield*/, fetch("".concat(API_BASE_URL, "/api/studysets/latest"))];
                case 1:
                    res = _c.sent();
                    if (!res.ok)
                        throw new Error("Failed to fetch");
                    return [4 /*yield*/, res.json()];
                case 2: return [2 /*return*/, _c.sent()];
                case 3:
                    error_2 = _c.sent();
                    console.error("Error fetching latest:", error_2);
                    return [2 /*return*/, []];
                case 4: return [2 /*return*/];
            }
        });
    }); }),
    allByUser: trpc_1.publicProcedure
        .input(zod_1.z.object({ userId: zod_1.z.string() }))
        .query(function (_a) { return __awaiter(void 0, [_a], void 0, function (_b) {
        var res, error_3;
        var input = _b.input, ctx = _b.ctx;
        return __generator(this, function (_c) {
            switch (_c.label) {
                case 0:
                    _c.trys.push([0, 3, , 4]);
                    return [4 /*yield*/, fetch("".concat(API_BASE_URL, "/api/studysets/user/").concat(input.userId))];
                case 1:
                    res = _c.sent();
                    if (!res.ok)
                        throw new Error("Failed to fetch");
                    return [4 /*yield*/, res.json()];
                case 2: return [2 /*return*/, _c.sent()];
                case 3:
                    error_3 = _c.sent();
                    console.error("Error:", error_3);
                    return [2 /*return*/, []];
                case 4: return [2 /*return*/];
            }
        });
    }); }),
    byId: trpc_1.publicProcedure
        .input(zod_1.z.object({ id: zod_1.z.string() }))
        .query(function (_a) { return __awaiter(void 0, [_a], void 0, function (_b) {
        var res, error_4;
        var input = _b.input, ctx = _b.ctx;
        return __generator(this, function (_c) {
            switch (_c.label) {
                case 0:
                    _c.trys.push([0, 3, , 4]);
                    return [4 /*yield*/, fetch("".concat(API_BASE_URL, "/api/studysets/").concat(input.id))];
                case 1:
                    res = _c.sent();
                    if (!res.ok)
                        throw new Error("Failed to fetch");
                    return [4 /*yield*/, res.json()];
                case 2: return [2 /*return*/, _c.sent()];
                case 3:
                    error_4 = _c.sent();
                    throw new server_1.TRPCError({
                        code: "NOT_FOUND",
                        message: "Study set not found",
                    });
                case 4: return [2 /*return*/];
            }
        });
    }); }),
    search: trpc_1.publicProcedure
        .input(zod_1.z.object({ query: zod_1.z.string() }))
        .query(function (_a) { return __awaiter(void 0, [_a], void 0, function (_b) {
        var res, error_5;
        var input = _b.input, ctx = _b.ctx;
        return __generator(this, function (_c) {
            switch (_c.label) {
                case 0:
                    _c.trys.push([0, 3, , 4]);
                    return [4 /*yield*/, fetch("".concat(API_BASE_URL, "/api/studysets/search?q=").concat(encodeURIComponent(input.query)))];
                case 1:
                    res = _c.sent();
                    if (!res.ok)
                        throw new Error("Failed to fetch");
                    return [4 /*yield*/, res.json()];
                case 2: return [2 /*return*/, _c.sent()];
                case 3:
                    error_5 = _c.sent();
                    return [2 /*return*/, []];
                case 4: return [2 /*return*/];
            }
        });
    }); }),
    create: trpc_1.protectedProcedure
        .input(zod_1.z.object({
        title: zod_1.z.string(),
        description: zod_1.z.string().optional(),
        flashcards: zod_1.z.array(zod_1.z.object({ term: zod_1.z.string(), definition: zod_1.z.string() })),
    }))
        .mutation(function (_a) { return __awaiter(void 0, [_a], void 0, function (_b) {
        var res, error_6;
        var input = _b.input, ctx = _b.ctx;
        return __generator(this, function (_c) {
            switch (_c.label) {
                case 0:
                    _c.trys.push([0, 3, , 4]);
                    return [4 /*yield*/, fetch("".concat(API_BASE_URL, "/api/studysets"), {
                            method: "POST",
                            headers: { "Content-Type": "application/json" },
                            body: JSON.stringify(input),
                        })];
                case 1:
                    res = _c.sent();
                    if (!res.ok)
                        throw new Error("Failed to create");
                    return [4 /*yield*/, res.json()];
                case 2: return [2 /*return*/, _c.sent()];
                case 3:
                    error_6 = _c.sent();
                    throw new server_1.TRPCError({
                        code: "INTERNAL_SERVER_ERROR",
                        message: "Failed to create study set",
                    });
                case 4: return [2 /*return*/];
            }
        });
    }); }),
    update: trpc_1.protectedProcedure
        .input(zod_1.z.object({
        id: zod_1.z.string(),
        data: zod_1.z.object({
            title: zod_1.z.string().optional(),
            description: zod_1.z.string().optional(),
        }),
    }))
        .mutation(function (_a) { return __awaiter(void 0, [_a], void 0, function (_b) {
        var res, error_7;
        var input = _b.input, ctx = _b.ctx;
        return __generator(this, function (_c) {
            switch (_c.label) {
                case 0:
                    _c.trys.push([0, 3, , 4]);
                    return [4 /*yield*/, fetch("".concat(API_BASE_URL, "/api/studysets/").concat(input.id), {
                            method: "PUT",
                            headers: { "Content-Type": "application/json" },
                            body: JSON.stringify(input.data),
                        })];
                case 1:
                    res = _c.sent();
                    if (!res.ok)
                        throw new Error("Failed to update");
                    return [4 /*yield*/, res.json()];
                case 2: return [2 /*return*/, _c.sent()];
                case 3:
                    error_7 = _c.sent();
                    throw new server_1.TRPCError({
                        code: "INTERNAL_SERVER_ERROR",
                        message: "Failed to update study set",
                    });
                case 4: return [2 /*return*/];
            }
        });
    }); }),
    delete: trpc_1.protectedProcedure
        .input(zod_1.z.object({ id: zod_1.z.string() }))
        .mutation(function (_a) { return __awaiter(void 0, [_a], void 0, function (_b) {
        var res, error_8;
        var input = _b.input, ctx = _b.ctx;
        return __generator(this, function (_c) {
            switch (_c.label) {
                case 0:
                    _c.trys.push([0, 2, , 3]);
                    return [4 /*yield*/, fetch("".concat(API_BASE_URL, "/api/studysets/").concat(input.id), {
                            method: "DELETE",
                        })];
                case 1:
                    res = _c.sent();
                    if (!res.ok)
                        throw new Error("Failed to delete");
                    return [2 /*return*/, { success: true }];
                case 2:
                    error_8 = _c.sent();
                    throw new server_1.TRPCError({
                        code: "INTERNAL_SERVER_ERROR",
                        message: "Failed to delete study set",
                    });
                case 3: return [2 /*return*/];
            }
        });
    }); }),
};
