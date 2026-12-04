Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3746.1796409165751199584
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:32:45 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=xHSCSCnx;
 spf=pass (domain: gmail.com, ip: 74.125.82.175, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-387504e1934so1355105eec.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 10:32:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796409165; x=1797013965; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=btaopugK6Qi4UT2t0/yix580PGuETDDVF+OvKA/v2xI=;
        b=xHSCSCnxAphk+jR4VLRnjhrs0wXCpsye+7e5YbXOPWib6Z7xJkpIOh/8D2nKiEPLKF
         Qd/6zF31sKR0aLBBpT8ypeG4/gvPWKgjdaDw5lLdf57kOuPNuPC2Kwzc0w9EHOka2gj+
         amXUQPnyNbF5OHwLAoSvJh1I2qR+dJPaHS4lY0LzdP1UhFDXmKczeE9rmHwylChsTa3G
         /TeRoS8Xclj+026GqEhLtx/e8sdCU4YqGBOX4njWPJXIZ4dJdb+VpK53eWHenvSKX1WV
         Xzbbt+XZe7mv0KqXzuR2Zo8oaGfsyc1AnfSvCVbIZ+7ttwIErKJzkGiam08DfrSQ5rNW
         UQ4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409165; x=1797013965;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=btaopugK6Qi4UT2t0/yix580PGuETDDVF+OvKA/v2xI=;
        b=S+C8ghdhTxArq6L6zL9Vwf4qeBYgfd3ieCaXd3rB8ohpKVL4VY/jBjLrBIZbJvoujr
         o5EYMLbx1JLKjDkw3HniVOz2lJTFmtlIP+t77npFyODNXXxPmTvfOa4kDKgDFyZa/deJ
         8rUOrcKtk+NJj7BjhGdLXw0KhJGI+CpATYwNS95vWaxbj5bGPNQWuVini3vBApOkluTG
         cl6JXxNjQseE3m/+f8l/uOwxhWepANk1zlr9IgjEYMXaqBsy4tQCziokw0gGG2khhoVJ
         j4gf2z262ZMgqzypuwBot+YYX1yTlBujwAoFFrIArs7JMYAN7cIQudRVTn0BVVpceGG5
         q8rQ==
X-Gm-Message-State: AB4q+uF+F+VGPMy/6BTr4649hWpVJky8+hycOWwxg08PGxWCz5pDW791
	NlCx9m+ymKaT07cyxfe5jRt6LLciKD/1WXuF2rpQIfWNs+7zkOPuhNa64ZEGg0DI
X-Gm-Gg: AZFdTZd5gADMvVCYzZ9TTI43kt7LMVslbyGsUwPcxesZU9xlYHFuASz247qt3QUEepb
	74dwm00a4hOMI1ASKm82MHrEyItP/DibzBaFLtBjPhaMn2m6RtRs6QAcCa177flCBbYNMLjpF2W
	y+xs58Ea+L2qpWRmPGhcIp/XL0fBM17GaU1t0cVsQKOKRrJXHJhZyyboGoyeKaUuaNez+D5i8Rd
	p396xWIxkW879L3Oqrad9JzYcJ8dr24iGlqYi9MuInjPd3TBti75iq5VXqCBGC+6fvkV3wXS9sI
	qzM/47f11ij6SGYnJBFJGAksPpBdaRMkFJT9GvKBCiAuCRM3yjh6R2aZQnqhAgU6zSZEa7kmZiT
	72t3zUXyZuEuGSRy8qRffZDXvQGv7Wt9pCs7yxZ8T/clCOmuyYTY5DRrtn3GekThAhoto9Vx26V
	EGY3bn5iqMUgT8vMx0eOlj2GHJ8dAry/UO+re1ARbnYEea6+bxSbdxZcR4uKxD+xaMmVAf45tCa
	U/+aO3lmbUecNGsGnaQ/cXOg7LMvJY8VxmCA7PL6kdWEZUm2W2ylRfaoO7mWAnz1wgAd+cj6FNF
	joMacjFpnb3oDkq0Frkb9K/CUpR4QXmuSUt2hwGLhkpEDoSE0niYujwfwtkxC0Cr9kP+HrwDHKW
	PU9m2hr2P9ABCFVX2v48FgDf+OUgbmNngkBpuz1VMt8zhe+iyk1bJpxBmEvjmfahpKBh80Yy4JI
	SJlDI++6esmzsyHWfZ4ekolRTMLfv+yFBud9oYEw2c3Wmf6B4GFDO8//b5leolYE5jhszE7TINN
	CIHw44fL7L5+ZxQpaorGO925LcGKViTrMqF/tiaX4HPajMFZrh2K5ICUnr4IlX290DhZkYL9Ezh
	eU9V
X-Received: by 2002:a05:7301:251f:b0:387:13e7:d0bf with SMTP id 5a478bee46e88-3875212baa8mr2277275eec.12.1796409164926;
        Fri, 04 Dec 2026 10:32:44 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207a50fsm9535553eec.1.2026.12.04.10.32.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:32:43 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-networking][PATCH 4/5] llhttp: Upgrade 9.4.4 -> 9.5.0
Date: Fri,  4 Dec 2026 10:32:36 -0800
Message-ID: <20261204183238.546150-5-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204183238.546150-1-khem.raj@oss.qualcomm.com>
References: <20261204183238.546150-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 18:32:46 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134064
Content-Type: text/plain; charset="utf-8"

On x86-64 a second SSE4.2 build of the parser is compiled and chosen
at runtime. HTTP/0.9 request lines now require CR before LF, tabs
around Transfer-Encoding are allowed, and a "close" directive after
whitespace is kept. Adds HTTP_ALL_METHOD_COUNT and status 524;
llhttp_method_name() returns NULL for unknown methods. No soname
change.

Add UPSTREAM_CHECK_GITTAGREGEX for the release/v* tags that SRC_URI
uses.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../llhttp/{llhttp_9.4.4.bb => llhttp_9.5.0.bb}                | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)
 rename meta-networking/recipes-support/llhttp/{llhttp_9.4.4.bb => llhttp_9.5.0.bb} (87%)

diff --git a/meta-networking/recipes-support/llhttp/llhttp_9.4.4.bb b/meta-networking/recipes-support/llhttp/llhttp_9.5.0.bb
similarity index 87%
rename from meta-networking/recipes-support/llhttp/llhttp_9.4.4.bb
rename to meta-networking/recipes-support/llhttp/llhttp_9.5.0.bb
index b926601cdf..9eea674895 100644
--- a/meta-networking/recipes-support/llhttp/llhttp_9.4.4.bb
+++ b/meta-networking/recipes-support/llhttp/llhttp_9.5.0.bb
@@ -11,7 +11,8 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=9e4e583cb28b7e0c2ef8df4832706e96"
 # The release/v* tags carry the generated sources and live on the "release"
 # branch, which shares no history with "main".
 SRC_URI = "git://github.com/nodejs/llhttp.git;protocol=https;branch=release;tag=release/v${PV}"
-SRCREV = "816485216511b86459b2e6478190e14c38c14891"
+SRCREV = "ef74aca5c673d6f682214a63ec9f5d23aff977f4"
+UPSTREAM_CHECK_GITTAGREGEX = "^release/v(?P<pver>\d+(\.\d+)+)$"
 
 inherit cmake
 
