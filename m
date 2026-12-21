Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.53486.1797871185186558924
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 21 Dec 2026 08:39:45 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=b7n/Vtyc;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.44, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso13528295e9.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 08:39:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797871184; x=1798475984; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=pkXM2pnI75mHlaVnVQ9jqAFtn3h3gA7iQsDJpOEI2ps=;
        b=b7n/VtycYPO0k4kJgEv0kFImOk35gWtiAdpLRuRldqMmG2CgREpq8+u9Y8NMyr6Ks/
         GFtY645Z+hkvaNaHSdOSUxY79SPaYwWaQWOeStXI5QVhDxgNa7mMM7u37gR9ke4kN+6k
         uGWPnKEc28xq7N04Nc3keTmhtP7faUsqkg08Q=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797871184; x=1798475984;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=pkXM2pnI75mHlaVnVQ9jqAFtn3h3gA7iQsDJpOEI2ps=;
        b=oUcCF5ucJgmYeTX7+z5IZ0UzE4sB6t9xRp4nLqS7/JL7Trnpu0OPpcR51hE+LDfSOX
         8m5lU/RQBYAToecbsIxlJPolCfhELMYKvcSGBuaohNU5HeTImombLIKthLVa9eXMHNNO
         BTQNufYPtCeenCYfhAPZiGAA3854EO72zmKa/YDhtXhsNkvCGskpDwcACqQf7+jITpJs
         ium03rPiHCL52wHOQlT0DtCrUYNlJLI2+JsZblDnZlirrOG9RceJBwF8ziymKBZamyvx
         qx/kjcMMT8D6geQ8UNV2TNqB05ai1Ow+pMJTPssi8+GndugboZ7ey/1EuKaQpynyS1CD
         WRJA==
X-Gm-Message-State: AB4q+uH1wt4M/uL52Xv2QLos7F8E4jRM/1OZPoCLIo+Lb4uhpHrzg2LN
	1NnNGRXrWXJMHkoRWt/l0eQNLd+vk3cQ2oHnKhk05aWVqdsIqAFLwtHiBG0ADctbU1ZolidADZC
	yPlx1Su8=
X-Gm-Gg: AZFdTZdRNp8y9IEpyhwflE2MQGyRViRgvoK4WpmM8X8ky6MzEddJmGjdfYmOZ6jPsh/
	/3/ocgh4iNYWRMXbcMqc/gFeWDdUbLZwP66sU+iTubZc+IG1GPYcZ2nKYt+ZsnYJbaQ7Q7T/+Mb
	njOE/Mrm5ir1F72l/eBP4W53DNXiiQyrV1wzoYQyJ925SqnkSX44nyt0v3NZVDFRh7n2Vt8QUvL
	8Ct76zj/hVTjU2nioXu/XK7wLWY7xKLFzt3ToLnKOnW5TMLyKX+B1Z9vRI3VNKQu+NVvHcccKdZ
	oGvp3L36H7Z7LLsgYhKn24+4GVVap7Gj1N8OD7e3Bdx71s2oHgERgj+8clxLcZazrPL9u4cO4VA
	2WV1d/ql9i5yDdMaD4Z+grhide2BD7NqDZCvb9cn4+RrK/wnTOHmvowLaYOJ0kgrqHru7j1ozjU
	pUlJqVKxdM5M3v62Ir8R9836ZCYs+afUufVK34pbKu8lUjnnn0JGmGcdZ71QDjRAXnOyUCOB0Xb
	0fQZOM+RrQ0OG+UKXbJOxPVoGSmS+1X6aW+dvx7P3Q5IUNaySL7o6nMf1vv8aB3Mat0hKorNcEg
	bzjoDRP/WukvmZtn5vntEpW84TeLZPOx/G/y24cB78qwJE0BtJXVld5Rz6+BRF1GqQzrwpfVcWO
	R0Q==
X-Received: by 2002:a05:600c:6748:b0:4bc:39a6:e418 with SMTP id 5b1f17b1804b1-4bdb28b5f72mr120878495e9.28.1797871183540;
        Mon, 21 Dec 2026 08:39:43 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:5f8e:b058:c86:3e2f])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb95c42e5sm115636105e9.10.2026.12.21.08.39.42
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:39:43 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-openembedded] [PATCH 3/7] meta-multimedia: Use booleans for ALLOW_EMPTY and DEBIAN_NOAUTONAME
Date: Mon, 21 Dec 2026 16:39:35 +0000
Message-ID: <20261221163939.1258362-3-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261221163939.1258362-1-richard.purdie@linuxfoundation.org>
References: <20261221163939.1258362-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 16:39:52 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134792
Content-Type: text/plain; charset="utf-8"

Convert to use boolean type values.

Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 meta-multimedia/recipes-connectivity/rygel/rygel_46.1.bb        | 2 +-
 .../recipes-multimedia/libopenmpt/libopenmpt_0.8.10.bb          | 2 +-
 meta-multimedia/recipes-multimedia/pjproject/pjproject_2.18.bb  | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/meta-multimedia/recipes-connectivity/rygel/rygel_46.1.bb b/meta-multimedia/recipes-connectivity/rygel/rygel_46.1.bb
index 56bf7adae8..d4f1782f21 100644
--- a/meta-multimedia/recipes-connectivity/rygel/rygel_46.1.bb
+++ b/meta-multimedia/recipes-connectivity/rygel/rygel_46.1.bb
@@ -63,7 +63,7 @@ FILES:${PN} += "${libdir}/rygel-${LIBV}/engines ${systemd_user_unitdir} ${datadi
 FILES:${PN}-dbg += "${libdir}/rygel-${LIBV}/engines/.debug ${libdir}/rygel-${LIBV}/plugins/.debug"
 
 PACKAGES += "${PN}-meta"
-ALLOW_EMPTY:${PN}-meta = "1"
+ALLOW_EMPTY:${PN}-meta = True
 
 PACKAGES_DYNAMIC = "${PN}-plugin-*"
 
diff --git a/meta-multimedia/recipes-multimedia/libopenmpt/libopenmpt_0.8.10.bb b/meta-multimedia/recipes-multimedia/libopenmpt/libopenmpt_0.8.10.bb
index 32ef0e7556..416bdb217c 100644
--- a/meta-multimedia/recipes-multimedia/libopenmpt/libopenmpt_0.8.10.bb
+++ b/meta-multimedia/recipes-multimedia/libopenmpt/libopenmpt_0.8.10.bb
@@ -73,7 +73,7 @@ FILES:${PN}-openmpt123-doc = "${mandir}/man1/openmpt123*"
 # Since version 0.3, libopenmpt uses SemVer 2.0.0 versioning.
 # The SemVer versioning scheme is incompatible with Debian/Ubuntu
 # package version names.
-DEBIAN_NOAUTONAME:${PN} = "1"
+DEBIAN_NOAUTONAME:${PN} = True
 
 RDEPENDS:${PN}:libc-glibc = " \
     glibc-gconv \
diff --git a/meta-multimedia/recipes-multimedia/pjproject/pjproject_2.18.bb b/meta-multimedia/recipes-multimedia/pjproject/pjproject_2.18.bb
index 9bf4b4f2db..b3b0ffe628 100644
--- a/meta-multimedia/recipes-multimedia/pjproject/pjproject_2.18.bb
+++ b/meta-multimedia/recipes-multimedia/pjproject/pjproject_2.18.bb
@@ -118,6 +118,6 @@ RDEPENDS:python3-pjsua2 = "python3-core"
 # Static libs only: everything lands in ${PN}-dev (headers, libpjproject.pc)
 # and ${PN}-staticdev (the .a files) by bitbake's own default FILES
 # patterns - ${PN} itself ships nothing.
-ALLOW_EMPTY:${PN} = "1"
+ALLOW_EMPTY:${PN} = True
 
 CVE_STATUS[CVE-2026-26967] = "fixed-version: fixed in v2.17"
