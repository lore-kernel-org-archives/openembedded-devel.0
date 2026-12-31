Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.34389.1798721616281284567
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 31 Dec 2026 04:53:36 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=SaeoOP1X;
 spf=pass (domain: gmail.com, ip: 74.125.82.182, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38a2a394335so10708109eec.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 04:53:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798721616; x=1799326416; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=UfIO6xLgdyilJgzWtzW5e3ZQJrPEjqHeWHwue7tS/Vg=;
        b=SaeoOP1Xj2+Zoo6a8iuqMjyWjpQBBfC5tqIa8Ond4tO+wrGgAyVbB0ArQTsYAd9KnK
         yMPCedX0JrsHLEamzoJ8X/tvOQ7y5d4nSh0rzRRp6Y+czrCH42EYc1dzj3xSNLZiL2e1
         ACz7QO/VaFHTJUoZSeJQI3qkjCOf4AlLe32JeSSSYluZroRb1RpugMM/6ql3gPuaoXwn
         N2kekar2fqqYi+HF0TnUdLCl2TTozqtgQ1VFJl21ksWQh4o3CIiw3ST6k4ffGypghCWN
         jouBGAnzvZqRLjiT96iYXDZmO0oKrkqTfJQj9uJaqnRdgoNEsK5k6TKTdIxNaynvHxnw
         oB0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798721616; x=1799326416;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=UfIO6xLgdyilJgzWtzW5e3ZQJrPEjqHeWHwue7tS/Vg=;
        b=RCmzolWkDErQJpQK/nqKS3JtVsycqXlnVkME0fblCAi/Jm0WNOFXTLbGXsYCnoPf1P
         7ISF9pIXvGZsHI6tB63+7+DOB3yrYsdUz0R5zI5lPprF2bIm1Q5L6Oz407ir2Vngpvgs
         x1RD14ajF7kzc/nmbI/wvj6SbxHRfQ66idIQFVqNQf0alk8rmotfmIvVAfR5W1L5KQ0s
         M4I6yEqsQtc5K+qmEZPgQcPJ1sfeDmmnRfNBfsW30VfmuAobwadfV+laP6UKQMkA7UW7
         U3Muf/wjtsucKeDZmwBOvXY0s02vdHVXSUghubQuc/tmZOD2f9SB/Inen4EXezaUdp6L
         t7WQ==
X-Gm-Message-State: AB4q+uFBxow+P4ErWAHVXiR7J95To3GBFm6EGXtxyYtdZlBuNVmnfCQR
	QsZ+k+BQvRAM93lre4T3Xrcw626qmhOcgD1Zeqmxd0IX8deV4oDlI+87JOo0M0rLgv4=
X-Gm-Gg: AZFdTZfD3dzs0B9zUm44MrmHbPB1k09HpfcvJJ3L1oHPDs/tXkJuhqZaSNt7ian4iEX
	c3ik5kWu+3oIsWRmjlyWSzR3IwOrnqMNDp4pkSVMZY7DG9KgTVYokzYf7nBFCjl9xRVc6wyuTb8
	a7FZsBrEo4vifCbGqSFdWXpCYtvX9gquIaduramLyiHXrbAQrNUsNiBvcvMy/d16BnmWKWqne81
	nYNS1w9NXbq+CO77/QyCoGPh1MRiV2PPHgWWx8+owcm7FErQqJ1fRrjqCMT7Y7eYrtCz9gFrvMZ
	9YxKQEEqV/rocbiRMKV66irsCBwbKWk9AE89VyRHSCjJTJ5AaynzgHDK6WTIQmuX4Ww8+Ah/d27
	NPwafKmLQL2+2vGFssROKbykNCb+ZaDX84l1eUhvSs0FMm9Ll6GQPgyaGw/ldytMYnnDRrbRtUQ
	8P14xPevBSH23QL0wKVHu/S6wWSmV8gIm2TNzusjQqBUzYtNJgbEDgSH7c1HAPpTg9jPlpyjYYp
	o8CYEBEUoyC0Dc1h7cOgQdKgYau+8K5SlLFT1z8VQU9TRcvwxGp/IKcmDWKzebGmzMN9GKMVZqM
	PHTwcL6wpq5uiW3jMNf9nDNKdTh6g/qQoijIvYbk9bK+GGMBrtkSu+WWQzok2RVIosL30NnWsTK
	zTSWWey4G9+b9+PkXo/wRqJ2l0sYyuUQCu3AGvWzaKJCfNQtH/5sMBK6ipG+6bvJjCIQEQNLwl9
	Xy8ps6e/GVSnKq5wyyC8YyvV8nLhds+cBuW7iiYU7aPHXbVPWnjapAANdoGetpkRVki2lYrrY/W
	ZadMrDezXglk1hGqxB+oMN57tHbRAdPXOQEHV2PO3pI7b+q0VyqjXoUaquypxHJwO/i0c/BBxAh
	ZM/Xb5c1row+naKg/qv1dDfG0A==
X-Received: by 2002:a05:693c:8848:b0:38d:1d8d:7c81 with SMTP id 5a478bee46e88-38d1d8d9352mr21296650eec.0.1798721615616;
        Thu, 31 Dec 2026 04:53:35 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24cecsm52376129eec.10.2026.12.31.04.53.34
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:53:35 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 11/11] freeipmi: Upgrade 1.6.20 -> 1.7.1
Date: Thu, 31 Dec 2026 04:53:24 -0800
Message-ID: <20261231125324.167838-12-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231125324.167838-1-khem.raj@oss.qualcomm.com>
References: <20261231125324.167838-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 12:53:36 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135220
Content-Type: text/plain; charset="utf-8"

Upstream intends 1.7.x to be the last stable line and removed support for
things that were deprecated for at least 10 years.

Incompatible changes:
- the soname of libfreeipmi changes from 17 to 20
- old names of command line and config file options are removed, e.g.
  --privilege (use --privilege-level), --timeout (use --session-timeout)
  and ipmi-sel --delete-all (use --clear)
- the boot and power restore options of ipmi-chassis are removed, use
  ipmi-config
- config files are only read from /etc/freeipmi/, not from the old paths
  such as /etc/freeipmi.conf, and ipmipower.conf and ipmiconsole.conf are
  replaced by freeipmi.conf
- the legacy output format of ipmi-sensors and ipmi-sel is removed
- typos in the names of some API constants and config fields are fixed

Other changes:
- hostnames can have up to 256 characters
- SEL support for the Intel S2600BPB
- "altbridging" workaround for Lenovo motherboards in ipmi-sensors

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../freeipmi/{freeipmi_1.6.20.bb => freeipmi_1.7.1.bb}          | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-support/freeipmi/{freeipmi_1.6.20.bb => freeipmi_1.7.1.bb} (94%)

diff --git a/meta-oe/recipes-support/freeipmi/freeipmi_1.6.20.bb b/meta-oe/recipes-support/freeipmi/freeipmi_1.7.1.bb
similarity index 94%
rename from meta-oe/recipes-support/freeipmi/freeipmi_1.6.20.bb
rename to meta-oe/recipes-support/freeipmi/freeipmi_1.7.1.bb
index 1b768042d9..3f4354461b 100644
--- a/meta-oe/recipes-support/freeipmi/freeipmi_1.6.20.bb
+++ b/meta-oe/recipes-support/freeipmi/freeipmi_1.7.1.bb
@@ -14,7 +14,7 @@ LIC_FILES_CHKSUM = "file://COPYING;md5=d32239bcb673463ab874e80d47fae504 \
                     file://COPYING.sunbmc;md5=c03f21cd76ff5caba6b890d1213cbfbb"
 
 SRC_URI = "${GNU_MIRROR}/freeipmi/freeipmi-${PV}.tar.gz"
-SRC_URI[sha256sum] = "9cc644530ee629ffb94d6fd209e7cb4a8b8ae6677f89d2dc461efed9b2e709f2"
+SRC_URI[sha256sum] = "638da0b2f2c0f4332e2e47bcfb5662609b5a1a1e59891891e906feded05c4535"
 
 UPSTREAM_CHECK_URI = "https://ftp.gnu.org/gnu/freeipmi/"
 UPSTREAM_CHECK_REGEX = "${BPN}-(?P<pver>\d+(\.\d+)+)\.tar\.gz"
