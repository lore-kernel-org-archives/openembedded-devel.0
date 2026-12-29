Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.654.1798569917873454807
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 29 Dec 2026 10:45:17 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=GNFWvdK8;
 spf=pass (domain: gmail.com, ip: 74.125.82.177, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso11670247eec.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 29 Dec 2026 10:45:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798569917; x=1799174717; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=wq2yX0Jm3i3tKvXFVnZAhGRnAsKejP84CgG486Rmg2g=;
        b=GNFWvdK8YY1ZPoJSpBkSI9Z+Xw2uHnrrMH+mnwu+ot5PjyoPUGcXyjg+EYpHH1FB8b
         1RRnmb0lh+jXFlflGRu9ktMs7qZwbjl16rtN2h+PmxzMx/CE20igfCjikSgzF10f3/u2
         L2Ftt56RwqRrIbGH8HbYnAEb/m96NWe/8ZlwMv/AkS7vQRn0x8HtViKQOnvJv4/ai4a4
         CI1F5rM/cDAhxKG7qD/3MRLcovK4qPx1H1VUO0VV6FUAm/eqrvJxvz87sAcBtbLWi+H0
         KDGPgA8LO73H6ux29gkAga2UyGQ3GHIZNiBx1UacMnL2f94uMugZGTF3pj/cn6v3yz+w
         SAtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798569917; x=1799174717;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=wq2yX0Jm3i3tKvXFVnZAhGRnAsKejP84CgG486Rmg2g=;
        b=XvMtAgzPksFUawWShd8+qdoCdSsXGLnCTlySpOZKgt5A9dhYTZEOsis2QzjbOJNjO5
         XCY3R66T9qEivI2fByevi8v7Ici+2SwXBFk/9QpIdDlW7ZBEuCi+2slO8DyeCSkvc/Bv
         5Tr6uYxA3dLADY/Q15E35HOLb154nwM7zEFP+g/JWsb6u7CswBcsZH+Na6xsdm52R5m6
         dLbxRTttBVjWGCcoH1Lv3B3Bpv1QIvGVpOP8kDfZ5YIf9z1hUquSBnl7NPXM53iurfKh
         JdWXR6137k/10wHIHufXOKp3JOd4OjKGSEOZWu1fPF7/9G72XhtywM/ZbUCODnXrdnNK
         wzOw==
X-Gm-Message-State: AB4q+uGDjzW+GqDTXD5ME8rub+3AQ3gGeab0+op27quNrooRFVvNJ/mI
	1wqf16Y6FuxyXlH3C74iiYXnEHAHoD84EOV0GaCdWCIvLepNOTBspvtVOlxo6uX7vgk=
X-Gm-Gg: AZFdTZf+yCur+6RfIyjdZUNu1ITfEKVSM1ynDp2Ovu1Jlaz5p6oBZCiSgxZbivmKzXf
	3YpEiObMUoCU/SyZMIAmNfFNjsBTNsjZZV5qkQs+yoK/wobiFu9KqFdF2nVXtO1b7p6pD4Rb1f2
	7ceXmLPP9qdRQEKQ1bOx2Nu+B7hQ2eyHUL5hQinD6NqzaR1N/OOlhqscej8HLqmAEVOWEIWGbBo
	MO14EGJQQp7/8JGfDubFkxGwWCeSJpkxKOKA5qPGJEJ5fzIf6gc08JshTSkt6xYzGeOyybShQwr
	cY/fS+q1Pul5bWEdx2JnSOiolWar1GgNT82i4AZsjoHmbQNqmlvSTdDGvYAKhgFBuv5XbuT/9EN
	DXmExPK9TQtvdI3sz8XVh+EGEl4qczBI3AKk9dEe7Yn9Lmh0fOVsSLPZL8Up4m4XRuQLttlKOha
	E9H5/w3OoCxO9I01/TDEL6n88ZaC1O9zy7ArRgJy8DUXUasOIidXJ7gQVwl+D5t1w1chVIxNeD0
	7d6IcqzFOtSaX4Nizo+4QVJ+/ztbF2n/iMcs+yunfPa0U/PgAScHOc5zbahRBkHhH4gNbQHJfS8
	RFoxS4mkQMUWZGFi5KczrTBG8d61CGb8c5WqPuJcNuMP6cIL8leMnPSjVfBPBXvuplQYRsYc7xL
	J1CJ/URBDEc6vH9nmNzNVsNvhrr6rZEPGKaDLZf4L8XJC2cvbVBRq6oB/sITIgi2S6bGCF1eTYP
	9EJXOVHQ32oUk/EfGh4waJEz97p3dfiM/YMYtK/ZptsCoFzCeVVGLpdekCRxXstfvQFQqgQrFpS
	04vuYUZWLD8jpwf+MxJMSR+TW2d+4o9XXRr7yDbb9ZS2h+wWUXljt9xCM5aY0/KMiSGnZd2c04k
	hhOxh6NcXRFcw1aSWQ==
X-Received: by 2002:a05:7300:dc11:b0:387:4cfc:7ea0 with SMTP id 5a478bee46e88-38b181e75efmr32238506eec.2.1798569917194;
        Tue, 29 Dec 2026 10:45:17 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.localdomain ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm82637946c88.4.2026.12.29.10.45.16
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 10:45:16 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 5/9] python3-pikepdf: Upgrade 10.19.0 -> 10.20.0
Date: Tue, 29 Dec 2026 10:45:06 -0800
Message-ID: <20261229184510.3644310-6-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229184510.3644310-1-khem.raj@oss.qualcomm.com>
References: <20261229184510.3644310-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 29 Dec 2026 18:45:19 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135147
Content-Type: text/plain; charset="utf-8"

Fixes the palette of extracted CCITT images, page labels in letters above
27, checkboxes with several widgets, non-ASCII URIs and JobBuilder.set()
with boolean values. Lookups of missing keys are several times faster.

The new built-in JBIG2 decoder is written in Rust and gets its crates from
the network. By default the build looks for cargo, also in the home
directory, so turn the decoder off. pikepdf then runs jbig2dec, as before.

AI-Generated: Claude Code, Opus 5.6
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...thon3-pikepdf_10.19.0.bb => python3-pikepdf_10.20.0.bb} | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)
 rename meta-python/recipes-devtools/python/{python3-pikepdf_10.19.0.bb => python3-pikepdf_10.20.0.bb} (84%)

diff --git a/meta-python/recipes-devtools/python/python3-pikepdf_10.19.0.bb b/meta-python/recipes-devtools/python/python3-pikepdf_10.20.0.bb
similarity index 84%
rename from meta-python/recipes-devtools/python/python3-pikepdf_10.19.0.bb
rename to meta-python/recipes-devtools/python/python3-pikepdf_10.20.0.bb
index 9d6604f217..af5a2b259c 100644
--- a/meta-python/recipes-devtools/python/python3-pikepdf_10.19.0.bb
+++ b/meta-python/recipes-devtools/python/python3-pikepdf_10.20.0.bb
@@ -4,7 +4,7 @@ HOMEPAGE = "https://github.com/pikepdf/pikepdf"
 LICENSE = "MPL-2.0"
 LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=9741c346eef56131163e13b9db1241b3"
 
-SRC_URI[sha256sum] = "9d280439b616c3044b5713c52c2fce2fed6ed7768a578348d62b2ac3829ed4e7"
+SRC_URI[sha256sum] = "35110dac7f5eb46454de5199eb29533b334fb59f2b3cfa642870a9ba3da97f71"
 
 SRC_URI += "file://0001-pyproject.toml-Do-not-strip.patch"
 
@@ -12,8 +12,9 @@ inherit pypi python_setuptools_build_meta ptest-python-pytest
 
 # pikepdf uses the C++20 language but no C++20 named modules. CMake's module
 # dependency scanning (clang-scan-deps) does not work in the cross environment,
-# so turn it off.
-export CMAKE_ARGS = "-DCMAKE_CXX_SCAN_FOR_MODULES=OFF"
+# so turn it off. The built-in JBIG2 decoder needs crates from the network;
+# without it pikepdf runs jbig2dec, as before.
+export CMAKE_ARGS = "-DCMAKE_CXX_SCAN_FOR_MODULES=OFF -DPIKEPDF_RUST=OFF"
 
 
 CVE_PRODUCT = "pikepdf"
