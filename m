Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.17769.1797503761727141613
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 02:36:01 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=VM04kGq8;
 spf=pass (domain: gmail.com, ip: 74.125.82.174, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-33fb4680717so1577308eec.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 02:36:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797503761; x=1798108561; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WxAnLK5nP46e0cWPG2JvUSKE1LIM+4v7jM7kbvuEqa8=;
        b=VM04kGq8oFTprS0Fk78cCvvGSkHsHOMc9ijNhMpEeW14+Rvz5k4WDUFE6rUkhKeOuU
         9wyR8plI91dYS2QmTQdeUBR/wY/q6dmvOQ4PTmFyIb73gEj3aX1yKEesbdZdbNnMMcdo
         vKyr0H5NdLqSFgQwh/8BGeyBfgnlJ1ss3VT+lsWgx/GrvWyY75009FWEU4vXq9dKGqjE
         RIrrWIivYOETom1rqSNGqTF0T9hxw1e9Xo4wbRLzfp/NgHeJDv01C25UFlKuUgO9+AbZ
         LWboSWrwj2hy3pJt0PECj0Fs6XcSl0fuGJvjuAsuxw/meD9Qln12ehqs/tnwECId7INp
         9EcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503761; x=1798108561;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WxAnLK5nP46e0cWPG2JvUSKE1LIM+4v7jM7kbvuEqa8=;
        b=HrxP9byFUPuXZHjeINUtf5w8J7eXyMsDjfCCYB8s8XFAsu19NSXWThk2KqByTjIVut
         7dlvhZEVbg1XzGpm3YSHnBWM5mlyap//j0MsGdFfD3OGtFu86DRkbrN3z7B6AI2fa/lO
         1MN6j1nDacmbU1aNGv70Hr7q6gcLYv+ZKq7v5AUCKe6vmaO8HzfZEnf6GSKog0o7Wq0m
         f/gYhzfYlzng5LfON4Jn8i2yWopfsrlZ51SOmmqDKRgigUk8fgF5QGfDG/aJDuVHEynT
         tY98rJYqeHc1s4njKuKurLYeI+QF1w7WzI2TFjqi3/Qx7QcqzulIUf4F/vQbxiBzQ9uh
         s0aA==
X-Gm-Message-State: AB4q+uFdAPJtigctnL9AgvwKe1vrJXiZGf6biL09pQ/YCMN6gPKSo7cW
	nJO8bbikS8Sa8wOVGwHNILnWdZgma0rS4Xt0cA2ElPNgEn/Fz2+ykEEnDaM7dOPym2I=
X-Gm-Gg: AZFdTZetmw4xxzcWY1Zp0IHeFM7f5g8IgCu+d8uZwDdpS0xckyCUFh4mTMsd7IPVRGZ
	EAF/XkPr1lNIsHlP0T2UwacUpYUoe0kF50NVDe2FrAdnZgyEfI5SkSVCW4lNUNnBBruhRdfBQcd
	+U0uJQmGrgQ5vZbaDZX6w5FztID1AMZALVC1IDG9Xn0RDutBliucAbTE7WQtMHdvCvskMJ8AmSI
	4RY9kEd44YSY1A4U2DVJD3obZ4zicvgSmEC9gZPGxM3wPFGNdzA9GogezqrdqPOH+r5aiTpI0Av
	an4N2hr0JW4qc1GfDOhaSp0cjLHsSn0W4HPTnKpFzjLpaRpNXScRLIS5GSRchZVmACL3zQy7LPH
	G1pk1K8NvElQXbclYpLsC97N90NNhSHpOy2/nC1Ecio95jR3BNW+zp7hc3SI3J2/xmBJFSfzkfT
	DqvRnQ0bYaxvEFCtje4lM7/TW2GUDH6jeTQ7QuH/fmjLObCnolv74MwBsF+X7Wlk2dG81G6CdZx
	r5/xVDNWetaDa2QbAkq7v1A6BjaqustQX0uWk199Tn5v/ox4nmA7wJ9OyN7rtw6SiAywR4RJqPi
	9+qRrcx/fRbbpjQ769lUZWps3jHqI1UCEoJQ+sniodPl0rfMaCkciZCspuyjZPhqfiGbWfmyYGB
	9xUX51jySyjM9pIevfu/rGrYH032QcYfNT227pWuqfWZGnzHcJMHn4lpfxVV+fN5k1Pl8iIpMgu
	/E+B7AfU/KC0sDgsKraIR2HCkEQ+VuxHgBu0Dotum72xTVqCUCjpY+t85hvC62AetqoYKvrBtJw
	WVupfAZuHmCB57A0oT8xLtYBrhkQkOzgNxMpY1aAQczu++riWmZts+7giPClK6Y9c0d1XADkqqT
	nhBIFl7E9zvjDP+QIjzSnYklew==
X-Received: by 2002:a05:7300:2d08:b0:38a:4c47:fecc with SMTP id 5a478bee46e88-38a725c88ffmr1688079eec.14.1797503761087;
        Thu, 17 Dec 2026 02:36:01 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a684182a8sm6008358eec.25.2026.12.17.02.36.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:36:00 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 16/21] proj: Upgrade 9.9.0 -> 9.9.1
Date: Thu, 17 Dec 2026 02:35:34 -0800
Message-ID: <20261217103539.603366-17-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217103539.603366-1-khem.raj@oss.qualcomm.com>
References: <20261217103539.603366-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 10:36:07 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134559
Content-Type: text/plain; charset="utf-8"

Updates the EPSG database to v13.108 and fixes bugs, among them a heap
buffer overflow on too-short network range responses, an off-by-one heap
write in GTiffGrid metadata parsing, integer overflows in NTv1/NTv2 grid
handling, the krovak inverse with differing false easting/northing, and
lost coordinate epochs in compound CRSs and in
proj_normalize_for_visualization().

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../recipes-navigation/proj/{proj_9.9.0.bb => proj_9.9.1.bb}    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-navigation/proj/{proj_9.9.0.bb => proj_9.9.1.bb} (91%)

diff --git a/meta-oe/recipes-navigation/proj/proj_9.9.0.bb b/meta-oe/recipes-navigation/proj/proj_9.9.1.bb
similarity index 91%
rename from meta-oe/recipes-navigation/proj/proj_9.9.0.bb
rename to meta-oe/recipes-navigation/proj/proj_9.9.1.bb
index 4c96e51a23..6ac6010f41 100644
--- a/meta-oe/recipes-navigation/proj/proj_9.9.0.bb
+++ b/meta-oe/recipes-navigation/proj/proj_9.9.1.bb
@@ -7,7 +7,7 @@ DEPENDS = "sqlite3 sqlite3-native"
 
 GITHUB_BASE_URI = "https://github.com/OSGeo/PROJ/releases"
 SRC_URI = "${GITHUB_BASE_URI}/download/${PV}/${BP}.tar.gz"
-SRC_URI[sha256sum] = "791a0610547eeabb17006cfd49cdbd2034f3240f47ed5e88a1031811f4e2bcf3"
+SRC_URI[sha256sum] = "26b62002f5ab5c8b0ea77172b7dcff32e01a69b080e473f3a3b8bf2de5e23fc6"
 
 UPSTREAM_CHECK_REGEX = "releases/tag/(?P<pver>\d+(\.\d+)+)$"
 
