Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.2611.1796091106563665378
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 18:11:46 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=KsYfcWw4;
 spf=pass (domain: konsulko.com, ip: 209.85.210.172, mailfrom: tim.orling@konsulko.com)
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8a07078200fso5898987b3a.2
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 18:11:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796091106; x=1796695906; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XnoKzSVzlyQjDIWXKGEqkJjsN99Il+mcSB2EaRFN3c8=;
        b=KsYfcWw45RQh01TqJz6I7yHxSuSAoh35eeV9gdGmxli4UAcfs7t5G/f4KxFDei0D8d
         5neaRQodL9n4/EkZ+sN6zxv5DARXvLC+g2/pWUZ6bD8Wl5Y1JF2LT1npMKGDDoabptuY
         PSdCQsL6H6UFRlCAh2BXBuBpAQl/ga+DNHpZo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796091106; x=1796695906;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XnoKzSVzlyQjDIWXKGEqkJjsN99Il+mcSB2EaRFN3c8=;
        b=pT7I2bPCP8qKqAemxHI7hv0Fg6INE5l+ICjbsorg+dW2XShAON8f24WypB3nAttQC1
         uwaXrRBXbkm4bI0cCfMqdrRs7zNvtoffLGpCmRfcU9I8/QB3MG+2Pg9KMGcGemm/ZZdY
         iL8xJ+VJL7VDgz3ls05BDjk7xwU4JfOhV6uJRDtNK+On02ZzruULjj6iXj5Pw86Ksdqg
         SwSLDXu/4xIetwjq/R1219UEfL4IchMEL1J6JhxbjsxBMVzZ0M3mSRqtICHtmz5TLhAa
         oLo7LBpsXBc2F1bl6NnAgf8z3+vxGOHF+rMIfGN+4IN4C6Q6DLNV/5pWYx6QzGWjdPe1
         MAvQ==
X-Gm-Message-State: APuU4Z/OAHiev4Q5ugiYI414s6ASLG1dtq6t+PBTPGmHteE/xZGMBDBi
	XxGb+YYRecrjiZUFb+DHiIkemkGQIyJpO8NR68hLUHKoAT08srYNXX/KO+Ld9oqkploUpVOVtbo
	CglYi
X-Gm-Gg: AZFdTZfJEPfPFHUKJwRGFnZFqXe0rvuvfp1GBXp/skZ9cPuFmX9Xll2weo2X1vuPWJ7
	oHCy3A78FMdLKBH287XnkDpfXlzcD54pcI9/861J2GP6tueibr90ZR4yGGfS18l4Ga5PqiRz+js
	rt16ak9QUi4F0ZzczIpqomhExAB52PDo5A8ofcNHvkDmoUVz3c7+FN5fomVOvn0ZHfEuhTGCQur
	3jqmksaBXQzfyyY46zUz0XXK1f9YfTAQ8UZ80ofe+5B4Bag1q24ICxnz+4pQYPbLwTMM0qbYtjf
	lp5BwU6DLwW2iqIS5O1XZ3lX+T/4bad5ym8ydfToMwdQb8QIXHU+/kqCEwBkKiFJHVJgoJe3Pp7
	F6v8TZbTYBIRQxBe+6e38kdsjFSgj8Y5yGMyZUbnmCl6X6hd4I13CEdcI4vkbvBNh36rlffBgNu
	2CDp6pfZ/imlyn6Yr/ccEiQZ/3ZO22IxHoe10cjJOjnQ0DiuVc/Xi9OapZsnSMbra3lkZ/hk7ph
	evm6TFmGqEvhso3yU0351iUkmXBWgdvUr6ez+Tm2oXUg7aJxJzeqAE3X8IRo4mKvFDRsOp2KHck
	n0k0R+46FAKRSHefn3jIpsy/SO3ruI6GPNIpKsVvnNR8cxpFnl3G/ifY84TKSAGniov5HUV+dJ8
	yJMIrVWeSt87FAdRtscyzkdgOA7g=
X-Received: by 2002:a05:6300:614a:b0:3d3:ae1f:d7f8 with SMTP id adf61e73a8af0-4014cb3ef9cmr38667715637.24.1796091105916;
        Mon, 30 Nov 2026 18:11:45 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from thetis.home.local ([2606:c800:6024:2000:862d:8947:aa7d:fb9c])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cdea2aed207sm12556789a12.11.2026.11.30.18.11.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:11:45 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-oe][PATCH 2/5] libpcsc-perl: add pcsc-lite-lib to RDEPENDS
Date: Mon, 30 Nov 2026 18:11:13 -0800
Message-ID: <20261201021139.2312947-3-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201021139.2312947-1-tim.orling@konsulko.com>
References: <20261201021139.2312947-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 02:11:54 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133648
Content-Type: text/plain; charset="utf-8"

Chipcard::PCSC loads libpcsclite.so.1 with dlopen() when the module is
loaded, so the package gets no shared library dependency on it, and
without pcsc-lite-lib installed the module fails with:

  Failed to load PCSC library

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 meta-oe/recipes-devtools/perl/libpcsc-perl_1.4.15.bb | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/meta-oe/recipes-devtools/perl/libpcsc-perl_1.4.15.bb b/meta-oe/recipes-devtools/perl/libpcsc-perl_1.4.15.bb
index 3a2651efa3..cb10ad0d98 100644
--- a/meta-oe/recipes-devtools/perl/libpcsc-perl_1.4.15.bb
+++ b/meta-oe/recipes-devtools/perl/libpcsc-perl_1.4.15.bb
@@ -19,6 +19,7 @@ inherit cpan pkgconfig
 
 DEPENDS += "pcsc-lite"
 
-RDEPENDS:${PN} += "perl-module-carp perl-module-dynaloader"
+# Chipcard::PCSC dlopen()s libpcsclite.so.1
+RDEPENDS:${PN} += "pcsc-lite-lib perl-module-carp perl-module-dynaloader"
 
 BBCLASSEXTEND = "native"
-- 
2.47.3

