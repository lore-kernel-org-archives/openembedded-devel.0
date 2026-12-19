Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.17151.1797695883243336497
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 19 Dec 2026 07:58:03 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=jH8zmcFU;
 spf=pass (domain: gmail.com, ip: 74.125.82.170, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38431138772so3618168eec.1
        for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 07:58:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797695883; x=1798300683; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+MeBhYV+AG9C3tamIbkOTOKZ1WstskyzQjUKeD0lDAg=;
        b=jH8zmcFUl6T8ssvYCVbKThCdKmZh7YE8WmQhNLP/14mZ1V87EDmp5g23KOblyX4Vfi
         oH6uBwJzuKmpWUhmVtYLRJUD/j3duXsO+MA1fMhd3kOZ1ScjWiH+ersDQaFx2y+cCHpR
         LgpxCScCXMJhTVrIjfPnlMRbEhM6A1niOYasqSUlxtwk14B+CKSCH5FAl3a4w1a0R4D3
         dzN3qDpFuE8pF364giUv/mgIoO6bMg35gfRnEWXDkT+6IwPwJKbsK63pXf3UQR+b/FPV
         AJzaE90O2OHY534VydE16+unWHZMjsNp57qM+O/opZydWzibCBmRvdyOnJgvnQpALqy0
         ghdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797695883; x=1798300683;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+MeBhYV+AG9C3tamIbkOTOKZ1WstskyzQjUKeD0lDAg=;
        b=0J5HjpYceDSxE8TS5onhvPJvocjIexV9gyjLcHT6YMbtNbI36TM1dMoO1fig+s5ZEm
         TKOZssxC7skUF/Mq/MPyQq3OjTvMumO8Z82GPPgDHmGEHr5IWYiT8hpy2wPg6bhhDtFb
         XXIIuyWetfbAKKQmQBn4TxfCK4PrTHWwiiqrv49CvgdgJoj0UTW3DMNaJtB1BCmVyXKI
         05weiYDQSXBzlYXXZwzqdhL2bozbM0dYVNtABQxDbUjIoZL7BMekwDIkas9eTbIvxm8t
         rdpdhDyIEnipZbJ/2+gsKfBmThXaEFNVCUSaQMjBWvo7cQT63G5IbuSnByJmM83ypX+G
         TUNQ==
X-Gm-Message-State: AB4q+uGhr3DDS+EAOM8DSSo2VBXzVUOEngl/kwRh3XdZqNISi65doLhS
	seZNpghMqGi0UvY8ArTyuzDelvSHjQWB76I6xxdA168r2vUKGJaF8LySY/7vA7RFB/g=
X-Gm-Gg: AZFdTZdKEp/mDdLz7j66vleJ/r55unNjWCgzkXp5KOTnaSeGtCOAFABG1KIkHbEpOlT
	uN8OcZkFjWPyu7n3YTM+oTHBGGzg8Ek+NY+swxo5KIVWy/IF7/5S8PN41lfPsqrShaJQ5yy/M+g
	prlwj2VAoiF2Lapvw3zd7dri8SlyuF/Ze9tAi7vGlQ6qZEYzQM67QfJPv0/S3vtKItqc4n3tWxH
	S5LMrgDquXxSgAW6pt4v6m+y+HqVDEJlq/adhQtUHio70GRHDee0BLet+v2DMa6tc1vZfPEeBrz
	XcAOa7T5nPo8wE/o/OCBqr8nMDhAU0x8iVRleF/PpZH6zoKcVuEWbEkEMzKlNcttXZBKOyh+Mma
	lYTZ8nvV1Kvo2PH/VT3Q49dMGy7S2MsfEbiGpE7mYgo6RkKL0Lwdzl9nRw3W85d5AF7bZn99zjf
	0GEwnbrP9R9Hj6n1tqr6OZZ3EgpMkm/H+GlWKzRuQsf8+NW8WNQlTevPJSAOYwEfdFGmH/uL11h
	s97zvQHwM4o3v/h/VATukZRDXCkbKBMy1pHcpGKsqOBHRJTGAVF5h4dUAZNFYjNK0iZOci4Qvw8
	em9dbxHxZYcWuXQ0N/QDdbtnEsOjivJn4eYSd1LeB7Bi5HCcBc9Z8WyYH9mVo5/BqNTSEwLJu0l
	SHe/h4dSZ/Gf2j8sZjQcKxQj/TAhkA/knjeBgn22kIFPztq8rXY5OxHzt3gpRPLKAGlc0G4hBRO
	tMIWu0VVgZpm0UgNNbd9+akMugCKfq/ZOvkZJJuVFAJxwBtu1gV6drn97yZV9Y+5UgvALSLXrKm
	lXQGU0KJGfJtjfbAs30sKAV2NAENQVUfJcAYZAznGVgLye0nyzAsjsgHR7GMjl5HGsjl9eG/Bqv
	ya/IYytBLKS3h+8773dUs0JuVw==
X-Received: by 2002:a05:7300:50a:b0:387:58bf:9f57 with SMTP id 5a478bee46e88-38a9a3878ccmr3057123eec.17.1797695882499;
        Sat, 19 Dec 2026 07:58:02 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fe9dfesm6904089eec.2.2026.12.19.07.58.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 07:58:02 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 03/13] python3-filelock: Upgrade 4.6.2 -> 4.7.0
Date: Sat, 19 Dec 2026 07:57:47 -0800
Message-ID: <20261219155757.423015-4-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219155757.423015-1-khem.raj@oss.qualcomm.com>
References: <20261219155757.423015-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 15:58:04 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134716
Content-Type: text/plain; charset="utf-8"

- Reusing a SoftReadWriteLock singleton with different heartbeat,
  stale-threshold or poll intervals now raises ValueError.
- Windows: mode=0o600 restricts soft lock markers to owner/SYSTEM/admins.
- Python 3.15: no RuntimeError at exit when only sync locks are used.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{python3-filelock_4.6.2.bb => python3-filelock_4.7.0.bb}    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-filelock_4.6.2.bb => python3-filelock_4.7.0.bb} (94%)

diff --git a/meta-python/recipes-devtools/python/python3-filelock_4.6.2.bb b/meta-python/recipes-devtools/python/python3-filelock_4.7.0.bb
similarity index 94%
rename from meta-python/recipes-devtools/python/python3-filelock_4.6.2.bb
rename to meta-python/recipes-devtools/python/python3-filelock_4.7.0.bb
index 8a504a6f9c..2a9a867d83 100644
--- a/meta-python/recipes-devtools/python/python3-filelock_4.6.2.bb
+++ b/meta-python/recipes-devtools/python/python3-filelock_4.7.0.bb
@@ -9,7 +9,7 @@ CVE_PRODUCT = "tox-dev:filelock"
 
 SRC_URI += "file://run-ptest"
 
-SRC_URI[sha256sum] = "0b1f2853ba8e2497316a5c8df19f02c2d658d3c4374a24206a5c8a0b071f874a"
+SRC_URI[sha256sum] = "e8bd243a446fc6d5b72beaf66ea9c8fe861b9c9282cd22866c41e9899182c076"
 
 BBCLASSEXTEND = "native nativesdk"
 
