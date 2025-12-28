-- CreateEnum
CREATE TYPE "UserRole" AS ENUM ('NONE', 'POWERUSER', 'ADMIN', 'SUPERADMIN');

-- CreateEnum
CREATE TYPE "UniStatus" AS ENUM ('ACTIVE', 'INACTIVE', 'GRADUATED', 'NONE');

-- CreateEnum
CREATE TYPE "ProgrammeLevel" AS ENUM ('BSC', 'MSC', 'BPROF', 'INTEGRATED', 'PHD', 'OTHER');

-- CreateEnum
CREATE TYPE "ProgrammeFormat" AS ENUM ('FULLTIME', 'PARTTIME', 'EVENING');

-- CreateEnum
CREATE TYPE "MemberStatus" AS ENUM ('REGISTERED', 'WITH_OFFER', 'MEMBER', 'PASSIVE_1', 'PASSIVE_2', 'ARCHIVED', 'TO_BE_ALUMNUS', 'ALUMNUS', 'EXPELLED');

-- CreateEnum
CREATE TYPE "AdmissionSeasonStatus" AS ENUM ('OPEN', 'PRE_JUDGEMENT_TIME', 'FINAL_JUDGEMENT_TIME', 'ENTRYLIMIT_JUDGEMENT_TIME', 'FINALIZED');

-- CreateEnum
CREATE TYPE "AuditSeasonStatus" AS ENUM ('OPEN', 'APPEAL_TIME', 'FINALIZED');

-- CreateTable
CREATE TABLE "User" (
    "id" TEXT NOT NULL,
    "authSchId" TEXT NOT NULL,
    "pekUsername" TEXT NOT NULL,
    "lastName" TEXT NOT NULL,
    "firstName" TEXT NOT NULL,
    "email" TEXT NOT NULL,
    "nickName" TEXT,
    "dob" TIMESTAMP(3),
    "simonyiEmail" TEXT,
    "imageUrl" TEXT,
    "phone" TEXT,
    "room" TEXT,
    "neptun" TEXT,
    "uniStatus" "UniStatus",
    "uni" TEXT,
    "uniStartSeason" TEXT,
    "programmeName" TEXT,
    "programmeLevel" "ProgrammeLevel",
    "programmeFormat" "ProgrammeFormat",
    "creditIndex" TEXT,
    "memberStatus" "MemberStatus" NOT NULL DEFAULT 'REGISTERED',
    "usedJoker" BOOLEAN NOT NULL DEFAULT false,
    "role" "UserRole" NOT NULL DEFAULT 'NONE',
    "memberStartSeason" TEXT,
    "memberEndSeason" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "User_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Group" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "isAccredited" BOOLEAN NOT NULL DEFAULT false,
    "establishedYear" INTEGER NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Group_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Membership" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "groupId" TEXT NOT NULL,
    "startDate" TIMESTAMP(3) NOT NULL,
    "endDate" TIMESTAMP(3),
    "isPrimary" BOOLEAN NOT NULL DEFAULT false,
    "isNewbie" BOOLEAN NOT NULL DEFAULT false,
    "isLeader" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Membership_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "AdmissionSeason" (
    "id" TEXT NOT NULL,
    "season" TEXT NOT NULL,
    "isCurrent" BOOLEAN NOT NULL DEFAULT false,
    "gDriveFolderUrl" TEXT NOT NULL,
    "deadlinesInvitee" TEXT NOT NULL,
    "deadlinesLeader" TEXT NOT NULL,
    "questionnaireTask" TEXT NOT NULL,
    "motivationLetterTask" TEXT NOT NULL,
    "entryLimit" DECIMAL(65,30),
    "status" "AdmissionSeasonStatus" NOT NULL DEFAULT 'OPEN',
    "lastStatusChange" TIMESTAMP(3),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "AdmissionSeason_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "AuditSeason" (
    "id" TEXT NOT NULL,
    "season" TEXT NOT NULL,
    "isCurrent" BOOLEAN NOT NULL DEFAULT false,
    "gDriveFolderUrl" TEXT NOT NULL,
    "deadlinesLeader" TEXT NOT NULL,
    "status" "AuditSeasonStatus" NOT NULL DEFAULT 'OPEN',
    "lastStatusChange" TIMESTAMP(3),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "AuditSeason_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "GraduationSeason" (
    "id" TEXT NOT NULL,
    "season" TEXT NOT NULL,
    "isCurrent" BOOLEAN NOT NULL DEFAULT false,
    "gDriveFolderUrl" TEXT NOT NULL,
    "deadlinesLeader" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "GraduationSeason_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Invitation" (
    "id" TEXT NOT NULL,
    "assumedFirstName" TEXT NOT NULL,
    "assumedLastName" TEXT NOT NULL,
    "email" TEXT NOT NULL,
    "motivationLetter" TEXT,
    "questionnaire" TEXT,
    "imageUrl" TEXT,
    "preJudgements" TEXT,
    "newStatus" "MemberStatus" NOT NULL,
    "comment" TEXT NOT NULL,
    "isFinallyExcellent" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "userId" TEXT,
    "admissionSeasonId" TEXT NOT NULL,

    CONSTRAINT "Invitation_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "FinalJudgement" (
    "id" TEXT NOT NULL,
    "invitationId" TEXT NOT NULL,
    "groupId" TEXT NOT NULL,
    "point" INTEGER NOT NULL DEFAULT 0,
    "comment" TEXT NOT NULL,
    "isExcellent" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "FinalJudgement_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "AuditEntry" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "auditSeasonId" TEXT NOT NULL,
    "desiredStatus" "MemberStatus" NOT NULL,
    "newStatus" "MemberStatus" NOT NULL,
    "comment" TEXT NOT NULL,
    "useJoker" BOOLEAN NOT NULL DEFAULT false,
    "passiveJustification" TEXT,
    "criterionAcademic" BOOLEAN NOT NULL DEFAULT false,
    "criterionActivity" BOOLEAN NOT NULL DEFAULT false,
    "criterionCommunity" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "AuditEntry_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Graduation" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "graduationSeasonId" TEXT NOT NULL,
    "newStatus" "MemberStatus" NOT NULL DEFAULT 'ALUMNUS',
    "needsDiploma" BOOLEAN NOT NULL DEFAULT false,
    "diplomaNumber" TEXT,
    "diplomaText" TEXT NOT NULL DEFAULT '',
    "diplomaGroups" TEXT[],
    "isDiplomaHandedOut" BOOLEAN NOT NULL DEFAULT false,
    "isApproved" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Graduation_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "_InvitationGroups" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_InvitationGroups_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_InvitationPrejudges" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_InvitationPrejudges_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateIndex
CREATE UNIQUE INDEX "User_authSchId_key" ON "User"("authSchId");

-- CreateIndex
CREATE UNIQUE INDEX "User_pekUsername_key" ON "User"("pekUsername");

-- CreateIndex
CREATE UNIQUE INDEX "Membership_userId_groupId_key" ON "Membership"("userId", "groupId");

-- CreateIndex
CREATE UNIQUE INDEX "AdmissionSeason_season_key" ON "AdmissionSeason"("season");

-- CreateIndex
CREATE UNIQUE INDEX "AuditSeason_season_key" ON "AuditSeason"("season");

-- CreateIndex
CREATE UNIQUE INDEX "GraduationSeason_season_key" ON "GraduationSeason"("season");

-- CreateIndex
CREATE UNIQUE INDEX "Invitation_userId_admissionSeasonId_key" ON "Invitation"("userId", "admissionSeasonId");

-- CreateIndex
CREATE UNIQUE INDEX "AuditEntry_userId_auditSeasonId_key" ON "AuditEntry"("userId", "auditSeasonId");

-- CreateIndex
CREATE UNIQUE INDEX "Graduation_userId_graduationSeasonId_key" ON "Graduation"("userId", "graduationSeasonId");

-- CreateIndex
CREATE INDEX "_InvitationGroups_B_index" ON "_InvitationGroups"("B");

-- CreateIndex
CREATE INDEX "_InvitationPrejudges_B_index" ON "_InvitationPrejudges"("B");

-- AddForeignKey
ALTER TABLE "Membership" ADD CONSTRAINT "Membership_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Membership" ADD CONSTRAINT "Membership_groupId_fkey" FOREIGN KEY ("groupId") REFERENCES "Group"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Invitation" ADD CONSTRAINT "Invitation_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Invitation" ADD CONSTRAINT "Invitation_admissionSeasonId_fkey" FOREIGN KEY ("admissionSeasonId") REFERENCES "AdmissionSeason"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "FinalJudgement" ADD CONSTRAINT "FinalJudgement_invitationId_fkey" FOREIGN KEY ("invitationId") REFERENCES "Invitation"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "FinalJudgement" ADD CONSTRAINT "FinalJudgement_groupId_fkey" FOREIGN KEY ("groupId") REFERENCES "Group"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "AuditEntry" ADD CONSTRAINT "AuditEntry_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "AuditEntry" ADD CONSTRAINT "AuditEntry_auditSeasonId_fkey" FOREIGN KEY ("auditSeasonId") REFERENCES "AuditSeason"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Graduation" ADD CONSTRAINT "Graduation_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Graduation" ADD CONSTRAINT "Graduation_graduationSeasonId_fkey" FOREIGN KEY ("graduationSeasonId") REFERENCES "GraduationSeason"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_InvitationGroups" ADD CONSTRAINT "_InvitationGroups_A_fkey" FOREIGN KEY ("A") REFERENCES "Group"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_InvitationGroups" ADD CONSTRAINT "_InvitationGroups_B_fkey" FOREIGN KEY ("B") REFERENCES "Invitation"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_InvitationPrejudges" ADD CONSTRAINT "_InvitationPrejudges_A_fkey" FOREIGN KEY ("A") REFERENCES "Invitation"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_InvitationPrejudges" ADD CONSTRAINT "_InvitationPrejudges_B_fkey" FOREIGN KEY ("B") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;
