Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.4798.1798097487757858120
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 23 Dec 2026 23:31:27 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=AYC64XWP;
 spf=pass (domain: gmail.com, ip: 74.125.82.49, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b7839816d1so1511333c88.1
        for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 23:31:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097487; x=1798702287; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CtJzmqM74YOQUPuwiwOlSNQtNdw0QP+f8PLou3bglRg=;
        b=AYC64XWPN2XkAvXikRT16zcjuuAhOcae2KJ2b882kGrp7solzuG9yhzkUZxPoHQg7A
         lF534UeSyxkfxnfqz2H8pa46T45JOmqqT6lF27sQ5y407tcQsNWNhvYjaGv9O6JeGsws
         q4IfjaM1qVtbg1fPDhRRVmE1V62y3kMr2lyg/O6YO0mkVQeNZN18NsnlAtg0Ri1PVcGE
         URayFdrwBN6ftn7wuVRMlXYQqC8t1sF1YnK/1VA01eZ2K61U2qejIHChX2OCvssbCmyL
         xmtlsS5i4jf4pxc31lTz9Wal7uNv1pETLhfRojN+hYZh17TxhPDos2OkqOrCgvRIfcTL
         457Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097487; x=1798702287;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=CtJzmqM74YOQUPuwiwOlSNQtNdw0QP+f8PLou3bglRg=;
        b=2pKhWnRuVmValtHoNpTTuhEsDJ+sWkfi+3VKRzyTQ3LZojh2ntey48M20qeIcyOV06
         2Cr8Ipfzm0yBI8wIU+THz2Sbtoii4hKIwFVPr+tZwS4fbA/5F1drocnTo31jADW2R1Sf
         ZT7Ixy0dasoqLXrMoVB9L9b4jhWVxExme+A2FxQLuc+TJY5BMTHD8T6+rgURNi6xlD+r
         NK9MC2secpMiCz8K4kidPDRr7XMF7S+p9egQzZE04YBDAaCV89Lp923YYKcWqhDTv0qR
         jNkIutGCkfu9GB2eaZ7AtG3wkV5WZ4MSO1/lus4MKdWd/DCu75olom2f5gl+ZHV1UyDY
         cDsA==
X-Gm-Message-State: AB4q+uEpcTXNim1/MCgwSljDEOKu+a8lJVNB9fUOMpEj7aQVxdjEIrYi
	dd+lszzmuYO0vL1D9Xq7uHWWvwnldSOYztAEIthxNfilEBEXCh6VMhCapkYgfmLlWBe57BR/
X-Gm-Gg: AZFdTZfI2h4DtgwrU11+f1AX2rOrgHibcy2SEldFmsEmAsnmMDX/YL+FLWHbO5SN3QP
	s0ktriKioIB7wG/fEOyZCBU9GAiDHbmoD73DZmSWVq4ZeBdS/mV3U8LNFUUcDlPZqVLOW4Rxeqk
	oT4Y5YlUSfL9MvUgBemV9jo5SRbwMbn6meFgpk2gytrio/XNVsIXCpET2biaI3d+b3n/NbIOsy3
	CPw2Vmt5nfJrr2PeqicLfCO/aAA3LQIwv8maThW3w+/Ir13q7QROkX1oMvTj3PkFypDLy25Ltua
	0pcvG6jWvYENRBnvnK6yXPe2VlnPhVu0Vrg6xofFTe/G5GyMDhqhoOfWASGPT+FT3jWKH8XFk5M
	WvxyHujXlODo9fW2avyrORSfmix5z5AVPCDZ7YGv9qs8htWzgLJViuFD1EjRNK+28TScDqfKc4v
	LtlSay/V5aQi2Dcx3HV56sQgPxWQSznWy5b5r+JxgEXM7UXkXY0zvb5sTddQqDMxUkKihgIAJ5o
	9HZjtLSQaTBDD+FReoLL4RekgWOsmmUJVgFgH0/aN2HV+ttGonfQSS5kbAKYA2dCwEWAdrLEmnA
	srTdbe4SwMalkxfroEm50AFj593nw5sHu73VtoR8EMMnZFZX+KJotNm33/rBodycoC5+jYKN4yL
	rxI/A0WZIzc6eEyD/mEEU/DPAYTh69jHrHpKu2HG8S0vV6dKVWVi+s8Ze6RUCbttYoSw87uLyNt
	traT0F5csBGQpdr7WUqnFyrhBkDFzbx5etESBSoKOTKwbtWhEiSLXIeyDn1Wi0TjyxctVjHkbm9
	z9c+Z2MXOuUNDUUgMYHVLEFtk67fvPLF3G5R/+coIwlScpUgB3Egtr9i0aK0nL/mUb3O9qFNWm2
	xoqS5wz+yxQFEjWyYT3OqpQHN7acylhAnTXI0LplX6jqNNY=
X-Received: by 2002:a05:701a:cbdd:20b0:1c3:b66d:e161 with SMTP id a92af1059eb24-1c9b76f9b86mr7352446c88.11.1798097487200;
        Wed, 23 Dec 2026 23:31:27 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm47076871c88.14.2026.12.23.23.31.25
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:31:26 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-networking][PATCH 1/4] nbdkit: Upgrade 1.49.6 -> 1.49.7
Date: Wed, 23 Dec 2026 23:31:19 -0800
Message-ID: <20261224073122.706847-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261224073122.706847-1-khem.raj@oss.qualcomm.com>
References: <20261224073122.706847-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 24 Dec 2026 07:31:31 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134988
Content-Type: text/plain; charset="utf-8"

Development release; the main change is a security fix in the ip
filter: IPv4 loopback rules compared a network-order address with a
host-order constant, so deny=loopback and deny=loopbackv4 did not block
connections from 127.0.0.1. Also tail-call recursion in the xor filter.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../nbdkit/{nbdkit_1.49.6.bb => nbdkit_1.49.7.bb}               | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-networking/recipes-support/nbdkit/{nbdkit_1.49.6.bb => nbdkit_1.49.7.bb} (96%)

diff --git a/meta-networking/recipes-support/nbdkit/nbdkit_1.49.6.bb b/meta-networking/recipes-support/nbdkit/nbdkit_1.49.7.bb
similarity index 96%
rename from meta-networking/recipes-support/nbdkit/nbdkit_1.49.6.bb
rename to meta-networking/recipes-support/nbdkit/nbdkit_1.49.7.bb
index 4c32d9ac02..e866cd0e68 100644
--- a/meta-networking/recipes-support/nbdkit/nbdkit_1.49.6.bb
+++ b/meta-networking/recipes-support/nbdkit/nbdkit_1.49.7.bb
@@ -12,7 +12,7 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=26250adec854bc317493f6fb98efe049"
 SRC_URI = "git://gitlab.com/nbdkit/nbdkit.git;protocol=https;branch=master;tag=v${PV} \
            file://0002-plugins-Avoid-absolute-buildpaths-in-binaries.patch \
            "
-SRCREV = "e06b80e0e5c24a186a3effc8fadadcbe8631eac4"
+SRCREV = "57c0fd1193ea6957aa1c588bfec970eb28b8a28d"
 
 
 DEPENDS = "curl xz e2fsprogs zlib"
