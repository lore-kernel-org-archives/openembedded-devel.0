Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3012.1796092575685435002
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 18:36:15 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=hu/iWZEX;
 spf=pass (domain: konsulko.com, ip: 209.85.210.178, mailfrom: tim.orling@konsulko.com)
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-89d6bd67045so5174965b3a.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 18:36:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796092575; x=1796697375; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nzRnB0GKUUkr0hMz40XWbbkZsr5az/eF8nJ6rB6IHno=;
        b=hu/iWZEX9INcF9wbAe8Za6JD109QUiMhnhBxu3PZsfRdrevrtaIQq2PcMa22FLNAEL
         HTT4v9i/v3O2cKfdKKcFtQa/VzoslZ3vCHKjpaD69mcguI/NS/bdHSJJgnvW0xarUqHJ
         cKzw7QoCQrVtAlRkMMzU7np4bUz4BcxWQIzog=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796092575; x=1796697375;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nzRnB0GKUUkr0hMz40XWbbkZsr5az/eF8nJ6rB6IHno=;
        b=pMorArtlrIvJYYwCUkSCNoAQ1p1eMGP2/brp7FGgk/6IwIxlP/ObD/LhlzBKmNAVp/
         b8j8yD18lE3ZlyTEQ5JpzGPU6tmc8QfLcoB36Dyjy0jgxUueqUV0H4+VYW08Ek4XlxRI
         NMpuA1KjzkjUAUXreWRnz6VBd0+0Ei8YjPYh+DaUIDmA8aSljw+uYj2VdN/nFDmiGscp
         DVZ5SCONBrBl6VsrxG6P7lygzu2/tfmVtN3Bjhg+MVsa1F4YeyBwBwsDdWzJNPBF3qrr
         kLmkRis+wj4r/+JMmYpyZEbPDUkCtaWPXD8kIJQOOomX/+PXdl9UbeyMeFZDrEzM0AND
         ebFg==
X-Gm-Message-State: APuU4Z/nDN2H7af+UHB2UXp9Ry+0sYLLCL19ty4yL+Qy1KecVd2be1MX
	Q8Am5e2hsQmDjYPfe0YtAynSNhsB6Gz5l09obtPBbdoyEN9uTqYNQupRypwYntfP9YS2OicxgyM
	d1R65
X-Gm-Gg: AZFdTZcZSmpiTbKoSEzIlfG2t25inkyV0Dh+1SU9iWEJpShbc8ETKzDfGwGNVSp0Iza
	MbbZeA/fzL/vr0eht6o8Icu6eykTibX9EOUcbDrGQRcgk2ygi3IJaFP+j0CfshnjWHkKdZ87sCh
	2eNoJXR8j2FyEvyD4fF+F7oGApc8EEJgKdB1uOZRbD0GvDiT180nzLg+I6LbJ9LSYEW/3uTQl+m
	OcPWkKCTgA2A8fU3GHsBCfQE/y+YbzsQyeUpoyqjSG3URDPfK+ZtVHbR+mIfAHgewztoKNycNaY
	8oHtFNzz0bswAV+KNIxj8G78e1yl/bsqOgkn/cxC01pW0nm74gq0x2duqsoDumk7prkBxqXnors
	cjD2wUmw+SUk0KAMXlZuNxGY56g6hIzmt1hvQBFLQhDjIpyRpgw9Lc0wPFfSD6B1ifSOFc9jh5J
	tifZUf3IOnRQHSU7IROqo4arlyTjs5lpCVmKLVHn79uvqeYtPkm1hNDL/b12fpZFQ54ytAn55pG
	9q99czOVRjtfTvCE0moDNXb337S5wujjxqltFjZ7EKsH5O6ZwQ0dZZWMWMHidJNqgxOlaR9CrUX
	5YJjapSEFX0HuZbSSw2ldjshG8yGRzznWVwBCxhhB4w33JihgBEhSZHrZlrmjD/0opLTKbZdaYv
	djEBeOUdvsOfr10inObktakCjtUo=
X-Received: by 2002:a05:6a00:2e1e:b0:8b9:227b:c0a with SMTP id d2e1a72fcca58-8c7db1ecac6mr25476432b3a.5.1796092575092;
        Mon, 30 Nov 2026 18:36:15 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from thetis.home.local ([2606:c800:6024:2000:862d:8947:aa7d:fb9c])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077bff6sm18660513b3a.3.2026.11.30.18.36.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:36:14 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-perl][PATCH 24/31] libnet-idn-encode: add missing perl-module RDEPENDS
Date: Mon, 30 Nov 2026 18:34:24 -0800
Message-ID: <20261201023529.2821291-25-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201023529.2821291-1-tim.orling@konsulko.com>
References: <20261201023529.2821291-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 02:36:18 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133676
Content-Type: text/plain; charset="utf-8"

The modules in libnet-idn-encode need perl-module-integer and
perl-module-utf8, but nothing in RDEPENDS pulls them in, so they fail to
load unless something else installs them. This was the case before
"perl: generate perl-rdepends.txt with perl.req" in oe-core as well.

Found by the perl-rdeps QA check and by loading each module on
qemux86-64 with only the package and its RDEPENDS installed.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 meta-perl/recipes-perl/libnet/libnet-idn-encode_2.500.bb | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/meta-perl/recipes-perl/libnet/libnet-idn-encode_2.500.bb b/meta-perl/recipes-perl/libnet/libnet-idn-encode_2.500.bb
index a9241a64d1..e9fed3f6e7 100644
--- a/meta-perl/recipes-perl/libnet/libnet-idn-encode_2.500.bb
+++ b/meta-perl/recipes-perl/libnet/libnet-idn-encode_2.500.bb
@@ -22,4 +22,9 @@ do_configure:prepend() {
 
 BBCLASSEXTEND = "native"
 
-RDEPENDS:${PN} += "perl-module-unicode-normalize perl-module-encode-encoding"
+RDEPENDS:${PN} += "\
+    perl-module-unicode-normalize \
+    perl-module-encode-encoding \
+    perl-module-integer \
+    perl-module-utf8 \
+"
-- 
2.47.3

