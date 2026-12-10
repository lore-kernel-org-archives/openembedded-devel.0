Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.13831.1796875497651194435
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 09 Dec 2026 20:04:57 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=GALk77vV;
 spf=pass (domain: gmail.com, ip: 74.125.82.182, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-3874cf7625cso262245eec.0
        for <openembedded-devel@lists.openembedded.org>; Wed, 09 Dec 2026 20:04:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796875497; x=1797480297; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OQK6YtIptVkvnMosKQCmENh4wcDXnb7sileH3Sse2kc=;
        b=GALk77vVzCgwP38QqTXEY5cAHYdZxUZOVOPDVnDGIlVTIvcU91NwN6RVEoDvR0BJUY
         nQA+ZLkt/xbFsd/uYmmrXyMMvSuFuLL1+9Mghml5Ir+Xg+ZcwDFrQBr3G6zHsBp6Wo93
         zUFW2xjwwix2r7AvARTgqrosVpYjdG2VTTmU6k5X7zSGqOAtnZayzaQhXI2diNCw/Ktf
         InJ39goKFjizhnP48izRI6WR2AslB5LP+PQbygLRUXFJBc6z2iAX9cAIzy4NZ7vISY3T
         TdZmZ43oC4FfJB2YN/9nrG+f+eFuH64uRdvR2NXYO3sUMDSxjkYVMj1WkTCCx8uzjWKs
         ImYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796875497; x=1797480297;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OQK6YtIptVkvnMosKQCmENh4wcDXnb7sileH3Sse2kc=;
        b=bO/iA/g3BTP/Ln1F5FqbCvIa3ajW3fZzt6DUHwMSC7P6uozNDb16x3sQU2I59k2HTI
         REHAAFtc5n1hkmFcZU2/YJyN5TrF3G5djkO6fkhW42XlZuD0OURO+0uezFslPxCTckbY
         AwYEk3ZmeWrHZXUJecIUWbpDMOn74qEBWgH0f1vVbdjUioSTAWJazNUkz0RxGqqgCpMW
         UfnSQb+GLeCw9xr148slYPlUos44g+2AJmBEUIkS2rmJxsxrSSJEuSXdd6TWdYO5zR+W
         VTG+8YBY7dNjTVjNoWFAs8yYaP8XrE9g/HouHWW0R25+uT9uKzpT9JsymDmRuFJcIC7L
         tQzw==
X-Gm-Message-State: AB4q+uH5HVPE2x1bT7dP+OxPKJOO1BWdMC4RtzozADl/MnWY+eFNRC2C
	8MHb2+F8dvH3Uq6JLE7ZTqDUZonNTDUpoOIFyRQjJf7gKeFgb3lWk7zNxkG4WUD03pniIQ==
X-Gm-Gg: AZFdTZc7ZZ+fRX4WQVG1+xzuuTBLH5Uw2TQ776YpDYNV5CRpGzw1P4ViXpcaDLf73Wz
	fCPyW8oflVC8YRqDywOGgYheLJ/WMCKvjAlAAL7ABwRareMDOD52D2vPkqNmuynj7braJbLkv+e
	5iNdez8c+hV13JPIaKFT2ELERIPC2/bbn0zDsI6WIFtouc3FolPPX2cCvCeYDNt7eVjm8tmwifC
	zvcpkeDB7ktCvviCNOMTBLsCY31fAx+G+J1OpcLFQmlYpWTNNZwQ85lpsZTdjtG1GEgdygAvsMA
	/vX+/95l+jUWsKHQ2gQJyDrAdjPS9g75EkCkYNfVFEEw+0lsRbOUgF18TRUTWv4vgshn1WyldjN
	SDBIiKIZMAZDc445gYtPSO4zrSDEMtcgWyRT/YoISiXjezabWsJkzjOPU5Z5r5QhHBwBHBvAg3k
	HkajU/eHZF1/RYJqrg7Chnqz1b492oDvT35fGenbxW6K6UKXNOVB76q+tzZ/R5zbfWauGJDx1G5
	2lkv6xn722TSfBnTtpUNXh6mY5IGuDmM/SgALcJeA2MXezaErWKLxoXe0AsLH0YUOsNbwG2sGbz
	ow0p8koBZ0qcmdome0VrbJ6oeknx/7AmLrcf+TV3NW1yRZgGCXpN4r01kCQdonBZuSS/f4fXfIa
	6DSqplMApN08Hur+oN3H5WoJqBzYj9WiVYFXQWCGabNFFiWHJ9hlGhsizbrUZ/hSbkeDv85ocMD
	94dqPK64+0qDaoP5lY0SQpLYzD8oOx8Vslq4j/eVgDF1oSofbC6Zr7E+fmXiPSTxSdk7GnOCcvZ
	8JI/xeDe6Q6NRPLeDIS0oC6At9InYefI6DxD0HsFzmuHA7wlPBaz8jiJOH0aMiwkUwTwTbHa4t9
	Pp9A
X-Received: by 2002:a05:7300:6ca0:b0:389:cb97:4b9b with SMTP id 5a478bee46e88-389cb974bb7mr2491994eec.5.1796875497015;
        Wed, 09 Dec 2026 20:04:57 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befa229dsm15441673eec.17.2026.12.09.20.04.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 20:04:56 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 10/12] python3-tox: Upgrade 4.67.21 -> 4.68.0
Date: Wed,  9 Dec 2026 20:04:44 -0800
Message-ID: <20261210040446.1701695-11-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210040446.1701695-1-khem.raj@oss.qualcomm.com>
References: <20261210040446.1701695-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 10 Dec 2026 04:05:04 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134291
Content-Type: text/plain; charset="utf-8"

- {[section]key} references find a setting under any of its names
- tox exec runs its command once and exits with its exit code, even with
  commands_retry or ignore_outcome
- the TOML schema rejects set_env forms tox always fails on
- clearer errors for invalid pyproject.toml, build-system tables and
  mistyped optional-dependencies; a backend failure without an exit code now
  fails the environment

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../python/{python3-tox_4.67.21.bb => python3-tox_4.68.0.bb}    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-tox_4.67.21.bb => python3-tox_4.68.0.bb} (93%)

diff --git a/meta-python/recipes-devtools/python/python3-tox_4.67.21.bb b/meta-python/recipes-devtools/python/python3-tox_4.68.0.bb
similarity index 93%
rename from meta-python/recipes-devtools/python/python3-tox_4.67.21.bb
rename to meta-python/recipes-devtools/python/python3-tox_4.68.0.bb
index f05d0398bc..203bd49d21 100644
--- a/meta-python/recipes-devtools/python/python3-tox_4.67.21.bb
+++ b/meta-python/recipes-devtools/python/python3-tox_4.68.0.bb
@@ -6,7 +6,7 @@ HOMEPAGE = "https://tox.readthedocs.org/"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=11610a9d8fd95649cf8159be12b98cb7"
 
-SRC_URI[sha256sum] = "4ba07e0fba341e3b16740fd227282bbb7098b856eafab6ee2d20140cff4d77c0"
+SRC_URI[sha256sum] = "a095223adfe4aa5acad5eafe9b18852fad2bcd28eb24e5ecf31bd3427198e80a"
 
 BBCLASSEXTEND = "native nativesdk"
 inherit pypi python_hatchling
