Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10341.1797657112872574239
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 18 Dec 2026 21:11:52 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=l/ILj2eC;
 spf=pass (domain: gmail.com, ip: 74.125.82.171, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-386ab9ab619so4562026eec.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 18 Dec 2026 21:11:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797657112; x=1798261912; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9br5us2yZoI8H3MlShSkHbGLUYBlgUF09r4Pa0Kpljk=;
        b=l/ILj2eCPaGff9csk66XwUmJ/1Zn7aKMm8io/PlK8mmxWMyJJLOz20pghtkFM1lOXv
         0AziG8doca+mwGOdPqy3vA/QVKMqK0DVf8p7pUpxjNz4vYzz1dh9GPJ6aZTOv8yoktiM
         fwjwsKU0GLMZuPGln3p67utbquZ5Tjv5U04BITKYls7KDphXFKysBZ2xyGZ6m88dzocK
         YS1MwuULc7jOokAb+P2PDHjHaQvPqf8YsJud/psUOgNjVAW6OQUcWMplgDS1bqNNQ8ZA
         VaU1Haj45ZTo0I1ItFtufnI8hpqqFKAkQNYVPAxmyJ3V4LSLMwptZBTL8f1B5sKG+2/k
         cPOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797657112; x=1798261912;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9br5us2yZoI8H3MlShSkHbGLUYBlgUF09r4Pa0Kpljk=;
        b=HcNvCtIeQqC+m+pLGg0Yp8PdRSE/IqSKHb7rQtewwa6qdxBVPtdf/56BelP6W7PejU
         pMUUhggQqSsetbKhYsgXpT8hU1S4shw8biFBfu6GXpcOqbxoq5rq/qWqkzznBorFJLbM
         Iwf8UmPsYm0PQW1jlYXGldqnEAPQoYqCr1asW8Lxmp3o8zB6EGjoyXTL9cAlG7d8KBgM
         1DmcLL7O8lZn152g2a23dpMm1gtnRqNgsz1a0OEry9t+2DdOAkUOMQO69cQi/z7uHbKt
         iTr9WKMrxbnGWr7JhlwlrPMQudNGgcj8ILDGRlLfaFlHeCGHKJiNsgUQlPcu5+Vruusv
         hU2A==
X-Gm-Message-State: AB4q+uEvdyr/EP/Yrkd/4jmEk/jo3Spq/DzmEeNT/tkToluBqwAU6TXG
	q82xoD1eWb+IGzJePGKe4k6UMK7nc/KRhQrtKgN2QGTYwpXG1Ws+Xs2F7Um+/C/nN7A=
X-Gm-Gg: AZFdTZcE12qMhU346q9Iwk+mr6bUCQcbNndqRRg3iIklsMQjWwk8t2rvn1QHOhBWHhe
	idJCyZSMuytsyVU/VIGcUjQ2JDHeHlH6I0JfWx+MqtbF1fUv5svfUAve0AZqG5jy60d37A+6qf+
	+767yvzsgwBRC/KajLGJ/cgVZlTlmpQk0CkcOiFhVafyWkO/EvVfw1EvekCPgsLOiJ+1Qs3hrp5
	Pr8xd7nRdfbBmo9pPk7iVyqb9fTS1Q7HtPxcJtHjRkSRl0VTO4UlmuTwaPcwgC1VUKaDxJp5Jpv
	lsqlXnBnZ7yYVt9RnLQ26pl1BnfatTNoXTczIqJxyvonF3hGy+ObjcvgAFhha/ge4hdoch+PyAv
	t14/qXc9GGGv3bbVzmiglZiB39ogMt0b5m5FhyDjRyNKCNPYFh/6/wgW74EG88diGwFGdaUzYxo
	//qZZJDGKBa1se3oGFDJTaj/BMM4x7H18nEO5zm/hVxO5NINgwjhm1tv6dKouum3cJEkKerliHA
	MT3FzDYbi/mfW25Bgc0eZNqLNRpV7bC2mCVjG94su1HmbL+B79/9qT44BTlOF3SBoyt9L//WpSC
	/Ly/kYFrko80R1eVgr2e7ybiqjpedJimWAoKBzvCRrk+2ST7vVw4rEMXmVXxQ3VMgxUdnMDlQcS
	ZDmkgjpMhmapyOAsUuIJJAAznEaBRUN7lM2GsQKhFrxl7eI+ouxTWEneG97C6VqQhlCAzYIQsDw
	cBVVMnfnGaU2RpnJbzQP3NGxLzN9Ub9P0QoWycV1YUshEBd/qd4EalTIhMCweCyN5Jke1uInhW6
	5iOi+u8DwSkXsBzQXb2f0Ao8kC2HxKz70E4ln8bSq2IT6GHX4ENE/qwA/Aft/NNyJzIEBQgBW1U
	urzzc89dIebLeN3dkx5cMUuUgA==
X-Received: by 2002:a05:7300:b509:b0:38a:1ad7:f51e with SMTP id 5a478bee46e88-38a9c82d8efmr876884eec.0.1797657112223;
        Fri, 18 Dec 2026 21:11:52 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36374fsm2282861eec.16.2026.12.18.21.11.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:11:51 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 06/32] python3-myst-parser: Upgrade 5.2.0 -> 5.2.1
Date: Fri, 18 Dec 2026 21:11:18 -0800
Message-ID: <20261219051144.75146-7-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219051144.75146-1-khem.raj@oss.qualcomm.com>
References: <20261219051144.75146-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 05:12:03 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134673
Content-Type: text/plain; charset="utf-8"

- Security: heading anchors are deduplicated in linear time.
- Requires markdown-it-py ~= 4.4 and mdit-py-plugins ~= 0.8, which fix
  crashes and slow inputs of their own.
- Unresolved links now point at the destination as written; fixes for
  named links in {eval-rst}, symlinked documents, translated builds,
  footnotes with myst_gfm_only and block quote directives.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...ython3-myst-parser_5.2.0.bb => python3-myst-parser_5.2.1.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-myst-parser_5.2.0.bb => python3-myst-parser_5.2.1.bb} (84%)

diff --git a/meta-python/recipes-devtools/python/python3-myst-parser_5.2.0.bb b/meta-python/recipes-devtools/python/python3-myst-parser_5.2.1.bb
similarity index 84%
rename from meta-python/recipes-devtools/python/python3-myst-parser_5.2.0.bb
rename to meta-python/recipes-devtools/python/python3-myst-parser_5.2.1.bb
index 3aba13fd1c..ed846b9d4f 100644
--- a/meta-python/recipes-devtools/python/python3-myst-parser_5.2.0.bb
+++ b/meta-python/recipes-devtools/python/python3-myst-parser_5.2.1.bb
@@ -3,7 +3,7 @@ HOMEPAGE = "https://github.com/executablebooks/MyST-Parser"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=a38a1697260a7ad7bf29f44b362db1fc"
 
-SRC_URI[sha256sum] = "749cc02793f2be6b984b0b59b1fe33b6ed61d77644499b85db436d0d20117fa4"
+SRC_URI[sha256sum] = "abafc07e5ed7f78f1fe4d47281bbae5a0fcce28adeb5ba751203a0f38214fc09"
 
 inherit pypi python_flit_core
 
