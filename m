Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.17416.1797695892929197161
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 19 Dec 2026 07:58:12 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=GCrsR3Sj;
 spf=pass (domain: gmail.com, ip: 74.125.82.179, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38a43c0b706so4741262eec.0
        for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 07:58:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797695892; x=1798300692; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C317kCVBccgAZr3EF57i7RyRYEEIdrmVRzpviUFTBNg=;
        b=GCrsR3SjhKR+O1mMI07ZYFaldeemR99tkDDDmU2Qxir6HaY5UrQ3Z52tc79hPc73+P
         rXi0RxTtCyjtkAeLTjozB9QVPvH4WGqMPtNMGVtXDpSwiUFWKv9EBt/lFiTJz0vKFqlY
         8l4JYFw3vmg8TNhcUMVwVPZc0i8Ll97ty4QO4qpBlfOM9jGLEg78FSZy+eDrPSC+Cani
         ZsYpnuFzgiXZQxDhnVpbyKC0NR0QWVwpjxINKs5dHat+x+ploPnC49Jg/VtoxjS0Pnve
         7JGdTdHnqhQ+L2v1ukZoKpRnWJsugAfLeMaPbv2fckMnctrczpG8q+FymoPoyye9NwC5
         4WFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797695892; x=1798300692;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=C317kCVBccgAZr3EF57i7RyRYEEIdrmVRzpviUFTBNg=;
        b=p5cbkDnp+LUEPoQeuPTcM5Kl+9cdsoBIv5b53OMCNOVLVUEw+BRtweP3nQmUmd401Q
         pUN9jdPKuxCgPEKxo6AaXLuxbmmdNtux3gpwt39WeN8Z+rnlkVfbOfDpE+SZPVREgCww
         JI763I3cnDUWUhYP/MrRFmBgvlpga208oTnYTBKEBXQOQ/veiAaBhzkqOanM8SEY32Bc
         eHqYKa06zKXY27mxHEOcsG8hNmE5X33Osyz+S1FKuNFOAr5hGccGjMKjIySYgsiDICB9
         IRGgqBkkrPsrcWdW5mP7J1/sPg0y0wPmgvd29KbslOHrAQnLOxaZB8V/S9ap8JJJhECc
         mi3Q==
X-Gm-Message-State: AB4q+uGydzR7rFf1oojZkHi/20aadgL9qdppqfQgiU0V0mOECKH+FKqT
	2s1+4UeyXxKdRIDymBJFx38OKzC9cMEGbbQrZQ6t/4fU8cFfgHUsMmLx+gY4GDLMweY=
X-Gm-Gg: AZFdTZfBH+jtmNVFeeFzBK3C8IOTU/2ftUQHjSvbWCP3bWyMyFxE7BFjlW4BolTthM+
	M9NF7BLx4WzPJrJ8UWWkUidh8ZyMOtDG/gIA0CwQonEefI5Hbdpjk9Ws3WDBixSTDs+cID9Lr5R
	Fj1TQhUkyFo0zRyDe+b+PB/bEMYu6YMvhru0cb+MuArrn59F6ckMkp/eCq01qZYsTfE460TjK6f
	xk3+jTxOQP+ybqgDTTUw258I3w2CmNsuicxLjaA2EmeCa9sEjtUjSlUJW1mhU9Vv5q7y7m94MOk
	GM8ZoGSP5Vs/1AjFXG9sQ2VUzAlEMJaurE2hUDmJM0B8PpIOOx8fpEeRCJs8XIX7nTxOUp+utXz
	clYjwkTXwwCtMKkbeNs0jrvFr/aN6MKIvMM3L80ILA9pKl2W5YLt/OhvncrbmlR0VbGJPIHEm5t
	5OpLYnNWZbyBM1JFKrvq8qVTxn61UIEfeextIUSn3x5ejDWEKPOQjqAldrNHKL7JQaJEJpQkabB
	/kHM73d1yVho+x3KiOiyH70d/WeXap8qxg+xzBQFgocn9sdiTSOcx45AoOXeaXTuoqSkYlNmr7x
	4qj0mZ65y03KC9T3Nks2foO671A/2sSNfg6g7ykJRKoA5+SIbt4ES33RZwE5RmUGd6Rm/XjmcOy
	6dOpisx1uWR4NYzy0TAfW/gPlkPRQN+aGE9Z/vzAr5bi9W7ILvxQ0ZR676PCCSEe8GlE2RA6wLq
	caParG5bO/YlBL0N2s7TjjvPFYItHHgGnOzPnHCg8mii9+32giMBb9qf2SZja9Kwvv3GQBQYtGB
	cGSaIwlnqWyUn9OldY7svodd2p4hhQWbh1KT88uTaVV03wZKW9LpJnVsJNkxvSMpTOpd9kXZrjc
	Qmz5ckkGLiP8lFyV/YIJglxcxSg8bovo35vjYfEmQfKtlGfa
X-Received: by 2002:a05:7300:324e:b0:361:167c:2364 with SMTP id 5a478bee46e88-38a9a0d3a82mr2833421eec.8.1797695892151;
        Sat, 19 Dec 2026 07:58:12 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fe9dfesm6904089eec.2.2026.12.19.07.58.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 07:58:11 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 12/13] python3-typer: Upgrade 0.29.4 -> 0.29.5
Date: Sat, 19 Dec 2026 07:57:56 -0800
Message-ID: <20261219155757.423015-13-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219155757.423015-1-khem.raj@oss.qualcomm.com>
References: <20261219155757.423015-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 15:58:15 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134725
Content-Type: text/plain; charset="utf-8"

Fix Pydantic validation of Annotated CLI parameters.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../python/{python3-typer_0.29.4.bb => python3-typer_0.29.5.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-typer_0.29.4.bb => python3-typer_0.29.5.bb} (94%)

diff --git a/meta-python/recipes-devtools/python/python3-typer_0.29.4.bb b/meta-python/recipes-devtools/python/python3-typer_0.29.5.bb
similarity index 94%
rename from meta-python/recipes-devtools/python/python3-typer_0.29.4.bb
rename to meta-python/recipes-devtools/python/python3-typer_0.29.5.bb
index e454e673f6..76c48e49fd 100644
--- a/meta-python/recipes-devtools/python/python3-typer_0.29.4.bb
+++ b/meta-python/recipes-devtools/python/python3-typer_0.29.5.bb
@@ -7,7 +7,7 @@ HOMEPAGE = "https://github.com/fastapi/typer"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=173d405eb704b1499218013178722617"
 
-SRC_URI[sha256sum] = "e28fb5e6b0c64359149bd670a79d3b3bd201136613ea94c85ef84c6c86e17ce6"
+SRC_URI[sha256sum] = "10a9806f2b03a5579ab2ebce39c5daba9c268b61b1a3e485db040ea0e1342e68"
 
 inherit pypi python_pdm ptest
 
