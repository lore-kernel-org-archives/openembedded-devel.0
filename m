Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9387.1796284328031046864
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 02 Dec 2026 23:52:08 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=lqVYBuVA;
 spf=pass (domain: gmail.com, ip: 209.85.216.50, mailfrom: raj.khem@gmail.com)
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b439e37813so7691424a91.3
        for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 23:52:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796284327; x=1796889127; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s4QgMhIf09zrsYDsPBeDsKQy1jP5rxBh4ekpmwrfAqA=;
        b=lqVYBuVAFq1qkIdPkRzPW5VGA+5RTrpQ1qR3S3HLjuxyLZ/qQAP5oFx0OuQ7FGrVB5
         8ebHNUYZZYA51STYSun9+e/fV8kwzqeRsLoKiCS7Bbpc4p0AYdf+Sv/ASIvtWpq1u6O3
         Tl26ONz79IQ2aDDJWvpxO9y1YNoH9rC6jLbzKRYdMR+vA+Srt3l/quArPgpurhBfUgnH
         xnS01TMpEIVnWGh9wB71aSZdjTwOjdlZ/qaGRlLyGV6a7Au7HEVYhhPmbfsKeuShunmR
         SGiUQzWdSq16uROCmxqcXjJqtHlGkSWPBqlCwGD46cquBDhsXCDLRPLfckbhfWEEQNyv
         cAwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796284327; x=1796889127;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=s4QgMhIf09zrsYDsPBeDsKQy1jP5rxBh4ekpmwrfAqA=;
        b=Xu1nm6FGX0T/E2zNtC2G4EeFDFJgNiPjmIwFuKNn7JU/Va0l7mJOtXrCoD/lIdvFof
         CDAmDaokReRzCLVEOgQhdjHTkL+kAYuC98PaMKWV5z75/YbJhJyNKRKJBBmkjLFFVPkx
         uKUo66yDHTwKjsBZkeXnpwKIu730ieOByrlCLZC7fqHg3dekVKbTqq+ikDB7rTyAtSuW
         9ZVaxzodDIcuGHdkDvZqBWoImort9sbWUZYVH799cwc4QKriI/R74YkjrxVUGj8LN8Mx
         S9eU3mJPdcqzOvwbUnJeW11T7nC1+1O5flMx8PDcpnp08fSTC/zJF7qZun+Pvz96OmX0
         WbZA==
X-Gm-Message-State: APuU4Z/HF5OwFJKWxMaJCKU2PN1gcx9PMQzymDjDs+U8Gu93Prjyh6Ll
	lfy+aPv/qgfUM5Qdm0F7TOPeYzADsky4z5apNFvzCLt2HjTBIySvFDn7SpjMRMUx
X-Gm-Gg: AZFdTZdGWWA3JV5q91GhpZ2By3IjKMAcyiXTR6yldpAGtxScx6kNIV5kGSHYMcsF5QN
	r5QcL/hEKjwSfbx32Jm0wYR5BC/sxyUYYMm5U7y9esr76Dig2fxY28dgoabBIcv5Rx5AXS0s9Af
	XCthBrcHMhGUfQdDHg4yt9Q+dVA6LLaz0AcZ7Qz+EqytbyPNKkfyPI9Dkm5Wb4L0Fjar3ypvfZj
	npYhx15FCp1qANockMGJDHjwTrsjfPELZTGQ9tCYoLsqisTYlwOLVMTgPRgJA0ivABtBqDTqQOT
	E6PYpzRvMp7pTGKpDtJJrpILgbqhwHHLYgVeAyz0xKavQadw7vjyMJ4VhJjx3FwYK6UdTxsBvcn
	dF0yi5vaYLVRzSIoh5lFYZLgDsMWL3YbS9Fjja+RzL5V0cO9nC45hqDTkjmGoC3lMHOuCOtLYNp
	CleWSajqHD3OPa+fs8YNCuU9150Lz1ElgSEnVKw8T/l2cqh9apZLtYUeh1RPWEGa5ttgBuJSdoo
	BWPvsHNgNnj6MPXgb6nGhBTB6zuINyEGV0yne6gnkDBjzpWKEhXkMkIG1fvnvcp5ZH6Hf5UQ9qp
	+UIL43wGnYl17kJPO3WTO8q0jqiPl13nEYrl7qNkB+DEMPxbOMetO9i3NxP263i1PrhNX40Q6Wq
	evbbzsWa1rmcCdFqbB0ERwQu4fgU+CIManKCVam4lCvxuVpwNE+8OVGvJmRlU8WG77u7N5Jbfyl
	J74gak26T6BFWRe2z9bIAmIOFU8L0RH6wNX30LXvgyliWnoUF/JHMAzr6gB/4bl5xDOuh1jWC/Q
	6krqOgZKbY0EX8OYOcXdXcJh9KSSAZG2vDhIrgKaT6bquRUDMv2fCHZXlPT6vcaCyB+PXrVO7RT
	quxTjA==
X-Received: by 2002:a17:90b:3e48:b0:3ac:adce:60ad with SMTP id 98e67ed59e1d1-3b41c98a343mr37706999a91.22.1796284327330;
        Wed, 02 Dec 2026 23:52:07 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b2156c2sm30558208a91.0.2026.12.02.23.52.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 23:52:06 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 03/13] freerdp3: Upgrade 3.33.1 -> 3.34.1
Date: Wed,  2 Dec 2026 23:51:51 -0800
Message-ID: <20261203075202.3404502-4-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203075202.3404502-1-khem.raj@oss.qualcomm.com>
References: <20261203075202.3404502-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 07:52:16 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133867
Content-Type: text/plain; charset="utf-8"

3.34.0 is a feature and bug fix release:
- Shadow server: new Mutter backend (share a GNOME session, also on
  Wayland; WITH_SHADOW_MUTTER, OFF by default), several subsystems can
  be built and one is picked at start, clipboard and display control
  support, RTT/bandwidth autodetect, SynchronizeEvent.
- Experimental AV2 (WITH_GFX_AV2) and HEVC codec support, AVC mixed
  mode, a clear codec compressor, AV1/AV2 encoder options.
- Experimental server side UDP multitransport (WITH_RDPEUDP_SERVER,
  only with WITH_RDPEUDP).
- SDL3 audio backends for rdpsnd/audin (WITH_SDL_AUDIO, OFF by
  default); SDL client debug overlay, multi-monitor and scaling fixes.
- AAD: sovereign cloud table for AVD authentication.
- Many robustness fixes from upstream's Anthropic OSS scanner
  findings, leak fixes (rail, license, pcap) and gateway regression
  fix. Upstream says CVE IDs will be published later in its security
  advisories.
- USE_VERSION_FROM_GIT_TAG now defaults to OFF.

3.34.1 is a regression fix release: GSM610 context reset with SOXR,
rdpdr hotplug with several connections, AAD error code/JWT parameter
order, and clipboard file relaying between FreeRDP X11 clients.

None of the new options are required; the defaults keep the current
feature set, so no recipe changes are needed for them.

Add UPSTREAM_CHECK_GITTAGREGEX matching only the 3.x release tags, so
old android/ios/beta/rc tags and a future major are not reported.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../freerdp/{freerdp3_3.33.1.bb => freerdp3_3.34.1.bb}         | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)
 rename meta-oe/recipes-support/freerdp/{freerdp3_3.33.1.bb => freerdp3_3.34.1.bb} (98%)

diff --git a/meta-oe/recipes-support/freerdp/freerdp3_3.33.1.bb b/meta-oe/recipes-support/freerdp/freerdp3_3.34.1.bb
similarity index 98%
rename from meta-oe/recipes-support/freerdp/freerdp3_3.33.1.bb
rename to meta-oe/recipes-support/freerdp/freerdp3_3.34.1.bb
index 483017ae6a..571cc67d93 100644
--- a/meta-oe/recipes-support/freerdp/freerdp3_3.33.1.bb
+++ b/meta-oe/recipes-support/freerdp/freerdp3_3.34.1.bb
@@ -8,10 +8,11 @@ RDEPENDS:${PN}-ptest += "cmake coreutils"
 
 inherit pkgconfig cmake ptest
 
-SRCREV = "65bcca1913a28cbdd7eb913599f692bd2b707991"
+SRCREV = "fe1886e0d4a32b2570d7546c27cf47fb2b58973a"
 SRC_URI = "git://github.com/FreeRDP/FreeRDP.git;nobranch=1;protocol=https;tag=${PV} \
            file://run-ptest"
 
+UPSTREAM_CHECK_GITTAGREGEX = "^(?P<pver>3(\.\d+)+)$"
 
 CVE_PRODUCT = "freerdp"
 
