Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.9292.1796284352154827687
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 02 Dec 2026 23:52:32 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=ax39Ys3a;
 spf=pass (domain: gmail.com, ip: 209.85.210.182, mailfrom: raj.khem@gmail.com)
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-89d6bd67045so378082b3a.0
        for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 23:52:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796284348; x=1796889148; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=daWvecIE+J66hoyHwlOHzg3k3eJBDIP+kxesaT9+Zeo=;
        b=ax39Ys3acW5icqGCsPToYGbR3AOtQ3mcGRFvN79HOXIgC0TF/xL9mvWkCic3o7ZpGh
         Go43FqnFsw0xtSl5RSSF9Xaka6xSB1zJ+Eb6QNvJaeXFHTIFSShP6t5tAkwHifXzoT5H
         Hg6keQZRWaaT2pfcExVZA79PGWHFLowwN7RfjS1I+XtajOE0Lp9xg/xf2BSTzMKLdqBz
         7lppxu20BsxEEy35uxi7hqd8TwqL4FuooaYZuB6EQGr/0gH8GrgHCITP23VaOU5yr3Ew
         543k+mV3yGdUPi5dlXsvs+wKA5lYr4p4KG+tYMTNPF88vFmnv4d11jPfCtheu2Ey76KH
         y16w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796284348; x=1796889148;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=daWvecIE+J66hoyHwlOHzg3k3eJBDIP+kxesaT9+Zeo=;
        b=Bd7x+Nvl+aMecfPOOsqqdvK58JTxEEq0FgvTdci13VgVIsBGh32w7tl5Lov98KIetY
         ly+qn+hEq0H9cwl1Wh8MK3WhSXuo+0mKTVUNaEqdLF0oPQJaz4w9zdr7hISBX8WJwXii
         YUfLQ7blVzoCLeL71s1ci5qAORV5r6QjkyTry7o4JTHBSU9YohHR914ptMnFsgevBlOE
         ZDC/He3GgPNlL2KxQ7WvvN7O45LCvOTp2QpEWsaddDiqDSVfckKZ1T8dXc6bNk+XMeJQ
         f8sLXXBcLMPu6s2uj1b3S7pFdVJ19pndFMlH5k8Dj817r3hVQ+xN/6uByzXBghrCmhUK
         P0kQ==
X-Gm-Message-State: APuU4Z95ZZg3HRoaBLpb5t8NOx6ZyjzVbMHilKTv3vWqePpoJUoFmg/Y
	sZG5lYQcnpO5KoYdeAGmQK8+09PyPdmMNiRL9OAJ6tlDwCIS99/YnfWdgYItV9Mf
X-Gm-Gg: AZFdTZcomYhyMLW+XcTy1Vu2hf5A7R/4bmhQhtP+2uO7BGSXfeE5ALVNk9LoQNUl5W+
	Mcs+BB0EA+zbgS1/44Iowoj3eVo9P2Smy5Sl+RMh+qxCA80Yr0Dc+PxFVoC2Bkq2cysXdjzwYR4
	DZIBoqHRDxe80LU1kojj/NBXn/gVS3l4YisV6QwNg+rnhpPPX/wuIccPEUT4g7Gck+rRU2zh8oi
	Wc2rXoVjwfXmHoAza5gW7oNgWIgqGXywreRJaRsMzOIXrYVlTbIRg7+FeUyq2yX+4guyEtSZMai
	jn1qNq8SDpmRWzB15FFZQQOs6ihvjW5daSKol1TOcqBsc8b7j+PbtW4mxhHcxYKgcTiCCnf8n/j
	b7KftSQ1c0fB7HYX0jc5FQHvvVeAXws6hjUphevPO0xdKDLSFZeLTsYUwCHonpMApgOKrlGP40Q
	/wKMXTwmmCsM5ikRZUnAZKkgVQcwXst66lF0nSjE7HMCyBh+FmWpyouzMWAS7hwLjeC3Ze/hCWb
	M8SX9UKIYlIImupre6nkC0PyPIvxB5q8//xqGILqfTRMoRXDs2RzQuACBU2xoNGOHpYxvFuqF7O
	1vQaVHCrm3Zv93wiRL2t/WY7Ek+GBPVkRdZ17p1Afz+vF7JhTDPsE1i0tFb8lRV2SdBH3TjMzJe
	08+oVOPxHqcZbRZFzBpHR2FuQ5AR/BoptgMSMmROdBmugbEk/tr2m7CLZWSVkHqeoP5R2w/ld+d
	o6+TK2Rhz5gpi17l7be0di8Mea+ZBRcW3qRJ7xnM8icVYGbsWaHHOg1Kv1Ac87o6XdyOvrtkFpB
	+iz7smwZ27I/x39Z2P75pEIO2t3NSfn4zvM+loAwSnLoDogCTrAcwuo6snj5TZeQsNN4k3rurHd
	BkRZ
X-Received: by 2002:a05:6a00:98b:b0:89e:db6c:f199 with SMTP id d2e1a72fcca58-8dccb2fbf1fmr978711b3a.14.1796284347604;
        Wed, 02 Dec 2026 23:52:27 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87285b60csm23360889b3a.9.2026.12.02.23.52.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 23:52:27 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-multimedia][PATCH] libupnp: Upgrade 22.2.6 -> 22.3.0
Date: Wed,  2 Dec 2026 23:52:25 -0800
Message-ID: <20261203075225.3404616-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 07:52:38 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133887
Content-Type: text/plain; charset="utf-8"

Security release, includes the 22.2.7 fixes:
- GHSA-qp25-6m74-phgm (22.2.7): ixmlDocument_getElementById() and
  ixmlDocument_importNode() are now iterative; a deeply nested document
  from a UPnP peer could overflow the stack.
- GHSA-8qhc-v27r-66fp: Check the XML alias under the lock that takes
  its reference, fixing a NULL dereference crash when a root device is
  (un)registered while a request is served.
- GHSA-rrvq-43fw-cpw7: Keep virtual directory requests within the HTTP
  limits. POST bodies to a virtual directory are now limited by
  UpnpSetMaxContentLength() (64000 bytes by default, 413 otherwise),
  stalled POSTs time out after 30 s, and missing optional callbacks
  give 404/405 or ignore the Range header instead of crashing.
  Note: applications accepting larger uploads must raise the limit.
- GHSA-74cf-x2mr-g9vm: Fix a leak of the state variable value in
  UpnpGetServiceVarStatusAsync().
- ixml_membuf grows geometrically, so printing large documents is no
  longer quadratic.

Add UPSTREAM_CHECK_GITTAGREGEX to match only the release-X.Y.Z tags.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../libupnp/{libupnp_22.2.6.bb => libupnp_22.3.0.bb}          | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)
 rename meta-multimedia/recipes-connectivity/libupnp/{libupnp_22.2.6.bb => libupnp_22.3.0.bb} (96%)

diff --git a/meta-multimedia/recipes-connectivity/libupnp/libupnp_22.2.6.bb b/meta-multimedia/recipes-connectivity/libupnp/libupnp_22.3.0.bb
similarity index 96%
rename from meta-multimedia/recipes-connectivity/libupnp/libupnp_22.2.6.bb
rename to meta-multimedia/recipes-connectivity/libupnp/libupnp_22.3.0.bb
index afe765fe16..b3cd49decb 100644
--- a/meta-multimedia/recipes-connectivity/libupnp/libupnp_22.2.6.bb
+++ b/meta-multimedia/recipes-connectivity/libupnp/libupnp_22.3.0.bb
@@ -8,11 +8,13 @@ HOMEPAGE = "http://pupnp.sourceforge.net/"
 LICENSE = "BSD-3-Clause"
 LIC_FILES_CHKSUM = "file://COPYING;md5=394a0f17b97f33426275571e15920434"
 
-SRCREV = "661db97c1a485c0dc2ab464b23ba5156cd9d40c0"
+SRCREV = "26e42158c6998ba11b382325a3eeb884e7b59ba8"
 SRC_URI = "git://github.com/pupnp/pupnp.git;protocol=https;branch=main;tag=release-${PV} \
            file://run-ptest \
           "
 
+UPSTREAM_CHECK_GITTAGREGEX = "release-(?P<pver>\d+(\.\d+)+)"
+
 inherit cmake pkgconfig ptest python3native
 
 EXTRA_OECMAKE = "\
