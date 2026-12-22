Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.76257.1797952039413380639
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 07:07:19 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Qt7WyAMS;
 spf=pass (domain: gmail.com, ip: 74.125.82.43, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b589050416so704068c88.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 07:07:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797952039; x=1798556839; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=cVCz0XotQa8eR/aa/0lN1Ob8hICTzGXeqoBpGBK5+Pg=;
        b=Qt7WyAMSc2im5PeY6IF8kdhdjVKnoQCb/3W/3TgOFrbKqhfvZWUzU8ChqNMqmWaejZ
         aA3BfHW4A3JCWe2QbdaXoLAE3MzZMJIhW5kps0E2yX8Z0Gp6OiS1kdYqoJg4bEBiRIfo
         9n8mYTHjt7T7y90Yaotsm0fQspBck7fmAsMEPG2zVl0Z6miyH5ypUuADvXiEX9kpyvrm
         O2UVBUWQqEo1nNZ263NXBuk6j9MpbWbWt+UwP8jUD6sbB2/43LtolI4PnTYdxM+Q0NGw
         x+GHrdPfkaptqEzkkDOmqQnKnt9uvhg0A3nRJ1DOypVtGcpPHpfpz/P/xil9Y+dWpKis
         CkPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797952039; x=1798556839;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=cVCz0XotQa8eR/aa/0lN1Ob8hICTzGXeqoBpGBK5+Pg=;
        b=toMW7sWpcQgAW0S81Gt5Jvnx4xoC7QcV7W/JjuFu19fiDEgQr7rQOv5DBwDxfFIkGH
         oPKML9zujGyoRMsG+RpSvuZTqRYqZ9IJzJHcbtmRO9wV3Yq/Y76dsQ81OZYpI7SZQZ8A
         La3dkuBXVkxpsj/PZM3lhkVtrNwr+aInn0ckzgU09Te/Sa23umOyslBiM0//MJuAJiBC
         wBnPnnMFIt/MYycHbXXYO/my4xUWavMuN9nqNEv9aFq9tbSnp20BAXz+SXr0Rr5daPy0
         p+qf/lqWzbOnnNeoll8KOi+WtV9zrEl78IK+3sQdkIn2FghB1sSXKl076D93h0Rd6aoM
         s7iA==
X-Gm-Message-State: AB4q+uHmwu/s4Dzj5OSmcCmXrdv79+RxGKK8btcAiWUwRl6XvZ2ixYlP
	x5fTW9O6AKhzgOIM6XPdA+CF0Yt++1Yj96hsdIq7OliVshw24U4wY6BjhgdcIwceI68N6h1C
X-Gm-Gg: AZFdTZcSMgXaIU8RX4p9gx7zJE1y6JlIk14O5BMYGB1qv28L5G8G2jPxCS5uEXdDt/r
	3ZWoKbDToEdty312LyZrSTCIj/Rc7OljQx4uw22nPQhdF3sIVK4+se6dNEDojgPAkQH0jY7W1QR
	5uDRcZCgOubkgW+ni5v0U3CULGGGxCaugQ6I0288M1Um0v+pLzho92tsyc+9+3k4vte0fIsk9EE
	RoruTCcq2JbL9RGqgI9+ASIfBnA6eeD5OC9GCtRRbtMqQpnvxWnJvi6CGOWcWKiGzwdPxSD3X2e
	C3IpFKqlEmvO93NBBIvk0uL//eDsfY2CVBzbBx4KDRrJiHHcY1T3Vu8z2LG+s7TmEdmoKrHumTE
	b1PTjc/TvbTdXceD8LPOgz0h5tTMFMW3Tpv+re/4Lh2FMALRvzV0J3x0N6xajdVXV1fFX5m65vt
	rbDLcyatIqrqJwUszKq9tfEQTA72/dP5ovdHPitunNsD3j/BIQMlGUmgnZ3bsmkLMMsCG2ePIP9
	TET+hu5DHovKaGHLZuOah8BTvlJfLa/2RJI1IxGIVooARgAlLORxJHZZPVbKNCOx3CbWMXGuqOS
	mMarNHk/4JS30cD7Kx7hjGO1UkbzsGZwDx0IMP9hby5zn3rPzteeH+wuB7f8K5F+ESm3EQMPo9o
	uiScKJ/+g5uCG9JP9Ege9Y0j7MsLUeIzBPn616rT6hbBsazkDqS97Ws3F9z/rNneUT5n1yclUnG
	hENrSIJKJ87M5UyFNmtwelXhPB7aTOAqPtyoKB7P9eRbOKdsJ1SaXCvGTVjWtTDR2jBUN8Vqgeb
	Woiqq5YalANG+Z8iBooaAJb3JN24V1BZ0vjjj7TOjUenEgb7WUvl10REsy1DkoL9PK0+TbNBl73
	HMyWvuDgrXE2mXSwsotieb/WWw==
X-Received: by 2002:a05:701a:cb92:10b0:1c5:6023:771d with SMTP id a92af1059eb24-1c9b60ceeadmr2004608c88.10.1797952038703;
        Tue, 22 Dec 2026 07:07:18 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm33884176c88.1.2026.12.22.07.07.18
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:07:18 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 1/4] python3-cramjam: Upgrade 2.15.0 -> 2.15.1
Date: Tue, 22 Dec 2026 07:07:13 -0800
Message-ID: <20261222150716.1731272-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222150716.1731272-1-khem.raj@oss.qualcomm.com>
References: <20261222150716.1731272-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 15:07:21 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134863
Content-Type: text/plain; charset="utf-8"

Bug fix release:
- File.read(n)/Buffer.read(n) no longer pad with null bytes past the end
- Raise instead of panicking when a Buffer/File is passed to its own
  write/readinto
- Raise instead of aborting on a negative seek or a huge Buffer growth

Cargo.lock only changes the package's own version, so the crates list is
unchanged.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{python3-cramjam_2.15.0.bb => python3-cramjam_2.15.1.bb}    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-cramjam_2.15.0.bb => python3-cramjam_2.15.1.bb} (89%)

diff --git a/meta-python/recipes-devtools/python/python3-cramjam_2.15.0.bb b/meta-python/recipes-devtools/python/python3-cramjam_2.15.1.bb
similarity index 89%
rename from meta-python/recipes-devtools/python/python3-cramjam_2.15.0.bb
rename to meta-python/recipes-devtools/python/python3-cramjam_2.15.1.bb
index 4485523c37..fcb8badaf4 100644
--- a/meta-python/recipes-devtools/python/python3-cramjam_2.15.0.bb
+++ b/meta-python/recipes-devtools/python/python3-cramjam_2.15.1.bb
@@ -6,7 +6,7 @@ HOMEPAGE = "https://github.com/milesgranger/cramjam"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=a73b65c6322eb0466b467634152cb7be"
 
-SRC_URI[sha256sum] = "75bcb85550199b3cb8bf514aa3cf2bea846da0ffd55a1eec3db5d278d8578098"
+SRC_URI[sha256sum] = "24fb6788d6e4e1c087fe527dfe524eb06d32cd6f61e674183c5dba4f716aeecc"
 
 require ${BPN}-crates.inc
 
