Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11822.1796296556661397763
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 03:15:56 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=oqei1l/z;
 spf=pass (domain: gmail.com, ip: 209.85.215.173, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-cd60c5da24cso8521356a12.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 03:15:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296556; x=1796901356; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=umhIY20smnDsbSdCSM6fjIu/4yp6KJJLHKlDZVmN4XY=;
        b=oqei1l/z7QwpLiCU1d+/NeVpJKWiTQcWgRGi9UI2FfwG+JYxC0hpdxEAcufis6vLAM
         f0qZJnIvLHLJ/gkaQDqzw0BXMjbkrSF8/enORJ5eInz2Q8MoIOBoKxoQqxzXxeXxDjxP
         9/4ubTUzQl2QGHk/JyNnD2XneSfgzP0qZijCXx6KNBJQxuf+c8y50P7porrRqnXx2yZU
         f9zY8BqYcofHOrSDeBYjnOMOp813HQO5urQz6M1/4KkCWYNY7AFl9qLeznxGLJOKuxGt
         OsyOG7s6gaGNYkImsh/xvSAcNZi/9WGVgLN0WRooBKk5Fpma/nj4DAKQ5ElHqMqMVc5B
         F+qQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296556; x=1796901356;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=umhIY20smnDsbSdCSM6fjIu/4yp6KJJLHKlDZVmN4XY=;
        b=wkNdZ+LgmpjpFOwNez2Hu/hcY7YnB1NQ16nd8QDSCqbz359Sw9Bjy/d1wHTwhEwaXn
         tb0/csszuvebS9unzyZ6PTIZfwgBc1TvYD/LJ9sNfh+FHYohzqHGwjBzTR1g+7Hp2m5a
         vH0zFCEu/AN+xa3kiHVUp3JvE4OoDKR8tbOcW32OPzdS/5auxSgc4DbvlDAtkaQTVTYY
         eyR/r4jQcTxoNOEtDEyJZao+uqCAsqeuPI8KQrJqMLt1xVh7UKjdihFOyc8Uj4TSZmJ+
         UjXilS9xo47UNj7qxlCOhxe1cKMGl3DCzHPz3n9/WY4tzrDSse0iXjRheLWhaPU79kQ0
         hFsg==
X-Gm-Message-State: APuU4Z/jXdAb8cvMDaE4/0g7DoMAYlKNGBFRzzj2kyee+6gU1P5cu+3G
	lGbvgqZWv7EZs3jHpakEEd13/nzhcEijb76kmNb3Zjn4dTa/XoDpwwc6YqSK07Ar
X-Gm-Gg: AZFdTZeFjgUM+yXkxCQq8NDnrU6yiyKrr586xhm6rJSPRptrR1dnJByd9HqewviR5kw
	4NrErSwMJQl2EbhBNHqDjhiO2e49WNHbApBTET3AbsF5krylfGkLv+y1kl7zG4xz7SlolNkJ+Qd
	SFctg52XAUYDonNjTKUcLwWglI0/kzSVNvGdT3PcLjRj98BVGEK3X7DSLnc0UBbjmShciNj5JpD
	7jrAMGTKdN82JiYmQCASCKm5c4QXw+Ar7QK8zx6mynzX2h+iQLHXQRpYt1gy5l1sn4dkkTwd2pZ
	NF5Kt5WJ5e+XwOzxtG+img8VCDbttsWzuhkGUwVfEIHNpj+qpy3YF3x1VJuGFJAX5rxYCZxsP0N
	0Kdp8uQdpwVOu1gdOtlQdyRtiFWzt5gd1jxNIQnGM4JrRBF0RslxfmU2dklg4bvab3FwYyX2vrW
	rGpYtYhXeULEhwCLZOFwQl6hR+6JyWtrIvD5fOhBOA0nKr61VTkTOmubOIrRn0gdi5akgw+0XHY
	qg32a/Ako+cYfgPDWT4aq/dgu6B/YvNezyS4jZGh1GXpOv3rTQax3TEiUXo57EBWQM+Mg8f2tN8
	AL+24AHL9PlPYJQokwLKukHhVjbu+d/Liz2PJRVC0yU0JbpeZ4VDdiEX/kPFF36vAeEhd0uGYDR
	gzM5oLFA1Z02e7G3c2Ij/5qnp
X-Received: by 2002:a17:90b:1802:b0:3b4:e19:e127 with SMTP id 98e67ed59e1d1-3b41cb5009emr43023969a91.63.1796296556072;
        Thu, 03 Dec 2026 03:15:56 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm3890436a91.12.2026.12.03.03.15.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:15:55 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][blacksail][PATCH 32/95] libmikmod: upgrade 3.3.16 -> 3.3.17
Date: Fri,  4 Dec 2026 00:13:03 +1300
Message-ID: <20261203111406.4182597-32-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
References: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 11:15:58 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133922
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

Security fixes for crafted module files:
- mmcmp depacker: heap buffer overflow writes
- xpk depacker: out-of-bounds reads
- 669, asylum and mtm loaders: out-of-bounds reads
- unimod v5 loader: out-of-bounds writes and an uninitialized pointer
  free

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 0f1f1196f24fa998e8cccafce17b19627cf1ab53)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../mikmod/{libmikmod_3.3.16.bb => libmikmod_3.3.17.bb}         | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-multimedia/mikmod/{libmikmod_3.3.16.bb => libmikmod_3.3.17.bb} (90%)

diff --git a/meta-oe/recipes-multimedia/mikmod/libmikmod_3.3.16.bb b/meta-oe/recipes-multimedia/mikmod/libmikmod_3.3.17.bb
similarity index 90%
rename from meta-oe/recipes-multimedia/mikmod/libmikmod_3.3.16.bb
rename to meta-oe/recipes-multimedia/mikmod/libmikmod_3.3.17.bb
index 54e92721a8..91e1c61434 100644
--- a/meta-oe/recipes-multimedia/mikmod/libmikmod_3.3.16.bb
+++ b/meta-oe/recipes-multimedia/mikmod/libmikmod_3.3.17.bb
@@ -8,7 +8,7 @@ DEPENDS = "alsa-lib texinfo"
 SRC_URI = "\
     ${SOURCEFORGE_MIRROR}/project/mikmod/${BPN}/${PV}/${BPN}-${PV}.tar.gz \
 "
-SRC_URI[sha256sum] = "7b24e41468b0dfe7fae1104ae6a0d7c52e04a65e1851b268c7074e4d06685a53"
+SRC_URI[sha256sum] = "5bc13934eea726d6a8d6494ddce76b5a56a0388c1439bc48b857e384b164726b"
 UPSTREAM_CHECK_URI = "https://sourceforge.net/projects/mikmod/files/libmikmod/"
 UPSTREAM_CHECK_REGEX = "/(?P<pver>\d+(\.\d+)+)/"
 
