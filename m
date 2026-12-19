Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10329.1797657092876430923
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 18 Dec 2026 21:11:32 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=blYCsbEF;
 spf=pass (domain: gmail.com, ip: 74.125.82.174, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38a1c3c51bfso3904253eec.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 18 Dec 2026 21:11:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797657092; x=1798261892; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VfXK8Vy7eE8mJz0AsY9ouesFt6fYyTpFDP6tzRfKo1g=;
        b=blYCsbEFjZVk5TAhecd0Q3+8YomiPQpIG8yHGt3U96DoO901Y/uQm5tAD9XCgqndPV
         qJaU/MMRe5iOQBhH5++55FNypP0s3wP109fCWLnk+apd6552Z0/ngB8KARdDjAnLtly0
         RQh+9T17mUronyiAAEgKc8POQ2Bpp1bCoJLsw4uWRKg7ILdfIsB8Se3RqTlMfTL68Y1k
         eZop872rkLOC+jrUEMH0RIhDaeXeUEN5W2RvWpCasYntkU+PmrfrHxiJuD09+qZ4xr0y
         4q8ck+JXGXe9X90NJAVGnbdmbUG3lsp5ZiwHzwj7pGSdC898SttJ2uctv+w54Hl70+KM
         crcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797657092; x=1798261892;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VfXK8Vy7eE8mJz0AsY9ouesFt6fYyTpFDP6tzRfKo1g=;
        b=ex1gWyEiksQK0pnoDGDN2I1aCJqkSK71IOJZhV5GIvjbnlnGrE5IUFW1EeFNbzxn5I
         VdUzTuLU/XBGQr6/5EwTnH6alm6gO9Y/RVNs4JEqrOFScR/X8NKB1TcHM9+Mk1HaUimc
         K7lIL636YGiyBmyA9g0Fnf3g5q3l4QRULsbtUoHRSZikSBM+EsG9rsNPFXwPcix7jF48
         PCu7MzG2dB9mnCTomjDYFYYj9YS6mwnWXEa4kWzOitOzFWq0GAEFIBt7KJZGcJCy62Wb
         tEmfzE2JVCfq1s9ixpg5VXQBkF5G6uorMyTEZCny7TPg4wU4mHzRYmJWa8c/J1oK0N/1
         XN3Q==
X-Gm-Message-State: AB4q+uEuFprfGfDNp7GtbdfiiVsENtXXd7R+KceBs/iCAFL7boHo5GPR
	9PVOlSo0F/UNAPKISyAq68GefY2Zn5qDzAGVUi1PcdpC+Lg6EfjbhXNTZa4KwkXa5iM=
X-Gm-Gg: AZFdTZcna3CQUksO1a7XkeV0iIcZm6923usqw5JilFtfKL5ZrohUJNGp7f6AegR4PPU
	Htmsba4rvztpFRQ5XpMz7hqaIV77dfWgU6eDNs0vFmgAMu/i+Gzc+fwhe0enuOC/okxU4iGSIIU
	ce0t5+QmyS8XlPPacy5KjjUFfIvtJqOuM1Ana1aJHT0zMJhUzGelFvUHCDONsljaEGHC1eDWAM5
	m/cQuS71MkUKyWVLRcfXaVMZKLUzuTwbZfnxq80LT2Y3ppFEoZjURszE+9GUcGvJMOkxULVHLP1
	b3Fj7m8wWbP27o8XTlBGl0Nmk3HEABspJrcpv/Hb2aAbn5yfOX5xnHH1jbXgBaeVMpxINncWXrz
	pxWf2+Nobpv3PB4TduyaZHT5yGT31go+1fHz3XVolwNjN79c5i4rBhcmBgeULfqXWshG3i/xmZz
	9KNboNjed4/KM5Yal4UrciANKAbzNYywOQJzD/UraYgqomlWDT1xMurPBo2W/uwPfAMnowhzmgB
	t1DF+5Mwmg6jKENLKqIONQZpuNk6l3hvhcmwG3qiv54NAXPoruHtodTpL6a+8u9a0CiK6VWnzwg
	9ec2cvg/ViKa5P+AAvfmKwt80g2hm6LuhxNC0By0FpakoSGTyP4uqb6i2rIUpjq1bVUxvmoTL8d
	2uvUtU0Z7vZQ1XfhNaowbDyyCl6BBPGaC21zMOl+wzkVYYGjnh94x347Vo6aVJAdtQPzVP5LYP8
	vFpSudH+DbT6yiCTpbtnFWYN9x1RT4z21DADV48IMtzocXpI3pDAiILpv3ILUC9CKoKbJS+IRNU
	ll7bLSwREHP70sYpsMLjyVWdUetwCqCWp29BGcsyIV1iPs/k3cvjsvabQOGFQVAtaxji0ZmT1Ub
	S/unIBM587pOnez3eKDpmxXjHA==
X-Received: by 2002:a05:701a:cc88:10b0:1b7:796b:290a with SMTP id a92af1059eb24-1c1bdf57351mr453337c88.1.1797657092156;
        Fri, 18 Dec 2026 21:11:32 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm2485223c88.14.2026.12.18.21.11.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:11:31 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 01/12] fbida: Upgrade 2.15 -> 2.16
Date: Fri, 18 Dec 2026 21:11:18 -0800
Message-ID: <20261219051129.75099-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219051129.75099-1-khem.raj@oss.qualcomm.com>
References: <20261219051129.75099-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 05:11:42 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134655
Content-Type: text/plain; charset="utf-8"

- read-gif: bound buffers by the image size (two heap overflows).
- exiftran: fix the trim option logic.
- fbdev: pick the 32bpp pixman format by the red channel offset.

Add UPSTREAM_CHECK_GITTAGREGEX for the fbida-X.Y-N tags.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../recipes-graphics/fbida/{fbida_2.15.bb => fbida_2.16.bb}   | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)
 rename meta-oe/recipes-graphics/fbida/{fbida_2.15.bb => fbida_2.16.bb} (90%)

diff --git a/meta-oe/recipes-graphics/fbida/fbida_2.15.bb b/meta-oe/recipes-graphics/fbida/fbida_2.16.bb
similarity index 90%
rename from meta-oe/recipes-graphics/fbida/fbida_2.15.bb
rename to meta-oe/recipes-graphics/fbida/fbida_2.16.bb
index cde4fa5d7d..9b8301aa97 100644
--- a/meta-oe/recipes-graphics/fbida/fbida_2.15.bb
+++ b/meta-oe/recipes-graphics/fbida/fbida_2.16.bb
@@ -14,7 +14,9 @@ SRC_URI = "git://github.com/kraxel/fbida;protocol=https;branch=master;tag=${GITT
            file://fix-preprocessor.patch \
            file://support-jpeg-turbo.patch \
 "
-SRCREV = "a0d75fbab3ea01bf5b36f813f0ec0d1bfa2db745"
+SRCREV = "b897587a376e2f6ccda43aa7cf181c41559ebe66"
+
+UPSTREAM_CHECK_GITTAGREGEX = "^${BPN}-(?P<pver>\d+(\.\d+)+)-\d+$"
 
 inherit meson pkgconfig
 
