Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.495.1796519040193064493
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 05 Dec 2026 17:04:00 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=P3teNteR;
 spf=pass (domain: gmail.com, ip: 74.125.82.51, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so2253260c88.0
        for <openembedded-devel@lists.openembedded.org>; Sat, 05 Dec 2026 17:04:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796519040; x=1797123840; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6HI/OGo5hrQ+57MTXIglE5ZiVv7CF2733aszyDDDeOY=;
        b=P3teNteRcKoQY+4uZd1E86uwZuxI4LhWx9J1s0RscFjOm67gkR+qlLl5pn6sjJRlBQ
         LoAkmJCnRp8QIP7pa5Fege7X9UYS35YwWOF2aGkw9L9Huic3lhvmHeSteF4j4Q5VJoad
         EEGBw0YQdVE/SjZ2mnxX+j4betSeikg/0ANFIOEpHbxal0M2Cv1D92GpttMweBsgcMwX
         5Koc6RLVrg92PF56jlatTp75GPHm7slBcDrSHDtbLDqY0va3LN44pZsgi2sLtcR/kC9i
         9K0jbIzCAeIgldPyOvx/aMv8LzwyVVBg+h18BKEJSaXmA5A6j0J5qNzXON2HJuOYA5wI
         rBFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796519040; x=1797123840;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6HI/OGo5hrQ+57MTXIglE5ZiVv7CF2733aszyDDDeOY=;
        b=IQgwHm8k07yiRcJD1x3S14JhaEeRGw3IyY9rNs2infych5XALnDoN7MgnnksVeGwRf
         xkqVVPkeraPRcxThzovoYKPNyyZGLzN57XSKZochh6a0HlaX39muSago/PNNqajapfz8
         8qpuzv9J+ODh5Zml/wUHrz1PCC93l5pqwarA5C1jXc9cV1Z78X3BA8eReq5a7efBt49d
         Xid8oxFwFwOTrabp7Gr6qe4caw33aNtwL6nAx8XTrR4yOdw6F2Y3Ap8omg97g3IkTMKu
         UcXrAqlXQFVp6gLrefV8U+C7w3+sKRAj93IQQNw232B9JEkNndMoBaLZU8LDH/wR7E0U
         0oVg==
X-Gm-Message-State: APuU4Z/NBFgG3JATgSh5RJmP0fDeAL7lHk0WtIX5LiTlhYbI6Br6dgSA
	k+zcauRpM2gVzntKLbWJUItIzFCeNoJEDF0sPEUgUmrTk3SXD9GUSDJCKtAyahoxc6VtpA==
X-Gm-Gg: AZFdTZclkVaKiTVXe7RnfLynho4pCuUb0ug0D+caTfIRLnMQnRsZQaIXYLb+YPcbJXN
	n6YsfYsuMnLo7tnPvtfurwOHC5Kozr7p9e7qyxIFrHIuptQiV/MguxnlNSuBGWRD/t1jtTqKYk5
	3FjjrvQww8dbm70Pv0pPyq4Y/w19DHmqIrolwPlm/Yq2gf0honFJCZACrYOv4T/g1Af2Gsgrs34
	ur7ITzfaXpQjExu0bEwBC/l19xLpBxpJsC36mv2g/r9MANmSBTGZx03lGVRspRJfXAYPmKB2yMb
	pZMyBQEclBEGne1mPKINOy5vGLXOfhF5z42NjHzXb1WcT+HjW/24vBTHeBMB9K24arJWqhgSn/g
	K97i73OwDUejiiQsmmonx6do3wVFNX6o5AAoMqGwLLnFSwHmJB18NOiqF7m7Vzte2UiXfYAJu2V
	5R9z10LTzvYUZDsuTvP1MjLoTOfCWB0nrpNS0k8KBkCROEUlFl/gUw2nyrK+E2qgVc7YRGlIvRK
	cYgMG0JM7HMg8JiJvjMqt2EZdbEcqL5NqAtqcU6f5rFBbsZpnlh8JOnmSD505+0No5WCZ8KkIEU
	tZeWYI5rA3jCi8Ddc7so0oG+wgM+Ywieu0SiJav18lw8tdlChsbSA9KGB7Ngl7gEP/Y4dYsHrl0
	7RjUPk9GtBoD/fjM/fzMQSFBzT3zed3umBRnWEKRwgIUlVrTVeMj7bOn/qh0Op7M62vg2ZmePcc
	K2NruO8rS7p2uAkz9pphpsTKDXPVX5dVfMONsY5psxiq97cuwX6125oolE65ZT2dPxby16gk3lD
	3rOd/6Rnr7yXNePKX2STq3bOaov2N9Q/Prue/HkDluJpgbU1CZSPTIhCrkizBXPhDOjESbTARua
	dv8d
X-Received: by 2002:a05:7022:1507:b0:18d:5ef2:1644 with SMTP id a92af1059eb24-1b5d725cf73mr6809563c88.30.1796519039367;
        Sat, 05 Dec 2026 17:03:59 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d64706d3sm20716454c88.13.2026.12.05.17.03.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 17:03:58 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 1/4] redis: Upgrade 8.12.0 -> 8.12.1
Date: Sat,  5 Dec 2026 17:03:53 -0800
Message-ID: <20261206010356.1254269-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206010356.1254269-1-khem.raj@oss.qualcomm.com>
References: <20261206010356.1254269-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sun, 06 Dec 2026 01:04:01 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134128
Content-Type: text/plain; charset="utf-8"

Upstream marks this release urgency HIGH:
- With TLS enabled, clients could hang in the TLS handshake once the
  server had more than 1024 connections, due to an out-of-bounds read in
  the event loop

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../0001-hiredis-use-default-CC-if-it-is-set.patch              | 0
 ...2-lua-update-Makefile-to-use-environment-build-setting.patch | 0
 .../0003-hack-to-force-use-of-libc-malloc.patch                 | 0
 .../0004-src-Do-not-reset-FINAL_LIBS.patch                      | 0
 ...05-Define-_GNU_SOURCE-to-get-PTHREAD_MUTEX_INITIALIZER.patch | 0
 ...06-src-Makefile-do-not-build-the-test-modules-from-all.patch | 0
 .../redis/{redis-8.12.0 => redis-8.12.1}/init-redis-server      | 0
 .../redis/{redis-8.12.0 => redis-8.12.1}/redis.conf             | 0
 .../redis/{redis-8.12.0 => redis-8.12.1}/redis.service          | 0
 .../recipes-extended/redis/{redis_8.12.0.bb => redis_8.12.1.bb} | 2 +-
 10 files changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-extended/redis/{redis-8.12.0 => redis-8.12.1}/0001-hiredis-use-default-CC-if-it-is-set.patch (100%)
 rename meta-oe/recipes-extended/redis/{redis-8.12.0 => redis-8.12.1}/0002-lua-update-Makefile-to-use-environment-build-setting.patch (100%)
 rename meta-oe/recipes-extended/redis/{redis-8.12.0 => redis-8.12.1}/0003-hack-to-force-use-of-libc-malloc.patch (100%)
 rename meta-oe/recipes-extended/redis/{redis-8.12.0 => redis-8.12.1}/0004-src-Do-not-reset-FINAL_LIBS.patch (100%)
 rename meta-oe/recipes-extended/redis/{redis-8.12.0 => redis-8.12.1}/0005-Define-_GNU_SOURCE-to-get-PTHREAD_MUTEX_INITIALIZER.patch (100%)
 rename meta-oe/recipes-extended/redis/{redis-8.12.0 => redis-8.12.1}/0006-src-Makefile-do-not-build-the-test-modules-from-all.patch (100%)
 rename meta-oe/recipes-extended/redis/{redis-8.12.0 => redis-8.12.1}/init-redis-server (100%)
 rename meta-oe/recipes-extended/redis/{redis-8.12.0 => redis-8.12.1}/redis.conf (100%)
 rename meta-oe/recipes-extended/redis/{redis-8.12.0 => redis-8.12.1}/redis.service (100%)
 rename meta-oe/recipes-extended/redis/{redis_8.12.0.bb => redis_8.12.1.bb} (98%)

diff --git a/meta-oe/recipes-extended/redis/redis-8.12.0/0001-hiredis-use-default-CC-if-it-is-set.patch b/meta-oe/recipes-extended/redis/redis-8.12.1/0001-hiredis-use-default-CC-if-it-is-set.patch
similarity index 100%
rename from meta-oe/recipes-extended/redis/redis-8.12.0/0001-hiredis-use-default-CC-if-it-is-set.patch
rename to meta-oe/recipes-extended/redis/redis-8.12.1/0001-hiredis-use-default-CC-if-it-is-set.patch
diff --git a/meta-oe/recipes-extended/redis/redis-8.12.0/0002-lua-update-Makefile-to-use-environment-build-setting.patch b/meta-oe/recipes-extended/redis/redis-8.12.1/0002-lua-update-Makefile-to-use-environment-build-setting.patch
similarity index 100%
rename from meta-oe/recipes-extended/redis/redis-8.12.0/0002-lua-update-Makefile-to-use-environment-build-setting.patch
rename to meta-oe/recipes-extended/redis/redis-8.12.1/0002-lua-update-Makefile-to-use-environment-build-setting.patch
diff --git a/meta-oe/recipes-extended/redis/redis-8.12.0/0003-hack-to-force-use-of-libc-malloc.patch b/meta-oe/recipes-extended/redis/redis-8.12.1/0003-hack-to-force-use-of-libc-malloc.patch
similarity index 100%
rename from meta-oe/recipes-extended/redis/redis-8.12.0/0003-hack-to-force-use-of-libc-malloc.patch
rename to meta-oe/recipes-extended/redis/redis-8.12.1/0003-hack-to-force-use-of-libc-malloc.patch
diff --git a/meta-oe/recipes-extended/redis/redis-8.12.0/0004-src-Do-not-reset-FINAL_LIBS.patch b/meta-oe/recipes-extended/redis/redis-8.12.1/0004-src-Do-not-reset-FINAL_LIBS.patch
similarity index 100%
rename from meta-oe/recipes-extended/redis/redis-8.12.0/0004-src-Do-not-reset-FINAL_LIBS.patch
rename to meta-oe/recipes-extended/redis/redis-8.12.1/0004-src-Do-not-reset-FINAL_LIBS.patch
diff --git a/meta-oe/recipes-extended/redis/redis-8.12.0/0005-Define-_GNU_SOURCE-to-get-PTHREAD_MUTEX_INITIALIZER.patch b/meta-oe/recipes-extended/redis/redis-8.12.1/0005-Define-_GNU_SOURCE-to-get-PTHREAD_MUTEX_INITIALIZER.patch
similarity index 100%
rename from meta-oe/recipes-extended/redis/redis-8.12.0/0005-Define-_GNU_SOURCE-to-get-PTHREAD_MUTEX_INITIALIZER.patch
rename to meta-oe/recipes-extended/redis/redis-8.12.1/0005-Define-_GNU_SOURCE-to-get-PTHREAD_MUTEX_INITIALIZER.patch
diff --git a/meta-oe/recipes-extended/redis/redis-8.12.0/0006-src-Makefile-do-not-build-the-test-modules-from-all.patch b/meta-oe/recipes-extended/redis/redis-8.12.1/0006-src-Makefile-do-not-build-the-test-modules-from-all.patch
similarity index 100%
rename from meta-oe/recipes-extended/redis/redis-8.12.0/0006-src-Makefile-do-not-build-the-test-modules-from-all.patch
rename to meta-oe/recipes-extended/redis/redis-8.12.1/0006-src-Makefile-do-not-build-the-test-modules-from-all.patch
diff --git a/meta-oe/recipes-extended/redis/redis-8.12.0/init-redis-server b/meta-oe/recipes-extended/redis/redis-8.12.1/init-redis-server
similarity index 100%
rename from meta-oe/recipes-extended/redis/redis-8.12.0/init-redis-server
rename to meta-oe/recipes-extended/redis/redis-8.12.1/init-redis-server
diff --git a/meta-oe/recipes-extended/redis/redis-8.12.0/redis.conf b/meta-oe/recipes-extended/redis/redis-8.12.1/redis.conf
similarity index 100%
rename from meta-oe/recipes-extended/redis/redis-8.12.0/redis.conf
rename to meta-oe/recipes-extended/redis/redis-8.12.1/redis.conf
diff --git a/meta-oe/recipes-extended/redis/redis-8.12.0/redis.service b/meta-oe/recipes-extended/redis/redis-8.12.1/redis.service
similarity index 100%
rename from meta-oe/recipes-extended/redis/redis-8.12.0/redis.service
rename to meta-oe/recipes-extended/redis/redis-8.12.1/redis.service
diff --git a/meta-oe/recipes-extended/redis/redis_8.12.0.bb b/meta-oe/recipes-extended/redis/redis_8.12.1.bb
similarity index 98%
rename from meta-oe/recipes-extended/redis/redis_8.12.0.bb
rename to meta-oe/recipes-extended/redis/redis_8.12.1.bb
index 44cf3cd252..516ac981de 100644
--- a/meta-oe/recipes-extended/redis/redis_8.12.0.bb
+++ b/meta-oe/recipes-extended/redis/redis_8.12.1.bb
@@ -17,7 +17,7 @@ SRC_URI = "http://download.redis.io/releases/${BP}.tar.gz \
            file://0005-Define-_GNU_SOURCE-to-get-PTHREAD_MUTEX_INITIALIZER.patch \
            file://0006-src-Makefile-do-not-build-the-test-modules-from-all.patch \
           "
-SRC_URI[sha256sum] = "b0100a879b2d45dc97d8fda941127609d648f8913008db1b65a2f72a8ae36c8b"
+SRC_URI[sha256sum] = "cc8664f360d88e96d1a8ab49c389becf212a8701d0333d3d39feea4f0f8ca8b6"
 
 UPSTREAM_CHECK_URI = "https://download.redis.io/releases/"
 UPSTREAM_CHECK_REGEX = "redis-(?P<pver>\d+\.\d+\.\d+)\.tar"
