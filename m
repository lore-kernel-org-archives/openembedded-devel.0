Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.25836.1798440297586139893
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 27 Dec 2026 22:44:57 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=dvXIOiyE;
 spf=pass (domain: gmail.com, ip: 74.125.82.180, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38d1f92f073so2266055eec.1
        for <openembedded-devel@lists.openembedded.org>; Sun, 27 Dec 2026 22:44:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798440297; x=1799045097; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4uoq/x9Y1HaDwo/CmyAez7IvD4tEDYaiJLC5ny7RTUM=;
        b=dvXIOiyEgX5R2AjDuTwCdY/sIqhhzHm212oMozR+xFsAfBsJN2vHU8JLpXJ41xs5f4
         qahICfJZwDVOvegahRTO1ewyi8U0ZPpIthmuRY2u/0MZTM9Q2p0mzGVMY35aaOno3O2F
         WYeXQg7ddPQGkz4w+eO+GpWd4qFZw9DCJanygv2L8SjRJhp9GgVqt6WlWpnFz3phFlig
         6XSvytWCACn/+X83WsL8TjcZL192qW7OTjOyLHUQW2JKEdOlbxQniPe2WI97SqbQzWwx
         nw4Mv9/N57mMAY/YR0+TApQG9WlbFQtKhrRaApzAYplpHF7KjGSKYD1FBfGlU7gZoNKd
         nNYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798440297; x=1799045097;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=4uoq/x9Y1HaDwo/CmyAez7IvD4tEDYaiJLC5ny7RTUM=;
        b=q4+ZRVTafFHk5jeue+YmO8/mP1magrHXR/yL5SjMvsplbtnp401FMNULVcDMwYYdIy
         FB8RsUQTTivlhHWEuwM0xMscvry2D7AE4pSB7syBtFQHfk4JLX1dDMDkCgVxUM3FWsZc
         LFuljDJ6uZHHe7daRMi+IWUklmTEMczMXtoPAzP8ychq3qOy4uX8JYsjhEGw7DjJhEp3
         I/xh2uLZi/cpCTtQxJ3Nl8yIFO98tD3BQTkLseWT3oLumuWKsmtJ37ID7dXTvLZVrooT
         HhzWjs6CHG6RgL5Tu0S5pTEO2WKpBe+tD5SbRtIe3zVYBt2d1PYk/0sqv6ginN3kzeL/
         mMfQ==
X-Gm-Message-State: AB4q+uFzrjS9Q1t9ZQOCC3w1z0UnHjqXkRKvRQvFfnC/AvnWq/8YnMNq
	wLIZ3sDH+mgYn3adj42BoZ0Ut+24B4sdyivTmswQf6IqWAYjkd84zLMkC3f5u1LP16o=
X-Gm-Gg: AZFdTZdjlj9xLs1dJWuPhevrTAmKrtXpBQ0GaEvmkhsJaFlqExpVv0rvifQF8Z4cfW/
	oEuezk2CdYPKHwwuRCDtjAbBQ7iXYu6H/yVTV0cVTlp2o9NHyTg5Q4mChKOtMiMsRkMraDLkp8X
	uOccaZceIrW+KoCGuWCwTZyV+aHdwVolq4uyoyqsTx98FgMsto3MX6W3l8a0aNJPPPmzDhH/COr
	M6a/aF2+sya7JQVo62QpQvZCe+L9SZleyweIlhJ+/Z4VyNOOkatDGWR+nWc2hwnlr19etfZ+Lsm
	nJIcUMQ5ehAmy2JE8J3a1JZle3JG8ogheQdLh7CU1qc2fipW3Y0QThiDinGHYFXMDOk5u5ELVJv
	Sf6lI/KNRUeJiwIZkEqpFrt7CB4SqzLiVQlUvS6hkFdh4nb7RdSesFAk0Vq9SD1erHQZwWeh4Xs
	TUT0brYxVUfSBWqBKtqNUWZUsXlIZegd3i+ReEhYpyXvnyGFzgadgFAQ6lhP2rD4R+mtXsru4nH
	sHOX832tvF/dL7emtwjy6I+W+gCb/7QKn90AuSjDSK/mEkXwTJYdHGTmGs6hr1kIJEwoNNOx8Za
	GKr6LVZ9JDp9aAU7FeXTuFrdlqxDWN8WwTCl+JZICohJSyZmazfjvnkz/ELhakKf5v6bKtt5Ekb
	kDdrrsXaO1yBgypIG7yI+yxMTRi8Edg1+6ZKDJ5U/6gtQWxO0L7h3WT6ucsjT0u4CTfah+zEfHS
	jjzYy3b10DwGBMOw2DQ+rpepCi2oSVtYPSeLPoZ2GMJ+EgQj4DwWulaQTEzIcSVybwOvYDH53qM
	DGKDSuAkPvlAItSJ8wkpMXHVj9sF9MvNUtdpdsa3XlB07Y/5G+wMcCZ/62QYyW+z9L4tZbvsQMb
	m0nW3/q7vldbY50jW09/HldfqQ==
X-Received: by 2002:a05:7300:115f:20b0:36c:a3ae:936e with SMTP id 5a478bee46e88-38ad4a4aeedmr21054772eec.5.1798440296967;
        Sun, 27 Dec 2026 22:44:56 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm41934468eec.11.2026.12.27.22.44.56
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 22:44:56 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 07/19] lapack: fix the ptest with busybox sed
Date: Sun, 27 Dec 2026 22:44:36 -0800
Message-ID: <20261228064448.1120267-8-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228064448.1120267-1-khem.raj@oss.qualcomm.com>
References: <20261228064448.1120267-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 28 Dec 2026 06:45:01 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135098
Content-Type: text/plain; charset="utf-8"

run-ptest used 'sed -u', which busybox does not have. sed failed, no
test ran, and the ptest still counted as passed.

Without -u, busybox sed holds its output back, and ptest-runner stops a
test that prints nothing for 450 seconds. Do the replacement in the awk
script instead, which prints every result at once.

Add the ptest to the slow list.

AI-Generated: Claude Code, Opus 5.6
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-oe/conf/include/ptest-packagelists-meta-oe.inc | 1 +
 meta-oe/recipes-devtools/lapack/lapack/run-ptest    | 2 +-
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/meta-oe/conf/include/ptest-packagelists-meta-oe.inc b/meta-oe/conf/include/ptest-packagelists-meta-oe.inc
index b68a814092..6e17d5e080 100644
--- a/meta-oe/conf/include/ptest-packagelists-meta-oe.inc
+++ b/meta-oe/conf/include/ptest-packagelists-meta-oe.inc
@@ -93,6 +93,7 @@ PTESTS_SLOW_META_OE = "\
     ${@bb.utils.contains('DISTRO_FEATURES', 'x11', 'freerdp', '', d)} \
     fftw \
     jsoncpp \
+    lapack \
     libusb-compat \
     mariadb \
     pg-hint-plan \
diff --git a/meta-oe/recipes-devtools/lapack/lapack/run-ptest b/meta-oe/recipes-devtools/lapack/lapack/run-ptest
index 8bd5fd1efb..26f0ea476a 100755
--- a/meta-oe/recipes-devtools/lapack/lapack/run-ptest
+++ b/meta-oe/recipes-devtools/lapack/lapack/run-ptest
@@ -1,3 +1,3 @@
 #!/bin/sh
 
-ctest --force-new-ctest-process | sed -u 's/\*\*\*/   /g' | awk '/Test +#/{gsub(/Passed/,"PASS"); gsub(/Failed/,"FAIL"); gsub(/Skipped/,"SKIP"); print $6": "$4; fflush();}'
+ctest --force-new-ctest-process | awk '{gsub(/\*\*\*/,"   ")} /Test +#/{gsub(/Passed/,"PASS"); gsub(/Failed/,"FAIL"); gsub(/Skipped/,"SKIP"); print $6": "$4; fflush();}'
