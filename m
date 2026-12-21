Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.47237.1797848308439546522
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 21 Dec 2026 02:18:28 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=dFltI/uS;
 spf=pass (domain: gmail.com, ip: 209.85.215.179, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-ce1a8387e58so3597559a12.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 02:18:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797848308; x=1798453108; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JbIwmPlf71Zpvk68Gdm64HUXXV05EJZt/obx3N1Y5ek=;
        b=dFltI/uSCb8CGFf/6PPvYMCA8aD6hE0fDwoE8hGNj5wXq907WU35uSpRuiwzwvMnyu
         2j3CW+FIAzEiSB++dUk4mPjiWfdxQINkClJVLAQiAV+eGio+S59ZnfcKM/cvbXGPDQOs
         2oAZQzjCWxg8KebRqd0AkC1Btz7OMRI/6aPL162VHc5jmlPVuMzYbXHnqDnQ8o/DTxAY
         qfweIuYHwAdnHd7i6UXOHione0siHE3d5U1ONKkvDmtEej0y2XbCkCzTC845KBiBx4Q5
         q+/uK/DdyWTIxFJIcnMO2c40K8OxK9SMJaRUqbEvJsa3eXofAfBMW3OsnRBW6R8+7xv3
         BfiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848308; x=1798453108;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JbIwmPlf71Zpvk68Gdm64HUXXV05EJZt/obx3N1Y5ek=;
        b=sP6OXdp70PYmrUOzte6QvErJF/90rgRT61TivCSjnv39xC9gSyjzSFzCkx8/W2lGoN
         w7r4B9868K7FODaLEpnZE3Wb7WZcxabRzRi+vm9RnVHh2O8DuSEVliBYi007fKwgVNlN
         72ua1tQbDVDbLUfPlpk2k08DlpUI3pB/Vmomhtt48zz0LGt6RSNsg+tZkd8Uj29bXYa7
         msnoaCcKUmcpnhPKE+4W9ATisTRC36Q3w7tDwmPySEePZbRRvENGr6FLgwdxMCEyUF0Y
         3RjYdTLSQTpLxZNHeUDZpbATSnWiNVSb3p7RiD6blFnAd+qb+DX85Dc3LQ1iA36U2m4R
         PnIg==
X-Gm-Message-State: AB4q+uH65U3KPRs2A4I5f29FQyD7mBUUTEvLzLRdgnKRAj0rbF2zC+p7
	sg4gx4AFVdREdxbrAjzGOECNTUpiV4XVvlThD0Wye2Wy7tJyWQZ0dB6+aOIXyA==
X-Gm-Gg: AZFdTZcy2RBXPzetxDoM3Hg+D9eLGU9VYPaBG7eqMFgCA5sehI4PPANEAvnYHywwO5q
	qfGTDuclrbTfEzY144GCGBNBlkjtG/+Aif5kCn8JBRTZqLsU93H30Fal3NXIuyf5Q/wFJfaHvNt
	RDS00J01lqI2xbG2oigduF/6fuMxGFin/AV6/ZghTbHA3b4rjWOCQflF96SIXC4KU1X6outEydp
	W5+Jl6sORNIoAtNIGYhy70tXqzzg7PDRPLuYQNwi9DG0YNxKMyFn/qD5h/7oftAjWP4PYl84elW
	JinouqO01BKHXiBcA3Vtnvy0p953bj/FL3hHL9DE7sbGv94kUIditn3kJTxUQ+exPEE9u6C/zw+
	znZ4c2fIM/k4pAJPeRD1Vs/5O/l97aj6fRhsNZ8IKAwP/5xC/bASnHRnlaG5VVdLNswk/8x6Ygf
	vfYq9I2AFdQIkmEBv4+FwByjanH3FmPmETtMRlJXMQUJWpu3gHe9oBBSz/BuF0i5FpxK8DDVQbm
	gRUAiSQxWu1zf6Y8RMeglk3mRC7aCweTnIWAAjarrbOlnejBmlux4rGGitgHzs5ms9bcw1D57BI
	UmsDy7MyaO4kWv+9NiAD21BUrp7IV+c/irxYVrQ2n89G4XdE2JIRYWbk0EHC/d0GcBuchdNL0aV
	ZE2PWdc/35bDOl1hBPHEP8AYrhFq4tS64ndQIOyccxe4I
X-Received: by 2002:a05:6a21:e101:b0:425:56d1:7c40 with SMTP id adf61e73a8af0-42cb61b1499mr6273937637.19.1797848307786;
        Mon, 21 Dec 2026 02:18:27 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.17])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d143acbsm5374566a12.11.2026.12.21.02.18.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 02:18:27 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-networking][blacksail][PATCH 16/25] proftpd: upgrade 1.3.9e -> 1.3.9f
Date: Mon, 21 Dec 2026 23:17:26 +1300
Message-ID: <20261221101736.2032361-16-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221101736.2032361-1-ankur.tyagi85@gmail.com>
References: <20261221101736.2032361-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 10:18:37 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134747
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

Bug fix release:
- Fix possible stack overflow in the bundled glob(3) brace expansion
- mod_sftp: fix segfault with SFTPCompression in <Global> and passphrase
  prompts for OpenSSH-format keys (regressions)
- FTPS over TLSv1.3 works again with OpenSSL 1.x
- SITE COPY honors <Limit WRITE> for symlinks
- SFTP OPEN with CREAT|EXCL fails correctly with HiddenStores

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 4ea78f69ad5e4fcafeba12a9c0076721a70aa4df)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../proftpd/{proftpd_1.3.9e.bb => proftpd_1.3.9f.bb}            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-networking/recipes-daemons/proftpd/{proftpd_1.3.9e.bb => proftpd_1.3.9f.bb} (99%)

diff --git a/meta-networking/recipes-daemons/proftpd/proftpd_1.3.9e.bb b/meta-networking/recipes-daemons/proftpd/proftpd_1.3.9f.bb
similarity index 99%
rename from meta-networking/recipes-daemons/proftpd/proftpd_1.3.9e.bb
rename to meta-networking/recipes-daemons/proftpd/proftpd_1.3.9f.bb
index 1fe9908f0c..7e04874f68 100644
--- a/meta-networking/recipes-daemons/proftpd/proftpd_1.3.9e.bb
+++ b/meta-networking/recipes-daemons/proftpd/proftpd_1.3.9f.bb
@@ -4,7 +4,7 @@ HOMEPAGE = "http://www.proftpd.org"
 LICENSE = "GPL-2.0-or-later"
 LIC_FILES_CHKSUM = "file://COPYING;md5=fb0d1484d11915fa88a6a7702f1dc184"
 
-SRCREV = "fc3f908a0d07fa3b17fbe1e3054b7520806bc75a"
+SRCREV = "d06d978448e2f58007873f30ac14ce74873b00ae"
 BRANCH = "1.3.9"
 
 SRC_URI = "git://github.com/proftpd/proftpd.git;branch=${BRANCH};protocol=https;tag=v${PV} \
