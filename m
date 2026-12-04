Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3883.1796409157719882444
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:32:37 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=zsp6+mNj;
 spf=pass (domain: gmail.com, ip: 74.125.82.177, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-385c497bf94so2824293eec.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 10:32:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796409157; x=1797013957; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PJhCiAMScuXWr4FCSW2pIsHpvu/TyvqXcFc5V5gkBY0=;
        b=zsp6+mNjuZFk9DoS8PjOJ5f7VGViiMMS2Lb25CHzCiQ5BBQRpPh0mK2BSgd0+AOSVg
         E/HlfLW0osflbrRQZwP7Qvxldc068AytoW4IlzC1MrXngpMA0cZ3YJNirUzf+QTDjXY2
         mYmG6gy8xZAokCrhSiJyeFrSdVnPG44MRx1Y1W/BbmDZv8sAqrdJBCsF4vtGi+RpxmRG
         MH7ks9swu2QqruKnYnQFYjXq1AllXhuSo94dOc9NjeQMeAx3G3r16WsaqG0VCfXfAqBS
         Gg58Ncm10wFfg8W/nvz73ImMmHbtTSea7XkDShzo/nxoioiKkCce5AYJUiAH+Rq4RSkn
         JrJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409157; x=1797013957;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PJhCiAMScuXWr4FCSW2pIsHpvu/TyvqXcFc5V5gkBY0=;
        b=i94W58yxTqr921nRKFmM/VltMPRKj8LnUZfNT9NoMwhu3T/n/L0syDC2o56VQvZrY4
         eW/VTiIMQ5V6CDCkmMMQwFH7WzDUL0K0Ln2H+V/+nvBGvCXEcywmtE6uvkc9Czmw7WcD
         IKF1F8bZBYSJmfbsivmLM4Sht1IgI8Y9OWmgv5ZjdFpA9JPR79LureJbnuJf+V91yPV/
         ghrX38Q+iBjlvmjPfigH9QldHJRe89jsUl5TsYyAYStCGI1ayZcnDn6kKsTXF1PXMInw
         UYhQC8kmc1ZUJsaTdBoP/MH/OtbD17ZU9NeJcEds36RwiP57q6b8REHcsVcP0mTZL0o7
         LOqw==
X-Gm-Message-State: AB4q+uFvXIkPp/mJ2MhSQIzcMK+Pn9UVAcIdcWb716xSUUkfeZ7Sjpe/
	wNGQ3DfobmgV08eTHVaTYoG9RM9EhI6PKDK1IjheDyEL8llE+cVVr2JjEaWkKzn+
X-Gm-Gg: AZFdTZde3/zG1mJoijXEQjSvFgsbnDv8nXd0bETiop71p6U4RUMCc1uDnRCguzwj3oq
	j28V7m+FJWcdSxZnH7sxN3UBX1S/NAP2lmo53hQMPjmrhmyiqsIrBGbazVCgkDLzrB64A0T0dLn
	WEsmr8PvFBeapnZBkcf9FKZAjLlcgXP4+DUTZITB7qmvM3yS0U+G8H+RZXVsD4SCRBhxObeDt9x
	PB+pX5DznXnX54Euu/mqvKFy5wa42NbZEg1iB4WcBnkaLk0atZoZmYv03EvTFiwS7ov/ke/4AFj
	8P0ngY2CXILKKzCqrkZRFPgP0EqnGZPkrBFwMmSs4MF4Z80A+ClG2hYJsOizmAoEJeDfGxEi4Td
	OeljY9w90pb3ozpGzNPfLXHGYEx+4RLbWMv1AUW6eM2Sj3je/CF3srR4gMAtHbbDeonNi7HkLyT
	6OJ0ItBVOIAAt6lnK/hhX/30YRZFcdAJcQOLc3wttaQpU9zkKFgxCkOw3rVRM75oygTHkU3OlU3
	KcJtY3TkTCUBAnobqxA1x11fpveTEdtldVg9mapDbOGDVyMGBKDCckG3oCJxG/nrh9TYGLO7WW5
	DMqpVX7Qz36n3YGp45MrVlIhyR6KSSyrcuAwJrk/0lSKY18Wu9H1KgfsKHay40Oh4n+cjSlql7J
	n4cI0LA0QHJ5EbXHKt16OM1NURGMPCKdOwVpl5g6EpoHV4c/e/nK27pkau+swer4FsuUosWuKj/
	2wYfsqXX6jS8j2fYZkWk3A9/yitJPmsDEop8WfCHSLkTHo8bYHOPDcIT7kgO4JRrwglYRunAy9/
	MbJ7SCRcgA9w/RDr/ZZ1SMv3PkrGMzaWyjlPfzcQvdbPKkhz7/CwdSx9TNCoP4jUhJ4wqqSCOIS
	xjTnHsdzrWn5szdR0AeMiC/bnA==
X-Received: by 2002:a05:7300:d0b0:b0:35d:4185:5395 with SMTP id 5a478bee46e88-387521988bdmr2532195eec.16.1796409156887;
        Fri, 04 Dec 2026 10:32:36 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224312fsm10064456eec.26.2026.12.04.10.32.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:32:36 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-multimedia][PATCH 1/2] mpd: Upgrade 0.25 -> 0.25.1
Date: Fri,  4 Dec 2026 10:32:33 -0800
Message-ID: <20261204183234.546122-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204183234.546122-1-khem.raj@oss.qualcomm.com>
References: <20261204183234.546122-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 18:32:47 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134058
Content-Type: text/plain; charset="utf-8"

Bug-fix release: stricter range checks on protocol integer and float
arguments (inf/nan are rejected), a workaround for clients sending
"play -1", ffmpeg prefers the default audio stream, and truncated
filter output at the end of playback and the soxr default precision
with a custom quality are fixed.

Add UPSTREAM_CHECK_GITTAGREGEX so the _alpha/_beta tags are skipped.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../recipes-multimedia/musicpd/{mpd_0.25.bb => mpd_0.25.1.bb}  | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)
 rename meta-multimedia/recipes-multimedia/musicpd/{mpd_0.25.bb => mpd_0.25.1.bb} (97%)

diff --git a/meta-multimedia/recipes-multimedia/musicpd/mpd_0.25.bb b/meta-multimedia/recipes-multimedia/musicpd/mpd_0.25.1.bb
similarity index 97%
rename from meta-multimedia/recipes-multimedia/musicpd/mpd_0.25.bb
rename to meta-multimedia/recipes-multimedia/musicpd/mpd_0.25.1.bb
index 0074a8b542..4827a90270 100644
--- a/meta-multimedia/recipes-multimedia/musicpd/mpd_0.25.bb
+++ b/meta-multimedia/recipes-multimedia/musicpd/mpd_0.25.1.bb
@@ -21,7 +21,8 @@ DEPENDS += " \
 SRC_URI = "git://github.com/MusicPlayerDaemon/MPD;branch=master;protocol=https;tag=v${PV} \
            file://mpd.conf.in \
            "
-SRCREV = "e411a30052b1417523f8d9032ac9a69596ed098b"
+SRCREV = "9ae6703aa16b6140016aec643beb7338c01a7cc8"
+UPSTREAM_CHECK_GITTAGREGEX = "^v(?P<pver>\d+(\.\d+)+)$"
 
 
 EXTRA_OEMESON += "${@bb.utils.contains('DISTRO_FEATURES', 'systemd', '-Dsystemd=enabled -Dsystemd_system_unit_dir=${systemd_system_unitdir} -Dsystemd_user_unit_dir=${systemd_user_unitdir}', '-Dsystemd=disabled', d)} \
