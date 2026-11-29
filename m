Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.18112.1795980586964206305
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 29 Nov 2026 11:29:47 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=YwoBHTA1;
 spf=pass (domain: konsulko.com, ip: 209.85.215.178, mailfrom: tim.orling@konsulko.com)
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-cdebab6fdb3so1715779a12.2
        for <openembedded-devel@lists.openembedded.org>; Sun, 29 Nov 2026 11:29:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1795980586; x=1796585386; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GduCjUEDq8429E3d0NEh5lkU4QYR+uJd3xZ54WoQvC0=;
        b=YwoBHTA1YgPaoDiuxKHz4wCkfx0jXl8ejv7/xqR0/PYRS8YKGm8+7IAdDpGRQttCtI
         Aws3IeTARrVuL+YeFKeJln3KKn965LdRsCn9XkEpFr6u6Tmzwv/sEHcs7wzNqKrmOw28
         NcfwWhGzajI2Hgk/NzbEriRX/IVgpDfIy3uMo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795980586; x=1796585386;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GduCjUEDq8429E3d0NEh5lkU4QYR+uJd3xZ54WoQvC0=;
        b=lL7SeN9WF7Xih/qjko2CgRm0NT43YAtTUL4IAynnM6/mRMofd1WCdIFBO2YWDBbKez
         ykmN44HpRagPhy7CnDwYfrC8q+Qj2KI0Nf2XiVCcPadKaBYQET9XnJHxnWdSZObRLFD7
         k6urnei/5vIbO3zwTlm9aBowNInYxggcySnv7A3eT8ef2UtDBrVdFFaN06S+2gRjNgQ/
         MSAw1NljGGWNEYmrzNAyFXh3t63VClCIJylCr3A4H6VLqIdX4tJTrKcqdHFdWGqCSQWD
         0LyK8E3OwkE9m6/PtxFfDf++no7I+l7DAUmt5LJYYAtc1wQ3KHLrqgg2/hxakvT9i4eW
         UEbA==
X-Gm-Message-State: APuU4Z+FdfpZeLiDNz2LYLSnhAcDcsgGd8crcw+MtOwj4zG8RjrXhtjn
	RLj3u8PBf2SR34o1xVY62dTuIpyy2a17OcQkzB/JIh/xf/KOEjxvgB7SuLdbDZQ44Cs3OP/v1oV
	zS7fB
X-Gm-Gg: AZFdTZeId6aK0rQg50ad1XmCnI/78DPzISru/Pzb25PaBYzqUgxgZkK7pTIGDVUY2qb
	RHjJL35pGDhZG/OXIq5QAisLSAl/ougWQ4qgVAOYbB1iFViBJYOU3XvRo3Xbp/IRc7I8wBxc2u/
	7SKSBJv25XHZHp+ke6xYOClh8qgiJb0s6vXT5y17Ip0EXfL1no78zjKe7TetGucSm339uZO39lb
	nGOV2gUBswNBM9xc7E6Tu+85su0zQCz3QR6txB4EULWsksGLZDjS0WvScFCocMUgXYAADr1yfWB
	/iEHmYa1e84Ha+5jByo6aylXJLvpWygXtZkiN91DS0kqaQFlrhpxwumz3w/gLJ9eP8dua22b+2F
	LIvdMea+8a8H+xX3Lu70j0ABipkiizcrWlePAKDNB5H34SK8S8FWzuPSHuSvfAAkLwwYzmNhsQq
	N5E9sfaRgj/9SIQRLXbs+ugGREG9d5GSpKYyqvY+ydiJLtY0H6R87qs3sKil7qjBgH4G2HunybA
	nhhBU+Fxxv4hsfNNbXjiZiNmlsjpngqGc3K5slU4EJOrx9TULfphmluyCl1p3izkVyoA2MP+hGp
	DWhUGT0MhPhRUwgyIPBlzwP7uZfyfxrFpgL/MKc9hFzUJCutLhCdNu/HkfgdNcJ3mcF8aLWrZQq
	w/J+Ms/zGbqNf/AwuypcCZvXCOLNHOPz2CVqICJHsqLpd+JiwybsNHYHv5IxAlcksnZPY8qc9FQ
	Enaam+HvIAN3rGyw==
X-Received: by 2002:a17:90b:4b8b:b0:3b3:b9e4:e3ed with SMTP id 98e67ed59e1d1-3b41cb47a0cmr28908152a91.63.1795980586395;
        Sun, 29 Nov 2026 11:29:46 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from localhost (c-24-20-171-118.hsd1.or.comcast.net. [24.20.171.118])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b409330ae8sm51773320a91.7.2026.11.29.11.29.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:29:46 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-python][PATCH 06/26] python3-blinker: allow building with flit_core 4
Date: Sun, 29 Nov 2026 11:28:49 -0800
Message-ID: <20261129192919.14731-7-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261129192919.14731-1-tim.orling@konsulko.com>
References: <20261129192919.14731-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sun, 29 Nov 2026 19:29:52 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133406
Content-Type: text/plain; charset="utf-8"

Relax the flit_core <4 build requirement to <5. The project already uses
the [project] table, so nothing flit_core 4 removed affects it. Upstream
declined the same change, as for the other pallets projects.

Tested by building with flit_core 3.12.0 and 4.2.0.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 ...toml-allow-building-with-flit_core-4.patch | 25 +++++++++++++++++++
 .../python/python3-blinker_1.9.0.bb           |  1 +
 2 files changed, 26 insertions(+)
 create mode 100644 meta-python/recipes-devtools/python/python3-blinker/0001-pyproject.toml-allow-building-with-flit_core-4.patch

diff --git a/meta-python/recipes-devtools/python/python3-blinker/0001-pyproject.toml-allow-building-with-flit_core-4.patch b/meta-python/recipes-devtools/python/python3-blinker/0001-pyproject.toml-allow-building-with-flit_core-4.patch
new file mode 100644
index 0000000000..4eb1085986
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-blinker/0001-pyproject.toml-allow-building-with-flit_core-4.patch
@@ -0,0 +1,25 @@
+From: Tim Orling <tim.orling@konsulko.com>
+Subject: [PATCH] pyproject.toml: allow building with flit_core 4
+
+flit_core 4 only drops features this project does not use (the
+[tool.flit.metadata] table, sdists from VCS and --setup-py), so
+raise the upper bound to <5, as the flit 4.0 release notes suggest:
+https://flit.pypa.io/en/stable/history.html#version-4-0
+
+Upstream-Status: Denied [https://github.com/pallets-eco/blinker/pull/192]
+AI-Generated: Uses Claude Code (Claude Opus 5.5)
+Signed-off-by: Tim Orling <tim.orling@konsulko.com>
+---
+diff --git a/pyproject.toml b/pyproject.toml
+index c98fb02..2218dca 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -20,7 +20,7 @@ Source = "https://github.com/pallets-eco/blinker/"
+ Chat = "https://discord.gg/pallets"
+ 
+ [build-system]
+-requires = ["flit_core<4"]
++requires = ["flit_core<5"]
+ build-backend = "flit_core.buildapi"
+ 
+ [tool.flit.sdist]
diff --git a/meta-python/recipes-devtools/python/python3-blinker_1.9.0.bb b/meta-python/recipes-devtools/python/python3-blinker_1.9.0.bb
index 7ddcd04b62..5812b6b211 100644
--- a/meta-python/recipes-devtools/python/python3-blinker_1.9.0.bb
+++ b/meta-python/recipes-devtools/python/python3-blinker_1.9.0.bb
@@ -3,6 +3,7 @@ LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=42cd19c88fc13d1307a4efd64ee90e4e"
 
 SRC_URI += "file://0001-Add-asyncio-fixture-to-test_async_receiver.patch"
+SRC_URI += "file://0001-pyproject.toml-allow-building-with-flit_core-4.patch"
 SRC_URI[sha256sum] = "b4ce2265a7abece45e7cc896e98dbebe6cead56bcf805a3d23136d145f5445bf"
 
 inherit pypi python_flit_core ptest-python-pytest
-- 
2.47.3

