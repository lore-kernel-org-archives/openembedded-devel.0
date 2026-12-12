Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.32490.1797073464756363884
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 12 Dec 2026 03:04:24 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=OZXPfzfp;
 spf=pass (domain: gmail.com, ip: 74.125.82.173, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-387486ad5abso3254219eec.0
        for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 03:04:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797073464; x=1797678264; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4s2ZRLeUMSTdgIUW19Bvph7aEUL17Fx0sV9CPXw7Fcs=;
        b=OZXPfzfpLSy6aG6/I6GZb2PptRh3rXPbAsmGXp4hiFLioRWM5MT2wj3Ba1vOQoqle7
         k7dYRNDvLzXIBgUPklgmaw/k/YN+6zbjTpAzn/g4a/atGXemlv3gxBWOGXY25mZhMQ00
         yj4/Hws9hJytBMNQ2AFBiW7/k5FEq00Vp+uRTVXDATbide3KUvy5HRLmItD7CkydJQ4P
         t52i86t4Xmjs9WD+2zj9yrWRwbe29r911qoBAmxodIaXoF9/KTnMZn3DrPf49bJnMFMg
         vgoLItxYpKiljX6qaggJT5dQc+gKyN7oQjZ3dDVY8jRkbeTftXkdxoYgo2jgqalf0jG8
         hGng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797073464; x=1797678264;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4s2ZRLeUMSTdgIUW19Bvph7aEUL17Fx0sV9CPXw7Fcs=;
        b=zHbfAQpAYzqqmOB8GXMDkAEL8oAppzdm+6zpRznST+E8thQ88jeQ9AwqMqvzmCvR+Q
         MSEsemdp73w/HYHIpC3RCkIhyU7S0UNJnYiPz4bvf+AnAfRTD0SsI7QJks2soMyr9heM
         WOF9QZ6r9TGf/xt1VNHL1PuG5vg9C1LfoXgsLnkG3m8pDpaVFE0w7LeEl2kkuyucYnnS
         D/rLqcTYJJ9OO8GvFCAgE4FAeFTadCKKSbJvPFLv/kVo1uadr+F8f2pUybkwZGlZ80b7
         Uv/NWREqTN3307CXQdrKmduTe6fTeWVd7F6aFnn8phRmgR7nWs8gmn5IpoEAHQL78yST
         keNQ==
X-Gm-Message-State: AB4q+uEXfExRlHuIgJ7eAXt+LyTHYLY9Yh0EdvFVypPpoS4tCmKNTmHN
	fe8TS+zXnFTqrA4z7vl1G7E4mkINFruDYoh582Ohg9ep+DaKRT5CAtIm8Aswk/aStlw=
X-Gm-Gg: AZFdTZeWnVHsDpR3yPyAsQ3F4RK6XEgaLGyMPoQ0Y3vrq4LwuF68koLMxe+TKf/GwHO
	MkfZ8CHFlG/yuMdkTx4VcmZ717ZSrVdvsUT1ZXDBJZGxPgrH5vEZtD0LG59gO3FDq8dyZWqH5dj
	Zenin8uNU4/c8Uo3W2AXcgc3yZDa5e1TH+l4ZFNBewoki3axNfAxiz1Dl55o4rQQJHdsMCBLhlM
	T41GbZSm7KXeWK9n3lfe7oFxfg/oRVZKAw+I88OC1NAfwPWiOGHh7Rc95e5TOh5Fp4cuZiRPIwU
	rZM8IlH1mtoSVnxHaHYCrV32CPpF4DqXQJuAZAIO27uUxfwg/xSW3I/NOWIufYCl5OjBg0lBySi
	4vR63uN4JyTGEnZ0ftR7DtJaT6ZmBM+0mA8aZ4wKWiRy8w9PffXsfmvHjVkO3FgUVafveSymlzn
	Z7NV1A5bHTaT9UsRoe6lwSELTaHYfDWDVmfiG3PtNLSKatK2KYguwFBQqwt8KaUJNbXw+6R5lZu
	QD1tdc2lgbLT+5SBE1ziABDVYFGQ+MZl+ehZZ2rxF+rJXyXTJQbrQa6nyHGPNlR7Z5uxuh3+GSn
	V2p8V9LSeEXZ+kroonVLJcgHi8HHgkXGpxN/cUU7LR/q014cQeqJC3WcC1rOjCiOPSo8tdIn0Ar
	gkCENuEDMCFxLjKG1XT53MEX27xCzAUoD0mKncyEASyPQVXQwXC7kAsmm999nSoK6wsBPvFzzwh
	+l+0prSDut30XrfH4/kDn3KGDaTcUGkQoPpDqaj7hy9zRZuWHxD9TAi4pzGKILbJnKfAchmSWfI
	K+K7FpfLhjU+CQN76Xaui1FZAVcgMvd9rG90m/ep9SCNULN+Y9yexhWWUw0oqm3tkgToMa+5KKT
	n641ISWsBfee2haYpwbyXwDiJQ==
X-Received: by 2002:a05:693c:3101:b0:386:1e2e:ce0a with SMTP id 5a478bee46e88-389f643dba2mr1635108eec.27.1797073463925;
        Sat, 12 Dec 2026 03:04:23 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76daffdsm7474970eec.19.2026.12.12.03.04.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 03:04:23 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-multimedia][PATCH 2/2] mpd: Upgrade 0.25.1 -> 0.25.2
Date: Sat, 12 Dec 2026 03:04:19 -0800
Message-ID: <20261212110419.3650853-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212110419.3650853-1-khem.raj@oss.qualcomm.com>
References: <20261212110419.3650853-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 11:04:30 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134358
Content-Type: text/plain; charset="utf-8"

Bug fix release:

- fingerprint: try the next plugin if a stream is rejected, rewind the file
  for each decoder plugin
- queue: fix "rangeid" in random mode and "current" after moving a range
  forward, clip the window instead of failing
- reject "inf", "nan" and huge values in "rangeid" and out-of-range song
  times
- sticker: fix a crash with a nonexistent "base" in a filter, delete only the
  cleanup batch
- tag: ignore malformed ReplayGain values

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../recipes-multimedia/musicpd/{mpd_0.25.1.bb => mpd_0.25.2.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-multimedia/recipes-multimedia/musicpd/{mpd_0.25.1.bb => mpd_0.25.2.bb} (98%)

diff --git a/meta-multimedia/recipes-multimedia/musicpd/mpd_0.25.1.bb b/meta-multimedia/recipes-multimedia/musicpd/mpd_0.25.2.bb
similarity index 98%
rename from meta-multimedia/recipes-multimedia/musicpd/mpd_0.25.1.bb
rename to meta-multimedia/recipes-multimedia/musicpd/mpd_0.25.2.bb
index 5ef1f62df6..0f7e5afb28 100644
--- a/meta-multimedia/recipes-multimedia/musicpd/mpd_0.25.1.bb
+++ b/meta-multimedia/recipes-multimedia/musicpd/mpd_0.25.2.bb
@@ -21,7 +21,7 @@ DEPENDS += " \
 SRC_URI = "git://github.com/MusicPlayerDaemon/MPD;branch=master;protocol=https;tag=v${PV} \
            file://mpd.conf.in \
            "
-SRCREV = "9ae6703aa16b6140016aec643beb7338c01a7cc8"
+SRCREV = "16ed23c57bb85bc02db75caa3647793789001512"
 UPSTREAM_CHECK_GITTAGREGEX = "^v(?P<pver>\d+(\.\d+)+)$"
 
 
