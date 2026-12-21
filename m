Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.47407.1797848305685690306
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 21 Dec 2026 02:18:25 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=YbmdE93/;
 spf=pass (domain: gmail.com, ip: 209.85.215.180, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ce420ef6a49so754941a12.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 02:18:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797848305; x=1798453105; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=btqpEusFVBLB4jTXYcOBYP94GuI64H8+Ov1MdBRvv6o=;
        b=YbmdE93/AeqxLYmhUo8A8dnfseuYdBmMhA4wU0VdDXLjBqY6dW4lAqdyO/PF4aBTBs
         +BBXprm3+dxPoAWjjNsMn+NeAdY6pVCkZ4RAEeLFuP5k38pzkDLLX7dMH95WGl4N3kzC
         F6ue42E7z7YO6+h90jaP/flWJjOjXzTLANfFA+5eaO0dJZieLUBRQmvQiUgfI6ixKWBj
         sLdHJZgY6kd+sUNsok8xIzCY4iRm+CrIJT5fiv+GN5S4rTtFzarbvoHs+80MH6IlvYSs
         xqnYkJDxA/5z4xtysReUYB2mcxQPPUd0EDqSmglXlFNbe0bhyYSA9X1+ROo67dTFLNrc
         9xHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848305; x=1798453105;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=btqpEusFVBLB4jTXYcOBYP94GuI64H8+Ov1MdBRvv6o=;
        b=VCYEpJ9/abVM1y9cr5+aT7yS5LssSppyXNWWGGXUm7emb64fX+Ziobi51NjPx9TuYL
         aisrwO14lDqzhqgo3NIDifnWaL7ujHdSRLUt8YLQLBRzSh8bo2l1+0cA/mVaGPzBgsAX
         wbULv49dyPgHlqpxdx6nIV50MSYQKQ85yT3U+dFUXofDByzAyB/zNnusLiIVn+VfR4RQ
         a/V7L5klsmttJej3KgjVwiZpYWfKcuSF7ceioWVIrg0CVptNnSRG4zvG1K5xPE+LcO9b
         YmNtJAHU3kfj7eLlt12C21qCu9kKWMQvYWy41I7zxSjJ6cpXlx/jR9iDIYSXttv1H4dl
         ydWw==
X-Gm-Message-State: AB4q+uFNmqarMtyIC6hjEDs/DwW3H+t22ocklPi3aQyq3iEgekrhJs/9
	XnecEwhOu/xJw79YXCr555jWQyOgcqUdYsYPDfYxvihFyK8z+YxWJUg2gbbacg==
X-Gm-Gg: AZFdTZcBqccDI8NxhXHH6DcraiagZq3VO3e4kOzE+QeZKVUbuPpO2t5BTpG/R9uKge6
	J9Gam7lqV/DxoBT7u0i6u5hC+eZsbbwH8Xaru7MG252FM80Edu4PTooCyi52C26vzeXkD3OLTmW
	TJwu0TUmQj79Bqo2o8OKVnX7/k4dYaAL0qXkZCo/houkD+q2JniwwzvFoPje6RYEjI/wTIfvq3R
	Gw9njoL0bHi8rkNDf8AaiLMsIStw0w6xbYAeTjKk3dOETWZ253+fjNAhu2vrqDUUx5MMRFYdwCE
	EHO9i+MG0BpD5NIbjOMJLu5fQd+WvbSOYjzTrvQQ6mFMTJzat5nLoC5NSzkZ2y3T8jrLRbcqHFe
	X5ViSuX3qlmskKRYb8aH5lNrvithMBf9BotD1+s2BdaeDn/Z2yqlvgtGcW5UjxBAqfJrmgjKblw
	cqOi1Zvyj2oNMGYelMp5GH4YQlVs8dEM3XzU7DDHlPABSdKJXV5CvhzjygfNsTY8+7Ad94r9YTP
	F6U1Z8+1/5zG2ZDgobFnWYmbjGSYbT0fzhZWYkYx1E17UIzET9cg6zYDgo00zLvpe5On/aYYdLF
	GKwcSleP5ky8ACXDTlWC/V4ZXyVPikVzZ2QwXRWBPiwD/QpBAecn6tniQk/oG/m2L6Eh/m6YN+k
	NqfOvQrP+kMDSd6o3w2t8Q4ub7AeZQ9tAW8vluZWdJiLMltipKl/s113hedM87A8JEw==
X-Received: by 2002:a05:6a20:2593:b0:427:935d:3c8d with SMTP id adf61e73a8af0-42c3f3711a8mr5209810637.51.1797848305111;
        Mon, 21 Dec 2026 02:18:25 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.17])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d143acbsm5374566a12.11.2026.12.21.02.18.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 02:18:24 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-networking][blacksail][PATCH 15/25] libiec61850: Upgrade 1.6.2.1 -> 1.6.3
Date: Mon, 21 Dec 2026 23:17:25 +1300
Message-ID: <20261221101736.2032361-15-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221101736.2032361-1-ankur.tyagi85@gmail.com>
References: <20261221101736.2032361-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 10:18:27 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134746
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

Security and bug fix release:
- MMS server: ACSE authentication bypass with an AARE message
  (LIB61850-693), out-of-bounds reads in the object name parser.
- R-Session: signature check bypass via algorithm overwrite during key
  lookup (LIB61850-680), wrong HMAC-SHA256 signature length, unchecked
  allocations and key access races (LIB61850-696).
- IED server: crash when writing a whole RCB structure (LIB61850-694),
  use-after-free with association-specific datasets (LIB61850-695),
  report handling data races and deadlocks (LIB61850-701).
- Client: get-named-variable-list response parser fixes, connect state
  race (LIB61850-702), teardown deadlock (LIB61850-688).
- Reject control objects with arrays in ctlVal (LIB61850-699).

Add UPSTREAM_CHECK_GITTAGREGEX for the vX.Y.Z release tags.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit eb4a0f32a721c9e9f936e742df939e8c1d8864a9)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../{libiec61850_1.6.2.1.bb => libiec61850_1.6.3.bb}          | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)
 rename meta-networking/recipes-connectivity/libiec61850/{libiec61850_1.6.2.1.bb => libiec61850_1.6.3.bb} (93%)

diff --git a/meta-networking/recipes-connectivity/libiec61850/libiec61850_1.6.2.1.bb b/meta-networking/recipes-connectivity/libiec61850/libiec61850_1.6.3.bb
similarity index 93%
rename from meta-networking/recipes-connectivity/libiec61850/libiec61850_1.6.2.1.bb
rename to meta-networking/recipes-connectivity/libiec61850/libiec61850_1.6.3.bb
index 53f30b9fb0..e14956d315 100644
--- a/meta-networking/recipes-connectivity/libiec61850/libiec61850_1.6.2.1.bb
+++ b/meta-networking/recipes-connectivity/libiec61850/libiec61850_1.6.3.bb
@@ -12,12 +12,14 @@ HOMEPAGE = "http://libiec61850.com"
 SECTION = "console/network"
 LICENSE = "GPL-3.0-only"
 LIC_FILES_CHKSUM = "file://COPYING;md5=d32239bcb673463ab874e80d47fae504"
-SRCREV = "6e7a603c771d6124cd3cafea7ec38b7e0f2e7aaf"
+SRCREV = "852d5ec6b7b434e9c7ddd1869a1959482cbe41a8"
 
 SRC_URI = "git://github.com/mz-automation/${BPN}.git;branch=v1.6_develop;protocol=https;tag=v${PV} \
            file://0001-pyiec61850-Use-CMAKE_INSTALL_LIBDIR-from-GNUInstallD.patch \
 "
 
+UPSTREAM_CHECK_GITTAGREGEX = "^v(?P<pver>\d+(\.\d+)+)$"
+
 
 inherit cmake pkgconfig siteinfo
 inherit_defer ${@bb.utils.contains('PACKAGECONFIG', 'python', 'python3-dir python3native python3targetconfig', '', d)}
