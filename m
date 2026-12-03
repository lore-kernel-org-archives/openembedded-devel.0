Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.9282.1796284332060882368
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 02 Dec 2026 23:52:12 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=kMXXttM8;
 spf=pass (domain: gmail.com, ip: 209.85.216.50, mailfrom: raj.khem@gmail.com)
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b51a9606e8so5192602a91.3
        for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 23:52:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796284331; x=1796889131; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eTMEaPbNm/TC4iRX1L12u+LB4Nv6dqFXBJAk/NLw1VY=;
        b=kMXXttM8oL3e87AvyOJf06JEsobxHqNM86cdrDUCCLJQ27vk2X2UNf5UNG/yV7D6Jg
         6zLuwpcJ6hunnvccr3U14ptous3rUEz8NWMLmAlLazd2arrqM8PJqthctysP8+f0rjO2
         Yl4CnHj9GxmUcquFinKokXbMZYZKXcnLcE77E7xYgptTi3koU7MyTzYg1P2FIwpFay27
         fOAY3UcZ1H0/nCzAT9SRi7KLVvQuCJMz6SYbcc6OyWBHV0ADvtRy3rfW0arTOWq6Yera
         1CAHf/at3EsMi9lZjIccoDu8iYM0Hw1ZBH0rVAWqTBXXXsih++ZvQwe6OWqES3LRdl/F
         UGpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796284331; x=1796889131;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eTMEaPbNm/TC4iRX1L12u+LB4Nv6dqFXBJAk/NLw1VY=;
        b=RQnFGvM8C+4YRmmkR7tRECCOnYDt6Hh2bJt4aoeewZYTlGVeYySuIedeBVArUvgzgn
         3/RBqrga4J1QBLnsuDHokDmr6X3KQuuSycu5QYQz2J6xFL+9bMzdeodSbKKMz7pMYxyw
         F7+0b6sTzUyEyIXLh+6EORoWSmg3ezIX7enAlOc+n2WWNuEQAJ0o87ozy2CBcRfv2xU1
         CJsC05xaT1QAYtcKCKOWIuCZlaOitBSNmEkB83yfV0Hri1lAgGpZxVIogfEc8OXc86Kz
         vYmG46egJKyQPUYNTvJW0G//WMc6BmByGgFaxcrypa8VCjotbKlEMrzdn6S/UroFiK9O
         KTAw==
X-Gm-Message-State: APuU4Z8Z2dPUDUnSlBZ7gkIDnKMfR4PNbIrNfhtvTdpfKv3e0Ccmi5be
	vHP+11Usn5mdzZ6pfrJWx01DVnspnb8slGGS059/l11PljwIXsHyGfZTA6Dy+0gJ
X-Gm-Gg: AZFdTZekj1y8W9WYswGGXwsgGibpoAH7wMWqiwgKIWgVTy8628R/q8UxlGMl3nCXFh8
	FZoItXU9BxI3V17xv4BJEUnSIS2/yne6ZHH4JCt51uShJXzgN0Bvk7xvsaQ8Y512HVBVW37aSOl
	lI5tpRpZSrSr8OKkjtf99ZHWhbvYVjneHRuJhCSQu/o0Np47HDuuZLmEzHCurNCdimfLyL1gVUA
	lWraKewRN4c4/hjEsbM0wx29+XAFP7LP6Inn3cWUpw5AUCn+7FILq9gG/ySJvw8rQuwChamPjmp
	LjYNsnivG3Hb67qLNyH+45GhJKt3mv8Sz5eyEAkStT3sTwfCupsdZIyy1af1bKuKJyUto7qcHGn
	SkEJYrGl273vXHBb6lH30nhczXWp20yXw9Bb8pllHkWfRPAjK6iZ+gaIhYhmlPJBEDKLbYaKNJt
	TidmzbgmXt1XY7JNtiCZrZTlXT1hd6rLSTXRJQN1mt1LWnsH5kimQADsDf686MOw/h1v/5MjK/z
	dWTbNCt0lhtFRRjx+Fu+XHXLixKFZQipNwROgWFZry5Q/O/leewmv2S39OYaCA/mdc5qnLRFqw2
	J+PUTgl7JHOOULGJhM7QN1Scz88NtwNYilaTFRYDT8l40i1oqAyxQPnAFaYjz501y3HiBE7NAS3
	T/+sqcd5FKjvtSxQInbIxCrchhua87V1wycL6NITVxYFhF7xi9ojadDexU9o4Vphf9BnLhA5uMm
	KVrDrpDDAlzwZ4zUtN8eWSOtUFI6wk7oOy+tLPIWIanoGXAw8hZ5NKSXCpNMgBJGfZvneI22wpA
	I/QC2zaVdoI1QFyAkL94G2TEhfD4es3lWnCmqj7alpwVFdpIZpBUtj/1vHyY5eBQeE91fWyLThl
	913F
X-Received: by 2002:a17:90b:48d0:b0:3b3:b5b8:1f43 with SMTP id 98e67ed59e1d1-3b41c97115amr47630619a91.62.1796284331441;
        Wed, 02 Dec 2026 23:52:11 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b2156c2sm30558208a91.0.2026.12.02.23.52.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 23:52:10 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 07/13] libsdl3-mixer: Upgrade 3.2.4 -> 3.2.6
Date: Wed,  2 Dec 2026 23:51:55 -0800
Message-ID: <20261203075202.3404502-8-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203075202.3404502-1-khem.raj@oss.qualcomm.com>
References: <20261203075202.3404502-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 07:52:15 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133871
Content-Type: text/plain; charset="utf-8"

Stable bugfix release:

- Lock tracks while mixing them, fixing potential multi-threaded races
- Fixed an array index bug in MIX_SetTrack3DPosition()
- WAV/AIFF: fix a stack overflow in FetchXLaw() and undefined behaviour
  when shifting negative values
- Fixed 32-bit timidity output; timidity license files corrected to
  LGPL/Artistic (timidity is only built with the fluidsynth
  PACKAGECONFIG, which enables MIDI)
- Synced bundled dr_flac, dr_mp3 and stb_vorbis decoders; bumped
  vendored libxmp, libgme and mpg123
- Upstream now notes that the library is only intended for use with
  trusted content

Add UPSTREAM_CHECK_GITTAGREGEX so that only release-X.Y.Z tags are
considered (prerelease-* tags also contain "release-").

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{libsdl3-mixer_3.2.4.bb => libsdl3-mixer_3.2.6.bb}        | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)
 rename meta-oe/recipes-graphics/libsdl3/{libsdl3-mixer_3.2.4.bb => libsdl3-mixer_3.2.6.bb} (93%)

diff --git a/meta-oe/recipes-graphics/libsdl3/libsdl3-mixer_3.2.4.bb b/meta-oe/recipes-graphics/libsdl3/libsdl3-mixer_3.2.6.bb
similarity index 93%
rename from meta-oe/recipes-graphics/libsdl3/libsdl3-mixer_3.2.4.bb
rename to meta-oe/recipes-graphics/libsdl3/libsdl3-mixer_3.2.6.bb
index 10df37632c..b039f00ee5 100644
--- a/meta-oe/recipes-graphics/libsdl3/libsdl3-mixer_3.2.4.bb
+++ b/meta-oe/recipes-graphics/libsdl3/libsdl3-mixer_3.2.6.bb
@@ -5,7 +5,9 @@ LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=df8f4d887d3997f6e9cf81bb7f43dbf7"
 DEPENDS = "libsdl3"
 
 SRC_URI = "git://github.com/libsdl-org/SDL_mixer.git;protocol=https;branch=release-3.2.x;tag=release-${PV}"
-SRCREV = "72a81869b45e249e8e67102db4e98dd2441f05a1"
+SRCREV = "53390b72d605efddbd7385e6fcfcef592e9d82c0"
+
+UPSTREAM_CHECK_GITTAGREGEX = "^release-(?P<pver>\d+(\.\d+)+)$"
 
 inherit cmake pkgconfig
 
