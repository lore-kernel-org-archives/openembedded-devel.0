Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.26994.1798678707729014864
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 30 Dec 2026 16:58:27 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=gaQ00VS9;
 spf=pass (domain: gmail.com, ip: 209.85.210.170, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8f23e273f34so3465694b3a.1
        for <openembedded-devel@lists.openembedded.org>; Wed, 30 Dec 2026 16:58:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798678707; x=1799283507; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GNWGXRq76mSo3DZqpH8wIqdE93R2ixlTAG5qzFAT25g=;
        b=gaQ00VS97mGcXhBDP1RNFk5KDpfBJh6aolO8DknrmnjrSwihe0pcYplG66fl7vU5BP
         R/mCKBHaoSt5rACQNZnm5sgLElLqhemP5bBcQQwb4h//a2EkUd1aakTFveqOOrfiafXX
         6RvPc3hMZISYAO4fxt/AkqbISCnUKbk7B4dGpFgb/dpH3TzbcPR8y6r0emtuESiVK8RM
         yVUQHiOxlan5AgZuZiSeINDvUjPTaHii02NxgAtR7byk5VmCCaYeCxspn+7ZTLbZLI8G
         +H8rVH2DgnGCeKNBoKV9uxnSaMKT0taBdOtDyoIsqmTngEwUV+85VuHz3T2qGLUpdc1P
         4mHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798678707; x=1799283507;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GNWGXRq76mSo3DZqpH8wIqdE93R2ixlTAG5qzFAT25g=;
        b=wp6Eurvi2FBup8OsX3/0fphDWyNbnyy/bDFY52EtEEpUuNTbSiu0jITYUcMbRoojxd
         uqnF3kAT7p1pmOkxzo32EVYtJ1+H2adNDoatvmXtTpqFEO5qmBoz2hcenu8EM44Kk4gJ
         dUgcZKHZpeNQp2u21h1IA6OjPafu9xF+Mp17IP8DV3xT7JEoonYLac+VzPZvv6H9Fgg0
         BgEmb6JHd4Z/dSbMlmI3/dinJEdxmZMnQcBIx34xzwNLLIZ9rQ6MQo2/kiWEj4iG5UpI
         wcBbiqjzHD9KKhlreAGHJ3fnA3Zf//xg8OtRiOsragRitcUEHEzYmfBGnj6QU8elN8NS
         68rA==
X-Gm-Message-State: AB4q+uFumRuvmcc2pWIHhLC7AMDFqZQHAug4GL3bTnFHTUQ+hS6gfWi1
	w5SpWjZ0gqtg1IxVD3lN8lp0+nP15wI+U+iwmEpW+fBUEB5MzmEcVgjFkZnjUPNL
X-Gm-Gg: AZFdTZfBHLGE9dsCtEDWKdhQTXERTXR+d7YB08B5ZFWtQPkREiQh0larGcqs3OMtXn2
	UqU8w/tbOhtEdePgamuaHwpH9NycQHr4BzeiFCCEUPk/hSjRDPpIRv+JIx16+UiMC5WQFsZUWrb
	PaGSsTphdxwHWuG8vEEdJwnxfi5psT8ETPzaIKunr6QSKRcd9EBXK37ZvRzTmtqcpx/pttDBfxU
	ILGZIChhV/F+zAFGxKJyOrQ1kZUxMAWm9Rrwxq1aa2GKERAzB4PNHPfpee6WxBo6BDOMuAePuP1
	tO+Xqn6pN9/yYwKtuUK9CZHeAJTM92yMw2gk9pFmTnYheGTfrlgx+ibJFE8xy5VSOGuZRfw4sDi
	QnBw95dmSr7NLMuaAi+hNSuPfisD7ysnhXyC366GCtW1GAcJ0zZhIbgil5pLV2fiNC1NW6i+33f
	a7dqj0OgMASsFv9xQ/ZbIxts6ecmIszLaQ7exukOec3SRPk6eaGjSbHpP6BZ+MFZY3GuIpBdgyW
	Kvv8sgFWJTxhfGhDsQ1zdvFMDHGuosw4Ilt1rlyPOuo1Srkg2AW2NYDk+pbCNWGuNutsgTFH+YA
	FU/OFDEI+bAebDTdv7VZl5nzfRbmfxZnMm/0I8Ppgs1MOnwJD3x8E2B7AvffB+/5NbjZ91v/Nsj
	dqPKxr6qfQCn9XWDvt9sVdETDLaSejxLOCwdlEEHxlqud7fk=
X-Received: by 2002:a17:90b:39a7:b0:3ab:413:49b6 with SMTP id 98e67ed59e1d1-3bbbb7c8e04mr22815458a91.41.1798678706953;
        Wed, 30 Dec 2026 16:58:26 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.9])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc659bf16fsm11954337a91.4.2026.12.30.16.58.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:58:26 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][PATCH 2/11] mbpoll: upgrade 1.5.6 -> 1.5.9
Date: Thu, 31 Dec 2026 13:58:03 +1300
Message-ID: <20261231005812.2017834-2-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261231005812.2017834-1-ankur.tyagi85@gmail.com>
References: <20261231005812.2017834-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 00:58:32 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135175
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Changelog:
https://github.com/epsilonrt/mbpoll/releases/tag/v1.5.9
https://github.com/epsilonrt/mbpoll/releases/tag/v1.5.8
https://github.com/epsilonrt/mbpoll/releases/tag/v1.5.7

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../mbpoll/{mbpoll_1.5.6.bb => mbpoll_1.5.9.bb}            | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)
 rename meta-oe/recipes-devtools/mbpoll/{mbpoll_1.5.6.bb => mbpoll_1.5.9.bb} (77%)

diff --git a/meta-oe/recipes-devtools/mbpoll/mbpoll_1.5.6.bb b/meta-oe/recipes-devtools/mbpoll/mbpoll_1.5.9.bb
similarity index 77%
rename from meta-oe/recipes-devtools/mbpoll/mbpoll_1.5.6.bb
rename to meta-oe/recipes-devtools/mbpoll/mbpoll_1.5.9.bb
index 094d26fe2b..2450994701 100644
--- a/meta-oe/recipes-devtools/mbpoll/mbpoll_1.5.6.bb
+++ b/meta-oe/recipes-devtools/mbpoll/mbpoll_1.5.9.bb
@@ -9,8 +9,11 @@ LIC_FILES_CHKSUM = "file://COPYING;md5=1ebbd3e34237af26da5dc08a4e440464"
 DEPENDS = "libmodbus (>=3.1.4)"
 
 SRC_URI = "git://github.com/epsilonrt/mbpoll;protocol=https;branch=master;tag=v${PV}"
-SRCREV = "4e0b78ea69645e97612f0115bf2e307116628305"
+SRCREV = "3e02539dc215fab9ead7067626659292c1a021ff"
 
 UPSTREAM_CHECK_GITTAGREGEX = "^v(?P<pver>\d+(\.\d+)+)$"
 
-inherit pkgconfig cmake
+inherit pkgconfig cmake bash-completion
+
+PACKAGES += "${PN}-zsh-completion"
+FILES:${PN}-zsh-completion = "${datadir}/zsh/site-functions"
