Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.32497.1797073477268556254
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 12 Dec 2026 03:04:37 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=uYtKpeXH;
 spf=pass (domain: gmail.com, ip: 74.125.82.174, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-33fb4680717so4296921eec.1
        for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 03:04:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797073477; x=1797678277; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LSq/WL50ov0YYWV+NuTqaegUhC2g/eK5GxjQ48T8dtc=;
        b=uYtKpeXH9c2yOvVUxav/MsypW0RPPqDzJ4rgpWotgEuQGOoVGdDwcu9YfnZkMbK8+j
         /Uzg+tDZpz+VdRZcmiMxFXVbRk9aeLXpK8rGiVAHBSCKLPT+UpZrctU6Dq9G7kbxQegg
         F8OwqdJH9y9ciiW+QJfQClfSsDwBAfFX95RSdd0R3OO9oKP5rIfIxAjufaasVt3wxZmE
         egkOl8XwliFHT2j2wnwWfodOPz9P+77rtBaEkrkLOOhQAXa5a0Aylbp01dDv+CWUqtay
         3poPXmzc3W9GrmhQ85gxbq3kyMv+L9Bc4COP95gXun80LP+j2gmNq135rPxwZJgUWtqn
         94MQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797073477; x=1797678277;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LSq/WL50ov0YYWV+NuTqaegUhC2g/eK5GxjQ48T8dtc=;
        b=rhqG7Ogz8p98YtZzxZJ/Ct9lOKyL+8aZLGsUO9gVQ/FKZEtTJj6VJRcPaWYICrt2n2
         BhqxnFI25XXhlrOQGEvs35UYARcm9VQzDd2MiMuViSa9fiau52oDW+iQk/9rTPCKcBPj
         HUtKIwwazafmo+BrDs8ozIF5dUY0zfzXhL0jHT/vTaBcULFUg/4OcTRBdIGeU2a6A+E6
         MR59o4jC41ZdYOqy3jZQys6B8Bd2FldxmyxlwJAC5l2pdx52u+3LrXV/h9U9oIGNrbgM
         lz4OLSM6pV6IPWMiCbpNXEQecAF7JvA4J3RhRHegMQk45/mseHmF/JKNoRnV14vkM5z+
         ojbw==
X-Gm-Message-State: AB4q+uF9JIf193d4dtAFHK9dlsVg+w+XRmZhhCoEY8TL3X9AohMxUU8m
	HvwAIRUYA0TWcbb/A8ZAAh1mWjOdIH2/gOxK1rxn9+sWHUJydult3Uq/hN/l4giCRDw=
X-Gm-Gg: AZFdTZfkZteoldrvR6bf91J17cgpGeQ8Voo20sIb7FfzLMByp6zHfbbLpGut6PMg+hi
	J4M5Hq87rlGJnRZy8pS4oSrV7GZPIXvvDkyv0jBSbkUhVQK7Xd5b7uKkT/qeNLp9zvSBd/eR8ZI
	HWJH00xgyhCOub+UM/V4bIlPMkAOTbG0SBnyfQpMzVexz/p+xRks+hac2/lOhelRWGjA2OfQSaV
	flRd74VykPYNV7sKod7BcN0b2jM+uBnLLZS2HtwFjoX3h3922khTPuSQFUAVGOtDtNdipGR9axR
	BxW1GaTGusd1trnzSSYCOx7dgBEuyyqyW4nmQW4zYAQPDjz22CdHLJ3i2LwXy1Fa1342TOGqgiQ
	qOAu2Ee18lDkKq1dUYIAogYSUc1nwqBjZ4x0AfcCqxDA+y/Xb2B1etyZDbFsq+MXIyze42h27hh
	ynZoguh9g8sxjqEfaA6EqyxpqLrS2CIi2HvBIYWR/KY419JM6mH1cB1BZ2WamCwHbYzuzwjwrAB
	mX4AViH2U+AGtBzHLT+Cwr00FNveecfO1fjijPmYjGndmbQkxd8YFfK1hb/OvgHZ631Hso+qHJZ
	+KA7WOS1Iz5yO+bPTjER1WJshwefYcjHOtnrKUNpTn5ezNSutEsoRR+fr1NF8UGDYmnkW0AA2AK
	5mL38GZfSz/WkTo0ADNO6IhkCXelOXNtIuDFD7Dadgk+vkyFD/ELKbdezbnsUfuL0nhvXVuHLoj
	WS3ck0bA4dpYHtHO4ejH1YGB70sTZo0bUcxEZ3u60JTzANGDn/JbeqfdJCPuB650bjTqgm8hfKi
	lQiZH06EcE+XlPaNX8Ey6QLE3bodcTMztzQCzcJw8FK0RdleNJ3YT2lnrTOA4KSajV4JM9CQJf4
	OQOQpqNDsxD9Z95lLM5KaLhfXA==
X-Received: by 2002:a05:693c:2d94:b0:387:6822:49c with SMTP id 5a478bee46e88-389fc97ad67mr696327eec.31.1797073476568;
        Sat, 12 Dec 2026 03:04:36 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7714a03sm6881000eec.25.2026.12.12.03.04.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 03:04:36 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 04/16] python3-filelock: Upgrade 4.4.2 -> 4.5.0
Date: Sat, 12 Dec 2026 03:04:19 -0800
Message-ID: <20261212110431.3650968-5-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212110431.3650968-1-khem.raj@oss.qualcomm.com>
References: <20261212110431.3650968-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 11:04:41 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134369
Content-Type: text/plain; charset="utf-8"

- type checkers preserve the concrete ReadWriteLock or SoftReadWriteLock
  subclass
- closing a SoftReadWriteLock while another thread waits to acquire on the
  same instance no longer lets that acquire write to the lock directory
- ReadWriteLock warns about timeouts above SQLite's limit with other threads
  running
- Windows: ReadWriteLock ACL and database deletion hardening

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{python3-filelock_4.4.2.bb => python3-filelock_4.5.0.bb}    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-filelock_4.4.2.bb => python3-filelock_4.5.0.bb} (94%)

diff --git a/meta-python/recipes-devtools/python/python3-filelock_4.4.2.bb b/meta-python/recipes-devtools/python/python3-filelock_4.5.0.bb
similarity index 94%
rename from meta-python/recipes-devtools/python/python3-filelock_4.4.2.bb
rename to meta-python/recipes-devtools/python/python3-filelock_4.5.0.bb
index d855159243..3b494b390c 100644
--- a/meta-python/recipes-devtools/python/python3-filelock_4.4.2.bb
+++ b/meta-python/recipes-devtools/python/python3-filelock_4.5.0.bb
@@ -9,7 +9,7 @@ CVE_PRODUCT = "tox-dev:filelock"
 
 SRC_URI += "file://run-ptest"
 
-SRC_URI[sha256sum] = "e7b6e583ddc6ed5c6989122d4d01ce7b3f7a7fbcf1399397cb6a35b0bec849ce"
+SRC_URI[sha256sum] = "1b2ac1aef79147ee7493314a3e2699cf5d84987f18880b3fd6454fbd16c65a7b"
 
 BBCLASSEXTEND = "native nativesdk"
 
