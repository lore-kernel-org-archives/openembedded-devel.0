Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11828.1796296566467921994
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 03:16:06 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=chznWaMO;
 spf=pass (domain: gmail.com, ip: 209.85.216.52, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b532dfb874so4528277a91.3
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 03:16:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296566; x=1796901366; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O8wcbE3zLABnomzh5CZQRGtpdZjlFk2x730eL1lgKaU=;
        b=chznWaMOvuRS31DwJq/CG6yDHxI1kif2UxnvfOBuEv8TTRQtDgSE4HM8im3eTiJdu5
         sz4dkvRGETsXBFKAqEpHp63yfVKwgq71UxgV2YHomQS4I1WykDYcl/r0jrGyXso/fsqJ
         PgJoC4crpMFDIkK/oFLa9eQkGFDZeXs6Vlt0yzNu1aMjCepr7+Wa4kER/VTH0TSBxU7u
         nynKXW55h0+J3w/IWSTR3DvcyWb+qGNt06ciHhvypeLPpGBMm3OXL4q7xjwM3W9uauJQ
         VQMnkk1nFFm4W1v1Arnvg8XwMJSCT57MyDJhj6RyT8WmGFz5nsTS2vc9otZxzLiOME46
         vriA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296566; x=1796901366;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=O8wcbE3zLABnomzh5CZQRGtpdZjlFk2x730eL1lgKaU=;
        b=p+2iPO94izCETJ+9KLNJYcI06y8u52ZnJuHi+XwQVEG64iyV/3GNWQ1AWwvs5+Unlu
         VHo398zw6vTnyEdU+F1u2YKXyJDiFl4Ui5qNlcBQbGv9wEUWIHjEjuQzKydHBr6/wd45
         h6jCIRo9Y4+xzAxse2OcvEPqywt8pfRjVwUfA4jyaWZSFfoyTKM5dufm66Mtn7xPlHVG
         IvXibBaBkN1YDsjQt2jcZLMkVQCTFfK6IxweTs74zLBlGzbbwX34+m07ln+WM3hHx5mh
         7sN0YpvhwIYVZugExK0TCEOteFOFIbK9UhuBCWh5ZumNA/Rt92fod6omShra1ci68pAZ
         TPNQ==
X-Gm-Message-State: APuU4Z+1FTdyfClbl/Sdz9jP2iNlJTE3kdG3dmH7ycWjt5xRz/QumXnh
	I3tkJlbVJWiEWxWjyKMzkq2laQKgcpemDQfDkt+ERdLTKC4b0PRHEWwKm+vr6Por
X-Gm-Gg: AZFdTZc3P4XIWbJnmmJ7qExykv4n9ur76sDHeDTEbvFlqLkRVh9EihCoSF1pDKHTK4B
	lK2r3s/pj9XIhrIzhEnUXeBG2sMHGbCZDjzQoEbWj+shQg28+NkABJOugvdNw75BA1FAsbbnUho
	++/i9OXBJ5JpXWWsYYB+OJEK1CQbzLMw/HE/MI7jPoeHzxCGyHmyY0NLZSbDwI1kBrGpMiU+mBW
	ConDOnW4Qw9EVwXtB6faNGyyiZC+gxvgkOrRCwD9JtpLxQcfOJts6QCxq3F6JBDM8bTx0crm2+4
	VzXIrgATlJd45vwktyNcWv7h771NFoB3KnZIFbXLFvZoVMbRlw7jAYi6E5vUNyjIEE7cYtIVpOn
	GTHN4t0stA7JXQ5aKaeSFXSB8SHP8SAFHDeCqmnsu8VP9fO7VvzbqoW2DJlI512+mbo97dQXgPY
	v2DUUNiYKCGafnGk9gkP2gSuwK9PkBPrD2nE/aT2HAuh6kXuS39yH9A3tXY82rlYKCsTd56rFbk
	R28wH97/gRvt05HM+aJCrfWIlWebBZ6iUkvbt28Aqnq3bUMnLDlacTfshEsPB2yxsmTRJkDw5RS
	yr1L0fs6Gg0KvFkVwDbFupeQmWeMmDb5Mp3xh8PWABFa63iMOXKhr3PUti+VoYYTpAqbJkG967c
	acgv1o0mtxUDPUNXUGARbNg==
X-Received: by 2002:a17:90b:278c:b0:3b3:b0e5:57ee with SMTP id 98e67ed59e1d1-3b41c97ac48mr47311289a91.54.1796296565818;
        Thu, 03 Dec 2026 03:16:05 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm3890436a91.12.2026.12.03.03.16.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:16:05 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][blacksail][PATCH 35/95] pcsc-lite: upgrade 2.5.1 -> 2.5.3
Date: Fri,  4 Dec 2026 00:13:06 +1300
Message-ID: <20261203111406.4182597-35-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
References: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 11:16:08 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133925
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit e615d1ca9776c0eb082577f6c0e07ee5dc22744a)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../pcsc-lite/{pcsc-lite_2.5.1.bb => pcsc-lite_2.5.3.bb}        | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-support/pcsc-lite/{pcsc-lite_2.5.1.bb => pcsc-lite_2.5.3.bb} (97%)

diff --git a/meta-oe/recipes-support/pcsc-lite/pcsc-lite_2.5.1.bb b/meta-oe/recipes-support/pcsc-lite/pcsc-lite_2.5.3.bb
similarity index 97%
rename from meta-oe/recipes-support/pcsc-lite/pcsc-lite_2.5.1.bb
rename to meta-oe/recipes-support/pcsc-lite/pcsc-lite_2.5.3.bb
index 8fa9f1041e..b4494ef6bb 100644
--- a/meta-oe/recipes-support/pcsc-lite/pcsc-lite_2.5.1.bb
+++ b/meta-oe/recipes-support/pcsc-lite/pcsc-lite_2.5.3.bb
@@ -12,7 +12,7 @@ LIC_FILES_CHKSUM = "file://COPYING;md5=9637dc508442c2f458df6444fca97e09"
 DEPENDS = "autoconf-archive-native flex-native"
 
 SRC_URI = "https://pcsclite.apdu.fr/files/${BP}.tar.xz"
-SRC_URI[sha256sum] = "bfcfe38a20afc49849c6bf55325e38f449fc4b26d3923fdc32b969ae41a8741b"
+SRC_URI[sha256sum] = "fe2bb733ecf95e52768907eb00da9f9f3daf180960283e514a05dcc090afa3bd"
 
 inherit meson systemd pkgconfig perlnative useradd
 
