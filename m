Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.18389.1795980631934844037
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 29 Nov 2026 11:30:31 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=g9WlZpwx;
 spf=pass (domain: konsulko.com, ip: 209.85.216.45, mailfrom: tim.orling@konsulko.com)
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so5516983a91.1
        for <openembedded-devel@lists.openembedded.org>; Sun, 29 Nov 2026 11:30:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1795980631; x=1796585431; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TEjN5TQKksSp5lTaKsSUSnYxOnuTfp58K/aJnPBpDvA=;
        b=g9WlZpwxv6GotrxItUcLtWMRE5bdb3N3FLrBWgkF5cqrEI6D4dbwhj8HHw0PrErXCb
         9wjcBUiqfej61Czt5DmktiEbmRmAbFTSRZVNz0+nFt8Zo1WVCumXdsFJcpLP3CoVNulE
         Qx38Cl9QaxamixFT+FAh0nhhQ/SWDwJk6tJ5E=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795980631; x=1796585431;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TEjN5TQKksSp5lTaKsSUSnYxOnuTfp58K/aJnPBpDvA=;
        b=Fh0Nx2y43xig7I1YjeKipjHhtOKh78Rghttbd+A+dP47fCGQgVA3hBYZPyFxji2bQZ
         1Zi1vozFd+vSinxEunlnZXdhSO8gKdRZS5HGnAzR3sqJAstZfgoq//4PAs3wHous8lEg
         a1DrgB4Wp3cUgP2Vk1cYHkAzzD8S+pRy3jzjrMg3mvV9OZss3WAseD/fQ7LXKtkj6hAZ
         fpmTHL3EhNioPRFI87XP2nF7K20jYZvBrS6SKZ3BstdqEz5Kw4iseNRXp6y5B7oPoS1o
         tXQEWUMCEi/X49wNSeEYXpkFKsUv0s/eOXgxS+MBKsY1fZW1A+oQPjtEHeQESYT1+LCC
         DVJw==
X-Gm-Message-State: APuU4Z9f+X/LOy3H51thpp+OP7PwXWbqPzeCz3eZYCzFmdBKdKbyKmaa
	UmOPmi7pR6uufWk/9OvjdflL4g2HB0Y+hcoNmj91B/u0Bfo8Px6hcr3wBeEDZy8VqM9EvTk+GH3
	KfaGT
X-Gm-Gg: AZFdTZetpE6WQ+YcIOBJeoo5q8GZKc00oaNZjzol3Jbz1ZhuVvSzaxvmMlnePVwHfI7
	xCaVclJsfmOUd0odBdfVkF1t3nwievxsnInpAbsrPTZOag7nEagnZJLNzPEqEi914MwTlagT8NP
	Mztbp+ejJiz5CpimX8gURDb+h6WSffBnsalmH5gAWPMrDUbfYFBscuGy24X0ONL7tu2vmejw5D+
	JGTbg3CnVNODKjGaTynWPN659QhHELOQOlvTqdXrHsq8tIEHsjPiFKg0yiRobgIkdFIvsjAI1Ho
	NAu2ba+inubiJzP/3k45VqnSpa6wC6K2sD8oEgz1JIEaLb/Yj3AsytDGb0LGagldf2XIq0VoV/R
	LH9kDqOGkOKcZFDvDNhHaMH5yXhn0+d5Y+bjCFnQCWdwmakkxaWBeYqRsaSHAjat0jfaa+7rgVY
	ji40Lyta9dlIYC6xSHfePxecbX8F64OnibMBazM2XSwnAgIL6VCAn06ocxaW+4vgmAm3IYRTWdt
	3CHg5CgZrnJuhp/aTvE5qx8fy6VP+pHnmxs/TQKcBnhYk1P/MS2ggedrXYJOK45tjlTAW8JK+Kq
	vig7T60tLPFpzLmAEj293wTbXHGFYMIHj8txmyvBZnzp5Y1Y4JP9PjXApTac+82TG1Zilmv78lo
	n7HHXA8h862sWFlM5svcivSja8mJVcyZLyfK0O0cGvg3Z+4C9mJmJmlnD3zldkw3jWw==
X-Received: by 2002:a17:90b:4d10:b0:3ac:9669:846b with SMTP id 98e67ed59e1d1-3b41c852826mr30568955a91.9.1795980631137;
        Sun, 29 Nov 2026 11:30:31 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from localhost (c-24-20-171-118.hsd1.or.comcast.net. [24.20.171.118])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d639fdsm51914474a91.10.2026.11.29.11.30.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:30:30 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-python][PATCH 25/26] python3-gspread: allow building with flit_core 4
Date: Sun, 29 Nov 2026 11:29:08 -0800
Message-ID: <20261129192919.14731-26-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261129192919.14731-1-tim.orling@konsulko.com>
References: <20261129192919.14731-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sun, 29 Nov 2026 19:30:33 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133425
Content-Type: text/plain; charset="utf-8"

Relax the flit_core <4 build requirement to <5. The project already uses
the [project] table, so nothing flit_core 4 removed affects it. There is
no upstream change yet.

Tested by building with flit_core 3.12.0 and 4.2.0.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 ...toml-allow-building-with-flit_core-4.patch | 23 +++++++++++++++++++
 .../python3-gspread/python3-gspread_6.2.1.bb  |  1 +
 2 files changed, 24 insertions(+)
 create mode 100644 meta-python/recipes-devtools/python3-gspread/python3-gspread/0001-pyproject.toml-allow-building-with-flit_core-4.patch

diff --git a/meta-python/recipes-devtools/python3-gspread/python3-gspread/0001-pyproject.toml-allow-building-with-flit_core-4.patch b/meta-python/recipes-devtools/python3-gspread/python3-gspread/0001-pyproject.toml-allow-building-with-flit_core-4.patch
new file mode 100644
index 0000000000..21dcd8876d
--- /dev/null
+++ b/meta-python/recipes-devtools/python3-gspread/python3-gspread/0001-pyproject.toml-allow-building-with-flit_core-4.patch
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
+index deb3670..b50c4c0 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -1,5 +1,5 @@
+ [build-system]
+-requires = ["flit_core >=3.2,<4"]
++requires = ["flit_core >=3.2,<5"]
+ build-backend = "flit_core.buildapi"
+ 
+ [project]
diff --git a/meta-python/recipes-devtools/python3-gspread/python3-gspread_6.2.1.bb b/meta-python/recipes-devtools/python3-gspread/python3-gspread_6.2.1.bb
index 950467ab19..c524a7361b 100644
--- a/meta-python/recipes-devtools/python3-gspread/python3-gspread_6.2.1.bb
+++ b/meta-python/recipes-devtools/python3-gspread/python3-gspread_6.2.1.bb
@@ -3,6 +3,7 @@ HOMEPAGE = "https://github.com/burnash/gspread"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=9488e21983675fa56dc05af558b83e2f"
 
+SRC_URI += "file://0001-pyproject.toml-allow-building-with-flit_core-4.patch"
 SRC_URI[sha256sum] = "2c7c99f7c32ebea6ec0d36f2d5cbe8a2be5e8f2a48bde87ad1ea203eff32bd03"
 
 RDEPENDS:${PN} = " \
-- 
2.47.3

