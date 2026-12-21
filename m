Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.51242.1797864966941049779
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 21 Dec 2026 06:56:06 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=nLhClJp5;
 spf=pass (domain: gmail.com, ip: 74.125.82.175, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38ac0618b8fso1718596eec.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 06:56:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797864966; x=1798469766; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rVKrjZoVeWm1QDIC7K/cVOFkBo17vSqDUSks3M2uDkc=;
        b=nLhClJp5OFC8nhhLIW0oyTzld0tNDECPyMVeu4mZkIowtxo1S0vpCMqY+YKG2Pl7ZY
         TlBLXwZS37N14G0Y7LgnpMJ41iyTxL9FKiKWjPjt/5T4QcLjHO4Wye6Xp9i8XJUJ3Aeg
         RBZ0h20eGnmHBg9va5VowlT/if6FQNxM9uODO300zHoPCxmPlxrd6asBEXdj9AOml3cW
         s/gamwAbwrQ1hIXIXEBZsfHenf0FfhU/T0nPbUescX9A/yYB/oUjImrxZkgbHq16TNgu
         bgCjLGhsw7JIz3fsKajQXYaxxXCd2qz31xpO0h2+cEWSmjY3wi/kN90CWhss0yd3MmGp
         6OcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797864966; x=1798469766;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=rVKrjZoVeWm1QDIC7K/cVOFkBo17vSqDUSks3M2uDkc=;
        b=YL3HCUNWOPNyr69mh64/VUqDh+3EhWLv4ZZO7Pwy1HAypSgo3CmFXdgaVch+ofhXkx
         UEmW5wnygtBAMJenVAldAhyMT+/RUgc7dx+31mHMf0AuAzLz+PIeZTIMm03MTpj+Tug+
         IxvfuPbY5CIKHACHm9e9KF3kTv8h/1DDTou/B0/h1Prb1+dg66u2WryBxir5W/f0unbi
         SgYORoqCh/6d4bOnjm0vak9or8YDT4FcxXDc1I96L12/DqJY1D/0tZpbAD5wVhFHhA5z
         T0Vy9NmNEcKK4f5rR1nc3Jk7ZxIdhffY/l34fjWq6SVM1UdPv7HsGVH/WBwP7ChOseGO
         LpRw==
X-Gm-Message-State: AB4q+uE+DACt/BvXXKzdHdVB6+8roVWGk8uM6EXHENMLrunY9tYKxbH5
	aNcVmJX+uJDJcSOyfVcGtHtt75VHkQCqa1KhJ20D3RAvpr2ddbJClHxee0AbBNZ/FzFM6nls
X-Gm-Gg: AZFdTZdsmgHU/6TLc5RlgGeGVfALc6ub1CSg9Cfrc51buRrHghjQtsJu+vLu/Dczntr
	7BsSTTzKJ5P9LAVeq/WzRCfexRMvwVN6HFo7UWvc0LgDmJhq2NJ/ZbbymHIJOdSrw5QTl2Tk7k9
	sl8ryphEEET565itjTLLecOtGuklH8pEBBkAHa0Va6JRm5wn55HrpQR+l4vMDf14H3QtXPxPyvt
	6Ex0eaGrHhTFLIvQbAYn5fPyC+kPg4qDW6ngMKsV1vS1w/kWsX84Q/XfbSxeoY1qmwleeFWUcT3
	V6SzFb4IFtxMsMkvXR4iBLiu8uKHySbFju62xmOlYAx86JInf04CfhV41Fj+Q/yhRF5KmC8LrLL
	DOu66W2Pz0Q/dlDCqzjfiNBAt3++jyDG7KP++WA3Uc+eHGcg8deOqhsP0oanar8eCKBLqOi1tEl
	2UCXVRmyjgLpFe7tWcwK1exwFpNXe0608hfaLezh7/FpcjalqRPa+H6Al1sjpIvbGiM/r+h0IrW
	0+IhvH7BAh3bMk4DHRsQNkJ4LIaXMl15imKUboZOMx9gyTU+1gjwYAr95ubIUV+ZkaSUVWkIwqq
	hd6FwD77LPaVfEsm3lLxbW8MqRbUv2SY5XfVQOzKmuxXR/hHKFiFQ7qHsi8g+Sp+d/MfpbCku8n
	P74lcVHUWyvc7k3I0JkTKz+mHSxdlCiKEjm//EhdtnBaoRLUQu5Kcd6H4pSbJmWFPG+UHT1HMnd
	Px6Aja4hgCrkVhsRH/cZrHhH/+03msZ6uafMExDgjQ94bX3YEl5WL1lKkcRCRqkCQe1d/u1607m
	aF1epma0fLjP6xnRJnpIz0BfiYhp9oFI4W8XoPqYMPDnrtSTbEEJ3Gp2NkKZvsolp4K4ZVJRK8v
	uQz0xDZx+CZlstUKf5OY9InLUA==
X-Received: by 2002:a05:7300:f187:b0:386:aa60:d560 with SMTP id 5a478bee46e88-38a9cfe8bd3mr10793840eec.8.1797864966065;
        Mon, 21 Dec 2026 06:56:06 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm24253124c88.9.2026.12.21.06.56.05
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:56:05 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-multimedia][PATCH 1/2] libopenmpt: Upgrade 0.8.10 -> 0.8.11
Date: Mon, 21 Dec 2026 06:56:02 -0800
Message-ID: <20261221145603.4042725-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221145603.4042725-1-khem.raj@oss.qualcomm.com>
References: <20261221145603.4042725-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 14:56:07 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134773
Content-Type: text/plain; charset="utf-8"

Security and playback fixes:
- MO3/OXM: out-of-bounds read with shared Ogg sample headers and a
  crash on malformed Vorbis samples
- MED arpeggio out-of-bounds read, MPTM division by zero with very high
  ticks per row
- SymMOD and DMO Echo DSP plugins: out-of-bounds reads and writes with
  extreme tempo factors or output sample rates
- Playback fixes for volume column portamento seeking, AMS, IT, MDL,
  UNIC, STK and XM files

Add UPSTREAM_CHECK_URI next to the existing UPSTREAM_CHECK_REGEX.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../libopenmpt/{libopenmpt_0.8.10.bb => libopenmpt_0.8.11.bb}  | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)
 rename meta-multimedia/recipes-multimedia/libopenmpt/{libopenmpt_0.8.10.bb => libopenmpt_0.8.11.bb} (95%)

diff --git a/meta-multimedia/recipes-multimedia/libopenmpt/libopenmpt_0.8.10.bb b/meta-multimedia/recipes-multimedia/libopenmpt/libopenmpt_0.8.11.bb
similarity index 95%
rename from meta-multimedia/recipes-multimedia/libopenmpt/libopenmpt_0.8.10.bb
rename to meta-multimedia/recipes-multimedia/libopenmpt/libopenmpt_0.8.11.bb
index 32ef0e7556..512139d8ce 100644
--- a/meta-multimedia/recipes-multimedia/libopenmpt/libopenmpt_0.8.10.bb
+++ b/meta-multimedia/recipes-multimedia/libopenmpt/libopenmpt_0.8.11.bb
@@ -14,8 +14,9 @@ DEPENDS = "virtual/libiconv"
 SRC_URI = "https://lib.openmpt.org/files/libopenmpt/src/libopenmpt-${PV}+release.autotools.tar.gz \
            file://run-ptest \
           "
-SRC_URI[sha256sum] = "976d259288c40cd285771f77d09eff3d02514511d5677ecfcfb53be5013317e2"
+SRC_URI[sha256sum] = "8cb9e1952fa7dc362a31cce97a6c4586de22edf042de427121a8d4919d77e724"
 
+UPSTREAM_CHECK_URI = "https://lib.openmpt.org/files/libopenmpt/src/"
 UPSTREAM_CHECK_REGEX = "${BPN}-(?P<pver>\d+(\.\d+)+)\+release\.autotools\.tar\.gz"
 
 S = "${UNPACKDIR}/libopenmpt-${PV}+release.autotools"
