"use strict";
Object.defineProperty(exports, "__esModule", { value: true });
exports.EditFlashcardSchema = exports.AddSetSchema = exports.EditFolderSchema = exports.CreateFolderSchema = exports.StudySetSchema = exports.CreateUserSchema = void 0;
var zod_1 = require("zod");
exports.CreateUserSchema = zod_1.z.object({
    birthday: zod_1.z.string(),
    email: zod_1.z.string().email(),
    name: zod_1.z.string(),
    password: zod_1.z.string(),
});
var FlashcardSchema = zod_1.z.object({
    term: zod_1.z.string().min(1, "Specify term of your flashcard"),
    definition: zod_1.z.string().min(1, "Specify definition of your flashcard"),
    position: zod_1.z.number(),
    id: zod_1.z.number().optional(),
    studySetId: zod_1.z.string().optional(),
});
exports.StudySetSchema = zod_1.z.object({
    id: zod_1.z.string().optional(),
    title: zod_1.z
        .string()
        .min(1, "Title is required")
        .min(3, "Title must be at least 3 characters long"),
    description: zod_1.z.string().optional(),
    flashcards: zod_1.z
        .array(FlashcardSchema)
        .min(4, "You have to create at least 4 flashcards"),
});
exports.CreateFolderSchema = zod_1.z.object({
    name: zod_1.z.string().min(1, "Folder name is required"),
    description: zod_1.z.string().optional(),
});
exports.EditFolderSchema = exports.CreateFolderSchema.merge(zod_1.z.object({
    id: zod_1.z.string().min(1, "Folder id is required"),
}));
exports.AddSetSchema = zod_1.z.object({
    folderId: zod_1.z.string(),
    studySetId: zod_1.z.string(),
});
exports.EditFlashcardSchema = zod_1.z.object({
    id: zod_1.z.number(),
    term: zod_1.z.string().min(1, "Term is required"),
    definition: zod_1.z.string().min(1, "Definition is required"),
});
