"use strict";
Object.defineProperty(exports, "__esModule", { value: true });
exports.appRouter = void 0;
var activity_1 = require("./router/activity");
var auth_1 = require("./router/auth");
var flashcard_1 = require("./router/flashcard");
var folder_1 = require("./router/folder");
var starredFlashcard_1 = require("./router/starredFlashcard");
var studySet_1 = require("./router/studySet");
var user_1 = require("./router/user");
var trpc_1 = require("./trpc");
exports.appRouter = (0, trpc_1.createTRPCRouter)({
    auth: auth_1.authRouter,
    studySet: studySet_1.studySetRouter,
    user: user_1.userRouter,
    folder: folder_1.folderRouter,
    flashcard: flashcard_1.flashcardRouter,
    starredFlashcard: starredFlashcard_1.starredFlashcardRouter,
    activity: activity_1.activityRouter,
});
