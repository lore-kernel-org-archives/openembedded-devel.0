Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.38710.1798270103751080242
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 25 Dec 2026 23:28:23 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=BQUT4sIF;
 spf=pass (domain: gmail.com, ip: 74.125.82.170, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38aa42d64daso6449642eec.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 25 Dec 2026 23:28:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798270103; x=1798874903; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Qq/JH8tCVi8czWQUYo/LUqSBVzpg27N8Psnt8MlnvPY=;
        b=BQUT4sIFMtxhrqGCh1j9yLaLGG4/Dpc2L1k6YlY+9QmbQW2016Tzb/wDGBRfUnEV7p
         Sw+GIYfv5AlgRJSUOuO++cd3GByOsgap1Ll5yINXboMG+smz6TUvLHZFZTHn5U3VloCl
         yIvB5bSE9hvK0WKLUXG7ius4Wetp0mwU5VIhE41lNEIN87i0JtMmRF3zqvOKZRRU0Apm
         QJasC6NnoVuOKYXpS/4hqu49hudaFAnHoP5fk8FUn/Jgr6WPrBreC/JkTeaTJQVWL05A
         JCMIvILeS+BukHGB6tEsrmphtUwpPGGbFtytnQAkBU2GI8MEj3eRkdLWp4xYnxKz0X5+
         3F8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798270103; x=1798874903;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Qq/JH8tCVi8czWQUYo/LUqSBVzpg27N8Psnt8MlnvPY=;
        b=Mugq1Pxi+QjcdHM7lMiTcsfCR/jJqcz6pceF+fn/5KxE3YeHX+MLmA/pR2PLrNoKPa
         O9YpGMIkiPpFmGGvivDZxrUobzJJnohg6jt28ajS4EnFmUoAT5jmLP8fjuEOgmYnbPzy
         +V51nLPK6iRQTEjJJG9oya9kSrRQokC4BlKSAdUVYsz7Rzb7DY2ajYDNNH6xALm0P1Wc
         cj8OqhSR9LsvC/9MglvNFm8twqSyuDXhwB9r/100cT23X/+BO9a/Fwy5X86I9VRI19+i
         GeQl+ioje+UacL9YOOw5I3LP1VIFnvooqzfQNcO2x2lW70DVtNnp/XKnhQdnRvi2Mtd7
         JBkw==
X-Gm-Message-State: AB4q+uELkILKni3pnxGZyqVOb60N7xKpey36W6fXHCtc0sJr9+2DS4bz
	QVd1C9twTYbisGdYJLZMgEHMEjhDzu3IaQDfFsk+WUCGApbAJMjX9kN+k9UINAwA520=
X-Gm-Gg: AZFdTZes6dZw1f9N7xocCyP1K2UUJ4PnQApFt9o2/e82/07I6fmB6+kT1scGsv5E2sI
	criXALHOD9JcQjBYVrB24obcJAfy2V3WJ+qBqu85Sj9Gv3+seNhLZlFpg/mbfmxV0XFWT7p70d1
	xW2aw83iwGawMjqsVFcms1etxyDS/idEWJWa3yEWT1RYGa3taLC2RrYi99otH5v6TEE6dHZM90P
	IPHxeNrzJRGJzV1uwuzswSHPCdxHnAyLIpCJ+Kn0YAETgYSU8N0UB48ikgvEofro8++nzs7AHsK
	ApiYbnR0lfY+FM6ZCBk7V6pLSig4djsU6nWat6lrVJvMqe2ZdY2nido4SbOt5oYEtfV3cXeVttd
	n7yj2TTKb14fd1arPZ7Bc3ZZO7JtFjbhaqIibYHmJR7HbXtGyT7zArqUoxS0ojiwTxzknHdrO5Q
	oAMOqp/2OS6yb6WTxLwiWP7jvWjKlz1C3m0TwwuY6VOBwHuJ17PqyH4MFbJ9pu+N7Om2XCwayor
	z8JUSKLVmpV6RYs6YTj6iLJWgkeyDLqz3aKE039FGWVvQE2KZqUodFVO7qJH0jrgpgHVMXF6+QA
	FvmZBCFnI8jeoSqme/98UeDOlpwG3yqysLWXneg9P+JaIMUpK86cu/QdSNV3XOslZtvCFtZCvwh
	gpaQd6pom1oJEOHVxtYBZJC/+Rcg0IiPK9cLT+bj5CwHcAA60MqGlLqsrowfcEWwROGwENbbfCx
	jttKO6j8w/KaCP23WwPRYvjSgiINgtU85ieJgp6ef1r6bctJOZaDIFjclBQJdBSGKVTeay2EjYc
	ZWUOzoKaY2wJ8DeMKZnGdyG3GPKDw/8ucw5DShrj8m/HiCR+YF5ipzF21dSeyHvOTUQ5FDTX8mF
	lDZ+3Zw1s3iyPirZ4uT/oCay4Q==
X-Received: by 2002:a05:7300:6da2:b0:38d:d75:c300 with SMTP id 5a478bee46e88-38d0d75ce71mr14763938eec.32.1798270103082;
        Fri, 25 Dec 2026 23:28:23 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d20786ef2sm20604021eec.7.2026.12.25.23.28.21
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 23:28:22 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 21/22] python3-zeroconf: Skip a ptest which needs IPv6 multicast on loopback
Date: Fri, 25 Dec 2026 23:27:58 -0800
Message-ID: <20261226072759.648047-22-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261226072759.648047-1-khem.raj@oss.qualcomm.com>
References: <20261226072759.648047-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 26 Dec 2026 07:28:31 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135078
Content-Type: text/plain; charset="utf-8"

test_integration_with_listener_ipv6 fails on the target without it.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../recipes-devtools/python/python3-zeroconf/run-ptest        | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/meta-python/recipes-devtools/python/python3-zeroconf/run-ptest b/meta-python/recipes-devtools/python/python3-zeroconf/run-ptest
index 8d2017d39c..553198be16 100644
--- a/meta-python/recipes-devtools/python/python3-zeroconf/run-ptest
+++ b/meta-python/recipes-devtools/python/python3-zeroconf/run-ptest
@@ -1,3 +1,5 @@
 #!/bin/sh
 
-pytest --automake
+# needs IPv6 multicast on the loopback interface
+pytest --automake \
+    --deselect tests/services/test_types.py::test_integration_with_listener_ipv6
