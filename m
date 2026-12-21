Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.53135.1797869135676086560
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 21 Dec 2026 08:05:36 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=oIc2oXs2;
 spf=pass (domain: konsulko.com, ip: 209.85.128.50, mailfrom: leon.anavi@konsulko.com)
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd81927addso34024705e9.2
        for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 08:05:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1797869134; x=1798473934; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dZP5kLcbVVacbJZpsfdAAEonLJ+hLJqR+6yBLNVnwI0=;
        b=oIc2oXs2EPK2yioq3I6ZqC0Nz0aw4Ce7Mmn1LC75uiZEkndu05j6HH8858Pd3lCpXY
         /od/RZaoz/7lcbg9V2ef30xLhOm9A5EPyw6nJMRtKSNIdmZCCY1wh6N74iZf3O0y8kwv
         JwwOO2bExqP3F63QmwyZUgrqNzrxus2lkD768=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797869134; x=1798473934;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dZP5kLcbVVacbJZpsfdAAEonLJ+hLJqR+6yBLNVnwI0=;
        b=FZhBdccQ63uvhHnLd4+EHad6F7zDv1+1TCj4V/aU7YNMg7ilgdtj+0yZXTG5rktCme
         oLALeZ+li6gZ6NiF48OV+d5hegpc1PD1kHNjOJouC2VyyBKVpkRi8T1q4TnjkWc58UwN
         zkk9ndOSaTpD5cLIBqzEOHSeTUzZPPO4NQ71DaNwkT3FJ6Ci2cpsbj13CLYZ/vT4aVHa
         fkc8o74wB1EiCG8O3yGHfODZA+5whuz89rBNE5Ux9+dfc3Z4TirIzO8lks+U/jYxHRub
         XJ7q0W9c8TCmhUcbNiW27Tz58pvFJjcEFBwNfUZgOg6/QbB/G9UNbypJX8T32sRaKoUU
         Fcxg==
X-Gm-Message-State: AB4q+uGjCNWxMv6bHIqmbwDfWnYpCWY9jHwgBJXP6hj3B2pQxfZdgT5a
	yWHUjpRogbir+UAID5AZrssGMjA2LnP8Yry7jfqkP18vwMT7gngMD0E/Ucl40Dz+EJdNdbBllbn
	k5jJK2e0=
X-Gm-Gg: AZFdTZcRMy/9LYKUbZEZdIWdqKojDaR6V1m9d35QVtmz8Wg5tiZbUTLpwnpsdRa3lbx
	yGIPFfCw/wP/9tvnqp2f8SrzcBuP5hyZhqp7GaP6d8aTeH6OTFFjV2hm8OCRZmSqi5pLTwNDG/Q
	Nj9w+aJ/tVg+FcItVUm+ykScRcLnCIE9oRExpRAEeWydYZwfk699knBPDNIX+kkMeVMB12Z6mvV
	sDqyIoF1pZT0nCiBDYGGgfjShbwvcdDTPPTruO47TanS8s0Q5waVsirI+2nPCD7gwISWWxK9HcT
	5bKWjkTr1fUNT0Nx78K7FRS5wXzt7TyqVdJ/1/PnvUCeYUjLbF6lRdrOKa8L17MjuMMRp3H5qY2
	i/R/PTolWZAjhQbOeIkEwsbbz4H6+1TNlma2DPNd7g9zK80ug9R4xO75EXyIW7NsmGdltBtwQYO
	zhQFRiHehpdYijhPmf4oeugtzWIjP3r/Vf3jRZNvCDdwqOF7rDDu1AY23q1cq2RWfPf+W4QVhdK
	toocPH8V3MawKl0Uhy12wHxtgHem8uomj6Y0qYW8U96hVOsr0RCzUTi/URQyowosqTn++E/dNyA
	FhXiOi8fyM0H2e3ly5qamz3912QaTgfRZ3ccX9WGrvIQVjh7WDtm38aJA6RQdJCIr0rlldZu1e8
	A512WQZCxsyM8SIwLS0jdqfPV+XBcjm7neU0XI8U+mTC5NX6oO8jT15tE/ZBfBAs0NCA9FH4oqN
	A=
X-Received: by 2002:a05:600c:5395:b0:4bd:b7cf:b1cb with SMTP id 5b1f17b1804b1-4bdb7cfb252mr92667705e9.20.1797869134127;
        Mon, 21 Dec 2026 08:05:34 -0800 (PST)
Return-Path: <leon.anavi@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm206619275e9.3.2026.12.21.08.05.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:05:33 -0800 (PST)
From: Leon Anavi <leon.anavi@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>
Subject: [meta-oe][PATCH 1/6] asio: Upgrade 1.38.2 -> 1.40.0
Date: Mon, 21 Dec 2026 18:05:26 +0200
Message-ID: <20261221160531.164329-1-leon.anavi@konsulko.com>
X-Mailer: git-send-email 2.47.3
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 16:05:41 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134784
Content-Type: text/plain; charset="utf-8"

Upgrade to release 1.40.0:

- Fixed a hang, when using epoll, in subsequent operations on a
  stream socket after a send or receive fails or reaches end of
file.
- Fixed a co_composed memory leak that occurs when the coroutine
  body throws an exception before its first suspension point. This
leak was seen with gcc 14 and later.
- Fixed execution_context construction to destroy any services that
  have already been created when a service_maker throws an
exception.
- Fixed a data race in the channel try_send_n functions when
  delivering to a waiting receiver.
- Fixed try_send_n compilation for channels with a void(error_code)
  signature.
- Fixed compilation with gcc when using libc++, such as on QNX, by
  checking for <experimental/string_view> before using it.
- Fixed io_uring file operations hanging when more completions are
  ready at once than are reaped in a single batch. This affected
programs that use io_uring only for files (i.e.
BOOST_ASIO_HAS_IO_URING without
BOOST_ASIO_HAS_IO_URING_AS_DEFAULT).
- Fixed io_uring file operations hanging when the "reactor" /
  "io_uring_ring_count" configuration parameter is greater than 1
and the operation is started on a ring other than the first.
- Added tutorial steps that introduce completion tokens and
  coroutines.
- Added an example showing a service that owns a private thread
  pool.

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
---
 .../asio/0001-tests-Remove-blocking_adaptation.cpp.patch    | 6 +++---
 .../recipes-support/asio/{asio_1.38.2.bb => asio_1.40.0.bb} | 2 +-
 2 files changed, 4 insertions(+), 4 deletions(-)
 rename meta-oe/recipes-support/asio/{asio_1.38.2.bb => asio_1.40.0.bb} (94%)

diff --git a/meta-oe/recipes-support/asio/asio/0001-tests-Remove-blocking_adaptation.cpp.patch b/meta-oe/recipes-support/asio/asio/0001-tests-Remove-blocking_adaptation.cpp.patch
index b1e91d9981..bedeadd42e 100644
--- a/meta-oe/recipes-support/asio/asio/0001-tests-Remove-blocking_adaptation.cpp.patch
+++ b/meta-oe/recipes-support/asio/asio/0001-tests-Remove-blocking_adaptation.cpp.patch
@@ -1,4 +1,4 @@
-From 125f69ba681677d50061dcb2554dcb2970d9165d Mon Sep 17 00:00:00 2001
+From 42a82c2a3edb3030125ca6113128be1f8dd4ab9b Mon Sep 17 00:00:00 2001
 From: Mingli Yu <mingli.yu@windriver.com>
 Date: Thu, 10 Oct 2024 13:58:38 +0800
 Subject: [PATCH] tests: Remove blocking_adaptation.cpp
@@ -21,10 +21,10 @@ Signed-off-by: Mingli Yu <mingli.yu@windriver.com>
  1 file changed, 1 deletion(-)
 
 diff --git a/src/tests/Makefile.am b/src/tests/Makefile.am
-index 32b67f2..e972c7f 100644
+index 9c3ec70..9db9ef7 100644
 --- a/src/tests/Makefile.am
 +++ b/src/tests/Makefile.am
-@@ -74,7 +74,6 @@ check_PROGRAMS = \
+@@ -75,7 +75,6 @@ check_PROGRAMS = \
  	unit/error \
  	unit/execution/any_executor \
  	unit/execution/blocking \
diff --git a/meta-oe/recipes-support/asio/asio_1.38.2.bb b/meta-oe/recipes-support/asio/asio_1.40.0.bb
similarity index 94%
rename from meta-oe/recipes-support/asio/asio_1.38.2.bb
rename to meta-oe/recipes-support/asio/asio_1.40.0.bb
index ef2341a67a..67a8cf4cfd 100644
--- a/meta-oe/recipes-support/asio/asio_1.38.2.bb
+++ b/meta-oe/recipes-support/asio/asio_1.40.0.bb
@@ -19,7 +19,7 @@ ALLOW_EMPTY:${PN} = "1"
 
 LIC_FILES_CHKSUM = "file://COPYING;md5=068306999fcd4c4f2ba32622dae406ac"
 
-SRC_URI[sha256sum] = "c04e0e66ac29741faad763a56f3c50196421d4b968009fc237c53314769bf8ad"
+SRC_URI[sha256sum] = "e5a837381f48370cff194b926589da81582091f22676bf6f5f7c27ffd66abdfe"
 
 # Releases live in per-version directories named "<pver> (Stable)" / "<pver> (Development)",
 # so match only the stable ones.
-- 
2.47.3

