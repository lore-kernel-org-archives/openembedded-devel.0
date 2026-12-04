Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3755.1796409179487542835
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:32:59 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=x8UDfns7;
 spf=pass (domain: gmail.com, ip: 74.125.82.48, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso2280213c88.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 10:32:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796409179; x=1797013979; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xYvepj4o0erHjQAM7k4CmvY2xut87FsXyRjHOQ4Xdro=;
        b=x8UDfns7vfcyZ8a9/Pj8TOUa5p82LFOt6ko/qI74afPoT0RfFRaDl6xlxRRVs97Ego
         /dc25IDuCqGOg0lFNhbdMiQfyPD6M0GfcGrQGT7Pdma2xixXq7Ix0ijIumpXS5ngxfin
         gXESMeGnn/LMFlU6ggOHmxTBfbXaQDukAIuWf6tIXJdzzSXR3g0Dh7cj+WOmMNmZmMUw
         1Ir69/HTug0xjHylWTp5VfbTCgNDllc1ClI3GT7yEagshraEfplZpCwoLAvLXWeV8nlb
         LFuHUnunw5qFOY2C5MVeOONLuegqVcMl8L8qNB3C+DUSL393X7iEkCbrA/C+XIy4fLYU
         AFdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409179; x=1797013979;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xYvepj4o0erHjQAM7k4CmvY2xut87FsXyRjHOQ4Xdro=;
        b=FDjXuHXshXpirRjg8UAlbJQMh8JGDNM7YmPe+EGdUeaVBJufwboaIBjR3kZD0t6R+/
         CHe+aCn5biBrQKq5aY2VmfLokGedMwnAAtL9cQUQcSfArnyXb/qMTqe5UpWOSJxdvbkv
         lshgbDFU4SF+yLuu1UaIInjMB8spJWv5b6H2VinQdthOrRT5RlzwFdYIrRZ1jql+V87r
         OmlFqF8c1aQlNpgNV0NIxdpR4bwifpVrerNeez5lG6XNit325+60Ameoj6hZTxqEI3My
         jpfuGAUOUVEvMANbymMXSZxuneQ+ezsNgiJE9bi1+KDllb0JlAyzu9P8CNej28R17bMk
         EE2A==
X-Gm-Message-State: APuU4Z/wn836PSe3HyCJIBlpcM+1B7rBTQdlkyYJMhpSVhavyOECk52L
	Gk7P/KinVh8+QtTFjQW2PjcwW08syNgWDh2kzE3UK90u3iWJ8yVhkPbpCnqPiO/z
X-Gm-Gg: AZFdTZdwzQSACbzqcC02ru2uzWgOZlUpPxCB0nZBTIevbg4u/O/UVSWqu8kyV5n8+8+
	fx5hDNBfkEVz3LaLhDDJPagB1s4eM5mdUgOXkf7/b04PorDuMcXUWcXlaYcYNN+3QLafmw/fkMz
	qo2tVwlZf8KboMlrm+wNWk+W3KhxdQZvLp/qgULlcfTkYwbvQUq8jFIASLiVRKduiWKwJeRWpRq
	nZiRqTkrNJ+8oXqNbC8Vsf6GIEBJiv1G20+jmMf9lYq4I8SaZBll7syRL0PJmOEWkZcBLQiNEAY
	mfweBvBjquI3m0khuLeKZ8tb40jmSb24GsfTPBNvfk3tFtCV4O750HDPTUlRR5QteGFHUMw5Y2O
	4VGOQf2ZBGlmEwxyaRcz1sikpzKnrr54z5FJt4JOmD0/ZbG5xAfo02X7PBuP2C6hG+uWNWZ/bpm
	qvtZtZ3BWZGwpKxpWst17F7WwzKJmMvjosvfGy5cGcrYoshRaw47aTh4n73ABVNgHsgJZ5lE/Vg
	yrnO2Gcymmm7KJJFFto4Wv0fB8lut4Pa9BR67Z3eeWfvHVk/3PE/8674iHeSnw/ZDn7nav80+FM
	i8PYcm7LvEtmObFWHqj8uv7lT/4JhszLbCpqnyEEZhETYWiYz1atvLIuU6NtbevQCAnrfHkAndA
	RcCnXzVJBs7GNkQqBdkGtunl8gkrviB56LlDvMOkSyA9gU8MzyrtVomAevPxZr+vHB8HLLh/l9C
	bqHEFMP7bqeNRRDQx+gBRYMnKyq6OSfSKKWvcLUW461/1BYrMG4MV9DZEqjpEJHRlJp/4ixXX6s
	4lboJiBnt6eHhA1t/RkZF/3hGz1lfMkoE+16LyYZbIS/1KffLip3i04Yept6BbAjxLNuslQ6e6O
	t4QI
X-Received: by 2002:a05:701b:2715:b0:1b5:a525:aee5 with SMTP id a92af1059eb24-1b5d71129b3mr2588982c88.36.1796409178851;
        Fri, 04 Dec 2026 10:32:58 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d63d0e64sm8999768c88.2.2026.12.04.10.32.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:32:58 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 13/18] python3-passlib: Upgrade 1.9.5 -> 1.9.6
Date: Fri,  4 Dec 2026 10:32:41 -0800
Message-ID: <20261204183246.546189-14-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204183246.546189-1-khem.raj@oss.qualcomm.com>
References: <20261204183246.546189-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 18:33:08 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134079
Content-Type: text/plain; charset="utf-8"

Restores support for Python 3.9 and 3.10; no functional changes.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{python3-passlib_1.9.5.bb => python3-passlib_1.9.6.bb}      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-passlib_1.9.5.bb => python3-passlib_1.9.6.bb} (90%)

diff --git a/meta-python/recipes-devtools/python/python3-passlib_1.9.5.bb b/meta-python/recipes-devtools/python/python3-passlib_1.9.6.bb
similarity index 90%
rename from meta-python/recipes-devtools/python/python3-passlib_1.9.5.bb
rename to meta-python/recipes-devtools/python/python3-passlib_1.9.6.bb
index c8c176de98..9617c4fc9e 100644
--- a/meta-python/recipes-devtools/python/python3-passlib_1.9.5.bb
+++ b/meta-python/recipes-devtools/python/python3-passlib_1.9.6.bb
@@ -9,7 +9,7 @@ HOMEPAGE = "https://foss.heptapod.net/python-libs/passlib/wikis/home"
 LICENSE = "BSD-3-Clause"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=c8449c5e10474d113ab787ed2753bafe"
 
-SRC_URI[sha256sum] = "15d39a9b2044a86f341a2e443170e4e9a6d71fe0266fe28b91032a8ca723f8aa"
+SRC_URI[sha256sum] = "f9d440ac69d82781df69bc231b1f48b09f8578766c3baed45d2eb734ae320b46"
 
 inherit pypi python_setuptools_build_meta python_hatchling
 
