Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.20538.1796156230293932441
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 01 Dec 2026 12:17:10 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=qc6QaPsm;
 spf=pass (domain: gmail.com, ip: 209.85.215.174, mailfrom: bbnpreetsingh@gmail.com)
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-cded697ba49so2112230a12.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 12:17:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796156230; x=1796761030; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QLppaKi/5SbdvhHhNuTCiermJckxd57RnZCm3ND1Npw=;
        b=qc6QaPsmhUqsDl6UAc5e3i7Xe13gKIDbZzhw7B/th+aeTJjsdRt7OvCgdWWXBLZORm
         jbfnVcesK0C2pTSh3uknlUzjqHW4MGwmY/CyNbMKqfc71+vn+2RhgoXluAAkmMcxNOhB
         UvHLjObH6FkzJN5Cn45nA4Iz7oSlMWkTRjvvqD9QW1s1UmarUIkgYEofeYoKzz7IZDjL
         DJvCPTHRcj8vLdqF9QaOJHZlANPC1VqszZg4w6afvlea+7+U6JoAISPgr8l7HEVlmZyk
         JNtqZlTIjtkImZ9b9hFmCAnfAlSTct/ZlDSuS2cU+RlXVnh8J/+sdZA4L6VtCrvXKTbj
         aBTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796156230; x=1796761030;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QLppaKi/5SbdvhHhNuTCiermJckxd57RnZCm3ND1Npw=;
        b=heuCDzqf5Ld4+khdS5X3lbsvWLFCsZgQIh0USNnwKpgg+VY56dWeH01hyCiebyFA7W
         nTWe2ZJw3beE3606exvCHZh81nhrWQFBF5QdpUmGyblJ54EGrGqU75Szqoiku36zBBi1
         JzoLVVhsnM4XO9ZvarZEC8Qb3MOlgcI8EOBM18449z+7paoQhho0idUR3rUgCij3zka7
         VSnM4vgFkFK/bXwU13GHs88wjl0/XW3MUmJmWGlEgt7g/BZ2YNQjeYE8Pt5ps35kk2Od
         3oHPpl/U/XLlMySbOE1i5GmmO9Eq9vL8Y4PbK41sv24UwjqDJTCfxV0wPJL4hKIs05AP
         hZaA==
X-Gm-Message-State: APuU4Z/EQ0TmxZpKSxwLpX7CEBz+ukPL/k+g0XO6ftdZjLqzzLa3Kn9w
	DyFcBREzyrMbLLQJ54C3N7iMHILvKWpWc8ZxTcyaOzgRQ37yoyQUFe8qXy7yto5rd6HYcw==
X-Gm-Gg: AZFdTZdgE2Y0EQ/U39MrKwXP5IqG6f00qZIuK8JQf6dQ15QmAzdiUEy3ZAY34cRfOKu
	i3rCqHhOzU0usqlQ/hiSLmz3AY238C5XZxJkjohYWQeb57TXrkNf35oJ0ew6mX/QYtPqmO9+75J
	v8oXCzAZUjwJeuVdBXPzCUMfKqb8ZFpF7k7oQJcEZ93h8d2Ep9bjcTrlwmEFVmcMWI6HHpNAvwt
	BE3F5kP0e2lRi0q8xrngXdEWRQl4V1D3N13VV9h+fwyap1dQ61mu1hJEIQhrF6jchp7hXtlRuyY
	gyPBXoEwtBa87KcKBKZWxlE8HDBMMkhP2sUisWSBaunZ0edwYLRVPxvm7ImLF6jttA/Gvwaj6jh
	hcsFk5NY9m4UMRTplAH3nRdcJaN5cznerdDDAVAtOKeDWZMHMkcWGn3+OV7hjn7LOBSNnjE961p
	uc9xJ0X5peCODMxPIGSpDGsX74othLQB+Wm3znhCXj99lTM/Ft/QB0TLJltqXyWfaoCM6gkAHum
	78kasV1Iq/WK6T9qz+jLnXXz2+xIdS6QQTfK0X6+0YFoWM4sCAMCxSzEYipGUKne6UnvMKAr91J
	prHmby0AMaUiitoDqKSf5d8tyNHGkCJQinYF+VqWgyRUZK2yMstLyBGoZmfcnIg=
X-Received: by 2002:a17:90a:e184:b0:3b5:6bbc:43c3 with SMTP id 98e67ed59e1d1-3b56bbc4859mr11377045a91.45.1796156229602;
        Tue, 01 Dec 2026 12:17:09 -0800 (PST)
Return-Path: <bbnpreetsingh@gmail.com>
Received: from localhost.localdomain ([108.180.159.198])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b792474sm28932333a91.3.2026.12.01.12.17.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 12:17:09 -0800 (PST)
From: Babanpreet Singh <bbnpreetsingh@gmail.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <raj.khem@gmail.com>,
	Babanpreet Singh <bbnpreetsingh@gmail.com>
Subject: [meta-oe][PATCH] pgtap: add recipe
Date: Tue,  1 Dec 2026 20:17:08 +0000
Message-ID: <20261201201708.7-1-bbnpreetsingh@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 20:17:19 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133761
Content-Type: text/plain; charset="utf-8"

pgTAP is a unit testing framework for PostgreSQL.

AI-Generated: Uses Claude (claude-opus-5-5)
Signed-off-by: Babanpreet Singh <bbnpreetsingh@gmail.com>
---
 meta-oe/recipes-dbs/pgtap/pgtap_1.3.4.bb | 13 +++++++++++++
 1 file changed, 13 insertions(+)
 create mode 100644 meta-oe/recipes-dbs/pgtap/pgtap_1.3.4.bb

diff --git a/meta-oe/recipes-dbs/pgtap/pgtap_1.3.4.bb b/meta-oe/recipes-dbs/pgtap/pgtap_1.3.4.bb
new file mode 100644
index 0000000000..d7fe2bf843
--- /dev/null
+++ b/meta-oe/recipes-dbs/pgtap/pgtap_1.3.4.bb
@@ -0,0 +1,13 @@
+SUMMARY = "Unit testing framework for PostgreSQL"
+DESCRIPTION = "pgTAP is a unit testing framework for PostgreSQL written in \
+PL/pgSQL. It provides TAP emitting assertion functions for testing database \
+schemas and the data in them."
+HOMEPAGE = "https://pgtap.org/"
+BUGTRACKER = "https://github.com/theory/pgtap/issues"
+LICENSE = "PostgreSQL"
+LIC_FILES_CHKSUM = "file://README.md;beginline=134;endline=153;md5=e4d1f11c1afbf62c6115b9614f954683"
+
+SRC_URI = "git://github.com/theory/pgtap.git;protocol=https;branch=main;tag=v${PV}"
+SRCREV = "968eb53a33114e83042b3bdb0c664b5b80cf8bdf"
+
+inherit pgxs
-- 
2.43.0

