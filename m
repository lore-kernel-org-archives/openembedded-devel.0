Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.95968.1797323178358919282
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 15 Dec 2026 00:26:18 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@mvista.com header.s=google header.b=bOdGCsPu;
 spf=pass (domain: mvista.com, ip: 209.85.214.173, mailfrom: vanusuri@mvista.com)
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f03eeda984so3408015ad.2
        for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 00:26:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mvista.com; s=google; t=1797323178; x=1797927978; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qcMuxx0UKV+QCx4Vy9U03WGmtJjBi73kUgpVQruI860=;
        b=bOdGCsPuIC5yQfgVA58Ghd/YU6mN9/SLAv0umfXtLbQn/+Etde/6xFzj84sIT4nEvV
         J6j1UBA+EtA6kv7R6eRnQbS1Qo98WplSRa8cjdk7kWUoGdiDV4LMSu2EvA61HXxfyILV
         R5hU47EPAmN3RYPsjHDq0xCtXwXdq25rZ1ihk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797323178; x=1797927978;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qcMuxx0UKV+QCx4Vy9U03WGmtJjBi73kUgpVQruI860=;
        b=s2MhdqIBKFmK38VknbVyy5JmcSr0OKrnvnD6hUkgCupJqsbWLX2kHRK2814sowDdnK
         6kmgW+6KOmkUKZYitIMcigPNxa/GPAwoMz0XLtY4N7ZYgXK74NajhPIALRCm2CAWPEpQ
         x8k2ZEPU6a4zO54LkOmj0dRmTJpWaCYrrFC58bRxstvptoC07obinradfH2IUaGqRDfb
         jMza1rc7sl7NVgyWsDzob2/TEPSWvxtB0gVNKXXvYwojB2UnwAjEgCqPZiof82fTbijB
         XfQTffB7Re7roPsyrJk00sUBDto92/SH2+KGS0o/Q1bHNtTBKDBKglzxH4A9gYC9ryDs
         +lmw==
X-Gm-Message-State: AB4q+uGO1W+co8BrvmOUF4AMqjVipGDKgrzZzfijU3luvuS1l3UufiPw
	KCk8HK08LHOECIaqokOji9qKoGPH3Q2PnrEokyW7ZjdgMv8eS2Ofuj+uvKxXaalTco3LxB7miqw
	tgJwn
X-Gm-Gg: AZFdTZdYb/scjYTdS5kEZ/FQ/Ybps2QP1UCuhuqJpP2wDpCBGd/Y4XgsEmhzyVxizjQ
	Y/0tJHo8mtEH5Lu1CRVi6UpPeqDVeqiI+aTrmGukopPqcLWi/5RgPmVodgq/WAAemSSx7uFwUCR
	nZlvUTkaTbjk/yZmpJGapubasv59K1SDXm4zb6sJTuEv2S3+9/Snvh2G0tVlwUp1BNF519ZJmDG
	DVaXXCb7glvohO05P5Ny76/qTfuekr0KcohMH6+AeSj98MMxJB22WEre8xfFZF7d14g/k20vI22
	dSDoj+ApgQa0PLFN16dwFOJP4tFODwQ/rUhaQJYoHWOftTxw/sFZZtCj2g3tfWdnV9G5sUGTiuo
	fbhJnXcxkgrUYQY7q1oAqK3DoO6r18gXbXU7aNgTDMSFx3xuLXL4v7EaBFTG+W3emiS3fmYr9ie
	Ldskg9eA8RQXgtwAkwhqYAYzoFAXXLrPEbiKBIT32qfqhYwnTP5TJx5DHGjJWaM4I0Z4TwpsKxR
	yFsgn9+Z/hXWpK+Jl/OPVVRMnLQtbJUy/z5ykQezmJAab2uaI2X/Pv4rZrdIoGGN07OVgNbNRjb
	SyfRaf2JucwlaWLIKgA5nG74E+uoWp4JKKmDKjaYNsAKIMp9BItDlw==
X-Received: by 2002:a17:902:db09:b0:2f0:a586:81d9 with SMTP id d9443c01a7336-2f4a93e1fdcmr78450895ad.50.1797323177613;
        Tue, 15 Dec 2026 00:26:17 -0800 (PST)
Return-Path: <vanusuri@mvista.com>
Received: from atlas.mvista.com ([182.74.28.237])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a293cbsm11244775ad.16.2026.12.15.00.26.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:26:16 -0800 (PST)
From: Vijay Anusuri <vanusuri@mvista.com>
To: openembedded-devel@lists.openembedded.org
Cc: Vijay Anusuri <vanusuri@mvista.com>
Subject: [oe][meta-oe][scarthgap][patch] rsyslog: Fix CVE-2026-78002
Date: Tue, 15 Dec 2026 08:26:08 +0000
Message-Id: <20261215082608.214580-1-vanusuri@mvista.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 08:26:28 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134456
Content-Type: text/plain; charset="utf-8"

Pick patch according to [2]

[1] https://github.com/rsyslog/rsyslog/security/advisories/GHSA-g72f-gc6v-f2w3
[2] https://security-tracker.debian.org/tracker/CVE-2026-78002

Signed-off-by: Vijay Anusuri <vanusuri@mvista.com>
---
 .../rsyslog/rsyslog/CVE-2026-78002.patch      | 50 +++++++++++++++++++
 .../rsyslog/rsyslog_8.2402.0.bb               |  1 +
 2 files changed, 51 insertions(+)
 create mode 100644 meta-oe/recipes-extended/rsyslog/rsyslog/CVE-2026-78002.patch

diff --git a/meta-oe/recipes-extended/rsyslog/rsyslog/CVE-2026-78002.patch b/meta-oe/recipes-extended/rsyslog/rsyslog/CVE-2026-78002.patch
new file mode 100644
index 0000000000..5133384502
--- /dev/null
+++ b/meta-oe/recipes-extended/rsyslog/rsyslog/CVE-2026-78002.patch
@@ -0,0 +1,50 @@
+From 667e3f61aec5ee02c5c2ee6f0f8accf6fe4301a9 Mon Sep 17 00:00:00 2001
+From: Rainer Gerhards <rgerhards@adiscon.com>
+Date: Thu, 20 Aug 2026 15:53:16 +0200
+Subject: [PATCH] rainerscript: align replace sizing rewind
+
+Why:
+The sizing pass skipped a candidate match that the copy pass replaced.
+
+Impact:
+Overlapping partial matches now receive a correctly sized output string.
+
+Before/After:
+Before, the two passes resumed at different source offsets; after, both
+resume at the same offset.
+
+Technical Overview:
+Make the sizing pass rewind both its source index and tentative output
+length by the full failed partial-match length. This mirrors the copy
+pass
+and ensures that every replacement counted is also written exactly once.
+The change preserves the existing empty-find, replacement, and trailing
+partial-match behavior.
+
+With the help of AI-Agents: Codex
+
+Upstream-Status: Backport [https://github.com/rsyslog/rsyslog/commit/667e3f61aec5ee02c5c2ee6f0f8accf6fe4301a9]
+CVE: CVE-2026-78002
+Signed-off-by: Vijay Anusuri <vanusuri@mvista.com>
+---
+ grammar/rainerscript.c | 4 ++--
+ 1 file changed, 2 insertions(+), 2 deletions(-)
+
+diff --git a/grammar/rainerscript.c b/grammar/rainerscript.c
+index 69d0b38..29afa7c 100644
+--- a/grammar/rainerscript.c
++++ b/grammar/rainerscript.c
+@@ -1760,8 +1760,8 @@ doFuncReplace(struct svar *__restrict__ const operandVal, struct svar *__restric
+ 		if (src_buff[i] == find[j]) {
+ 			j++;
+ 		} else if (j > 0) {
+-			i -= (j - 1);
+-			lDst -= (j - 1);
++			i -= j;
++			lDst -= j;
+ 			j = 0;
+ 		}
+ 	}
+-- 
+2.34.1
+
diff --git a/meta-oe/recipes-extended/rsyslog/rsyslog_8.2402.0.bb b/meta-oe/recipes-extended/rsyslog/rsyslog_8.2402.0.bb
index 91759ad559..ad06650529 100644
--- a/meta-oe/recipes-extended/rsyslog/rsyslog_8.2402.0.bb
+++ b/meta-oe/recipes-extended/rsyslog/rsyslog_8.2402.0.bb
@@ -28,6 +28,7 @@ SRC_URI = "https://www.rsyslog.com/files/download/rsyslog/${BPN}-${PV}.tar.gz \
            file://CVE-2026-19654.patch \
            file://CVE-2026-19654-regression.patch \
            file://CVE-2026-129837.patch \
+           file://CVE-2026-78002.patch \
 "
 
 SRC_URI:append:libc-musl = " \
-- 
2.34.1

