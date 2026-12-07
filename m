Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.12780.1796634887209737565
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 07 Dec 2026 01:14:47 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=i7+H5cwr;
 spf=pass (domain: gmail.com, ip: 74.125.82.171, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38747f42472so5016782eec.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 07 Dec 2026 01:14:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796634886; x=1797239686; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GtAp4kZ6K1DCYT0x5RN7WgR/UM2sHaTwevtT19Z6c/Y=;
        b=i7+H5cwrQuRu8zs55g4Y6yH9oMLjBJyii8uSxiW5+erZpvIQFHAdrfrLbcd5dawzMD
         SiSZPVfKo4MPu+X9RB3lPcun4xaa5IAn/2/lpSgdYEe2CtlWZPedQrGkzMkCuObcLK6y
         HEFdogpwLlyvynNb3++7LWS0pg6l2ogig7SpY85vaBaoF3NBONcB6P8mTvak7tPP2hVH
         OOWDzeZH7HXywbRSlp5yM//yA1ogYGm3wXcMs1Dyzc6U0z+g4Jm17CDriK1KtApjGLt7
         aeT6rWofIJMCFopZvLAUVjNnOrSvU1T/APv56fCIE3MclDUCB0fls5cU/oaKa4M28wgJ
         vG9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796634886; x=1797239686;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GtAp4kZ6K1DCYT0x5RN7WgR/UM2sHaTwevtT19Z6c/Y=;
        b=KVVoLf78TPqN+v2nZPE89HwCi0HQtqaafypRQ4eGTHxZCVvX5+puHk3dAWGq7bNADY
         7/a/BM9Cg8Xr8TlUw6tn4RJ8pDgIhHYMAWB2ch/5R2k13ss7AS5YtLneuE+zttklZ+HN
         FbOJ7kmmoM2t1pf1t2fATF+wM4gVuTRH8SFqju561H1fZCJkr4l3l3ONbCvVx9vbeepX
         /ZFw9F3E7iN6mODHzUVr5aWDqxPXupFfPgpRbtk4lXfxqoSrwgr2UlXVAe3hI1L/rmB+
         JpsiPKEISeFCiBBWrII6B8scY7oqLTiY4e/a1Yq0U9//xm3Z5O1LdBPRYX4EONNgtOx+
         qH0w==
X-Gm-Message-State: AB4q+uHOzQzaWC2f2NaUg8v/+pDr1TeyeFYuEZ62Sf9WkE6JziaXFvXP
	ezI7kmj47r0e5RCNb8XKByka7UENzcbX1dTc/Lo81E7wZKBKg6LLEZlynKKRHKXURDk=
X-Gm-Gg: AZFdTZe+p/bL0CkHDvIrZC9hddK+BkS/WgLPTcQqNVornCSSES5WYEX1BHD+1akR0LU
	5cZuzMYHMii1366471/fjcazF4Zrf5fZ1gPYB4UkfeRkxusUm6DKlt0/AaTTxYZUVzj4JAHQ7d/
	5Ydv0hpUmLE7GhAMkKG9zxnbm0QXZ0rJLfSJQTMnsBltF0zm45daHqJPCw0N7Bqahp4WVMWNyna
	rxgkEcSUMNMy5eD4+8iniU5Q4/jDif1hCg66Tp0uCUh/Yy+AXlis0vgUlNh6K6Zt6FTKUkJLRMY
	dWW9QlXSq/f0/krCTIjhImOdFzwmLlEFc8Vs5bPFfZEPsRR5H/v+acJ4saIiScMmwcgywIPylVX
	jAbow3H2xzwgvVIbxeV1rxvPzizcohqBKRkcIDPG+2GgN+eOpoDuQDHa2K08zGyc9wvCduq2vAf
	QyBfA5zHorMNVRiBoq949JQXIG/+v8Hahcx+qgT4ySME7vn44hfkgi+XI5T4G5uwl8i6FIUwMHr
	vrc24dbOXRJlbekCl2gCxVHUHSVbnmqbsPS0pXScuaPFFgmNTfFg973lYS+B0/tkjUFlBaumqfi
	+VtNLoDboH75gHrzX5tIUGyGfE5XJeAUfOE90z0rrVgxCq4/VBpJuvr3rvv9AboXHLn68sr0hFH
	uLlGiCCuwHZVZt9GmsqGHwWwtOWbclreB1dp+G50dwX4GAT8TEWsdkmo+00wnCxEvm3xu4uLbdE
	XIGId4Jc5VaRNLVKVnQNZGUOwsetkOGvopR+dpIz74ZtDEEbnxErGwfzp/yUDPvR+VwEhXiMdpi
	30st0ndu6tIyRJ3Otbl1FUiGQytcWeB4bX4Nzqa9EU6mLMBF8qF2XneyedquWMtEc7S0bd9T3LP
	0P7K
X-Received: by 2002:a05:693c:885c:b0:383:729:cabe with SMTP id 5a478bee46e88-387521653c5mr10114593eec.19.1796634886209;
        Mon, 07 Dec 2026 01:14:46 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875222ff7fsm43967421eec.25.2026.12.07.01.14.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:14:45 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 0/5] meta-oe: Recipe upgrades
Date: Mon,  7 Dec 2026 01:14:38 -0800
Message-ID: <20261207091444.3768187-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 07 Dec 2026 09:14:56 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134176
Content-Type: text/plain; charset="utf-8"

Point release upgrades. Notable:
- gensio 3.0.5 is an upstream security release (msgdelim receive buffer
  length, mux close handling, telnet RFC 2217 range checks).
- ser2net 4.6.9 fixes a format string issue in the controller.
- pcsc-lite 2.5.5 fixes a use-after-free in the library destructor.

gensio, ser2net, ctags and pcsc-lite also get release-only upstream
version checks.

Khem Raj (5):
  gensio: Upgrade 3.0.4 -> 3.0.5
  ser2net: Upgrade 4.6.8 -> 4.6.9
  ctags: Upgrade 6.2.20261129.0 -> 6.2.20261206.0
  bpftool-native: Upgrade 7.3.7 -> 7.3.8
  pcsc-lite: Upgrade 2.5.4 -> 2.5.5

 .../gensio/{gensio_3.0.4.bb => gensio_3.0.5.bb}              | 3 ++-
 .../ser2net/{ser2net_4.6.8.bb => ser2net_4.6.9.bb}           | 5 +++--
 .../{ctags_6.2.20261129.0.bb => ctags_6.2.20261206.0.bb}     | 3 ++-
 .../{bpftool-native_7.3.7.bb => bpftool-native_7.3.8.bb}     | 2 +-
 .../pcsc-lite/{pcsc-lite_2.5.4.bb => pcsc-lite_2.5.5.bb}     | 5 ++++-
 5 files changed, 12 insertions(+), 6 deletions(-)
 rename meta-oe/recipes-connectivity/gensio/{gensio_3.0.4.bb => gensio_3.0.5.bb} (87%)
 rename meta-oe/recipes-connectivity/ser2net/{ser2net_4.6.8.bb => ser2net_4.6.9.bb} (79%)
 rename meta-oe/recipes-devtools/ctags/{ctags_6.2.20261129.0.bb => ctags_6.2.20261206.0.bb} (92%)
 rename meta-oe/recipes-kernel/bpftool/{bpftool-native_7.3.7.bb => bpftool-native_7.3.8.bb} (92%)
 rename meta-oe/recipes-support/pcsc-lite/{pcsc-lite_2.5.4.bb => pcsc-lite_2.5.5.bb} (93%)

