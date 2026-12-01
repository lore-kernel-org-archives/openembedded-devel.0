Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3069.1796092566937768991
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 18:36:06 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=q3+kiCtR;
 spf=pass (domain: konsulko.com, ip: 209.85.210.178, mailfrom: tim.orling@konsulko.com)
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8b67f25e6e1so5575603b3a.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 18:36:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796092566; x=1796697366; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CJlu6Z/2IrD+2EhgoHqXikuRUKJ7SY5lCXR2EoMXzY8=;
        b=q3+kiCtRsQRFfGkUeOboScGLc3xc+Hwv+0srSodXKa+00T6YuQzoe2vgmqblqGdeHl
         0GEooccdfspNZ3rBhyTMerWWNmI3iIsbToJg02FgZeHhhyxWmvxeJ7J4GnB0eEtmbK+R
         4J2cL+9oO0dBxzsJDvS2jouA5IwCzHj+lB8zg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796092566; x=1796697366;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CJlu6Z/2IrD+2EhgoHqXikuRUKJ7SY5lCXR2EoMXzY8=;
        b=lGoUrxNpPUkBdCkK3rVPI2M4ZYXY9QbIeAq5Ps586Nck1AacHZdPBfKutqAoEBHA8+
         Uy9riTj/sbWrQNzIdyqanrCHZET37OsRZoUUro1Hfen5zC3dHDIF3p0x+4FbxRoxaT0s
         pNiQCu0MhtrxTrBy/4eKLYMFGiQLKZ5zVP+QFPnak4kTbUWHLFIjuHbLztbKuiQ7Y++k
         225yWP/ajKgBF9eW16Toy1+ogVR61t7VHfulP9oxZcuEY/uoQSuru51oDyVsReJLFGAL
         Uuy7CnVTf3i4GKThM4rcSQjBXcnVCX3o07iH/LM+tu1cqgqNDeY4beGHkuV0rt+rdYHz
         W4Fw==
X-Gm-Message-State: APuU4Z/E5vR7557sJTzObHSJfnf+mZqaxPaqlV0hyPxDyl/zRbrkJovM
	OSFYhFj/EED+UWUxhqO2EHDfJ9OrSUavIeNBNBI4vxWE6GONI5rk01DXWV5bqWY0Icv/Y1w8CMr
	6betR
X-Gm-Gg: AZFdTZc/arsfs9B5NTEjucjHC/bJUhGcVa4kfTOtWIB9dErKXpZIIv6Fk0b9LenSi5r
	rmeEVQI75rusjIQv0A6jI22cB0OyRY6rE2rMeGYcbMqLiO64vnXxQEomwfHn5hM8TvEJMEyFW8e
	rIqNP8of9qVJZdlQcHM2WpSJwuX3u0L1ybWyGO+Ype6X3WxWIeSKAXcaqhBvXwdLjrI0iXiOcqZ
	tOozlkBKUNMy2OYRvr7IyF7/l+jIAVdrDbUgA3N4zzG+/wIE9xoDobLpusdHphqZRdTd9jrzs92
	dnohday3s+6Rsoi7PLDGd4q8VyUKkktDDVHdAgf+ORu95CKjmcnkYvhf1yvobqztdmuQH9oot8L
	mRUOu1Q1e702sN4MVVSPN8KcTLBif1lvL7ldC5lPLW3SDAzeeL4S7jlfELRwUcrKCJsPzzM/r0l
	4BallcHhf8VD4ztqfhj/bPWOsFJRk26tbq61VT3pSCAF8OQElEM2cg+ywAJ+yj1nV+dmU520trF
	5XxSbpEW/J5MgmX/rpK3f1HhzemVMzsG8txuk1rVqArQJjdVkOKBThyhDMMtN3U3D9w2GtLOMgy
	dwrL9BuiSOj0GxUFCrrVKpyDk8I9AN/kBRSmDkN7xdo5dOZllSxIp0AtzWA6nT+xTrTaNdP/pfs
	p8haoSaRDGHM72dU7jPSSlGIK9zM=
X-Received: by 2002:a05:6a00:f07:b0:881:4b47:f31a with SMTP id d2e1a72fcca58-8c87baca5c4mr31669544b3a.11.1796092566337;
        Mon, 30 Nov 2026 18:36:06 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from thetis.home.local ([2606:c800:6024:2000:862d:8947:aa7d:fb9c])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077bff6sm18660513b3a.3.2026.11.30.18.36.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:36:06 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-oe][PATCH 18/31] libjson-perl: add missing perl-module RDEPENDS
Date: Mon, 30 Nov 2026 18:34:18 -0800
Message-ID: <20261201023529.2821291-19-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201023529.2821291-1-tim.orling@konsulko.com>
References: <20261201023529.2821291-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 02:36:07 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133670
Content-Type: text/plain; charset="utf-8"

The modules in libjson-perl need perl-module-bytes, perl-module-carp,
perl-module-constant, perl-module-exporter, perl-module-overload and
perl-module-b, but nothing in RDEPENDS pulls them in, so they fail to
load unless something else installs them. This was the case before
"perl: generate perl-rdepends.txt with perl.req" in oe-core as well.

Found by the perl-rdeps QA check and by loading each module on
qemux86-64 with only the package and its RDEPENDS installed.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 meta-oe/recipes-devtools/perl/libjson-perl_4.05000.bb | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/meta-oe/recipes-devtools/perl/libjson-perl_4.05000.bb b/meta-oe/recipes-devtools/perl/libjson-perl_4.05000.bb
index 56fa7f2c1e..6232c0fd72 100644
--- a/meta-oe/recipes-devtools/perl/libjson-perl_4.05000.bb
+++ b/meta-oe/recipes-devtools/perl/libjson-perl_4.05000.bb
@@ -21,6 +21,13 @@ UPSTREAM_VERSION_UNKNOWN = "1"
 
 inherit cpan
 
-RDEPENDS:${PN} += "perl"
+RDEPENDS:${PN} += "\
+    perl-module-b \
+    perl-module-bytes \
+    perl-module-carp \
+    perl-module-constant \
+    perl-module-exporter \
+    perl-module-overload \
+"
 
 BBCLASSEXTEND = "native nativesdk"
-- 
2.47.3

