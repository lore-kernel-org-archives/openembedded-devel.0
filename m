Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.18386.1795980624294706179
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 29 Nov 2026 11:30:24 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=DfrochOt;
 spf=pass (domain: konsulko.com, ip: 209.85.216.50, mailfrom: tim.orling@konsulko.com)
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so5516951a91.1
        for <openembedded-devel@lists.openembedded.org>; Sun, 29 Nov 2026 11:30:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1795980624; x=1796585424; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=quCD7ix96zc4fYgWgiN2LraJQIyRf2gzn9otuYyPZiY=;
        b=DfrochOt3MzlSE5O4S3irOp6qwVG8E/btvC0QMy2ksSBqEqSxeF/jt60qOB9aJ0SLo
         fiYjGnLmRMoKmK1l3BMdpTb1XZrQdHJOd0mslh4HFL74i/RLbNVIY7QxVfNpgQyZEiXx
         DGdLmsYblhcoNr3tsTW0ItglbGqwF9uNGJY0c=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795980624; x=1796585424;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=quCD7ix96zc4fYgWgiN2LraJQIyRf2gzn9otuYyPZiY=;
        b=Azw9lbf2R2VE0bJZrVLDuU8mI8x9ewgAB+8FSgTjNEKP1wLGZbkNzUCDvxUSG1dvIU
         u5HS8lv1aK0GHmATc59PzlQTrGK6bvzZ2k/Pq8TDIDspOTtTJjAYw4Uq0hv2jGSrABZ7
         qWiBlfu/9i63qx9NmfFgeGkz7lwS2N/t8pH8LNN5MWj12ZM2UeXcU6d101dl3BKk7u4c
         l5vJX3k0gEjZZ7BTFR9UUH4dIUhV1HThzXyRDjVOxBoXKgRD7HIrhiim09ZUK4ZND4Wv
         4gOB+JTWehC5r0T/NztC15Ve/XnkLTAhERubmaT5VyizfPzof4T851NNtZ2d01/Fc0ad
         fZOQ==
X-Gm-Message-State: APuU4Z+gkWkSeiBZvpPMDVF/X5EMKiUxCO2PmjPN4q1orQHhL+CC/Ajs
	epviotSvRWelrWQ2O+KqYqAO4RZuQl1xDvpbuOTWqVzrNY6ld7jsE+CzyI6VsxCYkSn7ClmW6sL
	0vRM1
X-Gm-Gg: AZFdTZc1HFlugPYd3evlhH3Zf8OZh6uzinhb78JMWZp7Pskyx7tOfY/++LYM5cKbgmP
	lC9OJ8dnhvsVzB60ppqBrs0FtEK7BBWTt1j8FWD+xrNP3uur9HKSdV9/LlXf/mKKViF75TXUCY4
	5/szRGiBmT49xSBtFNWsybW77+yzk/6jH2B4C3fzWUqJLdvF7V8m7yhX9JfAm59gl8UUhfOdINv
	nxKBEIlH+wuGIlX8s0JqJojxBJ8tpzapzHLE83sEAP1xHOTJ0dPvdksJDWz5dqUrw29vtpxk646
	8NbS0JyzW7WT2hYCyz0BM2n9VdxXFnpYyh9ojNWLzAatagsgUpkXBV2PBUIIgGuaJqRQC7nmaxc
	RjbUXuK6nMhAg4Xk4OMHrybOv0mQhCA3G76RoXLy2zsompNRVXWH3RHgkJpB7uwK86bqlMM0xGr
	NLPr/6y91eqi1cRFmP0o07z2cK19nmnKNuXY7Q/Z1efgox5l++3Vp1HFDlhHX+GPWirEi0TOEF0
	AJUxGe86M5+hL9brtWWOjcA3XxbsPMnXsXr3wHj5UKOYyGE4C2q7MOPmPQ2EQG7CZiVykXKh+iL
	HdghKnTGjJvKkfnG8oHp7zGQoi2XM7zwxZNH5n/FkhZjywL87ErCmiFsVmGSwjaLEj7Fy5ORDod
	Uw6lqekM9HbADLY+Yu8ZrYXlidmc0C/R5pfLjr4xLkou5sZTNIqZ/YuoRqfRAg58LjawucYue3a
	Spu7kv1QeDof4=
X-Received: by 2002:a17:90b:17cb:b0:3b1:3598:f881 with SMTP id 98e67ed59e1d1-3b41cb20b9amr32126889a91.53.1795980623460;
        Sun, 29 Nov 2026 11:30:23 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from localhost (c-24-20-171-118.hsd1.or.comcast.net. [24.20.171.118])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b48b41928esm39498234a91.9.2026.11.29.11.30.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:30:23 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-python][PATCH 22/26] python3-webargs: allow building with flit_core 4
Date: Sun, 29 Nov 2026 11:29:05 -0800
Message-ID: <20261129192919.14731-23-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261129192919.14731-1-tim.orling@konsulko.com>
References: <20261129192919.14731-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sun, 29 Nov 2026 19:30:33 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133422
Content-Type: text/plain; charset="utf-8"

Relax the flit_core <4 build requirement to <5. The project already uses
the [project] table, so nothing flit_core 4 removed affects it. This
backports the upstream change.

Tested by building with flit_core 3.12.0 and 4.2.0.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 ...01-Update-dependency-flit_core-to-v4.patch | 22 +++++++++++++++++++
 .../python/python3-webargs_8.7.1.bb           |  1 +
 2 files changed, 23 insertions(+)
 create mode 100644 meta-python/recipes-devtools/python/python3-webargs/0001-Update-dependency-flit_core-to-v4.patch

diff --git a/meta-python/recipes-devtools/python/python3-webargs/0001-Update-dependency-flit_core-to-v4.patch b/meta-python/recipes-devtools/python/python3-webargs/0001-Update-dependency-flit_core-to-v4.patch
new file mode 100644
index 0000000000..cda991f429
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-webargs/0001-Update-dependency-flit_core-to-v4.patch
@@ -0,0 +1,22 @@
+From: "renovate[bot]" <29139614+renovate[bot]@users.noreply.github.com>
+Date: Tue, 1 Sep 2026 00:32:47 +0000
+Subject: [PATCH] Update dependency flit_core to v4
+
+[Only the flit_core build requirement is backported.]
+
+Upstream-Status: Backport [https://github.com/marshmallow-code/webargs/commit/bb5d94cfbd1042cde63b7dee092abf5ddecfe279]
+Signed-off-by: Tim Orling <tim.orling@konsulko.com>
+---
+diff --git a/pyproject.toml b/pyproject.toml
+index af05b85..ef8138d 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -84,7 +84,7 @@ docs = [
+ dev = ["webargs[tests]", "tox", "pre-commit>=3.5,<5.0"]
+ 
+ [build-system]
+-requires = ["flit_core<4"]
++requires = ["flit_core<5"]
+ build-backend = "flit_core.buildapi"
+ 
+ [tool.flit.sdist]
diff --git a/meta-python/recipes-devtools/python/python3-webargs_8.7.1.bb b/meta-python/recipes-devtools/python/python3-webargs_8.7.1.bb
index 606796e287..a834d71b22 100644
--- a/meta-python/recipes-devtools/python/python3-webargs_8.7.1.bb
+++ b/meta-python/recipes-devtools/python/python3-webargs_8.7.1.bb
@@ -6,6 +6,7 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=27586b20700d7544c06933afe56f7df4"
 inherit pypi python_flit_core
 
 CVE_PRODUCT = "webargs"
+SRC_URI += "file://0001-Update-dependency-flit_core-to-v4.patch"
 SRC_URI[sha256sum] = "799bf9039c76c23fd8dc1951107a75a9e561203c15d6ae8f89c1e46e234636c1"
 
 RDEPENDS:${PN} += "\
-- 
2.47.3

