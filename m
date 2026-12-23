Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3903.1797998917175414684
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 20:08:37 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=sNSUDBbC;
 spf=pass (domain: gmail.com, ip: 209.85.214.170, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f596345d15so8090345ad.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 20:08:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797998916; x=1798603716; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3sOyN/vBYdB0nH18XIUMIXsU55eW2JRZujQFah7dHTI=;
        b=sNSUDBbCSCDHdExiK/m6u8oJ6jSTil1ZV4OIMeqjn408kKvD9qSSHlanWTon/pJfLa
         xN3hzxCvBCjfP4ljNMXNajAKxJP7Q1pQAkQ1zLd7G1vQhqWEPczSAYsizqxAIQUz06gY
         SJRWN3jq7wogT8a1pKbvp1S+OGTuLZRR9srCInW4w8nThCruiqHIT4MNe802a+tAnqXX
         xRnU4TTzzIttJCXUgWbOCTGpj++moF7NiHHCnbD+/CgIx5NUujUp9riZrdAsJ/xSaHyp
         LwdVS1/LK54Qv9i/RWZNa4DKl2lHgBueYooq3ph7FnOXEYWVmyyXU6leHbi0CCE9qdlI
         8d2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797998916; x=1798603716;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3sOyN/vBYdB0nH18XIUMIXsU55eW2JRZujQFah7dHTI=;
        b=fr/+TUhzDgGKPK/ttKfUiLksk49O2CUcbf1bhVOXA4zX5G4HYvxxIPTwvakj7X6cXv
         s0gqBXSeYnO03t+2YmZfEVH+ZkXTrMmpoO72dRDh96Tkx/edpibrFLYVGbdXVIYzmWS2
         zOKVqwFNX6w0knouUEG+b98lT9iDYTLeZgZWho9M12beAKcpoxAz9/5bKvav8DLrzL1c
         V1Px+GDqg6UdBGy2nEIo1sgEXjvuEinlv24xcKQM5VxP67eNunx2PxxbO74hguCmEjWd
         m/thS2ThMa44ct8yEOF5YrrsoSN5Wlf25cHGimV15SsmwtiimyQIB+HeEXO+2/yilAGy
         3QYA==
X-Gm-Message-State: AB4q+uFZtlazw4TYKBTDuPBlj0CcF1aSX2SlurBa778yIpns1o0bqvs7
	Fa40euDGoIGGKQb/Xtn+XWonSAmbeAFgewDziabdFR8srPHy76BylxOHXW9AFg==
X-Gm-Gg: AZFdTZfoKUa+c90/g3OqYj3k1MLPMqVe1MFCYJQGDuvAqpH7LuNDs/IW5UbCvJ6Owcr
	kXt3NrP86dJnGZ8/cXjQhCSWPjuzmG++OMHVOhrenyZpsiWtDYwt1tsCvmHboXn9i/iBu0IfXiy
	DNB4wVloXGYXCHijCvlQbB+TmsekpRe8X5jaVEPmQ3OZwY0R5Vg5H/6157YBgwUsNvRs7BV4YPo
	u05yzyH3pUVCpQSdadRGHTXeOaud4RXd+lQs2aNxZDlLK2IwhBIbr9O9I2eygRDCpzerPGwyPUy
	kK5pDV7blkBE99XknvCXnos5RsWSpeTfUq88QK8tdU84LQA4V7aBYBqcdkCooFmgkAGxh5GSpVD
	VXpKPqm9nbGPN6Qkie4xe2g+rp5DlZRYP7n4toqAS236mh/KjFvuVB8V5HQ3FNyV3KA2hG3p440
	XFHdVAcqnQgSBfGL59uCTkbebKZzUikbi1Jrg08GOXy16UVjukCwBTpwqmMtN+wl2B+mVqkIV1b
	VUjYC/JPVBEvlDSWo5c//HJC0Nlk9ITM7j5lymEu5hKdrWVVyAoj/Wxn4l9dKWliTcLxbPRciEg
	fxyH6vxhur0ppz14oywFj1jT9IesoVe1wEVj+bYqjBnM8UoqQMUOjtVDYPRW43l7+7+ltw6E6Ox
	q/9cX0X/d9Drb/J7a6oLEwfGjnMWD0zujbV3yOqV3+nelBw==
X-Received: by 2002:a17:903:298b:b0:2f7:645d:d0dc with SMTP id d9443c01a7336-2f772371773mr34467615ad.52.1797998916488;
        Tue, 22 Dec 2026 20:08:36 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.17])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a50fcf3sm81808485ad.52.2026.12.22.20.08.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 20:08:35 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>,
	Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-python][blacksail][PATCH 19/39] python3-gevent: Upgrade 26.8.0 -> 26.9.0
Date: Wed, 23 Dec 2026 17:07:13 +1300
Message-ID: <20261223040733.814184-19-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223040733.814184-1-ankur.tyagi85@gmail.com>
References: <20261223040733.814184-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 04:08:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134912
Content-Type: text/plain; charset="utf-8"

From: Leon Anavi <leon.anavi@konsulko.com>

Upgrade to release 26.9.0:

- Fix gevent.event.AsyncResult re-raising an exception with a
  traceback that kept growing by the frames of every previous get()
  call, instead of starting fresh from the traceback captured when
  set_exception() was called.
- Make gevent's file objects properly report the full mode string.
  Previously a ‘b’ or ‘t’ suffix could be missing.
- ThreadPool workers no longer call the profile and trace setters
  when no hooks are configured. This matches threading.Thread and
  avoids unnecessary PEP 578 audit events and thread coordination.
- An exception while preparing a ThreadPool worker to run a task,
  such as an audit hook rejecting sys.setprofile(), no longer
  leaves the caller blocked or leaks a pool slot. The exception is
  raised in the greenlet waiting on apply() or spawn(), and the
  failed worker is replaced if other tasks are waiting.

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit cf831235d8dd7321de76ccb162b39c22ec26aab2)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../0001-_setuputils.py-Do-not-add-sys_inc_dir.patch          | 4 ++--
 .../{python3-gevent_26.8.0.bb => python3-gevent_26.9.0.bb}    | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)
 rename meta-python/recipes-devtools/python/{python3-gevent_26.8.0.bb => python3-gevent_26.9.0.bb} (94%)

diff --git a/meta-python/recipes-devtools/python/python3-gevent/0001-_setuputils.py-Do-not-add-sys_inc_dir.patch b/meta-python/recipes-devtools/python/python3-gevent/0001-_setuputils.py-Do-not-add-sys_inc_dir.patch
index 68ef5d6d9a..02dd01a33f 100644
--- a/meta-python/recipes-devtools/python/python3-gevent/0001-_setuputils.py-Do-not-add-sys_inc_dir.patch
+++ b/meta-python/recipes-devtools/python/python3-gevent/0001-_setuputils.py-Do-not-add-sys_inc_dir.patch
@@ -1,4 +1,4 @@
-From 21b8f74c3d0006c80549452743d50e6f012aa7ef Mon Sep 17 00:00:00 2001
+From f3d1cf5b05decc4554676dcba5eb831cd404729b Mon Sep 17 00:00:00 2001
 From: Khem Raj <raj.khem@gmail.com>
 Date: Tue, 11 Oct 2022 17:37:01 -0700
 Subject: [PATCH] _setuputils.py: Do not add sys_inc_dir
@@ -15,7 +15,7 @@ Signed-off-by: Khem Raj <raj.khem@gmail.com>
  1 file changed, 1 insertion(+), 2 deletions(-)
 
 diff --git a/_setuputils.py b/_setuputils.py
-index 4c25e00..23fdfe1 100644
+index 652ebc8..53980e5 100644
 --- a/_setuputils.py
 +++ b/_setuputils.py
 @@ -164,7 +164,6 @@ def get_include_dirs(*extra_paths):
diff --git a/meta-python/recipes-devtools/python/python3-gevent_26.8.0.bb b/meta-python/recipes-devtools/python/python3-gevent_26.9.0.bb
similarity index 94%
rename from meta-python/recipes-devtools/python/python3-gevent_26.8.0.bb
rename to meta-python/recipes-devtools/python/python3-gevent_26.9.0.bb
index 3207dc351b..c7b1a7bf3d 100644
--- a/meta-python/recipes-devtools/python/python3-gevent_26.8.0.bb
+++ b/meta-python/recipes-devtools/python/python3-gevent_26.9.0.bb
@@ -15,7 +15,7 @@ RDEPENDS:${PN} = "python3-greenlet \
 
 SRC_URI += "file://0001-_setuputils.py-Do-not-add-sys_inc_dir.patch"
 
-SRC_URI[sha256sum] = "96039f41bbde6dcd72559e5ffbd408a04f46774b47d991d4cf032da8fa79e5a0"
+SRC_URI[sha256sum] = "4dd4703d71737a456c1c9df5cd43a82934e5b10c87549caa02495f487d1ef0b1"
 
 CVE_PRODUCT = "gevent"
 
