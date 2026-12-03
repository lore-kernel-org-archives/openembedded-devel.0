Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.9287.1796284341948476401
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 02 Dec 2026 23:52:22 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=0WuCtDjw;
 spf=pass (domain: gmail.com, ip: 209.85.215.176, mailfrom: raj.khem@gmail.com)
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-cded697ba49so2981579a12.1
        for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 23:52:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796284341; x=1796889141; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y/6e+28i+M0MsLAd/CdbiH41RSIb+6oN6Wi2HKYVD64=;
        b=0WuCtDjwFOfGQ/l5pygZqBoGJQxfm+vt+Xsr0Q6TseSxI2u/oz0zg99MSG2Qsd5Oms
         4SAnmI+bMOSB+Ip/ww8elfbBjzwAWWbWjd3mK/RPPAJRNivHFtvLW27hlrfct/vtHnau
         fAxNrokOT/R6N/oeXaHgd8Bw/VdYDKVvWFnevq6959bKMI4atl867Aw+Gzboe3/FrC/q
         K94ojI5oAR0D72vUW38K2L/Dl8eiXpGmPXye0otiq1IC2kwyelUVoyTUDiSmaJk7yHnf
         nmO59fkzFq0kka5R+/cCKWPi+SIrk6Nm8cBlqgZbJctYO0/WkJL3BbGPW2esi+4GHNZU
         3xxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796284341; x=1796889141;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y/6e+28i+M0MsLAd/CdbiH41RSIb+6oN6Wi2HKYVD64=;
        b=ieMdbT8kAsTRmMdjh/i0/VhMotqpJxrtVmXf0QbLq++MzAhPXxM+NNEMSPLO5xQKAm
         qhsyjjjlXuUUj14UOKi1lWQQAh4wsdDE+PM8qSy/PgII8yn/q3FGI9fsVdgoL5Q4kjUb
         5OVVeOisZ96i3Dm22JABHpWQaLPxbN5877JnJah3DGuN4Br1V3aKSy0Qdk/sNhAlgWC4
         SJWS63s76BdvoKoX/Zw5TUVLJ6N+Vgs6pwAkw3ieIhrZxRZ2h6+2I/3lMbCampRehGXz
         zjM9zNNhklHyP8r7FnN2pv+MWah+PK9UXwYfu0feSfz+I5g5Jh3rmSe8gt+5i3pQYyoG
         XauQ==
X-Gm-Message-State: APuU4Z8+a2FxgomTw9DHJBuxA4is4SnDYeCzMMUcB9yDUgDIhc5cAXNa
	DAboJQAOCSVldKmkEzRv6J9VyoBu0z9CvcbYCDynb4EcQta4UgE2tRSuUz4nv67C
X-Gm-Gg: AZFdTZfsD9C4Sl/s7QCEqWBBUV3umMg2oeUTsbxfIxl1Mch8XAs0iyWKNU4zcBvIBkL
	dius25Th8xm0DwFVypCoPrRTgcqyTK7cO9U8iaQDE3F8TvR6YBIqtVz+ne+5Jjnbo4sTDUj1ujb
	yajFke6no3Dv4ne2U3CB5LtiDYYbLeu06kCajftCzvrpVXM5q3aiXBItdx0DV0p1kslIkh/f6Ma
	YNiMcUWCcGOliZiRp2t1z9/kTbaCYFBCNhBvGiFP/Q8PlR0eJQu50n404EC/8p4nvrFQq86EGo4
	OxaH8Z3svxvJI/8Tgtm7j6IP6QtC1lj9kWoFgxq6d2YyTsEvflvFfw+IqmT6hJK18oKzuQ2lZsf
	/vLhsqBaPDdvaghBVj9ZTeszL0RpgIW1WHitUGR0qZEyPq7Yre1XXrjZX10OiNl3uW+BW/rm2qW
	eaTAa0AutpustHOJaFgouUqX6KezJOaLU0eTm8uEA1UPQtNXeFJPUgFZmeG+cREwlN+9ve6YZaJ
	irxHMLzE7t+OSTmMF1xS7FVmtIio0mKV6r4Hi2dcCEE7RCYNF+XwVHOazajU6a2CjgDnlqzUnjM
	IZRJukFnm8Hgk60eMJRhHIY8ZMUDzjGXDgV/IbZnQ//VqTX8PoC+v2j/taOh+FzFHx7QE0hm6IF
	8yw+uXS8nF7Pqk8mO5LmUWQeGbEGT7faqu8R3A40fQT5qTRuUJdS3xcBHTHn9b3VxXV3laACbnQ
	Pkqy0YCd7ho85zGoxkTbFWMndQfIy4cKmWFmS9HdazYlRzIaM7eRwAcPdmXPj+DLadz7q0SF2Rs
	XCzXsDVLsgtk7hckPWtziC39dIAho0VCA3GxK4hT2tqFn7M7JJrPXMfKvr01zVcMsj5kDnm/l2W
	zwV8
X-Received: by 2002:a17:90b:17cd:b0:3b3:ab8c:c7e5 with SMTP id 98e67ed59e1d1-3b41c95f65fmr41808460a91.56.1796284341075;
        Wed, 02 Dec 2026 23:52:21 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b50234fb25sm18345815a91.2.2026.12.02.23.52.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 23:52:20 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-networking][PATCH 1/5] open-vm-tools: Upgrade 13.1.0 -> 13.1.10
Date: Wed,  2 Dec 2026 23:52:14 -0800
Message-ID: <20261203075218.3404567-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203075218.3404567-1-khem.raj@oss.qualcomm.com>
References: <20261203075218.3404567-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 07:52:27 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133879
Content-Type: text/plain; charset="utf-8"

Security and bug fix release:
- CVE-2026-123918 (VMSA-2026-0011): VGAuth memory exhaustion DoS by a
  local non-admin user; the total data read for a request is now
  limited.
- CVE-2026-123917: VGAuth crash (DoS) by a local non-admin user; user
  names are validated when parsing requests.
- Security hardening: stricter SAML signature and certificate chain
  verification in VGAuth, buffer length checks in the DnD file list
  code, argument validation in mount.vmblock and for quiesced snapshot
  scripts, deployPkg package location checks, directory tree deletion
  without following symlinks, environment passed to vmtoolsd through a
  pipe in vmware-user-suid-wrapper, less logging of tickets/tokens.
- Keep the vmbackup state allocated until a pending freeze completes.
- In-source jsmn updated to 1.1.0; salt-minion integration script
  updated to 2026.05.08.

The VGAuth fixes do not affect this recipe's default build, which uses
--disable-vgauth.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{open-vm-tools_13.1.0.bb => open-vm-tools_13.1.10.bb}       | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-networking/recipes-support/open-vm-tools/{open-vm-tools_13.1.0.bb => open-vm-tools_13.1.10.bb} (99%)

diff --git a/meta-networking/recipes-support/open-vm-tools/open-vm-tools_13.1.0.bb b/meta-networking/recipes-support/open-vm-tools/open-vm-tools_13.1.10.bb
similarity index 99%
rename from meta-networking/recipes-support/open-vm-tools/open-vm-tools_13.1.0.bb
rename to meta-networking/recipes-support/open-vm-tools/open-vm-tools_13.1.10.bb
index e5227379e1..476ae51eec 100644
--- a/meta-networking/recipes-support/open-vm-tools/open-vm-tools_13.1.0.bb
+++ b/meta-networking/recipes-support/open-vm-tools/open-vm-tools_13.1.10.bb
@@ -52,7 +52,7 @@ UPSTREAM_CHECK_GITTAGREGEX = "stable-(?P<pver>\d+(\.\d+)+)"
 SRC_URI:append:libc-musl = " file://0001-Add-resolv_compat.h-for-musl-builds.patch;patchdir=.. \
 "
 
-SRCREV = "50cede15e10a21ab919f5ad2961ae0a1840a1911"
+SRCREV = "f2ab6bc022918fd952b5de86c3aa9dfd6c0efa19"
 
 S = "${UNPACKDIR}/${BP}/open-vm-tools"
 
