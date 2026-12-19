Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10291.1797657121231402338
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 18 Dec 2026 21:12:01 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=bwqFE3Q/;
 spf=pass (domain: gmail.com, ip: 74.125.82.177, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-33fb4680717so4492835eec.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 18 Dec 2026 21:12:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797657121; x=1798261921; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i0cXx9V93InHfiw44y0xaoqDjrbwInOnYlS4LFrkCOA=;
        b=bwqFE3Q/LS729ZjzNeL1bzY792MYlPWLXz9WawPPAX29FVO+F90C5LDQ0G47b5H1Qh
         /QHuNTrYWAG+bOEr/bZ+0hfp98/UGstj2bAN5XbJGAG+IRooj1izl5O9WnWZWbtjWMyB
         MfzRJi4zdg4wvdJSPYCMixxxfev6m8XHTBv/la8B3bF3UV9PNSmas5eHY2yk/hStETaA
         PeWS7DvhVxARxQQmFLngfbcibkVYL10UfuX0kuEzV3/iT74az9mK0qFlLqqDNYCykqlw
         QorbFdTbpDUpkZbO66flm0gr0uCEoIfgE5POkhyhZ+C5FMm01N03O15Bhre7Mp0gITo8
         WC/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797657121; x=1798261921;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i0cXx9V93InHfiw44y0xaoqDjrbwInOnYlS4LFrkCOA=;
        b=A8sYMMF2zPa1QRcjiA51pRUE0vPZdwGOs1hYtJkFIRGKX3S0oGtxRoDwHAUZk0ZyPt
         OMhRE9UqguImvB+j2PmjifD+/eeF/xeWiePNXHK5sscngl1vBVT+4TtzZmm6BbG443oy
         X9mMOzNNNXVA5BX8/lMmfXxfQ76oa0g4RcN3g8f2LJ9KKsowdc1lB7f66drxjf0AswWr
         655TA9RFDsL9udkDFL1FwXMl1ldGmu/+n5tmetyFObMH5OASBrn30wiKFZkAlfeXEgRE
         ktYRImGcMy+AOefwbARMhmx8GJQfpcboVVS31AfV8h98uxmMeD0BxCVNBvpdmPkDlAj4
         gT7A==
X-Gm-Message-State: AB4q+uGqeOknYq62QWybz3tmARPs5Q9I9z0V2eztHQEdlFGezn2Z9Snq
	mcJqKnAMUDHfiLA/4pGlZy2xlPwlQNqSoipZyyTSAkpiLuB0gQGNMunFQdryCD9+NnA=
X-Gm-Gg: AZFdTZev47w8I8wwtZBJDVHaaSWgjJnirygJztWqo7+YjqDkzjZMmXj8UA1s6mnEWQr
	Rp5BYuBJZOSl4yOcNipVOIsy1i4LXrETRI+fG/G2saCG296wZr0cS/bTyQzb3NOwmljzARnBzwg
	XhakYIybNmQYplEmh18uq6zcuP7lj8VFmO38NerRZ7LwG95v7gb4FsSvh7YaZoTK/PWPXP2jRH4
	/pAOCr8giwgVHKSf9wRNW+H1K3f1Q3PDo3TxlyFztlx5cpVNi8QaxDEkwIRG/Yj7Mf7+XrgflnT
	IYrVbAnyCVSBgy5Ie/AcVHT9Hqlkp6kE3OatiIHN3ekQX+T1rNAtRLenm64JqVJGQL+KsUcyNKJ
	Ljw9yIZQCzA4yp/fz9i5jc0UOKxOMIiCKZ7QChpB2cjo00hi0MgvrNeCIKLQj/zAAfog4k9m9rb
	qr/ErrSzS67xiOdQBmkxg77E1RSrmaIs2l+naV04jVS5GYCSqXz9HKqnyLKfr88UMw4zeJX0iKi
	O0XWWcICa5Xqj63nCoxnOWAY4UwsAzL63iWoPY2qoERRLrkD7eu8q8cOw67mC68hZ1X4nyS0wWA
	ge58whFq5vs3QbyYKM1bF/7pA2CaixPwxtMcA54we99LPA1Z4aIZ3Nca7pxoFpieSjxEtv39c9l
	7PqEA8dO/+6HtJLnh67lsbSKzaRP+DJhWrFW/jEZT7J6pYVuLhmylHeCsWMdiVn2xp0Mjube7ch
	N2Zyqfv6UGh5697ioP6V7RlGXVLwZByJ9u7c/zU8BAs9Sg0W4fFxDsnYOKOK5oliLiQJWmwHEtr
	Kwy/kPUsGMmxRQ+8ms+mDtYcYDm0ucBlcfKhd5I1ZKaJRZ8FQzYzHHrp/aTgwJ9OvAD0yKcFfq9
	s4VQNLjyxO3pGbq12sWaZMnosog=
X-Received: by 2002:a05:7300:7245:b0:387:48ee:d9e with SMTP id 5a478bee46e88-38a9a33e697mr1155254eec.6.1797657120588;
        Fri, 18 Dec 2026 21:12:00 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36374fsm2282861eec.16.2026.12.18.21.11.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:11:59 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 14/32] python3-typer: Upgrade 0.29.3 -> 0.29.4
Date: Fri, 18 Dec 2026 21:11:26 -0800
Message-ID: <20261219051144.75146-15-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219051144.75146-1-khem.raj@oss.qualcomm.com>
References: <20261219051144.75146-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 05:12:03 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134681
Content-Type: text/plain; charset="utf-8"

Docs (upgrade guide in the Typer skill) and internal typing changes
only.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../python/{python3-typer_0.29.3.bb => python3-typer_0.29.4.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-typer_0.29.3.bb => python3-typer_0.29.4.bb} (94%)

diff --git a/meta-python/recipes-devtools/python/python3-typer_0.29.3.bb b/meta-python/recipes-devtools/python/python3-typer_0.29.4.bb
similarity index 94%
rename from meta-python/recipes-devtools/python/python3-typer_0.29.3.bb
rename to meta-python/recipes-devtools/python/python3-typer_0.29.4.bb
index 243ae9a270..e454e673f6 100644
--- a/meta-python/recipes-devtools/python/python3-typer_0.29.3.bb
+++ b/meta-python/recipes-devtools/python/python3-typer_0.29.4.bb
@@ -7,7 +7,7 @@ HOMEPAGE = "https://github.com/fastapi/typer"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=173d405eb704b1499218013178722617"
 
-SRC_URI[sha256sum] = "8189a53bb9684dc551e0b61e71904b323214884f2eb14bfe71aa859ae980d10a"
+SRC_URI[sha256sum] = "e28fb5e6b0c64359149bd670a79d3b3bd201136613ea94c85ef84c6c86e17ce6"
 
 inherit pypi python_pdm ptest
 
