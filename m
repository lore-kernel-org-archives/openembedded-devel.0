Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10353.1797657131138680553
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 18 Dec 2026 21:12:11 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=JqCe9Xo7;
 spf=pass (domain: gmail.com, ip: 74.125.82.177, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38431138772so3263282eec.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 18 Dec 2026 21:12:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797657130; x=1798261930; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=etRZ9Zv5tEpPCI0tt9MVRRFZJtmpOOGQBPsUynTmAlk=;
        b=JqCe9Xo7jfVjg1cIPhCUqu0NWDhi67fj9BQoTzqlOmgywmvfP/FA9eLarvb1ZaSyAZ
         6J2E6sBPjQNfl+7IAT1yjs23/AWYoHnOZd9uYtOPXnspLUkA85QISBC/Bj9ShtQ63Zsn
         sajGdSc0xCDu18DibRZR7nGjX3ddzKw8hN6d3IOL2aTNSChBcqtsbVMwHNcZVcBcnLnF
         9TBnbuVubZ1iDBeGwmRMKaYY0K/jICMXaQU8WlqDHwSp6o8VJFwG+GeQFUog89BB8ANP
         zQvW/jvi5lDna+sue8APpJZfVXzF9qpbFtBdFV7bCwIQhXGzCdmG/COTqVvqQRMD39uk
         v2fA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797657130; x=1798261930;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=etRZ9Zv5tEpPCI0tt9MVRRFZJtmpOOGQBPsUynTmAlk=;
        b=Id3iGoL60VvyGbGhjYLnBs7m2LHkHiTO525gFLwmuC5gdKayTZN9mL6Al1KVPfUZp4
         S55NBYX9xXDhe7xXKfXfBGrBYeTh3bgjRS7UbxIEPceXXzXerydogARYINYyPEZPJ2Q2
         kNmmaHjQ8VbdX57Nr3Eyw3P0bcoBPPmTf3B44kF6hIkx+I+1siTzopzrGN3LD4YNM61H
         oA53VIDuBr4ePtGffPjiyxD3c9if1tj/Kx7a0zvHE4phpgb0Lf5p61j8AMSvBRsV9Dl7
         vXZuN92beD4yxD1I8kj7uWBAytTa0o9u5oTOnErJf6Mft+OyyXQH6RDfpwcKT2B1XU/x
         cd4g==
X-Gm-Message-State: AB4q+uGib4chPKHzx91KE6UizC09FcZqgUodUh9Qnbm9VbKzmUprpCiY
	RHXIA3/ejQkpP70TBKB3DJ3y2LKSsQp2XymkPZ5Fk7AKuP9C9q3b1ZHMuWdcxX/JR2M=
X-Gm-Gg: AZFdTZfF4H2jEUabTd1mz8BuJhvcyuk/ZFzhEiZznkxIRb6VvpYB1RkMKbTEvoFUrHS
	EwEp/mYomfzdB5zIk0Z/xxABOEW3gEBPFqaHO0ltrXDx1R7hU+u/azcfsYYjlwr2bC8oF0B32LJ
	u7qon7mmHnjkicPwutV24gV3D593sS1EjiCLwiLLZ2Fyl/fynXyTnYYbiAwQX/q6ocygW/IovLI
	DFk9tFe1NJb2TzWsFG0L7q4X/7rRxeQKuZcRRgVblc0TVnOk5XlA+ZAUjb9vrlZM1F/p8jXpcAY
	a7d/ydl0GNWcnzZ/yOpjBbxZMjam/4xWExaxBEdblBwMEmnCgnXDouv+dqXbf3tUmLp5K9IZSWY
	Ryc4YQnJJn4+iIvm0NOMhI6UFusRCBZ73ytwcqtXsM/wyeNzKEFyQl9xzqndCKk4JtnTvflPQZL
	i2AP/EWTVRlEc9aA7HiGqr4baCRtg0/Bxx5yr7nHY/ftF673c2qRAVcb8POLTlgl5jQmwjZP81k
	cTqjuDHvQw8bU5Ccj5nW+TAuY541MwaCpD3ssbwEpxWd5rSqlH7a/bCsftSUVQo1Os6B3wEPqrK
	NENv63et6MV62zrjis+N44OBouK9V5tPP8iRq0WMlYfWj/NBEw5OhHDQDrgIGrofFd6iKo0gbvk
	8wt0nno55kOtaGpH0l8qYfG2bpSVBTP8r/xAMcyk7tbZYBFbI850vpVpVwGKdfBj4sM902FMv1m
	Mj7s+lrhCa0YuNDSMIW1wo7hJnkx4aKg29khQIM56QpmTkqTAyS02Hkz0vbSUEkzlLs0zes1vP9
	FmYwxRC0kuy8VGIBthCp/meZ5P6daQ0xMfK4ICwO9om5ZuX6Nz96pmC7KIqtmXkor9zmMFTEHGZ
	w1WHDiBUdIRLAD+2eOjYnCTX3Q==
X-Received: by 2002:a05:7301:e04:b0:386:b5ce:4627 with SMTP id 5a478bee46e88-38a9a4d2628mr1143527eec.30.1797657130447;
        Fri, 18 Dec 2026 21:12:10 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36374fsm2282861eec.16.2026.12.18.21.12.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:12:09 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 24/32] python3-platformdirs: Upgrade 4.15.1 -> 4.16.0
Date: Fri, 18 Dec 2026 21:11:36 -0800
Message-ID: <20261219051144.75146-25-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219051144.75146-1-khem.raj@oss.qualcomm.com>
References: <20261219051144.75146-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 05:12:14 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134691
Content-Type: text/plain; charset="utf-8"

- appname, appauthor, version and find_*_file(s) names containing a
  null byte now raise ValueError.
- Drop duplicate multipath site directories when an XDG variable
  repeats a directory; Windows fallback fixes.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...n3-platformdirs_4.15.1.bb => python3-platformdirs_4.16.0.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-platformdirs_4.15.1.bb => python3-platformdirs_4.16.0.bb} (88%)

diff --git a/meta-python/recipes-devtools/python/python3-platformdirs_4.15.1.bb b/meta-python/recipes-devtools/python/python3-platformdirs_4.16.0.bb
similarity index 88%
rename from meta-python/recipes-devtools/python/python3-platformdirs_4.15.1.bb
rename to meta-python/recipes-devtools/python/python3-platformdirs_4.16.0.bb
index bad644609f..e3798b0ae3 100644
--- a/meta-python/recipes-devtools/python/python3-platformdirs_4.15.1.bb
+++ b/meta-python/recipes-devtools/python/python3-platformdirs_4.16.0.bb
@@ -3,7 +3,7 @@ HOMEPAGE = "https://github.com/platformdirs/platformdirs"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=ea4f5a41454746a9ed111e3d8723d17a"
 
-SRC_URI[sha256sum] = "37a065fca59e22cfaa8774a1782e1583323c7675f6c2561f69a015d6669f6251"
+SRC_URI[sha256sum] = "95b650a05a7ff99a7b1dc618e19ae3fd4711431d0bd42fef3ece7d4014b6a2ef"
 
 inherit pypi python_hatchling ptest-python-pytest
 
