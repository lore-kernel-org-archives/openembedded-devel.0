Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.38705.1798270095921999494
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 25 Dec 2026 23:28:15 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=M3g86yFP;
 spf=pass (domain: gmail.com, ip: 74.125.82.41, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b7839816d1so3979405c88.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 25 Dec 2026 23:28:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798270095; x=1798874895; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=u6ccKjTCokYTuLCTNbqUTYp/RXedY/JCbIz2l20zFPQ=;
        b=M3g86yFPSgluitPThxmsYitr3BTYTo4ji4GV+TgbV+qN48WtdAn0OrBLoF+rQFm2HU
         I8tBkosLvnfLUtPEzQxJ0qQpZbxFTRm7CtwfCWOLWMAdXIoDsGUzOo8VznnZB0OdaV4O
         iwCeCyLgnkrf96vyb9Bh6tdCkw55qkvLrNrn5moprY60eXVAKS98P8bcMsi7yCz6Arz6
         sZGtG3z40JYTZTXDL828KNopHzVX3jH6skDqQKAd/VJprEJVQFnZjTN0rCXR+PVbM6V4
         uHF68Ir7GLML5O2rC/zI1Is2p5vRKyleRZEe0ntK+Od84jgudbwePrXwsADpYZ4dlX6y
         XhtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798270095; x=1798874895;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=u6ccKjTCokYTuLCTNbqUTYp/RXedY/JCbIz2l20zFPQ=;
        b=M+3atrqiIyfCiU69ufMmZGxNq2YVOAvWB5FAcASiR+aqXVbXlQR7OrrhWLN60p0JpI
         vicmwtIf9tl0QL2fCniSY43NRgplKfKKvPYWCqXM+EECsg0cfnjAHjlNGDIXvvMHurqm
         wnqXbxIrbO0dOZPU4OPUnR2lbG2Rh/kEKsWEhD94wG39wiHZ6t4hNsyB2vRbSkhhxM0A
         K+YHZjGupxrmGXK0xhiXbXmpMCf8/iXpp3RG7+A7KlefeF6ciWgSiPDJG7rgMNYQu0gJ
         PQ+jf5bKuu7lwg/qIgucAqZ/sDGDuOOQKFDHa6UF+5bi69USxee1+Ci5YUaB8ao1pJAg
         6+Pw==
X-Gm-Message-State: AB4q+uGDDR/7h+22UXFHFo0J4NVYFCRV4PFUosj8tAltQF1mk6g92ubl
	hqDwMhkT2AEmdQQQX5/xg4O1pOwOccfS8acDHEfGL/hJ1c1K4sf/WRJ3kKMF2nmXSps=
X-Gm-Gg: AZFdTZdi3lDpXdUiMVr8G0F2km7Rg5lotT/srZsJjNUBfqQfkGUPvhGeeuEHgLFQ0s+
	/eHOIQHsi+QnPd1k5uBKAW7E/hmy9sRlKacZpcFSU5QqtpWiozQv0MI/+fbPWS+WP7JplbRPUHP
	x+B8YnCFZk4ewyUEuIxnt02v/5LVWGfDYuhC4nVePHUwLxFh1nH9NKSNTDQ5nxXo2XuySB4C9Dk
	fGjCfVy8qbxRK0M+kRctLez+Aq286zPJ4Mw2YC6PVzTcXxahZk70pZ2iG/iZETypONfvkITC0Rk
	wVyiGDepn5PXCoB8rst0RGqfYl//7qQ9bMEHTjI/WWHyQzbpbbX0z6TB4dMplWsR6oNAWAXrdVf
	jwhvmhYt26hHRHnSTVjnrQCT84JW4vxwFGjb+Z16bwBJf0u5b7gGpCjwA6FLgZTHWH7XukMCxYN
	UNLVJHmGV42w9xFwSkxMMTs/kisQ3fVzShg+7qtU1yb7IBBMwBbLU0AC1vlHaB/EQgOTzuElelL
	HyEaxHnhjg/16HxppuOthZkxyFifhcb8ITlT8Dy3elN3lliBruSxblKUeBqMt5/Q1Zc8vQ8J5rd
	amHH08zFzPpPhn6QINByVnZCiOXUNAKXygvQRwaRS2HgraLJCe95UxrVnX3OGXZfw/WToDub2AO
	0GgGOZuKePZqJVXKJ34FZAjlykb3yGqJIg/O03xZqcxnhzG3JnIno0y4DWOTIdt0ghz2omQGTrZ
	wYIaWUWNaNt5cqWVwFzENfCEvxSiEVsi7dqMoJj+noAGnTmGFn0rFuAtkKnq8rSyedRSrRPyT6W
	aVR4xSI2PZYpyxRAXpC7m6pMgcTxW9jZVtCyHsM8JAXbYrlHAY9uQFLWiIoh35muhVlRSoMpBpp
	EpJ2PKlxT9M0GMi7DJpgTu0puQ==
X-Received: by 2002:a05:7300:fb85:b0:38a:c08d:78ea with SMTP id 5a478bee46e88-38b27b00436mr20951900eec.32.1798270095306;
        Fri, 25 Dec 2026 23:28:15 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d20786ef2sm20604021eec.7.2026.12.25.23.28.14
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 23:28:14 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 14/22] python3-pycurl: Skip ptests which cannot run on the target
Date: Fri, 25 Dec 2026 23:27:51 -0800
Message-ID: <20261226072759.648047-15-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261226072759.648047-1-khem.raj@oss.qualcomm.com>
References: <20261226072759.648047-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 26 Dec 2026 07:28:20 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135071
Content-Type: text/plain; charset="utf-8"

libcurl is built without tftp and smtp, and the setup tests need
curl-config and libraries built by the test Makefile.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../recipes-devtools/python/python3-pycurl/run-ptest | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/meta-python/recipes-devtools/python/python3-pycurl/run-ptest b/meta-python/recipes-devtools/python/python3-pycurl/run-ptest
index 8d2017d39c..856a4fa588 100644
--- a/meta-python/recipes-devtools/python/python3-pycurl/run-ptest
+++ b/meta-python/recipes-devtools/python/python3-pycurl/run-ptest
@@ -1,3 +1,13 @@
 #!/bin/sh
 
-pytest --automake
+# libcurl is built without tftp and smtp, and the setup tests need curl-config
+# and libraries built by the test Makefile
+pytest --automake \
+    --deselect tests/option_constants_test.py::test_tftp_blksize_setopt \
+    --deselect tests/option_constants_test.py::test_mail_from \
+    --deselect tests/option_constants_test.py::test_mail_rcpt \
+    --deselect tests/option_constants_test.py::test_mail_auth \
+    --deselect tests/setup_test.py::SetupTest::test_libcurl_ssl_gnutls \
+    --deselect tests/setup_test.py::SetupTest::test_libcurl_ssl_nss \
+    --deselect tests/setup_test.py::SetupTest::test_libcurl_ssl_openssl \
+    --deselect tests/setup_test.py::SetupTest::test_sanity_check
