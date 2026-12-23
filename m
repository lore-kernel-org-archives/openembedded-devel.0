Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3900.1797998973275820686
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 20:09:33 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=a0YlYdR1;
 spf=pass (domain: gmail.com, ip: 209.85.214.174, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f554371927so10799975ad.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 20:09:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797998973; x=1798603773; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lAweFpbOTEMeFP9TyhZS2aaAfNV7+B442lV1CdNkxk4=;
        b=a0YlYdR1CV4w/QZY96pTlmMZ9HKcR01UWzOxO6OvYQJTVBWWTz/aqElzQkQcx9PZxT
         LWRSmlDQmieZiCPXcgn3Q549AK/xocgFIqnBx3y8uj000rg4wSbfZ28jKYeznRtlH0sV
         xTVUePwd3+aQGsrThUTgsKDaIURs4i2rH0+YYLeLNAJuQ55HhhipZb3H/xgUIgEZxIGZ
         LRqfiqAdy18vzHwNosvSxAKFE2jsw3Pjheh81bt8YRVrWo9XFX6gtbDBmwUU3vERZAUz
         nmXI6zJWLHJgejGoLDy3mqHty1p3kEPbgKZBdYidVLzDx/tWibMYQ+rd1T41JhjRnfVk
         6bDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797998973; x=1798603773;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lAweFpbOTEMeFP9TyhZS2aaAfNV7+B442lV1CdNkxk4=;
        b=1h9+2pPd+4emm8i1f8eECdhayfpcaGqEdkHjx2L/ZOUXDzROnmLfHrIVeb/6jCDARG
         y7AWwhLicS1MAnTa1sc12TebLqf5wPUBEUQNlG2muQxGWS68p1+R5WHnnewFIivl9zhE
         Fj7Z30ZpzzG+Dyo1vsH4f2TiAeCg1knGcHBe9BYaciYGkHwftmSHPpkjIXGrSPntmwvu
         HwydEFqKTk7u5jjWnFzQwngid8ozAHjyVscpo++Xx+wSbkJWJ3nMxL/cdrj1XPQ2PG1v
         jnjJhZ0ZsXeF5jagZXrd+B0v1uqvYfyKuiAVynv5xNui9K5XClvw/jBgpdVspuwL2dM5
         3oLA==
X-Gm-Message-State: AB4q+uFZbTxj3eXRV9XwbLdZbJ+60e1t4dmP28/EsiLQXOLfJk0Ypu09
	HJQm4glXLJZiRLKSrqzFlJ7MagFTAOQv0uhcU0xt7B4Q7X77L6QqwCWwciniCQ==
X-Gm-Gg: AZFdTZelF2KJyR/isG/suXhWw6lIvkX39JP2I6U1C4/7ws4Jjz3/TtIe72PrImlou4+
	d6lWvFSh/eNhVjgA5VfX4DmFQccmhkjVj2HEuUiNghurh+PJi/jTpInbUlRbqP0L+UdZgWonPG1
	BX/jZFGeGjgM7Y23ox1A85rtPPiVwm6hUXsdEUi9GrbehTOaSZdsa1RpUQ5x1vyq+7v/CBOXTvF
	mn5YE2OQvsVfXembTV1t8Bb1TvOutsvTs+qgS9jfRju98HDp0rvwcQ67lnee6IL3CqsVaPHDnOk
	0Wmw3+I/19zKOlpVQbf9CGvGeMJfToKIW4oYD2aXENsM0VDZnLmCI4gOwBpCWZ3cQ8jWY1QSx9p
	1kKCgAhVMHEh7VPDv+rcmYaJQZFnTApuV2yPG4X4wjTdLdv+3Q7CDXPLFJDoMfDOiFiHMkgTUP9
	GbAmiNldIdGRON6sZ543XGYAfc9XC6TShBDKVp4vN4sYUQn5Mt4TWCGWYrMvhFDBrzSG59WURk8
	sVHRIJu0iTmWOnSSRxFwZzVHDa2HFUIOUZkigolPA/6j7B9aPI+KC/hSGjYpHgMIgJlbAgNA7a/
	+yNA7QYi5/fSKPqLAfG6tdzDr+m2IrjLdd6U0La6q8vbV+vJnL/ryZEYkcS3zsFKTeqM852vjh+
	GID1VUg/fg/TgZXi88v9Ou+YI9+in2Gvclu9hWU9KH10BROLE
X-Received: by 2002:a17:903:1a6b:b0:2f7:273a:1417 with SMTP id d9443c01a7336-2f772282093mr27120315ad.42.1797998972687;
        Tue, 22 Dec 2026 20:09:32 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.17])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a50fcf3sm81808485ad.52.2026.12.22.20.09.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 20:09:32 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>,
	Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [oe][meta-networking][blacksail][PATCH 39/39] uftp: upgrade 5.0.4 -> 5.0.5
Date: Wed, 23 Dec 2026 17:07:33 +1300
Message-ID: <20261223040733.814184-39-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223040733.814184-1-ankur.tyagi85@gmail.com>
References: <20261223040733.814184-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 04:09:37 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134932
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Changelog:
* Identified bug where clients would send an extra byte in a STATUS (reading
  past allocated memory) when the number of blocks in a section is a multiple
  of 8 and servers would always expect that extra byte.  For backward
  compatibility, updated client and proxy to allocate the extra byte and
  updated server to allow the extra byte to be optional
* Fixed boundary issues in client disk cache
* Fixed NAK reading in proxy when a STATUS has an extension
* Improved filename validation checking
* Numerous field validation checks on incoming packets added
  - Includes a missing check on the section field of a FILEINFO which
    had resulted in a heap out-of-bounds write
* Fixed several memory leaks

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 08c658fed94ad5563477437a2bba88cb706de711)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../recipes-support/uftp/{uftp_5.0.4.bb => uftp_5.0.5.bb}       | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-networking/recipes-support/uftp/{uftp_5.0.4.bb => uftp_5.0.5.bb} (84%)

diff --git a/meta-networking/recipes-support/uftp/uftp_5.0.4.bb b/meta-networking/recipes-support/uftp/uftp_5.0.5.bb
similarity index 84%
rename from meta-networking/recipes-support/uftp/uftp_5.0.4.bb
rename to meta-networking/recipes-support/uftp/uftp_5.0.5.bb
index ef792ce616..5d730daf4c 100644
--- a/meta-networking/recipes-support/uftp/uftp_5.0.4.bb
+++ b/meta-networking/recipes-support/uftp/uftp_5.0.5.bb
@@ -7,7 +7,7 @@ LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=d32239bcb673463ab874e80d47fae504"
 UPSTREAM_CHECK_URI = "https://sourceforge.net/projects/uftp-multicast/files/source-tar/"
 
 SRC_URI = "${SOURCEFORGE_MIRROR}/uftp-multicast/source-tar/uftp-${PV}.tar.gz"
-SRC_URI[sha256sum] = "50df3f0e59ebd59ed1b9bc8af991a0187df14d928188ff5f62c3d65adcd113ab"
+SRC_URI[sha256sum] = "0f3cd3d7f10ad230ba3335c8a10406bd25bf187abfc519720aecd6c8d5666144"
 
 DEPENDS = "openssl"
 
