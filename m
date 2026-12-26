Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.38700.1798270087060170812
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 25 Dec 2026 23:28:07 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=DDwhraCv;
 spf=pass (domain: gmail.com, ip: 74.125.82.49, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1d1abd4ecfdso2019948c88.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 25 Dec 2026 23:28:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798270086; x=1798874886; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/syL+UbcXEFk7+fZ7sCEV5vRi+M3cR8Y8E72As5qfdg=;
        b=DDwhraCvih0Y2QkCtYlyZ5G6vDe7OlntxUxrMWdzubU2LyzZ47kT10oWRNB9lGgbu2
         SNsasL0kYLEo2At1zxuwezhmNEW29PGiSsTa/+ZhwpSpV1M/g/8c0E7reUJ/ktoQv3d0
         /41IVD6zmeaoF8MHv5wrtXw1b0Ma/bvMxryGRyrQDuNNSCXxK5XTvOSGapNQUz0DWN9d
         1CJApaprcyEkieJqhTrwUPBl7nBtst847kq/zMEnyR1pL85xnFlrFhUiVu+TFte4Dx90
         C/T+eoUeivKBTE3Kis6tILylPN98Wn3CbcJstW7TwaCTMYvx0coVvXwakVP4aSqpXBhC
         6GxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798270086; x=1798874886;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=/syL+UbcXEFk7+fZ7sCEV5vRi+M3cR8Y8E72As5qfdg=;
        b=1AiKhI0lLrXVTPVTrmmEulonCEEuxESUMj6MXBrAAJBTpJVMdpaaieAz57qa9iro91
         tMwHfX7N20zUuW6uZ15Tp5/cepq+n3RhrcIl+qfgr30LgwbGE6ka3AwzRxN5g7HsWXeb
         FMwpR2nNl2WvzyUUA2iZdu8MjLievAYQA4MGRfMIEbzIyltsIYxcyWOdDceILkcnE0Mt
         QGFvMZD9qXgJwSrm/x00aD8VpBHnETFB/epbptAecb6GmgjP624IX5qGdko0OMj2chCR
         S4ZG7UOrmLgmrwNvxHtpYdNVzwMge245sAsSQuZ0jDEJGR0pMDAGxBG+gz+Naxnc/LSW
         MiMA==
X-Gm-Message-State: AB4q+uFfyW1AR9nb/kUBPgaMDn4ohzlMYPNIP+9it5i7hdqWf3U/bTx+
	pyv80I5VJSXMSfbsA/1njQKmMJcm8e6hD14JfNB3TjoaqMBd784j3WXVb1Upha6rlk4=
X-Gm-Gg: AZFdTZcVSoX2tuUuUFki4fbbkQ80YE1HYnSvdg3jwGWeuhsEFZUKv2bpWu+ntk4uyhg
	6379go44SmtauojGoqxVkz2D0A1tvb8aTi/wVS0v/Emb7BQLW4SiHCtXoErqvq4NzDOEFhuIt1y
	2Sk72BQaJpIZ7Vg4BJmYMpgJYS4o0HM2IdqdcCL7Pt+P5/W+VLCA7hrxKVMWFyaR8ivU48HOJin
	JiIdRBDUI77vaMyw+sQtewLYDvUmoyfZtL97kYHqPSRP5EykQP+axtD7ljbcBuQ+dLnU1KeUgrV
	pdrSL40o1A3Tjy1Ajc7BUn0XTBS55svz4Boy2yv5DGaI3FGPFuTRUYfdUtdGL7/5SGnbrKdBGh8
	Yf7oRIYjqHlXcP8t6iZAJ1eUrwJflatIXEB4WA4T71/YciyU8cbBGtFjLfszMRMZcPj4RjgsxM4
	N7WCCRT/ykwHsZ3ZBCucsQ1tzNd7ecOo7SBKxaUeb0zP0rgHikXPXI11Kn8bQ81i9I9VpZHw58X
	x26e55WjLnDy6OLhHrRt/2Z91BeH47xCko3rFDOv0+BtmYn1algWj0NNESVHKBn9CHnPIAwKTGZ
	5jxnU1PHGoksn4SgivL5VMdDAKaRF0zxaqxIDb440SOliaWusDwPYjY3evuNXbS6p1RE5wYqWB2
	iYYu42vTO8PILvL7Oj7mHjrmUgf8aOkZG3qdA7swnUZRlPaqfLFmkks1oaRfZCGnHzNzhTGYGmF
	f1LEkfnRQ4CbqTS5fPWuVSJfj5nwE4FNeN4arXxC5mLMVBEp7QniVxCQS01Go5cAOPbbwbQHbIm
	SGFiGz8LNqn4j6MZW51pdThNL65OAmH3uoQ8Hm7KIqTrBo/mfhCOstCT01Cv68Ykj8mKJLkBgFT
	W1y0XkLUMLPXsHWsj1OURFAC+Q==
X-Received: by 2002:a05:7300:818d:b0:369:5583:bf4c with SMTP id 5a478bee46e88-38b278fca2fmr23354121eec.28.1798270086280;
        Fri, 25 Dec 2026 23:28:06 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d20786ef2sm20604021eec.7.2026.12.25.23.28.05
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 23:28:05 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 05/22] python3-devtools: Fetch from git and fix the ptests
Date: Fri, 25 Dec 2026 23:27:42 -0800
Message-ID: <20261226072759.648047-6-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261226072759.648047-1-khem.raj@oss.qualcomm.com>
References: <20261226072759.648047-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 26 Dec 2026 07:28:09 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135062
Content-Type: text/plain; charset="utf-8"

The PyPI archive has no tests, so the ptest package ran nothing. Fetch the
same release from git and add the modules the tests need.

devtools also imports the statistics module at run time; add it to
RDEPENDS.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../python/python3-devtools_0.13.0.bb            | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/meta-python/recipes-devtools/python/python3-devtools_0.13.0.bb b/meta-python/recipes-devtools/python/python3-devtools_0.13.0.bb
index cd43882fb0..845dc86580 100644
--- a/meta-python/recipes-devtools/python/python3-devtools_0.13.0.bb
+++ b/meta-python/recipes-devtools/python/python3-devtools_0.13.0.bb
@@ -1,18 +1,30 @@
 SUMMARY = "Python's missing debug print command, and more."
 DESCRIPTION = "Python's missing debug print command, and more."
 HOMEPAGE = "https://github.com/samuelcolvin/python-devtools"
+SECTION = "devel/python"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=3c69d58fa5f4ff0b4244368d39546751"
 
-SRC_URI[sha256sum] = "e3a848080404bd4e10dbf535fe016c6b593fccf24a8edac863048b8cbab3d92f"
+# the PyPI archive has no tests
+SRC_URI = "git://github.com/samuelcolvin/python-devtools;branch=main;protocol=https;tag=v${PV}"
+SRCREV = "bdf2bc019b27f10a2bcb3ccf12df6d60597c3b14"
 
-inherit pypi python_uv_build ptest-python-pytest
+UPSTREAM_CHECK_GITTAGREGEX = "^v(?P<pver>\d+(\.\d+)+)$"
+
+CVE_PRODUCT = "python:devtools"
+
+inherit python_uv_build ptest-python-pytest
 
 RDEPENDS:${PN}-ptest += "\
     python3-core \
     python3-executing \
     python3-numpy \
     python3-asttokens \
+    python3-pygments \
+    python3-pytest-mock \
+    python3-multidict \
 "
 
+RDEPENDS:${PN} += "python3-statistics"
+
 BBCLASSEXTEND = "native nativesdk"
