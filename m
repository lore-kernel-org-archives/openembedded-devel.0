Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.29868.1797057944733178990
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 11 Dec 2026 22:45:44 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=knTfW/2W;
 spf=pass (domain: gmail.com, ip: 209.85.216.48, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b44bdcea8aso808020a91.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 11 Dec 2026 22:45:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797057944; x=1797662744; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TMQpBFHr7M6zMxFy60JBfSvj7m/UyQL2aJ9ERNqONJQ=;
        b=knTfW/2Wa0MKpii7DriL37YZ8b45ocbttwvGEL8mZSIuMmHdRUTcW7OBWTTkh6hL5R
         AON7FldaDT+fmKr0uofLI4CBvOplw8Eld7zL/X4MQZuKg2Gj7ZNcPum4KciNPaedjKgB
         0RL/sCCnXzizwv1khhixRhuzjiC0BWRjBSbPiZpVoe68VO1Rud6NjGNLZMuOyx5/nR6M
         49nPhI20FU1kU+C9sI5minLOSx74NwkPHWJxW3J5Y1pQlaEVuySpYPymUyurO6PNZpTR
         tCvQU5m50ZcF4wKqI+F2rQqdNcGY2+/BeKxCps8JDQGopKflN+q79E9XqPwKys41FGub
         x5IA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797057944; x=1797662744;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TMQpBFHr7M6zMxFy60JBfSvj7m/UyQL2aJ9ERNqONJQ=;
        b=KHDFOUKPxxpw8ENRye2iE8fP45R44JyL5FZcXTVaj0704JOyJ1kY/lyCPPogjESm/3
         WwP47cWDILv1ynFLTuQbpybQrf4cpa8UYoTvYD83c0jwJaLGeaYmexn48J8dbQLdbS98
         m/SUYQNnvGln9Sggaj3VZZl4dUpMQimkeyCNb/bfXotihQTbV9wjW8eLzkqk8OOW3FBE
         aO4mFOmtO09meIWBzQI3kqrxY+irXbQPFo6by9UGkC+t6Q9hwMRN1/0rX96vGoH3dyPm
         Ba/NmIHwbh4QRzLSgK6GROrvoipSoa0ZelEtNN5zKCPLtIH+McSOwfZ1bYZ9olVZpvuc
         9Zlw==
X-Gm-Message-State: AB4q+uE4UqNsUQM3+rHkgalnvzKzi0bvdOstYS0RIFRybdCrU/1Yss0w
	AgLWn8utrLnkPthZahuZR3O8cLOoFmBShc+byikBz7eMK0d1eLK8D/Z0t+SnbQ==
X-Gm-Gg: AZFdTZeRNRVEEIxQHRoFnDD5LedFhrDAXMACO1lcmRfBoUwk8cCsaVF9K9T/L77FqXL
	9pz3ajgg04ubZTmVu+THHriPT0mJRLqmB0x0DBQczm4ClZKAfRu3YE7v5lXBGU2i5+/9mIaT5eF
	S25TLKaQCUKo2EzGZhAcyYYb4FJ2S+eeG93SZ2ym15Zp+2hDxaHs169cPvZr59vrC+IZWJEBOI/
	ffmRM7nRAKMrYaXsjk4WvSxIHXU7uhQQ2kAnhBVbrNdQAP8GTPzRdqotS+TsEjLkiW5CWMg/Fl5
	ubVq6qN1Cby8Q5Ukio6R24ggJlzkQzVWMHTg7wwGJlX4kApUrt/54ASFIeoxJlJzWj+UZ9C1Z+9
	CTpV2F+72/7IZOZ5uhLhD2+2fTtn2tQyb92mNqwP4+PZXEWu2PvSpooUWE0B16y0u/Wm2jljwNs
	pAFkCFGkuIuVe9DKG0M10QnFJt2jecLDovxBpgNoOJuJspwcwypyRXdsBebtekf3RoUULHfYzkg
	/oCI//sbUe8jf6dXcsU0g2zgL5eeVTX2gCy0l2DF/aurHk68/PfRrts0JWhDkgSuTcR3B8/Xswy
	ML4J4HRARWdXjnGm8jc+2MZn32u2mZUWqJHIeZPXAIWsDgT5SFMxj7by+xwpc6p4BSPkoNTP/aQ
	o3zGx1EGfctHiS6O0CHEKYrWu
X-Received: by 2002:a17:90b:51c1:b0:3b0:e388:d9c9 with SMTP id 98e67ed59e1d1-3b8dd739fdemr680808a91.12.1797057944093;
        Fri, 11 Dec 2026 22:45:44 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.216.252])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8d710a0f4sm3413936a91.11.2026.12.11.22.45.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 22:45:43 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-python][PATCH 6/6] python3-pandas: upgrade 3.1.1 -> 3.1.2
Date: Sat, 12 Dec 2026 19:45:19 +1300
Message-ID: <20261212064519.2037385-6-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212064519.2037385-1-ankur.tyagi85@gmail.com>
References: <20261212064519.2037385-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 06:45:53 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134355
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Changelog:
https://github.com/pandas-dev/pandas/blob/v3.1.2/doc/source/whatsnew/v3.1.2.rst

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../python/{python3-pandas_3.1.1.bb => python3-pandas_3.1.2.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-pandas_3.1.1.bb => python3-pandas_3.1.2.bb} (94%)

diff --git a/meta-python/recipes-devtools/python/python3-pandas_3.1.1.bb b/meta-python/recipes-devtools/python/python3-pandas_3.1.2.bb
similarity index 94%
rename from meta-python/recipes-devtools/python/python3-pandas_3.1.1.bb
rename to meta-python/recipes-devtools/python/python3-pandas_3.1.2.bb
index b4d1b2e8d2..b4f3a2e289 100644
--- a/meta-python/recipes-devtools/python/python3-pandas_3.1.1.bb
+++ b/meta-python/recipes-devtools/python/python3-pandas_3.1.2.bb
@@ -8,7 +8,7 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=e98642e1210ade884e5254ab18d55b7d"
 
 SRC_URI:append:class-target = " file://0001-BLD-add-option-to-specify-numpy-header-location.patch "
 
-SRC_URI[sha256sum] = "05fed3e3b7c99b226f160e29d7d6cb7ef39638c758cbfe42b3f24ba34f04b859"
+SRC_URI[sha256sum] = "66c6613dbc2b5e47c1e716d8b74e78849e19ec8ef61b60d4752e725bf61e758b"
 
 CVE_PRODUCT = "pandas"
 
