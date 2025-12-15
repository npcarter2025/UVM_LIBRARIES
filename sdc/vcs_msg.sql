DROP TABLE IF EXISTS "Categories";
CREATE TABLE "Categories" (
  "categoryId" INTEGER PRIMARY KEY NOT NULL DEFAULT (0) ,
  "categoryEnabled" BOOL NOT NULL DEFAULT (1) ,
  "categorySecondariesEnabled" BOOL NOT NULL DEFAULT (1) ,
  "category" TEXT NOT NULL UNIQUE ,
  "categoryLimit" INTEGER NOT NULL DEFAULT (0) ,
  "categoryCount" INTEGER NOT NULL DEFAULT (0) );
DROP TABLE IF EXISTS "Secondaries";
CREATE TABLE "Secondaries" (
  "templateId" INTEGER NOT NULL ,
  "secondaryOrder" INTEGER NOT NULL DEFAULT (0) ,
  "secondary" TEXT NOT NULL );
DROP TABLE IF EXISTS "Severities";
CREATE TABLE "Severities" (
  "severityId" INTEGER PRIMARY KEY  NOT NULL ,
  "severity" TEXT NOT NULL ,
  "severityEnabled" BOOL DEFAULT (1) ,
  "severitySecondariesEnabled" BOOL DEFAULT (1) ,
  "description" TEXT );
INSERT INTO "Severities" VALUES(0,'Info',    1,1,'Informational message');
INSERT INTO "Severities" VALUES(1,'Warning', 1,1,'Warning message');
INSERT INTO "Severities" VALUES(2,'IntError',1,1,'Internal error message');
INSERT INTO "Severities" VALUES(3,'Error',   1,1,'Error message (component exits)');
INSERT INTO "Severities" VALUES(4,'Fatal',   1,1,'Fatal message (tool exits)');
INSERT INTO "Severities" VALUES(5,'Internal',1,1,'Fatal message (tool exits)');
DROP TABLE IF EXISTS "Templates";
CREATE TABLE "Templates" (
  "templateId" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE DEFAULT 0,
  "categoryId" INTEGER NOT NULL ,
  "id" TEXT NOT NULL ,
  "codeId" TEXT NOT NULL ,
  "legacyId" TEXT DEFAULT NULL,
  "vcstId"  TEXT DEFAULT NULL,
  "severityId" INTEGER NOT NULL ,
  "primText" TEXT NOT NULL ,
  "templateEnabled" BOOL DEFAULT (1) ,
  "templateSecondariesEnabled" BOOL DEFAULT (1) ,
  "templateLimit" INTEGER NOT NULL DEFAULT (0) ,
  "templateCount" INTEGER NOT NULL DEFAULT (0));
DROP TABLE IF EXISTS "Messages";
CREATE TABLE "Messages" (
  "messageId" INTEGER PRIMARY KEY NOT NULL UNIQUE DEFAULT 0,
  "categoryId" INTEGER NOT NULL ,
  "id" TEXT NOT NULL ,
  "created" DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ,
  "enabled" INTEGER DEFAULT 1 ,
  "limited" INTEGER DEFAULT 0 ,
  "file" TEXT DEFAULT NULL ,
  "line" INTEGER DEFAULT 0
 );
DROP TABLE IF EXISTS "Arguments";
CREATE TABLE "Arguments" (
  "messageId" INTEGER NOT NULL ,
  "argumentOrder" INTEGER NOT NULL ,
  "argumentType" TEXT NOT NULL ,
  "argument" TEXT NOT NULL );
DROP TABLE IF EXISTS "Vars";
CREATE INDEX IF NOT EXISTS TemplateIndex ON Templates (categoryId, id);
CREATE INDEX IF NOT EXISTS MessagesIndex ON Messages (categoryId, id);
CREATE INDEX IF NOT EXISTS ArgumentIndex ON Arguments (messageId, argumentOrder);
CREATE TABLE "Vars" (
  "varGroup" TEXT,
  "varKey" TEXT,
  "varValue" TEXT,
  "description" TEXT);
INSERT INTO "Vars" VALUES('MsgMgr','SchemaVersion','1.1',NULL);
CREATE TABLE "Sql" (
  "sqlGroup" TEXT NOT NULL,
  "sqlName" TEXT NOT NULL,
  "sqlOrder" INTEGER NOT NULL DEFAULT (0),
  "sqlFormat" TEXT NOT NULL,
  "sqlStatement" TEXT NOT NULL);
INSERT INTO "Sql" VALUES('MsgMgr','enableMsg',         0,'none',  'UPDATE Categories SET categoryEnabled = ? WHERE categoryId = ?;');
INSERT INTO "Sql" VALUES('MsgMgr','enableMsg',         1,'none',  'UPDATE Templates SET templateEnabled = ? WHERE categoryId = ? AND id LIKE ?;');
INSERT INTO "Sql" VALUES('MsgMgr','enableMsg',         2,'none',  'UPDATE Severities SET severityEnabled = ? WHERE severityId = ?;');
INSERT INTO "Sql" VALUES('MsgMgr','enableSecMsg',      0,'none',  'UPDATE Categories SET categorySecondariesEnabled = ? WHERE categoryId = ?;');
INSERT INTO "Sql" VALUES('MsgMgr','enableSecMsg',      1,'none',  'UPDATE Templates SET templateSecondariesEnabled = ? WHERE categoryId = ? AND id LIKE ?;');
INSERT INTO "Sql" VALUES('MsgMgr','enableSecMsg',      2,'none',  'UPDATE Severities SET severitySecondariesEnabled = ? WHERE severityId = ?;');
INSERT INTO "Sql" VALUES('MsgMgr','getMessageSeverity',0,'string','SELECT severity FROM Templates NATURAL JOIN Severities WHERE categoryId = ? AND id = ?;');
INSERT INTO "Sql" VALUES('MsgMgr','upgradeMsgSeverity',0,'none',  'UPDATE Templates SET severityId = ? WHERE categoryId = ? AND id LIKE ?;');
INSERT INTO "Sql" VALUES('MsgMgr','upgradeMsgSeverity',1,'none',  'UPDATE Templates SET severityId = ? WHERE id LIKE ?;');
INSERT INTO "Sql" VALUES('MsgMgr','isMsgEnabled',      0,'bool',  'SELECT templateEnabled FROM Templates WHERE categoryId = ? AND id LIKE ?;');
INSERT INTO "Sql" VALUES('MsgMgr','isMsgEnabled',      1,'bool',  'SELECT categoryEnabled FROM Categories WHERE categoryId = ?;');
INSERT INTO "Sql" VALUES('MsgMgr','isMsgExisting',     0,'bool',  'SELECT templateId FROM Templates WHERE categoryId = ? AND id LIKE ?;');
INSERT INTO "Sql" VALUES('MsgMgr','isMsgExisting',     1,'bool',  'SELECT templateId FROM Templates WHERE id LIKE ?;');
INSERT INTO "Sql" VALUES('Report','example',           0,'xml',   'SELECT "<Message-Id>", messageId, "</Message-Id>" FROM Messages ORDER BY messageId;');
INSERT INTO "Sql" VALUES('Report','severityCount',     0,'string','SELECT count(*) FROM Messages NATURAL JOIN Templates NATURAL JOIN Severities WHERE messageId > (SELECT messageId FROM Messages NATURAL JOIN Templates WHERE id = ? ORDER BY messageId DESC LIMIT 1) AND severityId = ? GROUP BY severityId;');
INSERT INTO "Sql" VALUES('Report','messageSeverity',   0,'string','SELECT severity FROM Templates NATURAL JOIN Severities WHERE categoryId = ? AND id = ?;');
INSERT INTO "Sql" VALUES('Report','highestSeverity',   0,'string','SELECT severity FROM Messages NATURAL JOIN Templates NATURAL JOIN Severities WHERE messageId > (SELECT messageId FROM Messages NATURAL JOIN Templates WHERE id = ? ORDER BY messageId DESC LIMIT 1) AND severity IS NOT "Internal" GROUP BY severityId ORDER BY severityId DESC LIMIT 1;');
