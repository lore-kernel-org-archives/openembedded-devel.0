Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3055.1796092546296543990
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 18:35:46 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=hlgWY7Vt;
 spf=pass (domain: konsulko.com, ip: 209.85.210.180, mailfrom: tim.orling@konsulko.com)
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8c4cc85a315so7102723b3a.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 18:35:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796092546; x=1796697346; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wyddYxVgf1TvvLurt4GOTjbsYWbcTxDSHAst9tWzhN8=;
        b=hlgWY7Vtmo9ZaoFXQNgugqQLzugcTK3TPFpzkxkc0a6Rtk1mryOKpWuHKoap2oBrNg
         ASK4DQ+3xWIkwSdduPEWlXZTWH9TBMn2Nqf8DzL4+Nz2DhP7Aj08UmTId+z8Z9OReDlU
         N3vNzcMaw8SXUMazuyr40E8yYLVdtGTFJvmL4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796092546; x=1796697346;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wyddYxVgf1TvvLurt4GOTjbsYWbcTxDSHAst9tWzhN8=;
        b=dHwLHGuf9731vlH8BuGDi6mSBPCCr5tlJDOzQjEcTv6HjqhKLq/mQGFPCiu7aO+RPt
         X+JFkJT6B87f5xebZKN9rgK/GX+o/WhLN5klyesJavzR8UPPW5tPfPsKl4J8Y655s3oY
         BuBbfGEnTp62tHTJfYDgSQrrpaTypHg9fU0GwbITIv2Q72mAZ5bZ/1cQNhOSdD0fR1di
         tzYEKYVd1muuhCcBCeWpjSGeN5TAN5zBUoa7Ub9MosGvdvADlgIDADhZmOW7CYd6A6mI
         TCth/KhU/PRlBgKn6fjPFK22gnMfOp+J4ff4AKGNy+y6amCvXwbZjmPNkpmj6oJi42Hy
         DiXQ==
X-Gm-Message-State: APuU4Z/LTP0/eqlVRoaGku7le5obHXRuss1ZZCmFhPv7vt7RxSDp4JL1
	vtAVfDsD4I3lpW7/xikgxGdgzfqZBRBOtkQQMU0GIrg8nkpnu0dRV4a2eQ59jd5sMJ6hjOLsP1G
	aKNXQ
X-Gm-Gg: AZFdTZc/gVYdO9WWp96WcnyLrChfyw01uGB8zrivGi6DJYUYhxx6IhbeQviWcaE4ErQ
	8sYDHbZCsklDAZxXqyqGYMu/2KBtoegXj4363+PGc1pctKTIn6aEgelBjeMjieBpJtneXvH5pUK
	EpsheJyG3xFDFqEAIE33KvJ2FoGKo3MuneThkYmasejrO+Bw7EHDz9H9IozMrrtL+JTEl5VPwy0
	l0uXq3lfXAhjjkBD5C7ldxlxVWGPlcDm9/CICPBXTD2Q85sywUsIpS7iObaqYDTOhl2Yy5T3lq2
	qYT+rI2Px4IRlL0PVneO1FBL7sLTTPh0yMYh3/DrEq44DmQSu1zVARwF36umhHP3tw2Qj+hzx+S
	wCLODNP3lwnkDEcysfyundue/JFm1JDUwoprMkx06dKLlCtDQ4fkCVFtmwh39zNGQnpcQR8DoRT
	+eKuLPtULDSAiMMt2w8eJW6TE0vZ0LYbj5IGtC5/S5CfPiRHQsJ3fjm+9zPH1fqnsse/HiqAAXq
	JIoGXML291IuBSVEGmCzJcUPFPy47AnAMx1jLR/VUawxQKJol5v/IAHh6YK+K7CZxxXO2uacOTO
	+SRtrjp+3TJHwuTKqVqEz9gH9VSz1Bi/3SsdIXujRWkwccGDSKqpzC/1jAqLpC+Q1eSk//ToHS6
	7iotj6ccjgUXY8PjzavXhVZwKgnKi
X-Received: by 2002:a05:6a00:9507:b0:8b2:cb4d:5caa with SMTP id d2e1a72fcca58-8c87bdb3702mr34720626b3a.22.1796092545704;
        Mon, 30 Nov 2026 18:35:45 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from thetis.home.local ([2606:c800:6024:2000:862d:8947:aa7d:fb9c])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077bff6sm18660513b3a.3.2026.11.30.18.35.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:35:45 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-perl][PATCH 04/31] libauthen-radius-perl: add missing perl-module RDEPENDS
Date: Mon, 30 Nov 2026 18:34:04 -0800
Message-ID: <20261201023529.2821291-5-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201023529.2821291-1-tim.orling@konsulko.com>
References: <20261201023529.2821291-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 02:35:55 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133656
Content-Type: text/plain; charset="utf-8"

The modules in libauthen-radius-perl need perl-module-filehandle and
perl-module-bytes, but nothing in RDEPENDS pulls them in, so they fail
to load unless something else installs them. This was the case before
"perl: generate perl-rdepends.txt with perl.req" in oe-core as well.

Found by the perl-rdeps QA check and by loading each module on
qemux86-64 with only the package and its RDEPENDS installed.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 meta-perl/recipes-perl/libauthen/libauthen-radius-perl_0.22.bb | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/meta-perl/recipes-perl/libauthen/libauthen-radius-perl_0.22.bb b/meta-perl/recipes-perl/libauthen/libauthen-radius-perl_0.22.bb
index b36006acd3..6fd0213bd0 100644
--- a/meta-perl/recipes-perl/libauthen/libauthen-radius-perl_0.22.bb
+++ b/meta-perl/recipes-perl/libauthen/libauthen-radius-perl_0.22.bb
@@ -32,6 +32,8 @@ RDEPENDS:${PN} += "\
     perl-module-data-dumper \
     perl-module-io-select \
     perl-module-io-socket \
+    perl-module-filehandle \
+    perl-module-bytes \
 "
 RDEPENDS:${PN}-ptest += " \
     ${@bb.utils.contains('PTEST_ENABLED', '1', 'freeradius', '', d)} \
-- 
2.47.3

