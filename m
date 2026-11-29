Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.18370.1795980598007144043
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 29 Nov 2026 11:29:58 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=J4Am01ng;
 spf=pass (domain: konsulko.com, ip: 209.85.216.48, mailfrom: tim.orling@konsulko.com)
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b09a83d12aso6926831a91.2
        for <openembedded-devel@lists.openembedded.org>; Sun, 29 Nov 2026 11:29:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1795980597; x=1796585397; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uR200S2d70EHEfWhrUFhl0TMrsYTO96tT7XTsPiZrFs=;
        b=J4Am01ngy7s1ahbltnxLaQ2IvGVPU88XNU71FZyYHknxlfgJLiwDvqjQdZX/JMA1Ji
         GYoRq1sUxFxFjy/q/Nv5QtLUSFQSFJj+J2GHnlTqEORaxNJSwN+HtweKq6wXPg0JscKG
         R+7AwzaH8zSUN35rjpGXhE8pYiaUQgLl5qTyA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795980597; x=1796585397;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uR200S2d70EHEfWhrUFhl0TMrsYTO96tT7XTsPiZrFs=;
        b=DzenYl3bXgBJiF107OJUYQFN14Mg1GZkV8DY9FVz3PIYfvB1fkTE6xwIraI3zQ2qb8
         +sqIs49QMOJeeXSF8qObNBcrRMuywcE88XImr3k9FgksrvtkQiOaY8H3h6CQBKSCjydB
         6/rs48c8t+yfZOVVQXfog3p0wJGiOCZspvLegdzcYB6zhLzjPgycQuQWFGcpfdf+UFzS
         FMHFZXkRChqBcA4XJQPv2d19d52XowHmbukRcR7WIdwz66oq90II2MY5JoAdJYgreUGO
         y1hFz707Fa2Mw9AYQcdAanxcJjrzTtiT0RYTSuOxavgfUrPedm7W6sR/eUooM+qL93Gg
         /HUw==
X-Gm-Message-State: APuU4Z8vey19nMx4NiMhp23VfEx5/2sweqM7pgS8IDBDi5hSDU1fW448
	61NtzshOiher/GAJzWsHosI7TZe2j6+VPfbIORT1jvN8Hy12xY+J2WP40S3A7OyQVevFPRYCq0o
	CGprG
X-Gm-Gg: AZFdTZe3+jVEFGURhDYlCNyq0PtL90IcP3Oo1wpNlTC9Xksad8Ai01gSAi/sNHQnTrx
	3Oc0Fv1sQIwrC29K/CBLNbW2FtSvsLHoAp8ldwFfagQx1MQLwzru4if8W+KXrS+WnZV0V1MDRSu
	1vxmoIBXX3Zn/C9ZgXXU6q0RGEHDoJi1W+8T8oXQeX3iFCi/ZgJP4z2ugUYWVs7CW3FRkpaEDfk
	mrnR40Mg2ABsw84fIl/6DVJOUWPhR+oHoyJdMaRNWFmf/Gu2xPLP9/Lm3muBz8AWS7maNZVhnNh
	aGtrrgvmrc+4ndLFLyU5OFvyi0+IS0kja3itXtGGhqcjBZceuRiwofv4sfZWumTOS1ksvmkjFC6
	SXcUK+7VTa6BAS670Q9/eoj1cRu6JnFVhaOiO2md86PGDC7bWscnbYK5HPMZk6+DJRw7uyhe76K
	0Zwe2NXAVfno2hHEE3OIxRSffiBYEp71zfl/MAF+b5ai2a1o7cT75G64MCUevRT2ze87KUfMOUE
	CX6OP1uTwsg+G39+3XG53wWJq6s6lvW2bm4lEaHeHGImttxiU11JyV1bTBzLmS/bEVe1qo8iXDo
	vQ09TepXs6yCelvQ3Pw5/r5e+l83vIW5BMt/DMD2L6hFGGVY/VcrOjiOuOaa5dbF9lD332yGUtU
	IzoShVF32yYqjKhaXNitsTDUKdsXgnO898TppK6wukPfsZZo7CTqEnp/KfSyENen4og==
X-Received: by 2002:a17:90b:3e81:b0:3b3:ff66:4097 with SMTP id 98e67ed59e1d1-3b41c92a1cdmr28358050a91.26.1795980597379;
        Sun, 29 Nov 2026 11:29:57 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from localhost (c-24-20-171-118.hsd1.or.comcast.net. [24.20.171.118])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41ad48786sm48428293a91.9.2026.11.29.11.29.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:29:56 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-python][PATCH 11/26] python3-itsdangerous: allow building with flit_core 4
Date: Sun, 29 Nov 2026 11:28:54 -0800
Message-ID: <20261129192919.14731-12-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261129192919.14731-1-tim.orling@konsulko.com>
References: <20261129192919.14731-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sun, 29 Nov 2026 19:30:02 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133411
Content-Type: text/plain; charset="utf-8"

Relax the flit_core <4 build requirement to <5. The project already uses
the [project] table, so nothing flit_core 4 removed affects it. Upstream
declined the same change, as for the other pallets projects.

Tested by building with flit_core 3.12.0 and 4.2.0.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 ...toml-allow-building-with-flit_core-4.patch | 25 +++++++++++++++++++
 .../python/python3-itsdangerous_2.2.0.bb      |  1 +
 2 files changed, 26 insertions(+)
 create mode 100644 meta-python/recipes-devtools/python/python3-itsdangerous/0001-pyproject.toml-allow-building-with-flit_core-4.patch

diff --git a/meta-python/recipes-devtools/python/python3-itsdangerous/0001-pyproject.toml-allow-building-with-flit_core-4.patch b/meta-python/recipes-devtools/python/python3-itsdangerous/0001-pyproject.toml-allow-building-with-flit_core-4.patch
new file mode 100644
index 0000000000..d7b34b2b94
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-itsdangerous/0001-pyproject.toml-allow-building-with-flit_core-4.patch
@@ -0,0 +1,25 @@
+From: Tim Orling <tim.orling@konsulko.com>
+Subject: [PATCH] pyproject.toml: allow building with flit_core 4
+
+flit_core 4 only drops features this project does not use (the
+[tool.flit.metadata] table, sdists from VCS and --setup-py), so
+raise the upper bound to <5, as the flit 4.0 release notes suggest:
+https://flit.pypa.io/en/stable/history.html#version-4-0
+
+Upstream-Status: Denied [https://github.com/pallets/jinja/issues/2232]
+AI-Generated: Uses Claude Code (Claude Opus 5.5)
+Signed-off-by: Tim Orling <tim.orling@konsulko.com>
+---
+diff --git a/pyproject.toml b/pyproject.toml
+index 15d3910..fd5147d 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -23,7 +23,7 @@ Source = "https://github.com/pallets/itsdangerous/"
+ Chat = "https://discord.gg/pallets"
+ 
+ [build-system]
+-requires = ["flit_core<4"]
++requires = ["flit_core<5"]
+ build-backend = "flit_core.buildapi"
+ 
+ [tool.flit.module]
diff --git a/meta-python/recipes-devtools/python/python3-itsdangerous_2.2.0.bb b/meta-python/recipes-devtools/python/python3-itsdangerous_2.2.0.bb
index efa88f9a43..9b5ae49698 100644
--- a/meta-python/recipes-devtools/python/python3-itsdangerous_2.2.0.bb
+++ b/meta-python/recipes-devtools/python/python3-itsdangerous_2.2.0.bb
@@ -3,6 +3,7 @@ HOMEPAGE = "https://github.com/mitsuhiko/itsdangerous"
 LICENSE = "BSD-3-Clause"
 LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=4cda9a0ebd516714f360b0e9418cfb37"
 
+SRC_URI += "file://0001-pyproject.toml-allow-building-with-flit_core-4.patch"
 SRC_URI[sha256sum] = "e0050c0b7da1eea53ffaf149c0cfbb5c6e2e2b69c4bef22c81fa6eb73e5f6173"
 
 inherit pypi python_flit_core
-- 
2.47.3

