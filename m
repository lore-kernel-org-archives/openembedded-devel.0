Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.18367.1795980593333815125
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 29 Nov 2026 11:29:53 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=nJU4m39w;
 spf=pass (domain: konsulko.com, ip: 209.85.216.47, mailfrom: tim.orling@konsulko.com)
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3ac78f4c10bso4279422a91.1
        for <openembedded-devel@lists.openembedded.org>; Sun, 29 Nov 2026 11:29:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1795980593; x=1796585393; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cWIw/8FWasqkXReQXUSgUErNhAMC6fx5oBDlzq41zYs=;
        b=nJU4m39wTswmUBrr0P0Q9sZxnHiIdKkfwuQB6zBxCWEwRPFR+ozTn4X1jTLRqqE0y7
         ATqdm+7n4gnBrfnbD2USofwyRtvibOGwdTr9K8H841f/TOSC3oAGDCZKkghrNXvT+1tZ
         elXoTv7l7tsQ4f0jScujKjxGoaw+6E7o5A28c=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795980593; x=1796585393;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cWIw/8FWasqkXReQXUSgUErNhAMC6fx5oBDlzq41zYs=;
        b=Dh6MgU8Tn8+ISf1qrzH9jBZjFMAko8OWDiMCvAZcVkosO49LbqMJlOR1heR7caUjjI
         4jfhvBi+rLM0HIAMb901ndTNX0asrtCbM7dXTMdFZBl74JoPofH3lOknLzpo8IhEUayA
         nfGxZMhd6s1IgcfKG75uzVSlF1onqm9rM+tWCQrbKp6WQL/o6GILFSq0JPNDjVvwmMr2
         htumZF5dX/Rz0y7sEwQZkuD9FPpFVJybce3uoFwxnO47gRJ6T9VBd33bN7iAOIR90wmk
         fijjpjZjLY8KR7+7vuxdCR/IzzcCJpH9aewgFw1U7iz7be1roJVp1EnfXv7v5MzvkyqT
         YCiw==
X-Gm-Message-State: APuU4Z9mgQJG8FHRCc4sF42t7AierbFTUpAyvYxQe6DEJbLLglrWfiO2
	+3e4wkEqvpRqK9c5gkmsdZ6o8Ssm54QcK9OMvHZbcxcKivxjoOKWirNxeTrirnayQZ+vUXU4G+f
	iUnkh
X-Gm-Gg: AZFdTZeqU95myYAh+HVYH5GtNG7leTwFnuHF4pBxpPCqghbWLGUxEnpV+lgNAy4HOCC
	BbILSizH7nOH//+FDc0Ry5+GJuG6r/V3ZhYB8pfTaS0YJBmVFijpCY0pDvvhzG+pvEvXyRcSEf1
	/wM+/L3RRy4SF58adVU4ip3KpbC0d+cifgEBSd1gtdwHD00Iy0Hvad/DaWDNVRwrDaAItezcMiz
	jXFHmA0Tn7+3INaioJ511s7NB3WBU+16YM/jTzkjI+7G8qltOePXmS0NPM8qnsN3FF6X1VC+3+Q
	HrZiZkSpuZXjzVhzOWMCAXWGXJvtuR273SzKRDnvuw/pvUb2ZahmvkoiwbIph5w8gSz3986qZTe
	Eqfoly4lH++DPf2IUWBkZ/mi/8C/EbMSHpyTDzHoDP6/BNmbWw/0FIS1GC/pienkpvXfaflnu7v
	4bUn7lyAGoPaEBR3b2ySoNabOJIFnKCBn+9SyQyPtjYZfp/vRQYgGEnroolQ9r957ofe5uhE2Ws
	AHSNO+rAuowX4Q8xMTZUI++HDDBNCpx8oILgQysLPxhhoBm0EZ0qY8mnLTmTenoMFaREsq3HVAX
	inaKr/hNPQET/jWYOOdmXtX8sWjwer3YGnLxa5H1M9/3Bt1mUA6f7zLsb0EGGrSqFpt7IXy8/yB
	AwHmNwwHbYtLsDlNNUVpVrzxYkjuEX8pJcBjI3GmWHs0px/moFTZqc7meeZzHF9/HiN4=
X-Received: by 2002:a17:90b:5543:b0:3a7:250:333e with SMTP id 98e67ed59e1d1-3b41c8dd197mr30468791a91.11.1795980592611;
        Sun, 29 Nov 2026 11:29:52 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from localhost (c-24-20-171-118.hsd1.or.comcast.net. [24.20.171.118])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41ad48786sm48428109a91.9.2026.11.29.11.29.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:29:52 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-python][PATCH 09/26] python3-flask-sqlalchemy: allow building with flit_core 4
Date: Sun, 29 Nov 2026 11:28:52 -0800
Message-ID: <20261129192919.14731-10-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261129192919.14731-1-tim.orling@konsulko.com>
References: <20261129192919.14731-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sun, 29 Nov 2026 19:30:02 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133409
Content-Type: text/plain; charset="utf-8"

Relax the flit_core <4 build requirement to <5. The project already uses
the [project] table, so nothing flit_core 4 removed affects it. Upstream
declined the same change, as for the other pallets projects.

Tested by building with flit_core 3.12.0 and 4.2.0.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 ...toml-allow-building-with-flit_core-4.patch | 25 +++++++++++++++++++
 .../python/python3-flask-sqlalchemy_3.1.1.bb  |  1 +
 2 files changed, 26 insertions(+)
 create mode 100644 meta-python/recipes-devtools/python/python3-flask-sqlalchemy/0001-pyproject.toml-allow-building-with-flit_core-4.patch

diff --git a/meta-python/recipes-devtools/python/python3-flask-sqlalchemy/0001-pyproject.toml-allow-building-with-flit_core-4.patch b/meta-python/recipes-devtools/python/python3-flask-sqlalchemy/0001-pyproject.toml-allow-building-with-flit_core-4.patch
new file mode 100644
index 0000000000..0b5781a5e0
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-flask-sqlalchemy/0001-pyproject.toml-allow-building-with-flit_core-4.patch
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
+index fec75e3..156d18f 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -29,7 +29,7 @@ Changes = "https://flask-sqlalchemy.palletsprojects.com/changes/"
+ Chat = "https://discord.gg/pallets"
+ 
+ [build-system]
+-requires = ["flit_core<4"]
++requires = ["flit_core<5"]
+ build-backend = "flit_core.buildapi"
+ 
+ [tool.flit.module]
diff --git a/meta-python/recipes-devtools/python/python3-flask-sqlalchemy_3.1.1.bb b/meta-python/recipes-devtools/python/python3-flask-sqlalchemy_3.1.1.bb
index 5cd30e0664..c64f9d3239 100644
--- a/meta-python/recipes-devtools/python/python3-flask-sqlalchemy_3.1.1.bb
+++ b/meta-python/recipes-devtools/python/python3-flask-sqlalchemy_3.1.1.bb
@@ -2,6 +2,7 @@ DESCRIPTION = "Adds SQLAlchemy support to your Flask application."
 LICENSE = "BSD-3-Clause"
 LIC_FILES_CHKSUM = "file://LICENSE.rst;md5=ffeffa59c90c9c4a033c7574f8f3fb75"
 
+SRC_URI += "file://0001-pyproject.toml-allow-building-with-flit_core-4.patch"
 SRC_URI[sha256sum] = "e4b68bb881802dda1a7d878b2fc84c06d1ee57fb40b874d3dc97dabfa36b8312"
 
 inherit pypi python_flit_core
-- 
2.47.3

