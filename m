Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10287.1797657114754300304
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 18 Dec 2026 21:11:54 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=yCqMlJzn;
 spf=pass (domain: gmail.com, ip: 74.125.82.178, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38a18d15c4cso4170179eec.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 18 Dec 2026 21:11:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797657114; x=1798261914; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7wjfjJviTcW7RKd6AWfyCbuQPnKOc9khCxZySNIqFIo=;
        b=yCqMlJznGhOpvlcmbkOwKzF2ScW+Wv0KVPGX77g/2jt0ubLxhY3CpiAw/TT6kgoeHb
         sT9Yp5P3Z2VtY88aO/55k1v12mvsfEuwnsn8Oh2CaMUzQ1VKh0TooqeJj4n5dYZm4fxc
         bq6bov0lvG6iO2IvsVRrOmnukKW5ROVEAdj5iiDUkajPXZsf8GieyWurJVnNRLNusPiM
         Tlb6kpVS8zwEpch+AiJfWmmOp2GEPmqS6U8Tkt3+i6df9F33A/b5knzADGNdLhe3u9Q9
         i6wLq4HhH2kzacffqPgE9H1IL3ct/1MbA8bAoNAwitn+18jm4KdU2e1r84kXoY+UgJze
         +Xgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797657114; x=1798261914;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7wjfjJviTcW7RKd6AWfyCbuQPnKOc9khCxZySNIqFIo=;
        b=pvN3ID9kSPAOwGz7syMAqjUxGASVHpykEaQ/KecjxWIrTF0Vlu7uk69ghNwAH9RlJv
         6FLcXHUAx97w7yttD4hSZWdOOYXg2aP6oZLP8In2Ne8lnVO7zOb5JoHvTupOzHECez83
         WWJsV6fw8lYaAk2drlTf85aN3WQNRsp0Wd8uZLxPMvmxAyEgJHS+TbFbDjt5bGo8xi97
         SRlhC0xH+n7SfnqtDewCLtlFOOId8eXJ0bvEoKp4zKCK9PJjiPSnuADzzCeXiqAjyWMQ
         soQjcth0LYmpxJv9ZxaluCOti8KSmMe7WXHyI/oWp87kFZmv03DSan116vgN+lZ+kK+9
         6NVA==
X-Gm-Message-State: AB4q+uFo7//Rp1A78dTlfHgVp5kpS2XnxbpJ536p6PY8MzORUBQZ4vKv
	Zbv+pQSpi9DV0mTxq6GxiterRqr9RwHhL3Tjf3Cqt/Ip5NiMHRgeHyWXzoMBe0KbySM=
X-Gm-Gg: AZFdTZeEJKpdEcqwt5SwprJUXXgOYzHMnA4Ad5vuve6otMocksrEDOySMz/efhy5IP8
	be3uWmkX9CYYXG/J23gWfcbTKtsbTlyGL/xfxDJHr4K7uDmC8Tnd+wJ44hNwj/bIYn0UWAxCekD
	0EoEbLt8BNCUlywdZjN4aZ///lkw7i9PPH78tjkX4i7/mTA74xytNcwBWGfMKq6Xe2v0urnhDvG
	uZcInyxtWV2nzlxNfWGEvdKVGMLTzEiZQtKszEG87ZCbwmT4XuHhQr9AUNEIH8VzkttF+S1uUxl
	R+bwEL92Td5LUY+lDSzwau4jKmS18X8CwKIiRc7i+WqIzzswmK5EMTICf5PZSconfItZmZzk5Hd
	igP8PzcV2sbZk7GJVJu85E43DrLCpB6Pwu0Q6Ba0XxRnZ9RkioVRPjunncD21YgLIPdDtt2LdcR
	MGe5iN2jDDXFqGNpsm32ah6P68uhtxjGfVCwP5xF1sblySGoFyJKtYWLXCgG0nrp6/B9qSUIJbG
	pNzoSlAk5dbrKdQMyef5G52m4wF8tlCqS5+TpEhUVeoF48CkUm57a2mI1B2f4n+KtpjRk+jJPEz
	2qIeQ20hMozTwp+kiYDBkEkUURBiyKJfJh34Axv+FWCQXZfe7gSNI2+hDInuSLuhTtAVYjCz1jK
	cl6RJFNCrqc3Er2/Gu9R5Kgy/8Klhg0zyhpGIjxugsEVaLOb5gmE7osj85TcBcNYpbsqdmUNN58
	Lij5/sGMr5aUKD19OVCcAzRAxh0Y8cxLjUkZR+jCM8E7Qc3d47gQFgVkOzr6zmCWPoyJB3VfAWv
	BdQedcYUsg/JQ0woUU0GRDwcWJwZaSRCWOXXdBFtdw6bPq+98aF7XtW7/ar+I1FewOelM2jOksp
	S8NpmBDaPVnPW+JHgPC/vOoPqt4=
X-Received: by 2002:a05:7300:4315:b0:38a:36f2:2331 with SMTP id 5a478bee46e88-38a9a38e57bmr1104824eec.6.1797657114126;
        Fri, 18 Dec 2026 21:11:54 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36374fsm2282861eec.16.2026.12.18.21.11.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:11:53 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 08/32] python3-opentelemetry-sdk: Upgrade 1.46.1 -> 1.46.2
Date: Fri, 18 Dec 2026 21:11:20 -0800
Message-ID: <20261219051144.75146-9-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219051144.75146-1-khem.raj@oss.qualcomm.com>
References: <20261219051144.75146-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 05:12:04 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134675
Content-Type: text/plain; charset="utf-8"

Patch release to match opentelemetry-api 1.46.2 and
opentelemetry-semantic-conventions 0.67b2; no SDK changes.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...emetry-sdk_1.46.1.bb => python3-opentelemetry-sdk_1.46.2.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-opentelemetry-sdk_1.46.1.bb => python3-opentelemetry-sdk_1.46.2.bb} (82%)

diff --git a/meta-python/recipes-devtools/python/python3-opentelemetry-sdk_1.46.1.bb b/meta-python/recipes-devtools/python/python3-opentelemetry-sdk_1.46.2.bb
similarity index 82%
rename from meta-python/recipes-devtools/python/python3-opentelemetry-sdk_1.46.1.bb
rename to meta-python/recipes-devtools/python/python3-opentelemetry-sdk_1.46.2.bb
index 670940556a..ae6a62b5f8 100644
--- a/meta-python/recipes-devtools/python/python3-opentelemetry-sdk_1.46.1.bb
+++ b/meta-python/recipes-devtools/python/python3-opentelemetry-sdk_1.46.2.bb
@@ -4,7 +4,7 @@ observability framework for cloud native software."
 LICENSE = "Apache-2.0"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=86d3f3a95c324c9479bd8986968f4327"
 
-SRC_URI[sha256sum] = "11de3f580ca275c8b7e57429c74edb5cea129f5d23222055380be67a683940ce"
+SRC_URI[sha256sum] = "b7d4f1089b9ffcd76a786c3531a9b781bfa546204828fb154d6b5900bf62c8da"
 
 inherit pypi python_hatchling
 
