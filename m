Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.18106.1795980580611558914
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 29 Nov 2026 11:29:40 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=A8pJtyIW;
 spf=pass (domain: konsulko.com, ip: 209.85.215.176, mailfrom: tim.orling@konsulko.com)
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-cded3aee68bso942364a12.0
        for <openembedded-devel@lists.openembedded.org>; Sun, 29 Nov 2026 11:29:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1795980580; x=1796585380; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pT5EfhBHkMQr5rLg7QfecRbHlq0zthZu/Bvj5nFWerE=;
        b=A8pJtyIWNw9kdUWFI+7vzJwoQU/SG6xnp86dTx3xaa+46Ncdl1RBLuuVmSiq6N7r9S
         2AMdiPLUciWx+3QwqHFdeF/u2eSeFKk8P2ZgmzQFwqkCmwz+4/AMZGr5cvgclK0uOnCi
         3Zr35BLLK0VGa/77pXqjWTO2UQsXHWbo4MTT8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795980580; x=1796585380;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pT5EfhBHkMQr5rLg7QfecRbHlq0zthZu/Bvj5nFWerE=;
        b=FSROMp5p5M/41yjvBeLXHMe2vyFNIh70ePY/i4KQBNgmZULEzUn32UBVyWesW7dQRr
         qsHJtPczN0us3h/8CT41osHroKCTuAbmsvvTA2yOrOspqyMhoUkSYCMtZElQ2Ltk15gx
         k4r+CkdOF4QgqoIIA4uhD8csm4T4fL1D2vDZ36kHBZtUm9cDdiJL5SIRCodgDJ5rusGN
         iZr9HZ9PbL6es0pMpzq915vU+naQ3wIb/I3rHghegCsNOnW8TN08stb9yKZnuQa1PNub
         XzhExAfWLMyXYuZmP2GxkA1rv9I3tNfw6S3/TOF7c6ahbfGXG0MAVS2Hordwvun8oFtS
         xLAA==
X-Gm-Message-State: APuU4Z+ViovwSF//IMomfZUbPexlVuCmiqTdo/UI35PtA8kScD6JKJ7l
	M2dP1KgihhUuWFS2Q6WKxCr5q3I/dOHWN83NebllWt8Z4MylTXkJFpwiy/RFr3JhBGLmOJBte3g
	glc0b
X-Gm-Gg: AZFdTZew4aFWebIfhSIXXRiIg406aWnTRfY1RLYveuF2mmZ+dWTm6N2f9R9evtkXI5H
	rM8YZNyyrLtYH62SrhJB0u4JyRHkyUCCx8jQwRoxfi1AcQZRkzUT50HPiALZtcWjmjuhjHtFImC
	40lW5r+lkU2MKlp4+tJzPc9cX8lgyok7FU6voTbpe/X1S4PVdJHE/jb9t2NeE7H0BtayqC0LahV
	OPcTexg4CjWUf6J0iqEMYWHIHuRYEM4QTo8TMS3benAGm8D4FjX6oMa/ydSzeJ1ISnkb286hAwX
	9YRsWgOkV99q8JfQB+8QmdarsRGHZzUQiauHlJ9AwreC5na6vwXrT7Yr3zjZ2xnvp8JSJTKv//Y
	8fMg8cprDp0/R1Z+OqOzX5qGWW3yWr0PEbOXSXB8O5unzgq23IROwQAC3amtgZqd3G4VHKU+o2E
	u+P2XRL/UFaDPU++gqNyuimuhnBm55PddH+aN8TTtQgFLDgrxg4uegvRqYYq+WmVpvhfT6d1fQN
	bJWFs4AWV8cKIFy4XBAUpeqKuem0E1cjbI0vySx5tEoCYpL7a9QVpUm19tP3cjlHw6mxe/dRsim
	ROtOGLSsku7EN4UIm1qBN6PLa7eW9breRT+AC5+BdZ8COv+5JFu2x8ve0QxrXUqHvFXKk3F4Q+f
	Tml+ddPBW+Fx3FtmFnehEYfS/4LzUX9Vha72uJVVXp41WUoCqLpIZTsMS94+g38ADbw==
X-Received: by 2002:a17:90b:3f0f:b0:3b0:9409:6969 with SMTP id 98e67ed59e1d1-3b41c90813cmr25660002a91.19.1795980579928;
        Sun, 29 Nov 2026 11:29:39 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from localhost (c-24-20-171-118.hsd1.or.comcast.net. [24.20.171.118])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4dfbe54a2sm29143035a91.17.2026.11.29.11.29.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:29:39 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-python][PATCH 03/26] python3-arrow: allow building with flit_core 4
Date: Sun, 29 Nov 2026 11:28:46 -0800
Message-ID: <20261129192919.14731-4-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261129192919.14731-1-tim.orling@konsulko.com>
References: <20261129192919.14731-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sun, 29 Nov 2026 19:29:41 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133403
Content-Type: text/plain; charset="utf-8"

Relax the flit_core <4 build requirement to <5. The project already uses
the [project] table, so nothing flit_core 4 removed affects it. There is
no upstream change yet.

Tested by building with flit_core 3.12.0 and 4.2.0.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 ...toml-allow-building-with-flit_core-4.patch | 23 +++++++++++++++++++
 .../python/python3-arrow_1.4.0.bb             |  1 +
 2 files changed, 24 insertions(+)
 create mode 100644 meta-python/recipes-devtools/python/python3-arrow/0001-pyproject.toml-allow-building-with-flit_core-4.patch

diff --git a/meta-python/recipes-devtools/python/python3-arrow/0001-pyproject.toml-allow-building-with-flit_core-4.patch b/meta-python/recipes-devtools/python/python3-arrow/0001-pyproject.toml-allow-building-with-flit_core-4.patch
new file mode 100644
index 0000000000..8b0a93224a
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-arrow/0001-pyproject.toml-allow-building-with-flit_core-4.patch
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
+index d7d176a..0cff14a 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -1,5 +1,5 @@
+ [build-system]
+-requires = ["flit_core >=3.2,<4"]
++requires = ["flit_core >=3.2,<5"]
+ build-backend = "flit_core.buildapi"
+ 
+ [project]
diff --git a/meta-python/recipes-devtools/python/python3-arrow_1.4.0.bb b/meta-python/recipes-devtools/python/python3-arrow_1.4.0.bb
index ea3c976170..7b8121e6d1 100644
--- a/meta-python/recipes-devtools/python/python3-arrow_1.4.0.bb
+++ b/meta-python/recipes-devtools/python/python3-arrow_1.4.0.bb
@@ -7,6 +7,7 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=14a2e29a9d542fb9052d75344d67619d"
 SRC_URI:append = " \
     file://run-ptest \
 "
+SRC_URI += "file://0001-pyproject.toml-allow-building-with-flit_core-4.patch"
 SRC_URI[sha256sum] = "ed0cc050e98001b8779e84d461b0098c4ac597e88704a655582b21d116e526d7"
 
 inherit pypi python_flit_core ptest-python-pytest
-- 
2.47.3

