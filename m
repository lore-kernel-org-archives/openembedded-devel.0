Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.24261.1796918685810476723
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 10 Dec 2026 08:04:46 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=ZMT5qq5R;
 spf=pass (domain: konsulko.com, ip: 209.85.128.45, mailfrom: leon.anavi@konsulko.com)
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc1bb3e785so4987165e9.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 10 Dec 2026 08:04:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796918684; x=1797523484; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kS0iV1Wn71dbv/GbE/KNEPTRdMV4TBuKzpi9sisYv2s=;
        b=ZMT5qq5RiLaxA0V5j1MwuWJP62cKvM0YaIue1EEObpUwuIZP53pd95ACVgiuPaKRvB
         L3sLFMJBvKvCPU18B6uz3ummXZaN+DejUdS+cGd3nZwYCO8nNEHwSqHvFrGr+1VqoT71
         keHT2ExpKqLPOiZGcMpYRftUCRO3KWb73fdtA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796918684; x=1797523484;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kS0iV1Wn71dbv/GbE/KNEPTRdMV4TBuKzpi9sisYv2s=;
        b=Aq8cDb0XNwFQ2J7QiHI/xt9RYssiu3sc+qCaBEc2rzJ2Qcd/UrL4qc26lCHhIQpXd3
         /EP9fRMkSIUVwuC4+KxYUWqgwsP3NKkvv5LMEN11BphRJv3LMsi8eFKS+Zs5E9tapZ4A
         6OBIwkUwDziW0GMU16zCq3TacRfxBXjf5BzBOhXzNb8aaLisRF4eYLyOpj/C2ZCLhsxo
         /xFsv4829nigCckoY5imhdj22ZVPLjgPd51Ob8T1lTgLQ7PnSO9luQeFsBxlRvYjn6Nf
         cHY4ieM4nLxmMbkQKBkeqSUPIEWdv5qE8E9/7DypOCB5TePOh9TKkJZdk+x61tRpGA0h
         OJOQ==
X-Gm-Message-State: APuU4Z/h4CAJuVjg+k3ezwOAsfjgPEmtupLbo4JIUEQe8eCIkdgNQ2dx
	cGHyePRUirvCe0MMFL2efOJ64yCZK4kBVXlBE/Rorn+gjYY1VCvbcuZS4moju45aRh5qb141jha
	Qz+fn
X-Gm-Gg: AZFdTZeQEjeO2GxeAS4IEwicmWy3pccALy0Hy3aEvXa25LryJH8yxfS8Ias6Tjy4JKc
	86R5s3j24NvAOtasGvvkGU+cATzDKarzqIWaUMwTY7ocoSMLv3G+ozrQOG3ST/gjw2QS/uJ6Ebu
	qzkSk6rVr7vC5zuxz4hocpop3cM2ZFnr9vNrABIAJtxt9roGnH76barRT4EiUwJl0cOpXTejdzF
	goJqNgP7VQXiXBLys4kQQH6kfjyb/sDzjAEm1aBYsqPISN6AKfT0wxQcUPR7V9LoiyAyZK+bP6W
	/BgMEZlCIrCFihkfjRSWF79O6qX4qaX6f6prQSfN1aPV++YYK64Qo/OLX1ctZ6C1Vrzyhhe+bf1
	Iz+rA2ZiQtF8MCghFEpRg6iWl4IY68WaPqLf/tYt/mUzUoWhcQXmJr1mbUbZoeMJ5Diq1oJsvna
	szBTZiv7paCbCMwspVe9A2O9EIlJq/NWjcNBGK9q8zycfu5zX1TZ0O9Y2iFz60u7mhsb9dPtfxu
	HjbHdHBhjBHO71F7PApR+6CRfiD51lHmlaHQc8DFfIS/wtSqCzAAeDiftv9TEnXEmTq5Jh0+YOQ
	8hb+8REcsgrSYczTyJaLtbbDyoSizyVAhnT1uhnWfHDGQOxp6DJcWIJ2I5G9yqbGMWYyIiDwZTT
	cjM0gqC9fMvXq4KErG96i/svOV5MDmg0iYsnhPOZn+BmWPkgO/BDaoQ==
X-Received: by 2002:a05:600c:3484:b0:4a2:677:ad8e with SMTP id 5b1f17b1804b1-4bc0ed66388mr111381305e9.34.1796918684219;
        Thu, 10 Dec 2026 08:04:44 -0800 (PST)
Return-Path: <leon.anavi@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4b6dcbsm70465385e9.6.2026.12.10.08.04.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:04:43 -0800 (PST)
From: Leon Anavi <leon.anavi@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>
Subject: [meta-oe][PATCH 1/6] gsoap: Upgrade 2.8.147 -> 2.8.148
Date: Thu, 10 Dec 2026 18:04:36 +0200
Message-ID: <20261210160441.1619112-1-leon.anavi@konsulko.com>
X-Mailer: git-send-email 2.47.3
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 10 Dec 2026 16:04:51 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134310
Content-Type: text/plain; charset="utf-8"

Upgrade to release 2.8.148:

- Update memory block collection and save operations; this update
  updates the saved coallesced destination memory after copying the
  source blocks into, instead of updating the source memory blocks
  before copying, such that source blocks may be released early; this
  fixes a latent logical bug with std::vector<T> deserialization for
  objects T (important note: this latent bug never happens as wsdl2h
  is used to generate source code that never includes std::vector<T>
  for objects of type T, but rather for T*, i.e. (smart) pointers to
  objects of type T to support inheritance (XML extensibility) and
  avoid copying).
- Update soap_new() when used in C++ source code to initialize a
  new context just once through the soap constructor.

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
---
 ...l-signature-on-non-glibc-linux-musl-s.patch | 18 +++++++++---------
 .../{gsoap_2.8.147.bb => gsoap_2.8.148.bb}     |  2 +-
 2 files changed, 10 insertions(+), 10 deletions(-)
 rename meta-oe/recipes-support/gsoap/{gsoap_2.8.147.bb => gsoap_2.8.148.bb} (94%)

diff --git a/meta-oe/recipes-support/gsoap/gsoap/0001-Provide-strtod_l-signature-on-non-glibc-linux-musl-s.patch b/meta-oe/recipes-support/gsoap/gsoap/0001-Provide-strtod_l-signature-on-non-glibc-linux-musl-s.patch
index b64009b6d7..dc0fbc8ebd 100644
--- a/meta-oe/recipes-support/gsoap/gsoap/0001-Provide-strtod_l-signature-on-non-glibc-linux-musl-s.patch
+++ b/meta-oe/recipes-support/gsoap/gsoap/0001-Provide-strtod_l-signature-on-non-glibc-linux-musl-s.patch
@@ -1,4 +1,4 @@
-From 2deca92607b4f399510e7e23c79192ebe3d2d15d Mon Sep 17 00:00:00 2001
+From e4921767213b647068c9c7e9b4f34c5ed8f2e99c Mon Sep 17 00:00:00 2001
 From: Khem Raj <raj.khem@gmail.com>
 Date: Sun, 19 May 2024 17:11:20 -0700
 Subject: [PATCH] Provide strtod_l signature on non-glibc linux ( musl )
@@ -16,7 +16,7 @@ Signed-off-by: Khem Raj <raj.khem@gmail.com>
  2 files changed, 16 insertions(+), 6 deletions(-)
 
 diff --git a/gsoap/stdsoap2.c b/gsoap/stdsoap2.c
-index 554b059..f4fcfd7 100644
+index 4a26aa7..12ed398 100644
 --- a/gsoap/stdsoap2.c
 +++ b/gsoap/stdsoap2.c
 @@ -74,6 +74,11 @@ A commercial use license is available from Genivia, Inc., contact@genivia.com
@@ -31,7 +31,7 @@ index 554b059..f4fcfd7 100644
  #if GSOAP_VERSION != GSOAP_LIB_VERSION
  # error "GSOAP VERSION MISMATCH IN LIBRARY: PLEASE REINSTALL PACKAGE"
  #endif
-@@ -5467,7 +5472,7 @@ tcp_gethostbyname(struct soap *soap, const char *addr, struct hostent *hostent,
+@@ -5489,7 +5494,7 @@ tcp_gethostbyname(struct soap *soap, const char *addr, struct hostent *hostent,
  {
  #if (defined(_AIX43) || defined(TRU64) || defined(HP_UX)) && defined(HAVE_GETHOSTBYNAME_R)
    struct hostent_data ht_data;
@@ -40,7 +40,7 @@ index 554b059..f4fcfd7 100644
    int r;
    char *tmpbuf = soap->tmpbuf;
    size_t tmplen = sizeof(soap->tmpbuf);
-@@ -5500,7 +5505,7 @@ tcp_gethostbyname(struct soap *soap, const char *addr, struct hostent *hostent,
+@@ -5522,7 +5527,7 @@ tcp_gethostbyname(struct soap *soap, const char *addr, struct hostent *hostent,
      hostent = NULL;
      soap->errnum = h_errno;
    }
@@ -49,7 +49,7 @@ index 554b059..f4fcfd7 100644
    while ((r = gethostbyname_r(addr, hostent, tmpbuf, tmplen, &hostent, &soap->errnum)) < 0)
    {
      if (tmpbuf != soap->tmpbuf)
-@@ -23432,7 +23437,7 @@ soap_strerror(struct soap *soap)
+@@ -23463,7 +23468,7 @@ soap_strerror(struct soap *soap)
    {
  #ifndef WIN32
  # ifdef HAVE_STRERROR_R
@@ -59,7 +59,7 @@ index 554b059..f4fcfd7 100644
      if (err != 0)
        soap_strcpy(soap->msgbuf, sizeof(soap->msgbuf), "unknown error");
 diff --git a/gsoap/stdsoap2.cpp b/gsoap/stdsoap2.cpp
-index 554b059..f4fcfd7 100644
+index 4a26aa7..12ed398 100644
 --- a/gsoap/stdsoap2.cpp
 +++ b/gsoap/stdsoap2.cpp
 @@ -74,6 +74,11 @@ A commercial use license is available from Genivia, Inc., contact@genivia.com
@@ -74,7 +74,7 @@ index 554b059..f4fcfd7 100644
  #if GSOAP_VERSION != GSOAP_LIB_VERSION
  # error "GSOAP VERSION MISMATCH IN LIBRARY: PLEASE REINSTALL PACKAGE"
  #endif
-@@ -5467,7 +5472,7 @@ tcp_gethostbyname(struct soap *soap, const char *addr, struct hostent *hostent,
+@@ -5489,7 +5494,7 @@ tcp_gethostbyname(struct soap *soap, const char *addr, struct hostent *hostent,
  {
  #if (defined(_AIX43) || defined(TRU64) || defined(HP_UX)) && defined(HAVE_GETHOSTBYNAME_R)
    struct hostent_data ht_data;
@@ -83,7 +83,7 @@ index 554b059..f4fcfd7 100644
    int r;
    char *tmpbuf = soap->tmpbuf;
    size_t tmplen = sizeof(soap->tmpbuf);
-@@ -5500,7 +5505,7 @@ tcp_gethostbyname(struct soap *soap, const char *addr, struct hostent *hostent,
+@@ -5522,7 +5527,7 @@ tcp_gethostbyname(struct soap *soap, const char *addr, struct hostent *hostent,
      hostent = NULL;
      soap->errnum = h_errno;
    }
@@ -92,7 +92,7 @@ index 554b059..f4fcfd7 100644
    while ((r = gethostbyname_r(addr, hostent, tmpbuf, tmplen, &hostent, &soap->errnum)) < 0)
    {
      if (tmpbuf != soap->tmpbuf)
-@@ -23432,7 +23437,7 @@ soap_strerror(struct soap *soap)
+@@ -23463,7 +23468,7 @@ soap_strerror(struct soap *soap)
    {
  #ifndef WIN32
  # ifdef HAVE_STRERROR_R
diff --git a/meta-oe/recipes-support/gsoap/gsoap_2.8.147.bb b/meta-oe/recipes-support/gsoap/gsoap_2.8.148.bb
similarity index 94%
rename from meta-oe/recipes-support/gsoap/gsoap_2.8.147.bb
rename to meta-oe/recipes-support/gsoap/gsoap_2.8.148.bb
index 797e70ee74..2a9cc3d8a0 100644
--- a/meta-oe/recipes-support/gsoap/gsoap_2.8.147.bb
+++ b/meta-oe/recipes-support/gsoap/gsoap_2.8.148.bb
@@ -7,7 +7,7 @@ LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=7eaf5d4df67c0db38549ba3c714a37d6 \
 
 SRC_URI = "https://prdownloads.sourceforge.net/${BPN}2/${BPN}_${PV}.zip \
            file://0001-Provide-strtod_l-signature-on-non-glibc-linux-musl-s.patch"
-SRC_URI[sha256sum] = "112e92a40e734566f57f782b61e39b4ebbe9049f0f1cae49893272f59dd096e2"
+SRC_URI[sha256sum] = "c3e1ff43df91f2d3915706fa6d756013010d854a751dc80f7f91719ee1e47526"
 
 UPSTREAM_CHECK_URI = "https://sourceforge.net/projects/${BPN}2/files/"
 UPSTREAM_CHECK_REGEX = "${BPN}_(?P<pver>\d+(\.\d+)+)\.zip"
-- 
2.47.3

