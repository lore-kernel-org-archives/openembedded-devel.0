Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10342.1797657113847366933
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 18 Dec 2026 21:11:53 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=UiLp8AF2;
 spf=pass (domain: gmail.com, ip: 74.125.82.175, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-3282db206d3so6549582eec.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 18 Dec 2026 21:11:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797657113; x=1798261913; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IA8wxRzASzhhfBzPw/SZWJrfjzaJMhnDvn7GxpKtWHo=;
        b=UiLp8AF29sWwBrzOutDG97QnNf1Ea+2nBryzcMfaC9dXt6UGGGzUE02EzzjvX2Gcir
         sEXWzOcHOxW8tyjKyzJ/Gh+cAOrD0peI05c7bDbeiTG7/pbfrMtq4d3s2r6dbPGAOPPw
         CT9XM5AdubDMJjLZpsiw83mwLjB3YolFUBJtG6pgvJ+hIFrgmj75Y3xhMPWLieITViHX
         h23DLrH1gCwf+bDS0ltQ7kH59+f7lKq7Mh/BWgTP269z6PP7qjtaIv//ffIhWBfdv3+S
         /MCnoZPWL0f8HDPGJHRNljzCd8rieWz2Z6iwJFrJdn79hJnIM3jcT4gXifUKj6cIXfk3
         ckxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797657113; x=1798261913;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IA8wxRzASzhhfBzPw/SZWJrfjzaJMhnDvn7GxpKtWHo=;
        b=k4DC2jYH/QUa6OO1ExwNycFwHFpS2D9cOuIKGaNV7SctKQPrJVjAJwF4JigNXLFV1L
         LGuxUSUxcKij/Jl8yzhClv32+ySFJr2aSQohnHH7Z2Il2Or1qBlBj5KxEmaRQXY7I3OB
         yEjefA6DID8bZpylPkqoJTCp+8XM5B7bI59g/OBjrPoNkOWngSv9/liHefDzR6Wsne+H
         1nlOZ+VM3zBuYe4ZcB1LSmZiAAMkt5+JKV9K7JSmqO5PTwAaB3xmEdXjP3DrQiWgcnLk
         Cfvnjl0SMsa+MnyzJSno7gEpQ0Q83FN4A2IAV3nNxsaxWkXUnf7a3YXjM3fdo8y/yqYn
         mmPg==
X-Gm-Message-State: AB4q+uFaGtKGQWg3x4z7ca/2Jtyld735U1TQNI2VaQuhnJ+NmdxyG2A3
	YuZa8KLnFhz0nrPsND1R/ZGXEk98GXKXvBpbUQnDc9Ahn5TuPuy3/nWAnCCv9JhecM8=
X-Gm-Gg: AZFdTZdwps5dmsPc/4EuKbwRGBl7jXgJct51vheP8JtT+Z1eQVGrZUFIrjtHSYuDvjB
	kOdUO1xRe6EJ4UE4NPhlszWRUjtRBX8Y7tWXc6dI3toxxxwHqSoyu4bDb8kgj4XLOpOJFZtwCH0
	ZfiZoy7BimGK6FHRNnxjMe79j8XOy6zX2ytBLidY9H23kg3uVxQ5OPCBlWSADhaI62Bnr83j4bF
	w4pJu2zcEf6UyAs67J3IsPXFBhxj6rXtdKPVsSBp0Rhz0lGDmB/iRQ6lrpm0a5A4ir6BENJJGeI
	5zPpCj81Xq9sd0sEneduU8uhZtRD5cxUaqrpqLHPGfXQXc1/4aMXsSQjroJVjOQgJGpnrL/4h3n
	Skebl90fBI1dXG+G8LoCDQuUaZqNyuKDn3JEnH9x2ODtdHdEWbgmH5Dt7uujJl3Blw71026i2eq
	LePXAefTT4PSxPWuYWEcz2GVPPZixkUIuz/n+tIqdw8WlgQcbf0uRJsM0V6lBNcv3Fvbzuq1m5s
	afdeL5f2OiVMUbzGeeid+AD4ROFEet+nD1ofEvw0QBE01doVdfpY1VAQGroQcquDpERhTVKZrZU
	SUZw+wHWZapTzv5t8U7N3k2kYHDC9jGwwO1hLlnJMgC9dCFbGodOug9XHwZyhA04NfvJir7u7WQ
	Rz+8XnwaMpbZ1qRyjgdpGf2MpqpVkM3519HjzqGW4pqxwVVEXDeRNT3KDelb2+YVcwETs2aC7NA
	2LKcgNaXGFCuAx1HO8o42OoqG0LTu7JNuz6Ng+Gx92ocxNeIVxYaW13xwfc/0uL29M4LsDTTip6
	uCPW9rOaAD3getdqSjyYtVoN3lsFBmwp8L1wedmR3l0vtmBn91koNmlf9QRsDqKZctHsc/jRmXD
	kmpV/CyVwEmGKNtIY8P/w0+OmQ==
X-Received: by 2002:a05:7300:6c9f:b0:38a:42e6:f9f with SMTP id 5a478bee46e88-38a9a3a7380mr1058281eec.25.1797657113283;
        Fri, 18 Dec 2026 21:11:53 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36374fsm2282861eec.16.2026.12.18.21.11.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:11:52 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 07/32] python3-opentelemetry-api: Upgrade 1.46.1 -> 1.46.2
Date: Fri, 18 Dec 2026 21:11:19 -0800
Message-ID: <20261219051144.75146-8-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219051144.75146-1-khem.raj@oss.qualcomm.com>
References: <20261219051144.75146-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 05:12:04 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134674
Content-Type: text/plain; charset="utf-8"

Patch release: bound raw baggage header scanning and deduplicate the
warning logs; accept the 1.45 keyword arguments in the deprecated
opentelemetry._logs.get_logger.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...emetry-api_1.46.1.bb => python3-opentelemetry-api_1.46.2.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-opentelemetry-api_1.46.1.bb => python3-opentelemetry-api_1.46.2.bb} (78%)

diff --git a/meta-python/recipes-devtools/python/python3-opentelemetry-api_1.46.1.bb b/meta-python/recipes-devtools/python/python3-opentelemetry-api_1.46.2.bb
similarity index 78%
rename from meta-python/recipes-devtools/python/python3-opentelemetry-api_1.46.1.bb
rename to meta-python/recipes-devtools/python/python3-opentelemetry-api_1.46.2.bb
index 2898427488..cbd6b22106 100644
--- a/meta-python/recipes-devtools/python/python3-opentelemetry-api_1.46.1.bb
+++ b/meta-python/recipes-devtools/python/python3-opentelemetry-api_1.46.2.bb
@@ -4,7 +4,7 @@ observability framework for cloud native software."
 LICENSE = "Apache-2.0"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=86d3f3a95c324c9479bd8986968f4327"
 
-SRC_URI[sha256sum] = "070965952c8c5c5fe4784b19c1a413aaa9d4f9e0651bc3cbac4aa8a74888acd9"
+SRC_URI[sha256sum] = "8d740299afccbd592fce4e3b37cb48f5f4719ed1ace5415b6e5db9654725ad16"
 
 inherit pypi python_hatchling
 
