Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.70378.1797233322844387406
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 13 Dec 2026 23:28:42 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=a2FkXIYf;
 spf=pass (domain: gmail.com, ip: 74.125.82.182, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-385c497bf94so7288710eec.1
        for <openembedded-devel@lists.openembedded.org>; Sun, 13 Dec 2026 23:28:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797233322; x=1797838122; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iWVBcgO0Ks7AXn6BNVQ+lGQcAZZ8PRXDh+NljS75B9U=;
        b=a2FkXIYfUYc1fCbPSc5glTPUxVT7YXTVBt6bhL4ia5S03TF8fnejBu7zaD18bHHADS
         RSiSoLfhApo5je2vBhh6mw7ajGXWE4a+KOFwm9pUJen4WWYSfm6ASvwRrkTqw77wuMCq
         X9eGeJy6c3B8a3vH3b75rQKLNY0V6EHyr2/Boq6ebvNZ6k+lpcclnTJ3Agl5/PASLjWL
         V4lYoS1alZpykUKG1Z/NTUV4k+7gnWioc7BsXy7I+27vmAvIqD01syiT/y4pC1Zxwy5U
         jsSrbsqVbwLMFVg/CmXcw1ug1jORh/b3VLtzNN1wAwAipCfvfvP1njusUT3MKZ8r1JRF
         7xzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797233322; x=1797838122;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iWVBcgO0Ks7AXn6BNVQ+lGQcAZZ8PRXDh+NljS75B9U=;
        b=Z4W5x1KxvaQ/kRYSYoo55HbjCNxXx+Z6bwDTZ0/ZFkpoVW2an0WymumpkvLrowFfsd
         Fv+/ksjQqdG0CxMsTJ801ejbQy1G9iuNIRRZbuuok4cCJwrVg4M2JyYnISXZJhiJC9d3
         xWFvkkE0B5c9psQaJ3L7VqUGJ4VjF+nQYjwCVeO3wW3RSRlGzb0T2rAjObKbl689twyX
         RA368v3L7iqPJUTLWaxFrPIPFm8Go+9xOemwDVDGVQeTL9wbeIfh0c2yIvzcI3UHb63S
         bpNNo1M1RJRX5ijKL72Otjz3RGopTFKzF9pPIcHteAQXd8j42KClgy8VNCI9A6QYyGF6
         6VMA==
X-Gm-Message-State: APuU4Z/UQbgJ90XrVN5+VhG1BP1In90BOz/jQ+XTvGGsaf4kH8v25CsU
	uzyFiFqzDxdgwFxqRUCPq0GXUSzXLT5bvViBg+GcKtEbycVX6RnD07x6o/HKGCnFiUipv/aH
X-Gm-Gg: AZFdTZdxGtlXbgvavVINEFpDs2aVn4t8n67Y5PsBKcILkrw46ICGbaqMlbgpIpVd96u
	H6A+xtsYRrR2P7xF+jAlQHZb3bhb9t9hP/agUtwUOz8CHFUsVyAKR+uJEHoL/HXQdCqg1Ei2Znw
	cug8iydrSCLN0V6vNRNbM4tdA1xP1XrFNBTR5ev8pZaAXJUTFJShD7d8Vp/F2rmlz9ujMx8rr4a
	66m0uQG+OYD4qJfcQtS37q3IgT7IDtXl9SWUV821aEPfo32m2sSxu47dXzy4adn7vbheZxTvWaI
	aX11tJTQZ5tt5y3mXwr5eib3yiVF9lmQw8ZxqqPKS4+ki5+qn8HRd8D0FHPyBuy79bOO+l55P8s
	+0NQrgs3GWG6rqIFtt/6E4SiIM2f224e1ZOUQ2OEk8cwO7qFbtPYefonddPboEB4PZE94QYHFkL
	r4hjFz5bfT+637p/bvC9hyNvkViMsE0aTk8AFIQ0uJEpkmE8FL96wC6Ru0LASPGhrsRv5fBtMZR
	d2h3ESBkuh3RIa2cOKBobXZphyz0KakyQcYtfAzOQvULBw+cHst+j6z6/Tqu7yFcSeApMkvjyHd
	TSdr8KunG5W+8pzSeQC8qlEBwEi4IbeyAra9lKGv3/WALuELCW+Jz1wm0SJ8uSp2tOzHkqq3q/j
	rxxN3EIrnuaOmhzlb/enIKhfVHWmZDnXkIrI185+wp903F/rWXf4Y7H8PpK9NX3fDLwIMRPt8H8
	3ULVJJPismrJKm835tlxXcejXoEfmgghg0EjxyDiXM3X7cdQhobEuj0yqUo1Ir5t+gpy/t6yV7k
	540UDPxuhLiVqucKFQV8xW/NyqoqQmaeG3V6cbOum9+ta/U/HRuFpuWolKCetuuE6MoFKHSHeLc
	bxBFsp99oSC4FGgW3V9MLqMV/Q==
X-Received: by 2002:a05:693c:2d92:b0:35d:4185:5395 with SMTP id 5a478bee46e88-389f634398bmr7923776eec.16.1797233322221;
        Sun, 13 Dec 2026 23:28:42 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f7d6sm23687889eec.5.2026.12.13.23.28.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:28:41 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 03/10] python3-inline-snapshot: Upgrade 0.37.1 -> 0.38.0
Date: Sun, 13 Dec 2026 23:28:30 -0800
Message-ID: <20261214072837.1844204-4-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214072837.1844204-1-khem.raj@oss.qualcomm.com>
References: <20261214072837.1844204-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 14 Dec 2026 07:28:51 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134419
Content-Type: text/plain; charset="utf-8"

Add Builder.create_import_reference() and asname alias support in the
Import/ImportFrom customization helpers, and stop comparing unmanaged
snapshot_arg() values with parameter defaults.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...ine-snapshot_0.37.1.bb => python3-inline-snapshot_0.38.0.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-inline-snapshot_0.37.1.bb => python3-inline-snapshot_0.38.0.bb} (87%)

diff --git a/meta-python/recipes-devtools/python/python3-inline-snapshot_0.37.1.bb b/meta-python/recipes-devtools/python/python3-inline-snapshot_0.38.0.bb
similarity index 87%
rename from meta-python/recipes-devtools/python/python3-inline-snapshot_0.37.1.bb
rename to meta-python/recipes-devtools/python/python3-inline-snapshot_0.38.0.bb
index 901cfacc39..1d1728593d 100644
--- a/meta-python/recipes-devtools/python/python3-inline-snapshot_0.37.1.bb
+++ b/meta-python/recipes-devtools/python/python3-inline-snapshot_0.38.0.bb
@@ -4,7 +4,7 @@ LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=7a35eb90dfdf03953dd2074d0fdba1d4"
 
 DEPENDS = "python3-hatchling-native"
-SRC_URI[sha256sum] = "3d6100f967b5004d7969ca455abeeb1e86c24cded1aa3767a01537e4df1b75e0"
+SRC_URI[sha256sum] = "0bc97da311335762c6d32796244c989a7fa52a4ae243dba406a2b50138759586"
 
 inherit pypi python_hatchling
 
