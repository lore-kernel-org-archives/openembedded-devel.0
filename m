Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3080.1796092584137821065
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 18:36:24 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=QSJLKNFS;
 spf=pass (domain: konsulko.com, ip: 209.85.210.179, mailfrom: tim.orling@konsulko.com)
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8c6c06b3321so8885489b3a.3
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 18:36:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796092583; x=1796697383; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SPenrDvVOgbl7Cfl0f3fhgT9sntKzwH28z1L4o+0ZVI=;
        b=QSJLKNFSmiTnxdmFH/gSQWYKh7MeB5uukO5SDF93bLvTaIDcayfceCHLVl6MSM04hL
         fyIc/Rmc7QVAg2RpSUNosZPXiLHwesiRch05NNPey60ZlntH1fjtgp11u8zyROwx+xfn
         530EdX0FVQrxBpUzP4wCPOW7UtmTtDZU8Hqio=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796092583; x=1796697383;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SPenrDvVOgbl7Cfl0f3fhgT9sntKzwH28z1L4o+0ZVI=;
        b=Cc+1Fsuu0HCSU2nrExKv7ocNEVlxLkYb+7TgQrQG1PGKfJCgZnKLSn4WzI2h0r3vxz
         Woi5baLUwvwiEQX58uioyAlXm7rEmQmWQ/m9e2qK1wq6NmTuBkZ+AamBnERs9EKtMxeh
         3IfdwzfkZjivajnj1uQ1idEkcEPPrAK3QQH/UWjO9ISMpTBRsnrS/8lVT19kFD4vVpG3
         rbwkWWU9G/eRe6qcidYL3FWscOnlFDvYqyhGLPhjIYgSGf9dEiAbwk+/TSpuW8Fu52QW
         XMnbZAcbCrwl+X3T5lOXHbWML/Wb6f7kVm0vyn00AlrIZur7wBDN7wJjAjYap3L1h5n1
         sfDA==
X-Gm-Message-State: APuU4Z9e5EvA1vqc4X/JCCJ48T39a7AZT89Wcy6DqLaR8z0Ad+yQ/dsE
	GCsV+32J8mfgSIz3czNOvbvRqgnaAZrqJ4QtdDG8Y3ozzpL0TLBc1y7mQhX7jIIuuBJhoNUrXPW
	ehHxj
X-Gm-Gg: AZFdTZeCCz4ykj7r3Kpmlsz1+tSrb5Dfv3ALqCnz8qPL1ooH8FlW4T9bMo8s/wmf3+K
	kMuBP/tAGPfb4fv0Oe9w2ev/7/V51vHikGQ5Uv6Pj6ZccsxPorVS825/IzwZlaA0PHth095Jb4E
	HN6NoocatR1s0jIQiOudzhgebpoR90IKHdblOTphN+eXSariaDXx569kf91q+TS84HoFn/NA72v
	SddqdY+JUb9A5Qh1hsdmj1yY/LqetKFoNMHsSCiKWblLAOE/FISRrT5EQl2q1Qj1W2N12viLyaw
	jKqszawHYOp/hTiw6KzEUwLTWFuFasjD6dLKG4ak1OHz809YC/ggIL/aAk6N/eEAZdTDo86YYup
	E9g2m4aBzPhdXg/Ve79woR2km8UZLe4gOipQhU5PI3R57DCzKQ7Cj7NhRZ23cJkJGVVRjlj/Zk2
	oXuLXNydg4jvu0SG6+i60iS6aCQSPpMwxdglhHN+4HTeamxGDzQ8TfAERuL7vFDLCYC9Mo4a6ra
	2jUt6LSfqgOpzH3unXDrkdU4sGTOLuQrfwXxKamtnqFG1xuZduLVbeZ5tPYRD4myw0QSqlBnlr5
	mGnaMS54QGjIucW9uTaW+zqTAmV+Gu+7/imrpXnRlVjUl4Wl1ZUVNmRc/d++99t1R6/HONdSv7I
	n1JPA17YeHSyta6JWuXNJslh1CPc=
X-Received: by 2002:a05:6a00:2d0b:b0:881:4b47:f305 with SMTP id d2e1a72fcca58-8c8794b9136mr34543556b3a.5.1796092583479;
        Mon, 30 Nov 2026 18:36:23 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from thetis.home.local ([2606:c800:6024:2000:862d:8947:aa7d:fb9c])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077bff6sm18660513b3a.3.2026.11.30.18.36.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:36:20 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-perl][PATCH 28/31] libproc-waitstat-perl: add missing perl-module RDEPENDS
Date: Mon, 30 Nov 2026 18:34:28 -0800
Message-ID: <20261201023529.2821291-29-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201023529.2821291-1-tim.orling@konsulko.com>
References: <20261201023529.2821291-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 02:36:28 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133680
Content-Type: text/plain; charset="utf-8"

The modules in libproc-waitstat-perl need perl-module-carp,
perl-module-exporter and perl-module-posix, but nothing in RDEPENDS
pulls them in, so they fail to load unless something else installs them.
This was the case before "perl: generate perl-rdepends.txt with
perl.req" in oe-core as well.

Found by the perl-rdeps QA check and by loading each module on
qemux86-64 with only the package and its RDEPENDS installed.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 .../recipes-perl/libproc/libproc-waitstat-perl_1.00.bb     | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/meta-perl/recipes-perl/libproc/libproc-waitstat-perl_1.00.bb b/meta-perl/recipes-perl/libproc/libproc-waitstat-perl_1.00.bb
index d4ea7601f2..5bb57d0e41 100644
--- a/meta-perl/recipes-perl/libproc/libproc-waitstat-perl_1.00.bb
+++ b/meta-perl/recipes-perl/libproc/libproc-waitstat-perl_1.00.bb
@@ -8,7 +8,12 @@ SECTION = "libraries"
 LICENSE = "Artistic-1.0 OR GPL-1.0-or-later"
 LIC_FILES_CHKSUM = "file://README;beginline=21;endline=23;md5=f36550f59a0ae5e6e3b0be6a4da60d26"
 
-RDEPENDS:${PN} += "perl libipc-signal-perl"
+RDEPENDS:${PN} += "\
+    libipc-signal-perl \
+    perl-module-carp \
+    perl-module-exporter \
+    perl-module-posix \
+"
 
 S = "${UNPACKDIR}/Proc-WaitStat-${PV}"
 
-- 
2.47.3

