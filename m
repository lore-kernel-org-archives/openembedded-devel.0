Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.32584.1797073485630074230
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 12 Dec 2026 03:04:45 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=mofF+b/+;
 spf=pass (domain: gmail.com, ip: 74.125.82.172, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38190551625so2651073eec.1
        for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 03:04:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797073485; x=1797678285; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Sfmxse2v0xWlsiSncFTXsYKR9miItCYr+zCCYeLnedA=;
        b=mofF+b/+tfoiS5B9edLmDDwppBNAmQDsihVVlDHGN/udNCEOgs15VxqxFgyi8fxR12
         5VhZbatutfFlkUjxH6R2OQ+ini8Z+H1nkxk5T2M868F5fsIjlDaqmbuYJQdgcdP0Rkpd
         qw2TbngxFc53fnAHBe2Gtd0wkg6Gt2fFmegtr+usQ1GH6CkIxQRlikCU7bEASudFRE9W
         odHEP/NMIqBTQckqDobol4OsVcD0jvQ7SnFZ1OD/pwOKGtQUTcjxpNoSYm4j6hFjV5mp
         POqtF9fu6PIKyg9D8o73DLmqb8Wg+FYkrh9Ti9SBFQR1ieyz8yCECe0T7y8gwktHBbrY
         17AQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797073485; x=1797678285;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Sfmxse2v0xWlsiSncFTXsYKR9miItCYr+zCCYeLnedA=;
        b=q+2kkozPqjO5y5c9bdbhuczxIVZTRRujtqpVIMsvL6/pXbIidk8ZBlMj14tJPufhOJ
         5zhw5fJeCbyio+Ou3s8k8GkkOUXeniT3DXnQIPE6mZm8nUFVukEpANaO/HMfGxUZxxTd
         at12joZ8dW49+bYbktA773sZNDze79rb/SdVaAmX1PHZkMWDqGYNe444N44Aux9Plykj
         hTc5a7XF+Jud8ilJqjI3EncRnY8DNrQBLh6f1RO1s2ikH3NrPzzHsyVK1EgqvtGedB2H
         PvFJehGgtQqb9OYg4B7I0hUpzuPJOHekzSs6u9DavXkwfdZXvUfN6tSZ9lNkfrFuhKUn
         zPmA==
X-Gm-Message-State: AB4q+uGQjYajlFCFU6r40cDdo6iVHFdxRfESH6RseGrfdOXEezqxmlXN
	dnccg8J+gBbCG7WM/WUKyG48Nu7egfRdbVJlCXSmW7VzLR3fyoTYKRCL2MQWlFC5ZYs=
X-Gm-Gg: AZFdTZeQeJC+0SSNhp8Uz1TYMnO04LLQKW5ig6PBYmGmNfTW1wtSEDS+Fb2Q+msYxuy
	SqOOVhQkq1zkKVYsE3BQQp+glque75PZ0B6wS6AK6RP/eDcgcwHQO1bXzx+L8HbnJUVUgly12vV
	QNFLZEkmTgctveJ1BqIELlocvwMjVbBqAiw8j5BlccjAP0LeSvw8byPtjyMv1TCbUQqXaerQJMV
	uAzjhnNFVT/KZ1pwiFiPB7CGIeEBMVNY3zPDSJ4akoXEYxMLL/xMw9hSCovyVHKydu8ZhMJ7LLI
	HX3GBA0qEDXfXY+kpTbrupeHlPHrnfOEGFGFI5UAwhfG2EFiarlu15wL/GiGNvmrWFk8ci3NBDW
	o7EhdStH4KulUuZg3JQMbN9rSwx98MfTirAKHnyhhD85QhhqZmqKrGQRMfQQM4Cgaq+zNfIrksO
	fPh4MBqwT24BySRS57bwBumjMYXOqaPSYfzTk5H0cxUPmbGBw7rGbMKKuI5MulQqUkqPn0OOtdg
	UpD3R2QIiu1m1axwW1CKEA7XO8zg8aThKIGyet5RqZ2u1Mf92zVe8yMGVADCb0y2ah8Bf0s3sLr
	uL0owOAii18jE5X9ZQCFjW0Hcz7BRJiSYlxch0UgN5iY+Pxhnp8oKB6h+ePglJadwPpRsDrXEX4
	Fpy7TelzD1EKzhkExDftoZtdAG/paWTxR5/ZZHy6kghi5E81cJhTw0GW4v2kQATytddhUQ9nrYH
	LtvxIE8mfNAPKUK5lGmYvUzI4A5f5AQlQ0hc3lTWDguea0nLqnQCEeMLj5Ri+zEv638CK8ziu4s
	5rJWMrzNeW7XPUSL6b1hLZ3ypMDXgxPsItOZqxpY24JLtl0xyeov6qDAilhQU9nWKPMmPRW/DDf
	YrNHFWkxq3b57zoKBiKdscmV1g==
X-Received: by 2002:a05:7300:a986:b0:385:4c54:3c8c with SMTP id 5a478bee46e88-389f623a0c8mr1458095eec.1.1797073484953;
        Sat, 12 Dec 2026 03:04:44 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7714a03sm6881000eec.25.2026.12.12.03.04.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 03:04:44 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 13/16] python3-pytest-xdist: Upgrade 3.8.0 -> 3.9.0
Date: Sat, 12 Dec 2026 03:04:28 -0800
Message-ID: <20261212110431.3650968-14-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212110431.3650968-1-khem.raj@oss.qualcomm.com>
References: <20261212110431.3650968-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 11:04:53 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134378
Content-Type: text/plain; charset="utf-8"

- add --ramp to stagger when workers begin executing tests
- -n auto and -n logical honour PYTHON_CPU_COUNT and -X cpu_count
- respect an explicitly configured execmodel in --tx specifications
- preserve worker usage-error messages and exit code 4
- Python 3.14 and 3.15 support; requires pluggy >= 1.2

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...hon3-pytest-xdist_3.8.0.bb => python3-pytest-xdist_3.9.0.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-pytest-xdist_3.8.0.bb => python3-pytest-xdist_3.9.0.bb} (81%)

diff --git a/meta-python/recipes-devtools/python/python3-pytest-xdist_3.8.0.bb b/meta-python/recipes-devtools/python/python3-pytest-xdist_3.9.0.bb
similarity index 81%
rename from meta-python/recipes-devtools/python/python3-pytest-xdist_3.8.0.bb
rename to meta-python/recipes-devtools/python/python3-pytest-xdist_3.9.0.bb
index 72d3c91502..faca533fff 100644
--- a/meta-python/recipes-devtools/python/python3-pytest-xdist_3.8.0.bb
+++ b/meta-python/recipes-devtools/python/python3-pytest-xdist_3.9.0.bb
@@ -3,7 +3,7 @@ HOMEPAGE = "https://github.com/pytest-dev/pytest-xdist"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=fbae836e16c18f4b220f7db6564e8f61"
 
-SRC_URI[sha256sum] = "7e578125ec9bc6050861aa93f2d59f1d8d085595d6551c2c90b6f4fad8d3a9f1"
+SRC_URI[sha256sum] = "be6fc4abb8221993f209b7b10ff02a00c98c42b14cf891b917bd56910ac2d1c8"
 
 inherit pypi python_setuptools_build_meta
 
