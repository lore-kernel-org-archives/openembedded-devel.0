Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.30601.1796191579943807442
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 01 Dec 2026 22:06:19 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=l2M+Y7Bd;
 spf=pass (domain: gmail.com, ip: 74.125.82.182, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-386cf1041cdso13317917eec.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 22:06:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796191579; x=1796796379; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=acnXcrJoE59zsa+L+3I8awPxRAPptbQjB+gEhTpf5ZE=;
        b=l2M+Y7BdmTueRE+VmrzAix8oagxclEPOYqREllBXPlpyf3Sg9krXOO5hE1hNd0+l0T
         6cSlXKihpqht/yN6P//1Y3hpy8PyHlx7HORjeu84UUjwR2H7ueZE3c6N7CbgijtIaNSF
         xs57+LxZO83T40pqozjUE2OyB3DUt2nZVCaIf60lDnvG7ASdG0FZMHqFvyI9R5OR8lYA
         dvP6MMq6NmwZ8r03Ur8xZv63WmojzKEJxhN3hGF1qKtnqzr4DQfp39ovJuOzvwT37MDj
         IYNylGfUH8MSBvIE9aqKVCyzmnBvQCbBxlXjNBksRq3fkAnn0p+I9f3pN2ghSZaBCm4j
         KYXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796191579; x=1796796379;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=acnXcrJoE59zsa+L+3I8awPxRAPptbQjB+gEhTpf5ZE=;
        b=0fD7UMC9k7Ge0neMw8Ks6y4Fdnwix6y+URsiTvWKKLRacfpIlU7WP0t7tM63pl5tcf
         ekABvtMHQEj1whkTxu+IiJSVpry0sg54EBS+ylm4Ix+zPT4Q++TE3bhj9UOkbEq3Zjex
         VE7l1q+AXoGk38kSjJXNB446wAzOVryyxwhdO5nHOzXwGBgPAd/wFj8+BIzAch0ieoNu
         TZlFg3UbKwSnpK6SM8VJubzfQKYaSuqyjnhqrfBVVugiw9StoFHjPClepksK7PHoS5nG
         vQh8jzvUrXEYO/93tlCHIeh+kNzbL39xFT5tWLP7Vj+UFshXe/fW0WLQ0b+HkYbUABvp
         N49Q==
X-Gm-Message-State: APuU4Z8sl6Zdat7OFLe90oQ0PUp0+Rc+hi/1BEH0sCe6YxoTr015UBbK
	che+ih9kX057WpRG3vgnywnZoiCiEDaaNLlfFw4csvecLpMm6NqJQriJm+bRODjQ
X-Gm-Gg: AZFdTZd/o3yJEw2E+WrnLd6O01hgNGkGOCH0jogUKVon1TfFT2FzX5/CGqtoSJ/Gpp5
	Sxf6NOowcP/ExZOe4ugn66VnUz6KpkJYwbzWLqeI6VWNAbuhtyGjWXIK7hTJ0aWKNXNgCz8dTkC
	Kq1E27cQB18lM6fPW4JaiWcsVPtAmisSs4N25vSaK8nV60om3Ie1XQeVKmnC9caGV2toTX1qEjG
	ECx7l+BgJ8nPv1LB/OjSnp/rnlWw1o2g5wzVvncU4tcqn5MOwotO8jAFwnwpaNiWGkojpzB7Wst
	pQcMC6oRSwc+LfyOizt73DXrXv9qPeP0oLOd8pVelthmhs700z9o3mJeEqe9rB2VFAf+ZvJ4uXb
	sKXrz5nMtqrBkwXjUAVkGXvR0oi2k7ltMS8+FiJ2bh+z5rVbbibolQCz3ri/eovosCOL8SyKWs2
	lTNLHCa5fxPZnKQt14go3hzvfU7oRDuhh1GQYdEXbDwt3RTsuBfJiQpuHcnRg/HWDHpdADich8t
	M7XqwBl3Q6wUItzj0ilSag4v/T1StsjWNOoZpV7UhBlNySr6hQSNVV7te/0kA/wMocWJrJyP5Zh
	aPO0iZqbwPTFr0wHHysFIDd5vRTpUtyVqydvq+mBcNN7sJ5/FJUyxAv10aNkXczGmQ9ReN8vlif
	sj9d3HAWO2FP3E7afXIybh1vRQVJdoRUl1O8WzdyYNDumTG2/EsRLjZvQc+hBc5JlR4Zeoj4A3f
	mCVtJqD41gxXaD0DxpAfBCNKLtMTMPen1HtTl6ZDY38lXTe1w9lwNDkS8Lq5vz886mWThe4lD47
	va1mTKBnH551MemstI9JIbaVkWlQmJ2foTz1HBFEnTWe0vX4XjG+HCSksjsflMTTUa+vp+rcA0N
	x9P7oR+Lx0NOTqhfOhRJL14vMA==
X-Received: by 2002:a05:701a:cc83:10b0:1b5:94b9:2c90 with SMTP id a92af1059eb24-1b594b92dffmr16258230c88.27.1796191579154;
        Tue, 01 Dec 2026 22:06:19 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55681301asm90498541c88.8.2026.12.01.22.06.18
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:06:18 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 06/12] tclap: Build from the 1.4.0 release tarball
Date: Tue,  1 Dec 2026 22:06:06 -0800
Message-ID: <20261202060612.3378528-7-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202060612.3378528-1-khem.raj@oss.qualcomm.com>
References: <20261202060612.3378528-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 06:06:29 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133816
Content-Type: text/plain; charset="utf-8"

tclap 1.4.0 (and 1.6.0) are published only as SourceForge release
tarballs; the git repository has no tags for them, only 1.4.0-rc1/rc2.
The recipe built a snapshot of the 1.4 branch and its upstream check
could never see a release, so it was declared UPSTREAM_VERSION_UNKNOWN.

Fetch the release tarball and check the SourceForge file listing
instead. The check now sees 1.6.0 as the next version.

License-Update: copyright year range extended to 2017-2026

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...ibjson-perl_4.05000.bb => libjson-perl_4.11.bb} |  0
 meta-oe/recipes-devtools/tclap/tclap_1.4.0.bb      | 14 +++++++-------
 2 files changed, 7 insertions(+), 7 deletions(-)
 rename meta-oe/recipes-devtools/perl/{libjson-perl_4.05000.bb => libjson-perl_4.11.bb} (100%)

diff --git a/meta-oe/recipes-devtools/perl/libjson-perl_4.05000.bb b/meta-oe/recipes-devtools/perl/libjson-perl_4.11.bb
similarity index 100%
rename from meta-oe/recipes-devtools/perl/libjson-perl_4.05000.bb
rename to meta-oe/recipes-devtools/perl/libjson-perl_4.11.bb
diff --git a/meta-oe/recipes-devtools/tclap/tclap_1.4.0.bb b/meta-oe/recipes-devtools/tclap/tclap_1.4.0.bb
index 2b9f10514e..1031220c45 100644
--- a/meta-oe/recipes-devtools/tclap/tclap_1.4.0.bb
+++ b/meta-oe/recipes-devtools/tclap/tclap_1.4.0.bb
@@ -8,14 +8,14 @@ objects, such as IntArg, FloatArg, and StringArg. While the library is not stric
 compliant with the GNU or POSIX standards, it is close. \
 "
 LICENSE = "MIT"
-LIC_FILES_CHKSUM = "file://COPYING;md5=5c64b2e8cc50917b2744a90950faa7cd"
+LIC_FILES_CHKSUM = "file://COPYING;md5=79e4a7d0162e3a5de4c399b35829ca01"
 
-SRCREV = "81b3d2a0c47895c22e9bb8c577f5ab521f76e5d2"
-# The 1.4 line has only -rc tags so far (1.4.0-rc1/rc2), which the checker skips;
-# older stable tags are "vX.Y.Z". Marked unknown until 1.4.0 final is tagged.
-UPSTREAM_CHECK_GITTAGREGEX = "v(?P<pver>\d+(\.\d+)+)"
-UPSTREAM_VERSION_UNKNOWN = "1"
-SRC_URI = "git://git.code.sf.net/p/tclap/code;branch=1.4"
+SRC_URI = "${SOURCEFORGE_MIRROR}/tclap/v${PV}/tclap-${PV}.tar.gz"
+SRC_URI[sha256sum] = "413014a7e68740d9aa972a058532e3e9959b4af7509d6ae7b11a8c1828378567"
+
+# Releases are published as tarballs only; the git repository has no tags for them
+UPSTREAM_CHECK_URI = "https://sourceforge.net/projects/tclap/files/"
+UPSTREAM_CHECK_REGEX = "/files/v(?P<pver>\d+(\.\d+)+)/"
 
 inherit cmake
 
