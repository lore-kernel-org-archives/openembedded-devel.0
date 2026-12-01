Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2361.1796090148330816206
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 17:55:48 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=WLlnkMSW;
 spf=pass (domain: konsulko.com, ip: 209.85.214.180, mailfrom: tim.orling@konsulko.com)
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f0464dd6b6so68001405ad.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 17:55:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796090148; x=1796694948; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zQE/iLfL5vSh7IZ5XB/CkY82JeQlqtetrhu1GXmNlfQ=;
        b=WLlnkMSWG352PhWU+sRS3Ora0bXw30zIod2bru+AZxGeEkoWwoazEBCHJ7m8eCuyZ3
         uJLevst/4vFnkwlvN3WM5cDCkmlKQltASJEFfY3o03AyydiM5UZhqtBACYCszOmLVY1O
         0OlwEm7sUqK/G3IQBHsJWSqPWdwOR6sv3CuNY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090148; x=1796694948;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zQE/iLfL5vSh7IZ5XB/CkY82JeQlqtetrhu1GXmNlfQ=;
        b=CJ+eLYhSs16vM61Qm+vFXVEDU2vuxmb7oGuz645MFETGAVOW+as9AkaHaN0kHP7UW7
         4gZ1fOlGOFQh4yzLGDB8VDDitLjM4GnFwpSr8FgOmcFzbmaLB2NFC2Y7PdMPBG2dC2eP
         HlHk7ISh4lxqgiv82ZpNt/GjTMg2GsNBx76SOSDLhzOmBIMJBZovt1gxV5gZD0RJ3xSS
         lTY4hi8g7WJOIHmn6kH97LBDhC96r00NBFeaioXsGQbo2H2RVlwHwnj9Tp0ZOOENbYK6
         XwOm7doCEysQzbqCNf5KbkQvsqhrSFQbM8uPSWQ7YSygbdzdTZSoBtlpUm+aREjZNyyG
         qA2w==
X-Gm-Message-State: APuU4Z/sPp+3dThWZEz+pHILF+2dtl3ifu8sT/Lp4M/mE+mo3ZMa+ma/
	pcPlwKTxGJ99t7WdQHYamH5q/wPEqz0xFL2ZYTFQQySuUxtm8lNUySk6XohrAUTEIdQBw3EwdI+
	S1kcg
X-Gm-Gg: AZFdTZenD6xinid5h6byRCOgJ5JWdBIIuVY6ctOJWGnjx1avPjDjfHW2Jc1CEdVS/3p
	47pUnTUkHiB73xpSeDp3D4K9VVoyrJqazZkJRwUxipU3b0XuFlo1FiFI8d7IjRclQKUidOVdxPU
	gdkFCbxF2VjKbEszqi9+3p1zRzjUYq1o2NBuhN/xRkLl0rn1qJxoK0HDYUX2BIxcmb9raXikFlQ
	odrDE8cY9Fxa99MzqAV5SO+EaETtF7agX+JxkXkCIOifrxROT8uHeKrZHT/4fFO6eOL0mXaAqun
	2QJMuqMBR3qpXy3aPkEQAfYEkr2wCFLXHhkX7FvQBcYm39o9YqGvWJe1pBwaIVjr/Uk3DHeRxg6
	lHENfM/rS8qvMH7prgAnKCMNTAO9BPKqNAY73uTgT5XdVtDHDPUsrBqM+ucZoQQKDvtAUweGbVM
	uW6jOrmOUHN3GX4aqRrkMLUoIpW454VzlOEAT7f6AK3KdvUbp/vL+Vw7oQ6Hn4iChlFdo6Zv+n6
	0whFU7U5xg5bQoxrfeUWVsdwYplPmxRyxZIDJsneMQoGhYXSS79dHR8E+wDaDM8RnuF0c1wbw2H
	ZT0SC0XxHgMg7tOyyP8wTi7oB0mDWQjDcL6/ld9270HWH11zqE04WE+xUGSyVvrlm+bpyH8Tm1d
	k38WC3PZQOV5TOTCFDSLtCenlqLs=
X-Received: by 2002:a17:902:d2cf:b0:2ef:dd60:39d1 with SMTP id d9443c01a7336-2f03ede9407mr392960235ad.0.1796090147670;
        Mon, 30 Nov 2026 17:55:47 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from thetis.home.local ([2606:c800:6024:2000:862d:8947:aa7d:fb9c])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f138ca45a6sm36452035ad.30.2026.11.30.17.55.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:55:47 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-networking][PATCH v2 10/26] geoip-perl: add perl-module-base to RDEPENDS
Date: Mon, 30 Nov 2026 17:54:23 -0800
Message-ID: <20261201015526.1956497-11-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201015526.1956497-1-tim.orling@konsulko.com>
References: <20261130171625.722642-1-tim.orling@konsulko.com>
 <20261201015526.1956497-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 01:55:53 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133629
Content-Type: text/plain; charset="utf-8"

Geo::IP uses "use base". Nothing in its RDEPENDS pulls in
perl-module-base, before or after "perl: generate perl-rdepends.txt with
perl.req" in oe-core, so the module fails to load unless something else
installs it. Found by the perl-rdeps QA check.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 meta-networking/recipes-support/geoip/geoip-perl_1.51.bb | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/meta-networking/recipes-support/geoip/geoip-perl_1.51.bb b/meta-networking/recipes-support/geoip/geoip-perl_1.51.bb
index c5f856c283..83002a8975 100644
--- a/meta-networking/recipes-support/geoip/geoip-perl_1.51.bb
+++ b/meta-networking/recipes-support/geoip/geoip-perl_1.51.bb
@@ -29,6 +29,8 @@ do_install_ptest () {
     install ${S}/t/*.t* ${D}${PTEST_PATH}/t
     install ${S}/t/data/* ${D}${PTEST_PATH}/t/data
 }
+
+RDEPENDS:${PN} += "perl-module-base"
 RDEPENDS:${PN}-ptest += "perl-modules"
 
 FILES:${PN}-dbg += "${libdir}/perl/vendor_perl/*/auto/Geo/IP/.debug"
-- 
2.47.3

