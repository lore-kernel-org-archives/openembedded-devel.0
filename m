Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.646.1798569914098847307
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 29 Dec 2026 10:45:14 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=uEyRK4q8;
 spf=pass (domain: gmail.com, ip: 74.125.82.51, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b589050416so4605375c88.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 29 Dec 2026 10:45:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798569913; x=1799174713; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7gAIBM9Xua4DTH72cQy7IbIyQDBDY9MjPt8R9nzf3Tw=;
        b=uEyRK4q8Yw/RfFYY1T2V+b608P7EZbRdVH2/J8fH/5NZbFau541/18emo+RYxcUIaG
         jjkOn/eGo2iYGo+CnVZdGMIev42KmNLVsrfXjU7QLA3SACY6LVYjxOhl4XKDV7fkwYjb
         Lsfndc9hT2nou4+3ZTXvLAfAxnVbu/EK265VcEdss+3ZzLOEilgaJBLuL0ACpQSkmNGd
         5ljkbbSmYNQGeDXQcgvMzPeEu+mgpNyCrCk+EZ5IgMbvijyGOJZB1Sj9b4HiL7z25c2F
         WW/ox4oy8ST6cCCEzUNIY1byPJCpv6fMBwwdjsC9g6jNPytc6xdnYM+TddoGbsGkGSwn
         qzEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798569913; x=1799174713;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=7gAIBM9Xua4DTH72cQy7IbIyQDBDY9MjPt8R9nzf3Tw=;
        b=U//BwpBRD7ASnjwGmtoYX/uChf3a/aP1S4GQmTCkN02LgtEgu37k+CE22wrEyzGvaK
         C+xZMln2wFZJJNHc5V0ruts2E4xB2rlxv2dM7XY5eacQ6XwcrGxXC23c9q+A3QreVwz+
         eGjCMeW3av7pN1hiDo8trutKujYg3Ay7j3ZkcsR927yewojXE6Zr54iksLRcHdJCVdQy
         tv5N6gV06nCLVpKmwt082MQ1Gigg6MX5LR5VWYqnU7htiMssvrUAEj9rxWYB73wptWQ0
         85rYrREIZueOygygkETrETLWTuJkgoUDZGbr1BDEnkUN2WHlBOTfzkjTgfxDe9I//thq
         DEvw==
X-Gm-Message-State: AB4q+uGjEI69PK5GL5+Re1KMoICtZXRYGIfTW/E3UTFe1AF/DnXOBHF+
	nIPkC12lvmUIheIdOvOYDv9vPJed7t6cDe5Zx6x4nR9+ZjDlp71FiOTWHThnpNgSBBE=
X-Gm-Gg: AZFdTZcP3bHLOm98V9uf1EXeRPVP+IBhkLOvP6lztbIkhB7gMmcQiTwK0ViO36Ymq87
	P8xOvP6w6VskG50X/XPnetMYw0ev/K3embIvHByTI4vgDdybDFEjWlRW3x6GO5+bosbMwC6mwNI
	Pb7LzEMzz5KxoCZVlpPJXbXQW5bTvKQnX0DN0sYBkw8CYIIbjNDsg8sE7iLxIceDfeUXMrpR0w8
	Tb36ILCgmygWumn5DfPrwJ/BV4TIyOr9rZQ+ZIWRo4TtuxJ4JT2cAvVckSqZlmU3sk6EfalDao8
	zx+f3Ie4IHYJTTBlkp03BBwyOrErfi8X82UTgq3GQqY7WA973szg3udpf45V0ZvP/4dXuqTSttS
	eoMK6JCG9kDf0VF52OxIgmwP0N4733gX+pKqWg5QavXH3A9a72FQihCQLzEm9i7OXPexExSEJy3
	g75VdsI08iAYBW5d+JY+zlHfFx4T74WjnGigRDCnuT4ev1qYNNHpn5JScFtoafS+AIp5C4WsYqN
	r7hz7hOtWS3kZvLwStlSMV8BU9gstjOeXmWDtXYnEfBfnqOAPm3dcn8z7dRRvj5CqpyNDdpr8Ym
	2ImLqWJSd4cuhJNnptn2vdsfUdkG5APekTgSTvJqwXii6cXEqH1yeo+CBf6nA8FqBHcFsMgQXtN
	J0CnfWw6h3+cMF+fYa5pAdPk6mmHSAOC5m7Ir9UhcStnrjUXgeFJgVeMj1RbXudGiNIRoRjS4Gq
	6TrjjMUYRYen084+Dm1tt2StN8thwXyc5ghQSLQxhasmytc7qFws3vYbDFLUiBEJruB6Nu1OwNQ
	xHwgQH9V59DPDu+OAzgu/VQw6ZvSZRx24DmQ6E9ILmZ/QUUWm2Vt2YQdnlxmENLJ5G+QRWPHydD
	cSaV4s2eZZ2FJHsmBA==
X-Received: by 2002:a05:701a:cb92:10b0:1c5:6023:771d with SMTP id a92af1059eb24-1c9b60ceeadmr21957310c88.10.1798569913424;
        Tue, 29 Dec 2026 10:45:13 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.localdomain ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm82637946c88.4.2026.12.29.10.45.12
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 10:45:12 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 1/9] python3-aiohue: Upgrade 4.9.5 -> 4.9.6
Date: Tue, 29 Dec 2026 10:45:02 -0800
Message-ID: <20261229184510.3644310-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229184510.3644310-1-khem.raj@oss.qualcomm.com>
References: <20261229184510.3644310-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 29 Dec 2026 18:45:19 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135143
Content-Type: text/plain; charset="utf-8"

Keeps the corrected color temperature range when a light is updated.

AI-Generated: Claude Code, Opus 5.6
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../python/{python3-aiohue_4.9.5.bb => python3-aiohue_4.9.6.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-aiohue_4.9.5.bb => python3-aiohue_4.9.6.bb} (81%)

diff --git a/meta-python/recipes-devtools/python/python3-aiohue_4.9.5.bb b/meta-python/recipes-devtools/python/python3-aiohue_4.9.6.bb
similarity index 81%
rename from meta-python/recipes-devtools/python/python3-aiohue_4.9.5.bb
rename to meta-python/recipes-devtools/python/python3-aiohue_4.9.6.bb
index b2973f4d3e..4c8f94869f 100644
--- a/meta-python/recipes-devtools/python/python3-aiohue_4.9.5.bb
+++ b/meta-python/recipes-devtools/python/python3-aiohue_4.9.6.bb
@@ -4,7 +4,7 @@ SECTION = "devel/python"
 LICENSE = "Apache-2.0"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=dab31a1d28183826937f4b152143a33f"
 
-SRC_URI[sha256sum] = "0a59883182653d37fda1eccea7dda9bc6e582cfdcad2cad809cc2d058be39e41"
+SRC_URI[sha256sum] = "fd26273a42e648678468a4f251348a068823a4583be77455255528007e5cb138"
 
 inherit pypi python_setuptools_build_meta
 
