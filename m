Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3879.1797998920176955406
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 20:08:40 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=kl6MOsfw;
 spf=pass (domain: gmail.com, ip: 209.85.214.178, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f47a86637fso8936075ad.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 20:08:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797998919; x=1798603719; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3ngEHZArPfDStOq8mSn1R0nQX2FfHVzl4iBoRsBwChI=;
        b=kl6MOsfwOKAHwqijzcAQ9SLSDC0tNjfa8+zsGl6gd28qdBfTvEU+5m9DS5DKvHE5oX
         3l+JdsDKPZjpEHhm8Ypwkjbe5BxF1JtKVkXqUwTgQ62pz6RkFYDjo1myyfr0OcYWW8mv
         WObdlUQ+Vz6yqyrC+/GI3E0bH1+BFYCz163xz1yo4N2wInf2AkInf9pmBLZsVm/5mwrv
         MCB63MVv9qkj8kcZt2AEKEzHNL6rli8/jhGNuQbusBY8XuiBAyWrcwFY0vnHJClTxhGh
         LIP32qs6XHg5D3X69SVJbBVwsSmjDoJxlHlJEVkxdO8Qo3YcugrqvuQsS5JPosYM4DIt
         nlnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797998919; x=1798603719;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3ngEHZArPfDStOq8mSn1R0nQX2FfHVzl4iBoRsBwChI=;
        b=HjnnY8TP5D35g1pK2hDou+DoWZKPb7Ykr1RMFqOn7PbI24IQoU4gyR8U/FqKCooYZ4
         kPJW6qgfyKQwvGGm1nq44H52COXb6WExyW35l7Jy6MnZ4AepKSJ1kByYugg3AaKV/Ll5
         TBk54pplkn1tKA8NfwfrrK7KT1DtK1BwGD4cLCy1RCO8wtKKlN3bpcokVqCw5lpxH7Vy
         mNUVYe5zmo3LeOHq94n2GsohD2tgzZXwimIFIbmy9hlrR92+eYF1N2du6YmqB2Fd9h9n
         Ybo5PFc966aD0PWBal+zm2VqBFp2MC8HDCJhvApM8G0pu6OL/a2aaKEiYmeof2jYzrlr
         mTNw==
X-Gm-Message-State: AB4q+uH54FHYDMMz0HUFRFpAwVfgN7u+GNTW5XRIoeYpgfoGCq0+QM1F
	q+1BlUjtV0l1XCjVNbE9out1hQag4xvAHwecAMm2N6+9EtFnZvlN90fitWpHQQ==
X-Gm-Gg: AZFdTZefTemAwPDzujMTEmdc6dKVeRpt4Hry+HRdPxF4a9u472B9UpjzGw1YvCprui8
	xIHSgfEisYs0LV/PO8biGppe1pS8TEwfSRL8ZcLf/2+0tY2H+eTAgo5nmAtQQt+xucsRIrPHW7+
	fk7VG3F8kuJenuVLHZoJKpTlGc11ME9JrkIqcEjx0E8eunHHVUUzs1WhhfqMcvYq9BDaUO4kMFv
	pvWJjc8a0MyaCJgRakVEMY0o+kyeA5w8befVqNCxJHJ6bxAHOgr5NiZsqKd/XRtHzTkrPJrXxDM
	Hdlk3BRafUb4TXpaP2ijVC8IkldMjtEOST42fdLDODxba730npr1cfxUK/NWqpsuS88+94aYyKD
	qE9Zj+aUAXdwGxtJgT8LoVdsC6iaP2aaeXfl0bzmJpKkQidDob2hekM5dD+JiPaT8k88Tjf0VdN
	tj4oeH9rhar3OtwXnyMDkBiBDWF4qkqy/K4J3+/9tztDbIy+g75L3v4VEIEtIwIKACC74vpTnVb
	nCDkzcK7N+oAiK79kSvnFhNyK5/IdfJ5tMKSJhnc3AnclMWgwDSP44NN5AW9FR1qXzwc7AGvCIg
	G+P6aNvVr80zY3K3L1zc/SwQMbyfjrtA7FHbveypRjUaepK+NAUlYF6zneZkzmx+mt/4j97yX/t
	1Tfffm01UWCOufgZ9AXK9tGHU6gWBZh9S3wv03cSGwMIMEQ==
X-Received: by 2002:a17:902:e804:b0:2f7:1b60:cc16 with SMTP id d9443c01a7336-2f77210a838mr37963455ad.6.1797998919589;
        Tue, 22 Dec 2026 20:08:39 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.17])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a50fcf3sm81808485ad.52.2026.12.22.20.08.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 20:08:39 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>,
	Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-python][blacksail][PATCH 20/39] python3-eventlet: Upgrade 0.41.2 -> 0.41.3
Date: Wed, 23 Dec 2026 17:07:14 +1300
Message-ID: <20261223040733.814184-20-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223040733.814184-1-ankur.tyagi85@gmail.com>
References: <20261223040733.814184-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 04:08:46 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134913
Content-Type: text/plain; charset="utf-8"

From: Leon Anavi <leon.anavi@konsulko.com>

Upgrade to release 0.41.3:

- wsgi: Raise a clear error for non-latin-1 WSGI response headers

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 9bffd662978b00df0355b3d747e5006ab2aa44ec)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../d19ad6cc086684ee74db250f5fd35227c98e678a.patch       | 9 +++------
 ...on3-eventlet_0.41.2.bb => python3-eventlet_0.41.3.bb} | 2 +-
 2 files changed, 4 insertions(+), 7 deletions(-)
 rename meta-python/recipes-devtools/python/{python3-eventlet_0.41.2.bb => python3-eventlet_0.41.3.bb} (85%)

diff --git a/meta-python/recipes-devtools/python/python3-eventlet/d19ad6cc086684ee74db250f5fd35227c98e678a.patch b/meta-python/recipes-devtools/python/python3-eventlet/d19ad6cc086684ee74db250f5fd35227c98e678a.patch
index fd0fc91d25..5b4b2b9aee 100644
--- a/meta-python/recipes-devtools/python/python3-eventlet/d19ad6cc086684ee74db250f5fd35227c98e678a.patch
+++ b/meta-python/recipes-devtools/python/python3-eventlet/d19ad6cc086684ee74db250f5fd35227c98e678a.patch
@@ -1,4 +1,4 @@
-From d19ad6cc086684ee74db250f5fd35227c98e678a Mon Sep 17 00:00:00 2001
+From 5a25c6991b51c58e8cbf54f1b7c1e2fd80e7c39a Mon Sep 17 00:00:00 2001
 From: =?UTF-8?q?Miro=20Hron=C4=8Dok?= <miro@hroncok.cz>
 Date: Thu, 6 Jun 2024 10:29:29 +0200
 Subject: [PATCH] Add new thread attributes from Python 3.13
@@ -11,10 +11,10 @@ Signed-off-by: Khem Raj <raj.khem@gmail.com>
  1 file changed, 7 insertions(+)
 
 diff --git a/eventlet/green/thread.py b/eventlet/green/thread.py
-index 224cd1c..c70c9e8 100644
+index 98baf22..2651710 100644
 --- a/eventlet/green/thread.py
 +++ b/eventlet/green/thread.py
-@@ -174,5 +174,12 @@ from eventlet.corolocal import local as _local
+@@ -179,5 +179,12 @@ from eventlet.corolocal import local as _local
  if hasattr(__thread, 'daemon_threads_allowed'):
      daemon_threads_allowed = __thread.daemon_threads_allowed
  
@@ -27,6 +27,3 @@ index 224cd1c..c70c9e8 100644
 +
  if hasattr(__thread, '_shutdown'):
      _shutdown = __thread._shutdown
--- 
-2.43.0
-
diff --git a/meta-python/recipes-devtools/python/python3-eventlet_0.41.2.bb b/meta-python/recipes-devtools/python/python3-eventlet_0.41.3.bb
similarity index 85%
rename from meta-python/recipes-devtools/python/python3-eventlet_0.41.2.bb
rename to meta-python/recipes-devtools/python/python3-eventlet_0.41.3.bb
index 67a69b1478..cc003096d0 100644
--- a/meta-python/recipes-devtools/python/python3-eventlet_0.41.2.bb
+++ b/meta-python/recipes-devtools/python/python3-eventlet_0.41.3.bb
@@ -5,7 +5,7 @@ LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=56472ad6de4caf50e05332a34b66e778"
 
 SRC_URI += "file://d19ad6cc086684ee74db250f5fd35227c98e678a.patch"
-SRC_URI[sha256sum] = "721b86b77fca33a735598292022ac6feef99747bf48f52defdada6b572acd5af"
+SRC_URI[sha256sum] = "66d1883f276e94d040d007e99d7085e6aa5f2738c5b8783d165a137050dc8fb6"
 
 CVE_PRODUCT = "eventlet"
 
