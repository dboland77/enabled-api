-- CreateEnum
CREATE TYPE "AdjustmentRequestStatus" AS ENUM ('APPROVED', 'DECLINED', 'PENDING', 'NEW');

-- CreateEnum
CREATE TYPE "AccessRole" AS ENUM ('EMPLOYEE', 'MANAGER', 'HR_ADMIN', 'IT_ADMIN', 'GUEST');

-- CreateEnum
CREATE TYPE "ActivityType" AS ENUM ('ADD_FAVOURITE', 'APPROVE_REQUEST', 'DECLINE_REQUEST', 'NEW_REQUEST', 'UPDATE_REQUEST');

-- CreateTable
CREATE TABLE "users" (
    "id" TEXT NOT NULL,
    "managerId" TEXT,
    "password" TEXT NOT NULL,
    "email" TEXT NOT NULL,
    "role" "AccessRole" NOT NULL DEFAULT 'EMPLOYEE',
    "registered" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "lastLogin" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "users_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "managers" (
    "id" TEXT NOT NULL,
    "role" "AccessRole" NOT NULL DEFAULT 'MANAGER',

    CONSTRAINT "managers_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "user_profile" (
    "userId" TEXT NOT NULL,
    "firstname" TEXT NOT NULL,
    "lastname" TEXT NOT NULL,
    "avatar" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "user_profile_pkey" PRIMARY KEY ("userId")
);

-- CreateTable
CREATE TABLE "adjustments" (
    "id" TEXT NOT NULL,
    "adjustmentTitle" TEXT NOT NULL,
    "adjustmentType" TEXT NOT NULL,
    "adjustmentDetail" TEXT,

    CONSTRAINT "adjustments_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "limitations" (
    "id" TEXT NOT NULL,
    "limitation" TEXT NOT NULL,
    "disability" TEXT NOT NULL,

    CONSTRAINT "limitations_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "work_functions" (
    "id" TEXT NOT NULL,
    "workFunction" TEXT NOT NULL,
    "description" TEXT NOT NULL,

    CONSTRAINT "work_functions_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "disability_index" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,

    CONSTRAINT "disability_index_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "adjustment_requests" (
    "id" TEXT NOT NULL,
    "title" TEXT NOT NULL,
    "detail" TEXT NOT NULL,
    "adjustmentType" TEXT NOT NULL,
    "workfunction" TEXT NOT NULL,
    "status" "AdjustmentRequestStatus" NOT NULL,
    "benefit" TEXT NOT NULL,
    "location" TEXT NOT NULL,
    "requiredDate" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "userId" TEXT NOT NULL,

    CONSTRAINT "adjustment_requests_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "notifications" (
    "id" TEXT NOT NULL,
    "title" TEXT NOT NULL,
    "category" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "isUnread" BOOLEAN NOT NULL,
    "type" TEXT NOT NULL,
    "avatarUrl" TEXT,
    "userId" TEXT NOT NULL,

    CONSTRAINT "notifications_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "notification_activity" (
    "id" TEXT NOT NULL,
    "activityType" "ActivityType" NOT NULL,
    "time" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "userId" TEXT NOT NULL,
    "sourceId" TEXT NOT NULL,

    CONSTRAINT "notification_activity_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE UNIQUE INDEX "users_email_key" ON "users"("email");

-- AddForeignKey
ALTER TABLE "users" ADD CONSTRAINT "users_managerId_fkey" FOREIGN KEY ("managerId") REFERENCES "managers"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "user_profile" ADD CONSTRAINT "user_profile_userId_fkey" FOREIGN KEY ("userId") REFERENCES "users"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "adjustment_requests" ADD CONSTRAINT "adjustment_requests_userId_fkey" FOREIGN KEY ("userId") REFERENCES "users"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "notifications" ADD CONSTRAINT "notifications_userId_fkey" FOREIGN KEY ("userId") REFERENCES "users"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "notification_activity" ADD CONSTRAINT "notification_activity_userId_fkey" FOREIGN KEY ("userId") REFERENCES "users"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "notification_activity" ADD CONSTRAINT "notification_activity_sourceId_fkey" FOREIGN KEY ("sourceId") REFERENCES "notifications"("id") ON DELETE RESTRICT ON UPDATE CASCADE;
