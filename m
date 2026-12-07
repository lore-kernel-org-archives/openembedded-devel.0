Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.12783.1796634896486526595
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 07 Dec 2026 01:14:56 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=caI0P6RV;
 spf=pass (domain: gmail.com, ip: 74.125.82.170, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-386d1859e1cso3011245eec.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 07 Dec 2026 01:14:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796634896; x=1797239696; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j/8yyKhhnORh9xB/rCOLY2BH7Q/Yisg8hJ0PFoA9X9Y=;
        b=caI0P6RViZbm7OHKf4oGpyPMlVEpjhIfBoQuEApzp0QtYQ+DfbSlONEhF64MzLir3S
         9WQGxGM7TpyqbZawJsSPLwxoVJa0DyqpNxKa8CxmZGbVYlIeNgaDqTaDtQe8DXuczfdQ
         fPiq3c+cqbG4VJQGEUCFycOP6uEj8PQ4CBZyK3X8ay7LrHQ/LRLE8mCAwlI10fvzrWPm
         DwBKYGJoE9f5BwDawZmZBhENSDso5mMD5NQIffDTBCfyoVhBrQt9DErmpQK37unUBE6c
         u3/s/1gs+0B6qXBsmFmKvlXbQpCV7G0UQNhwvyVe0tCw6YIJtjNAytx1ADaQL1ph0HAy
         hVRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796634896; x=1797239696;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=j/8yyKhhnORh9xB/rCOLY2BH7Q/Yisg8hJ0PFoA9X9Y=;
        b=ialHayFRsEutdSmju66cnBaEDSuwqzekFHz52bY2IKxUL1g0qibr+iWKgixcC1Fs0t
         U1Qe6gaxnhNiJtb+yk7dCRkS58FQq1YG9MQBBku+AqYg7Z8lDwbtCzijeCnwz3DVA/eV
         I+VuZE93NxWdMkdlL6vQVKLblNFLoiKKHHozBD03COU3ufOogl2/PWOV0AaDu9x08R0e
         5+sIXVw4pAfT0kMPhLln/l9Lee/Jzc8QBlvABEGgLA8JZd5aSQVwxjnyRRk2c3Vpjtu/
         ByqzMbT6hBmCgvrDBzzck5alUOlFC20KSzkMTFbBCXSGB8LFweH6mSxW24O0PcsrSxRJ
         Siiw==
X-Gm-Message-State: AB4q+uELkFWxzn3zSbSFe1pWRLS2MNMdDrz9BkVMUX4ZYL3JNSzeTiEh
	QEvpnMnUK23acWICEgP+uQWahbGxKfQM8ZWH7ArpAgtBhqWqq2qyg3WopkXcCVPpvwQ=
X-Gm-Gg: AZFdTZepbrav9VhEh9w3/UEF+gGrA+xyF3mIUllnKDgW2vWFdCKwskbSzvAGHgLKsHs
	c89rTrKiZbZMory1+UMh12g1CKUPSzyPSuZ+RsFHz5dJl4xdupPUYitQHZr+YxNFR0AeqvtThS3
	5xK2CvSOKWCZikxiYUq8N7/7GrfoMukTcFT+z7VRcESjH4b5xy2vQoc2TZGw1GQZJ5DvXnM0sLD
	qbhAQMS7Fpr2saSM6rBdUt7Rwitd2aRqP+xo1Fh1cmjWlzEO0Cfma4ZPtcbiNOYgqb0JxBAJCpe
	VN1dn6isP+xEl3XOxmaqb3c7DfuzUXyIJ4TKAGmlu481QiLOGE4jB6fuElQZGlmsbCu2+GDGMQj
	+1kGJN4X+khExoJgb27mbSVkmS9KMLbRtGeX6EzdIUxLK+hrhmePg2RquRp3XvxsVIx8nwNgKP3
	mcCH+mVrBgOlOiGkJbiddma1Q2S1uLTkASUwqF9f8iRmoj0/1sSu3uyNj3Zpdx3MFeLquc4Jj0V
	C6YaxqYji4Xj/u6kF4Zq5iI5v0OEPC81F0wefMdIufOMt+anZ0fe2EHwxGUQXx43y45CVjy2LkG
	dy5p5OPnuk1VnvXU32cyFzh8HeJbtH37qNoCI1pBqcPkVmsBl3dbpxfEgUDk4sgj2B3sUHbErEL
	v68BW842liwQfKl5BV7MMJctGb3Z6KdNxjpAtMBdzoUw2fPYq6CxhKCGnmJ8pAdGgAbSB8LRKfZ
	d8BeiagAXwG5FGyngeG2qFSK97eDkXkaHZBS6W51E8qGBV8F+HG+0yKSCzsZuqltnPvTzvwVTap
	oKL4V0B/dfLmGa9ln13Cik2Ce7xk/g50rFjPmXUuXi0MfeNczgGtdqPDB9Df3/ah33HSfdfYp2i
	44Vr
X-Received: by 2002:a05:7300:e5c4:b0:381:761b:f335 with SMTP id 5a478bee46e88-387520b79afmr10490962eec.6.1796634895514;
        Mon, 07 Dec 2026 01:14:55 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb842sm39002663eec.15.2026.12.07.01.14.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:14:55 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 1/8] python3-black: Upgrade 26.10.1 -> 26.12.0
Date: Mon,  7 Dec 2026 01:14:46 -0800
Message-ID: <20261207091453.3768259-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207091453.3768259-1-khem.raj@oss.qualcomm.com>
References: <20261207091453.3768259-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 07 Dec 2026 09:15:07 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134184
Content-Type: text/plain; charset="utf-8"

- Python 3.10 is no longer supported at runtime
- new blackd-format client (stdlib only, formats files in parallel)
- many crash fixes around '# fmt: skip' / '# fmt: off', --line-ranges,
  walrus and nested tuples in with items, and bytes escape handling
- stable style unchanged apart from bug fixes; 27.1.0 in January will
  promote preview features

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{python3-black_26.10.1.bb => python3-black_26.12.0.bb}      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-black_26.10.1.bb => python3-black_26.12.0.bb} (89%)

diff --git a/meta-python/recipes-devtools/python/python3-black_26.10.1.bb b/meta-python/recipes-devtools/python/python3-black_26.12.0.bb
similarity index 89%
rename from meta-python/recipes-devtools/python/python3-black_26.10.1.bb
rename to meta-python/recipes-devtools/python/python3-black_26.12.0.bb
index 631429d67d..a1c6f3d0da 100644
--- a/meta-python/recipes-devtools/python/python3-black_26.10.1.bb
+++ b/meta-python/recipes-devtools/python/python3-black_26.12.0.bb
@@ -4,7 +4,7 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=d3465a2a183908c9cb95bf490bd1e7ab \
                     file://docs/license.md;md5=d826b3c5269f21a8a0272af3f00d15c0 \
                     file://src/blib2to3/LICENSE;md5=bbbad7490e921f9a73c0e891305cb4b3"
 
-SRC_URI[sha256sum] = "5f9f83beae62437e060dafd53d7f1fc327e3d3494f74d72ee5c2b73eb90fc4e7"
+SRC_URI[sha256sum] = "2b60cd9e63f3d3e792766392fcefc6319a5d061d087a923e4d794df908c53824"
 
 inherit pypi python_hatchling
 
