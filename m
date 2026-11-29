Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.18126.1795980611485252426
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 29 Nov 2026 11:30:11 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=duLUw1vt;
 spf=pass (domain: konsulko.com, ip: 209.85.214.179, mailfrom: tim.orling@konsulko.com)
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f04fab527eso73317245ad.0
        for <openembedded-devel@lists.openembedded.org>; Sun, 29 Nov 2026 11:30:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1795980611; x=1796585411; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q9Wdw7wfZaceluTn4vlnLP5GlAkU2Fw4oXMEN7SC6ag=;
        b=duLUw1vtbyEb7IRh45ts9kl9bEV9EmYM9x5JGftaGD2ht7ZyW/IrF7l6NJ73X0kIxV
         FVcGK5TaiXeRwiVFbvI8a1iCPZxWbJbRLzA4Nr0mwhEXixAOljtVFbNcBqNOU8pC28aJ
         TPEIUj2MF8mau9hVMfPA2492FDvlPd6KsS6Aw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795980611; x=1796585411;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=q9Wdw7wfZaceluTn4vlnLP5GlAkU2Fw4oXMEN7SC6ag=;
        b=xx4J3jcq/ZyMH7L2g0jfj27wm6HWqzQAFfpR3WjGZyO80hCkSIP8cZTiUt5Dugsg4b
         5NBxZdjJB2IOoq5gVOR68TzdnmnZmPWbhFPUkv50l8NT6QRCnVlT99RsyVaF8iM4dFnm
         3hwPa/9vRsEeg9fiPg4ZlVVzX2MhfGpLo78sCkxGpYbiMxU9yhHigz425YjIEHWYhZpe
         A7adJj7I4qzjkGfPEz/oWNe8CNDSQrTdRMydRN8FWcStdxelkcamMeIf+nu4Q40msYPy
         6Y0kYRUyfjyAUBvYvGMf113J4BtD3kzccSNpEdZTCU8U/7jNU9ucce4LTQRYrPDZQdeO
         uMtg==
X-Gm-Message-State: APuU4Z/Bqqc2PKCzFAUK5N5FsiSHY6PPt29t+b53jIM3soTJnojzlETv
	LO7m+TEhCsbKAf9mSnVO5dwINDlZZJK6AzwJ2qViE0EJKBiQBPJnqo02hLxTHkTpHjso5wgKWdC
	1NZpmMv0=
X-Gm-Gg: AZFdTZfAM7KGuYleZb1vkeK2VJE3Sa7hY5qwFLxGy5OUO9UTyl6YSofhAwnrwxP41N7
	nHnEG2jh5x8TqXW2qCwz1VMf52O9YzxpmHzEr1vc5+Y5g81zSRKJDAt+pY8loSK3q2T4Zgt0r6Q
	bo8uNtv7BBKvvYqwqKBclvEVt5s5928p40rYtROC0lQT4/7iN6HhreRtg2XBHaijuV8wN8iHQO5
	yE3e904rk26XsWBie4yB3ejHGWFE/FSp5B4y9LYieFRPIP9obrIFFPTRyEsy47sJI+Sw0bdzEtY
	2PWv6y6TNHx6jnqsxrhGZyRff82Sczi17H9Y1IabKxagt3EpuqMd76BIPVColltqOxBy9UcslT+
	TpSCC7PjjnuUkfdMw3XjosZ2N8jPLP4ZmU0WvgVmra0of+Hojyy+WkvS8O3fdtI+kHBTwAp0oY9
	1bmVY/J7eg8/OqsmDIWquuzgFPYosgQMpeNN5mT0R0j5SyL9I9IetKUPa5GULg8ewNoV86T0BzK
	xIQ6hr3GM6bOwWFl1Re2f/fEMRUOX5XFXqalUvQLO9pj/GoHmV3dUw90elCc0GAIrixjCm7jF0V
	ibWjhqOip0hFk887mBMUwTLZWEPjLtpJYzOMP44c9+JHCjID02qtO7aqhCOHTpssgeM0PgN9Yac
	HxWDS0bxz72ToZv+98gTEkfhI8fTyVXnsFe+sX2nh612OCYnCVyV68Q8FpLT5EPVJQA==
X-Received: by 2002:a17:90b:35c3:b0:3a8:c0cd:57fb with SMTP id 98e67ed59e1d1-3b41c959689mr30996726a91.42.1795980610930;
        Sun, 29 Nov 2026 11:30:10 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from localhost (c-24-20-171-118.hsd1.or.comcast.net. [24.20.171.118])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b73b2b3sm24086000a91.2.2026.11.29.11.30.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:30:10 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-python][PATCH 17/26] python3-python-xmp-toolkit: allow building with flit_core 4
Date: Sun, 29 Nov 2026 11:29:00 -0800
Message-ID: <20261129192919.14731-18-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261129192919.14731-1-tim.orling@konsulko.com>
References: <20261129192919.14731-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sun, 29 Nov 2026 19:30:13 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133417
Content-Type: text/plain; charset="utf-8"

Relax the flit_core <4 build requirement to <5. The project already uses
the [project] table, so nothing flit_core 4 removed affects it. There is
no upstream change yet.

Tested by building with flit_core 3.12.0 and 4.2.0.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 ...toml-allow-building-with-flit_core-4.patch | 25 +++++++++++++++++++
 .../python3-python-xmp-toolkit_2.1.0.bb       |  1 +
 2 files changed, 26 insertions(+)
 create mode 100644 meta-python/recipes-devtools/python/python3-python-xmp-toolkit/0001-pyproject.toml-allow-building-with-flit_core-4.patch

diff --git a/meta-python/recipes-devtools/python/python3-python-xmp-toolkit/0001-pyproject.toml-allow-building-with-flit_core-4.patch b/meta-python/recipes-devtools/python/python3-python-xmp-toolkit/0001-pyproject.toml-allow-building-with-flit_core-4.patch
new file mode 100644
index 0000000000..8575ead2b5
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-python-xmp-toolkit/0001-pyproject.toml-allow-building-with-flit_core-4.patch
@@ -0,0 +1,25 @@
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
+index b97ede1..977366f 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -46,7 +46,7 @@ test = [
+ ]
+ 
+ [build-system]
+-requires = ["flit_core >=3.2,<4"]
++requires = ["flit_core >=3.2,<5"]
+ build-backend = "flit_core.buildapi"
+ 
+ [tool.flit.module]
diff --git a/meta-python/recipes-devtools/python/python3-python-xmp-toolkit_2.1.0.bb b/meta-python/recipes-devtools/python/python3-python-xmp-toolkit_2.1.0.bb
index 6a2853cf4b..eb5922ab39 100644
--- a/meta-python/recipes-devtools/python/python3-python-xmp-toolkit_2.1.0.bb
+++ b/meta-python/recipes-devtools/python/python3-python-xmp-toolkit_2.1.0.bb
@@ -4,6 +4,7 @@ HOMEPAGE = "https://github.com/python-xmp-toolkit/python-xmp-toolkit"
 LICENSE = "BSD-3-Clause"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=30fa74de63728af31f13dc3bb8cb1756"
 
+SRC_URI += "file://0001-pyproject.toml-allow-building-with-flit_core-4.patch"
 SRC_URI[sha256sum] = "ca0aa2c60d418dd2558767db59953ab5954fb5b87dc0b50cecd60566b0b4e2da"
 
 inherit pypi python_flit_core ptest-python-pytest
-- 
2.47.3

