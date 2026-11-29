Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.18105.1795980578512001320
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 29 Nov 2026 11:29:38 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=Uc0PCoO7;
 spf=pass (domain: konsulko.com, ip: 209.85.216.42, mailfrom: tim.orling@konsulko.com)
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b487f44ee0so4264616a91.0
        for <openembedded-devel@lists.openembedded.org>; Sun, 29 Nov 2026 11:29:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1795980578; x=1796585378; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=79v5absNIRijlJNcrk26YS8YjW2klteaHIosZD9vYrk=;
        b=Uc0PCoO7B9a5c3Ii1yoBjxvUqnIe2sx6bek6DJ2/TEjloJ1dUio7VoIod9lQXjhASX
         pt6ma+Y9iAuvC8WSR2RoGmnlhk/sB44hhchdpa3jdgxjKjQHengORsTpYF1mRDsl0h1Y
         ILR+8GslaS21ea2I9ji1KUPGbPWitlCg9H7j0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795980578; x=1796585378;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=79v5absNIRijlJNcrk26YS8YjW2klteaHIosZD9vYrk=;
        b=XRUl6745BUubTLe8zJoSOasHqyVQn14ezhOjI3n+l6GOCE1N3GgcUjL1+o+tqHmEni
         4I2Labw0klNi98dt895CSDNEjjiCwSijoS2IXszyp21zvgW5+st3ovvvc/3OuZLtwSCh
         Kgb/bgGzQ7SP5+EyCNXTu8aiWyKxRtf4Dt68DvKcufRz2iDKd0kp0aa9ydFN3JyWpwk6
         0TaB0Y08o23hPisFAvMNb7WVIv4WLqWixSMJRtUoh6R9VX0/2g7EKTOd4Ry/x6msAPPk
         JwSg11jWPGWziTAzXaNhdWAhi6ehgrWm93omcBQItgY6TwlgERCNHAdUsN1BE9yKLHKZ
         +0MQ==
X-Gm-Message-State: APuU4Z+JyfI2a4PXd4g9DcBOXDWU8Jxq7u/trMXWJzEYRrzo9T9HTaHL
	UNJaUZoWjlE5pXshyf0xlMhcce5vdCqNDuUacLgX0a0z/osNsDDqe/RRjLWAgx3rOZs6l0LPgsp
	ZpFBqHwY=
X-Gm-Gg: AZFdTZe3YIlJszFeqRohyQsqEDGUEJk4lXdYuAoZP8uHD1p09RAbLWo0FPhqAkVam83
	qTe8A3yGd5anX46BxE3qEyYD0VcTmsYu/KAQU31haLUhO5b1ipN8ct+7IZP/MdKLqMO/5wyOwgh
	hw/WpsI5AAY1p/EiMqEYzOfpZGwvUU+3GknftqpU1iAJiv6soPXNp0KrZnzsnwJJitqyKq8HE3c
	NzcRIxnVY/FZh5qKqK29Uaq6INgMZKp07JT4k8zAMb1w2Dmf8zyYZPBhZbXe6RLwo5L4fvkkHeg
	ZBVfnKUKpdHGUrStnrvcKd8rQGPQrr9kzcZrVu3NHjmPluwQ1iKJp7Fkw5lsbrfJRIkda3R6tq+
	gt1kWFErrV/ZvM1RX4Mmh1o9aNEeV3JarXUr7glLOFs2ikwWqpSSARdCXjdZsDeRqo/x0eA1x9z
	+QoF/s/HrOMEkWD16bzrYZVEfgtm0Cgi2rPhhvV+9bGOVSCw31TPxFC7whmtm75dZqTNh2dambx
	mHx/r5qLzLVXwVXOSqAwhDZHf/GjIpggApYZZnOTGj4RLwOKlQtYrNMdj3Ob9hKFXRmangge6S8
	JKXQ2ilhoFOPnxznBg8z6Asadk3VPrfLd+vkCWsLjd6XIoj0yd1gYB4iuX8JzplraXiSfbOMTZS
	ubcsJfjBRCVGwxUc3+bzuAcgBO5/YdQXxFC5IkQYQ5xjkJK3Y0N2Y68ygzZN8Ptap9A==
X-Received: by 2002:a17:90b:4d10:b0:3ac:9669:846b with SMTP id 98e67ed59e1d1-3b41c852826mr30567434a91.9.1795980577864;
        Sun, 29 Nov 2026 11:29:37 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from localhost (c-24-20-171-118.hsd1.or.comcast.net. [24.20.171.118])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b40578d771sm50402181a91.1.2026.11.29.11.29.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:29:36 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-python][PATCH 02/26] python3-argh: allow building with flit_core 4
Date: Sun, 29 Nov 2026 11:28:45 -0800
Message-ID: <20261129192919.14731-3-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261129192919.14731-1-tim.orling@konsulko.com>
References: <20261129192919.14731-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sun, 29 Nov 2026 19:29:41 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133402
Content-Type: text/plain; charset="utf-8"

Relax the flit_core <4 build requirement to <5. The project already uses
the [project] table, so nothing flit_core 4 removed affects it. There is
no upstream change yet.

Tested by building with flit_core 3.12.0 and 4.2.0.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 ...toml-allow-building-with-flit_core-4.patch | 23 +++++++++++++++++++
 .../python/python3-argh_0.31.3.bb             |  1 +
 2 files changed, 24 insertions(+)
 create mode 100644 meta-python/recipes-devtools/python/python3-argh/0001-pyproject.toml-allow-building-with-flit_core-4.patch

diff --git a/meta-python/recipes-devtools/python/python3-argh/0001-pyproject.toml-allow-building-with-flit_core-4.patch b/meta-python/recipes-devtools/python/python3-argh/0001-pyproject.toml-allow-building-with-flit_core-4.patch
new file mode 100644
index 0000000000..f3533cc864
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-argh/0001-pyproject.toml-allow-building-with-flit_core-4.patch
@@ -0,0 +1,23 @@
+From: Tim Orling <tim.orling@konsulko.com>
+Subject: [PATCH] pyproject.toml: allow building with flit_core 4
+
+flit_core 4 only drops features this project does not use (the
+[tool.flit.metadata] table, sdists from VCS and --setup-py), so
+raise the upper bound to <5, as the flit 4.0 release notes suggest:
+https://flit.pypa.io/en/stable/history.html#version-4-0
+
+Upstream-Status: Pending
+AI-Generated: Uses Claude Code (Claude Opus 5.5)
+Signed-off-by: Tim Orling <tim.orling@konsulko.com>
+---
+diff --git a/pyproject.toml b/pyproject.toml
+index 83e4761..b94a19c 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -1,5 +1,5 @@
+ [build-system]
+-requires = ["flit_core >=3.2,<4"]
++requires = ["flit_core >=3.2,<5"]
+ build-backend = "flit_core.buildapi"
+ 
+ [project]
diff --git a/meta-python/recipes-devtools/python/python3-argh_0.31.3.bb b/meta-python/recipes-devtools/python/python3-argh_0.31.3.bb
index 82b45d5aaa..2f0bdc70b6 100644
--- a/meta-python/recipes-devtools/python/python3-argh_0.31.3.bb
+++ b/meta-python/recipes-devtools/python/python3-argh_0.31.3.bb
@@ -14,6 +14,7 @@ LICENSE = "LGPL-3.0-or-later"
 LIC_FILES_CHKSUM = "file://COPYING.LESSER;md5=3000208d539ec061b899bce1d9ce9404 \
                     "
 
+SRC_URI += "file://0001-pyproject.toml-allow-building-with-flit_core-4.patch"
 SRC_URI[sha256sum] = "f30023d8be14ca5ee6b1b3eeab829151d7bbda464ae07dc4dd5347919c5892f9"
 
 inherit pypi python_flit_core
-- 
2.47.3

