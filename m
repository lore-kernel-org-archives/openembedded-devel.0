Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.49611.1797142147725525409
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 12 Dec 2026 22:09:07 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=phsKE2el;
 spf=pass (domain: gmail.com, ip: 74.125.82.173, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-387486ad5abso4198525eec.0
        for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 22:09:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797142147; x=1797746947; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gWEeR0Ym3H0uuDpMnwd7QnQBFUZaP+NqbmQNXP9Scug=;
        b=phsKE2elkbW7d26Fb9pC2rj8O+0QMFJcND8uc9nAtWPWlaBxx+noFxx7+BLkNET74i
         ZQWQpBxnsdkF2Ul+v64OK7+wpWFxzlbbdK8a45/GzrUF9iRt5vE+xSXQPgezgfcA4Tlv
         pW4a4Se++cwk5a7t4INKXSbbOBFofx3hpB5Gx9retGAhco1qdBk4WkKhPSZfuMYwrkTz
         Wn2V3Zyd/VVFYgLvK5RITTja6MhGYK5/cb1hyQpl2clXpy8NXTm8AHcs6hA5UHNSLmbP
         5IpojuBiUR7f1vwpBU8w7Z7jSNEXk9I4xeDRzIJPTrrAM58Jl3reHMRhq7C7hQKYCPWo
         llaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797142147; x=1797746947;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gWEeR0Ym3H0uuDpMnwd7QnQBFUZaP+NqbmQNXP9Scug=;
        b=DGrylhArhiHeQYFCSX3BwVfZiBNHIh1lo2VcXEkokU1aSBzG4QF821vqwUSrEqsmjy
         elZu5rfING+RVhek1x5MvflpZDMhRZByzFqZCmxSqP77b4DJUYQH5+QF4rT/zQg/aRik
         7xHlZX4p9xeqYmwpTGlPMCIDVTDGj3s3zb5Bbq70x3GzRUBFo5TeHNbyT3LLmXa67O3e
         +J81eqP6cflJAWAHbsLPNED132SAswShhrHWCHlgx2MQY5BgU+M1MDmMA4T5lpMC0VMc
         LSq9ZQ5avRTFiOJA/AvWXjQgnaGBAYcXphpQA/pkIdGPymtpM8M2hNdizyht4ahUSfyg
         2+Pw==
X-Gm-Message-State: AB4q+uGKvgpcyVMWupDxEJLX+A87z0XxEuci1qw2OwYSlERQeYLa3Z7v
	jlQvnPLuVMGO5590bLqATG73JOvWtyqmFOTcqlcjmWU+NHNpzOiURFVxUSd/NpV/LN8=
X-Gm-Gg: AZFdTZcel8fFFGDuc3EI0j1LdCndhemqrN8w7aoJGiidMdqQJ8YI8f7biRS5jC1AnhN
	A/nrWfUKPue2o5Xt9LMohF6JbB1y6aq5TxGbbClMguKld5jAg7zq0zFF+sD6rUH4xOU9/8JPyxM
	++RrnK9uFp6WGltnWQ+IcPdSolj7Zjj2habXuXHZ1NPmfwjSJo3xfe/YLt+LBYw2o3XnwsI/tVY
	pW6DNK+dRJv0usT6morMKMKO3h9dXnEvmlPxCSL7qcH6T1D/Fr8CnlMI7zdZPPtQ6cVH317yhgt
	RwWHr9gIZtvbLg0eIlCpA0jpXMBOos1GQmhq6ScxAZxuffP6NyybDiD32GTDAw6G2VBKW0wfmXS
	L85m5wfQrLnFrfb0ZSNAC4x1IstXSPpfAbMTNtdPJtcUz8BDpIDW/Jh642uw4p57Q1IICPxTKeO
	pQp3Ns6gMrCmnf5pJHSWSIWYXR2o5h3H9MfkdMneDX5axZlycRuB4vcGD+O0tqqqCzQNDJVH+zI
	dLFj9nW5QDjNK3JGwfnqn4+JVfov6bpk3lfMn1a0IJIj3Cyd0N8w7we/olvY3cTy5EGZepimY78
	ZTKLPRH7Wflehzv1edgQteWYeMOQwub6qzumY9DdmD6XXAXI8Lij9JK4Tj5LBeIo9wJdgYZWAGl
	qQhL+ygLQ7R5nyS/p3sbryNAwzaBawXkODcGWh4Cs9iqjswgZ3v0TQl4jJ4R8lgGfAJblIUxPnU
	nXI+lUXOyWeVw75/ocRT2gjx2qcRURoLzbmDo6WW008si80qQefLua/d14L7LD59kGTOTq5h7Ba
	vkJsanJk4xztJIuNcf0HF1VKYKaaSpKY4AJx57EMML5cMKmn3Hx/Hd0n+wdyGp7N3QBLHCKhOfY
	e90WdCaaKPnrt3roY2y/4v6auA==
X-Received: by 2002:a05:7300:7246:b0:387:43db:4d6 with SMTP id 5a478bee46e88-389f6239f78mr4341686eec.5.1797142146962;
        Sat, 12 Dec 2026 22:09:06 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f6fesm17079692eec.7.2026.12.12.22.09.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:09:06 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 6/7] python3-virtualenv: Upgrade 21.17.3 -> 21.17.4
Date: Sat, 12 Dec 2026 22:08:58 -0800
Message-ID: <20261213060859.1403123-7-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213060859.1403123-1-khem.raj@oss.qualcomm.com>
References: <20261213060859.1403123-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sun, 13 Dec 2026 06:09:12 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134405
Content-Type: text/plain; charset="utf-8"

Fall back to the bundled seed wheel when a cached wheel update has bad
metadata, stop cutting --python/--try-first-with paths from VIRTUALENV_*
or virtualenv.ini at the path separator, and the pip seeder no longer
runs .pth files and sitecustomize of a reused destination.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...hon3-virtualenv_21.17.3.bb => python3-virtualenv_21.17.4.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-virtualenv_21.17.3.bb => python3-virtualenv_21.17.4.bb} (88%)

diff --git a/meta-python/recipes-devtools/python/python3-virtualenv_21.17.3.bb b/meta-python/recipes-devtools/python/python3-virtualenv_21.17.4.bb
similarity index 88%
rename from meta-python/recipes-devtools/python/python3-virtualenv_21.17.3.bb
rename to meta-python/recipes-devtools/python/python3-virtualenv_21.17.4.bb
index 16c6992306..345f7f7a3d 100644
--- a/meta-python/recipes-devtools/python/python3-virtualenv_21.17.3.bb
+++ b/meta-python/recipes-devtools/python/python3-virtualenv_21.17.4.bb
@@ -4,7 +4,7 @@ HOMEPAGE = "https://github.com/pypa/virtualenv"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=36ef9437b761b314fa717c786c5ca460"
 
-SRC_URI[sha256sum] = "a914ca41ce500372d067a82ca456f50f337b69052ea92ce6e6fbf960d7a4f67f"
+SRC_URI[sha256sum] = "85c4373f108e9bca4e7e4f4e02de9fc1cf03aedfbc848c5b741a59914451c6a6"
 
 BBCLASSEXTEND = "native nativesdk"
 inherit pypi python_hatchling
