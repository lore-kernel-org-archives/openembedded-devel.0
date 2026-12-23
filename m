Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3888.1797998941097883531
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 20:09:01 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=L6Wpew8U;
 spf=pass (domain: gmail.com, ip: 209.85.214.171, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f7607efdb3so12202545ad.3
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 20:09:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797998940; x=1798603740; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xz6524J1+09KH4enq+1SvX+N3DYxCjehT1JAf0+mSCY=;
        b=L6Wpew8UIfEvTFBeflL4QyhTrRZRUK/g0PAyyrdDgsdn7jcTiP2c8ccoaOC4/yvl3E
         G33JXiam1hLoUXqHKOLFt1P6juzoLMJdAye9+lw7l+JbWaYO+moZYHYTShNAqHdROaek
         L5DxbDBZvWyvc0aIoqoOcf3XMTR7tUdG19jwjsIBfIsOmFu09BJB2kzZJLqAg5x9PbVD
         HiA+KYrIfFYuZOiwMI+UmmzVhnQXgFZIzrp7mN/FPLClP8nxtOiuG3ZrIlnzfH62OKch
         Usb2yeydHwEzaIalQl7RtFYHBbUhF4dTHiFe6JbnazMEshDaUReT7pD2XETuAqO6zlfj
         mb6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797998940; x=1798603740;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Xz6524J1+09KH4enq+1SvX+N3DYxCjehT1JAf0+mSCY=;
        b=zkDZEitkAyCw+550CKmw4n41UeUrg2R5lfFmbhSFIJ28iVGXht4kUlVgFuRQiofgWn
         PYknwAs+1eQIiDz//iwiTZSGEgN0V/rAKROLZqIqyIGiyBEQkNSxjmsoAeD6N2IIssR2
         WpY7jMncpbGOvsIoNIdssUdAt6tkbrd2dShjQzYPFnAEykS8zkBVeBO5SyVCLYmvUlEn
         /V4hfLp8IhdjKAkOct8/PsLXRIZSz+dDSDKX2U8ZXrcvZ33yO0E8OAag/BIlB2GH/t3W
         DxlO5gny2NabeHGXyIMRfeFuqAjMUWTEH2BKk7vPPC93EKW+n8wVSNxfQrcKWOn/UJ6f
         Dqjw==
X-Gm-Message-State: AB4q+uHNX2O8njTvbX82k1j5wOnEFV4IIF6xa+m0YWP1LKjJbT52K0Eq
	4/rGQQaYgMuLs4NC0qP8VbiwJc54LwKOAGv2hgRwgFRELGl9JWTKmHiy4rpuxA==
X-Gm-Gg: AZFdTZelgb6EPqK/6Nk8bk4DSV3HSdlzFD1vjuf3rWFqRpzH4sCnvmXlKdFfHZpGTHN
	rAqLG+RNvEuCd434XR3v/N1pbm473Mnmtfb0N6PgRmVZPl33MK/J9grBPO8ulA9ifFDmsYblBdo
	I3waRKLd0y+Af3yZwjdKiB6qtu9mN69d+uWt40Ysrf9ivfNoXe2AqFWMJ13Tl2yNJgfzmiHLEqs
	pkQQKvknLm3uCdkkTirucUIQpmSeS5iocODEqQbq7OnuKT5rhgokPi4bXU8cm4wsDd8D/kzoLg0
	0gp7D5wb3WVjMr6+x2Qn1DlDiJK2tiovkl8iAA+egNRXGUMz9CgzK4lN5UgTQxAnosG0MS39RHo
	M5jBzoiRRRXTZYj4FXI9aYAdTJelinc9cAyX/qLiJyKPEYIrm3hI1VsYhrwI1XhYVjgdVkFsQs2
	lYG5k3F99I0LFvr3UIdJRAB6qxRY8Th0r1JTRPxBgrtBqhEBhTmJ1ymd2U2AKwhhRixYHQxzBlI
	S6SXH4Ukp/I+0HVFnvvSXoDa/HcQLENk9pZ9aMKnHx/2FEsjXQfGZAxvZOzB485qi++GwGQJYmH
	0L8owK/F11XwffJsNoTNYLZmQWnezdFm+AMi7m6ej8HEdf4KVpE3EQfzS4JWQX9AyuZ8Cq/r+VZ
	CvQwuVru8j2HTI/e7u3hr6dhjpEz8tvkuA7VmPhHBAf3Zww==
X-Received: by 2002:a17:902:d4c3:b0:2f7:296e:9fd8 with SMTP id d9443c01a7336-2f77238452dmr39474025ad.48.1797998940412;
        Tue, 22 Dec 2026 20:09:00 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.17])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a50fcf3sm81808485ad.52.2026.12.22.20.08.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 20:09:00 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-multimedia][blacksail][PATCH 27/39] libopenmpt: Upgrade 0.8.10 -> 0.8.11
Date: Wed, 23 Dec 2026 17:07:21 +1300
Message-ID: <20261223040733.814184-27-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223040733.814184-1-ankur.tyagi85@gmail.com>
References: <20261223040733.814184-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 04:09:06 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134920
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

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
(cherry picked from commit 548711b3f44c03e23240429f82cddee6c66c3655)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../libopenmpt/{libopenmpt_0.8.10.bb => libopenmpt_0.8.11.bb}  | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)
 rename meta-multimedia/recipes-multimedia/libopenmpt/{libopenmpt_0.8.10.bb => libopenmpt_0.8.11.bb} (95%)

diff --git a/meta-multimedia/recipes-multimedia/libopenmpt/libopenmpt_0.8.10.bb b/meta-multimedia/recipes-multimedia/libopenmpt/libopenmpt_0.8.11.bb
similarity index 95%
rename from meta-multimedia/recipes-multimedia/libopenmpt/libopenmpt_0.8.10.bb
rename to meta-multimedia/recipes-multimedia/libopenmpt/libopenmpt_0.8.11.bb
index fd3e05a2d1..5cc8195aa7 100644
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
