Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.2147.1796528419435675206
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 05 Dec 2026 19:40:19 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Sq+rlkGN;
 spf=pass (domain: gmail.com, ip: 209.85.215.172, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-cded3aee68bso1235421a12.0
        for <openembedded-devel@lists.openembedded.org>; Sat, 05 Dec 2026 19:40:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796528419; x=1797133219; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QlZiUlDsIkdjxi+esLQ4o7Bl2m6nS+wCTd5nAUiH/DU=;
        b=Sq+rlkGNoaOhGC/TMEBb6TaqhMdX2WoTg4DxSXjc1ZVGO2GegRMcYBNuw0rdxska+2
         C/nyLbrf+ks+q8b5WAQki6LvDRIKWLHLSp+vl0RP1fgXDNZJQq+1f7kB0YphrzIH+lrh
         I73+aLFWYFteZHCGa0YO+UfsorUZql0jtW8dH/LpiVSY43EJGY5LREp5rB8K66D89a9L
         6AeOVyB0G4TlWFa3viA1p9oF9RByOQqdDGQLvtvHe2UBmHijp7/Bg7QXeCcpa9mL6kBv
         xxKAUAk6bBpUQk4J+nlFT7xay+xoZmVohRFvxfwc/1Udsd4p/tBp3zKb4i1xYB0OmVTk
         n6vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796528419; x=1797133219;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QlZiUlDsIkdjxi+esLQ4o7Bl2m6nS+wCTd5nAUiH/DU=;
        b=EFRS6DJVacG0HpC1rXvxUUvgvQj66XCpeC1NFu7jYhPr/ZIQ9cX0M6dIxMRYN6Dihf
         DI4HW6ifnTalEWumAGQJsfMr+aEFKiZO41QBBd3I9Ye9uaeYQrG18+SKObvbbc06kKiw
         7dG20u7gAcUYhEiXHZcJE6HmbaS9Xex8JjNWXOuVtXyQaglaOBIB8QGqu4wVQ8XpNXkW
         R9s5WPEpWNPRK1n7mlRwBw/ml2AGHllqsCzNxXMAyKqDg4Pno8KGjOuLwY/cCudZrbOT
         fDxyIqHgTWX1WT9fhQeBPggb+MZ4EjKk4PMqIbn+mCvUqdz3sTDYMPq2pkP+PcLZRamM
         OXRA==
X-Gm-Message-State: AB4q+uE+KHIewrsmQghEBPnedrC+BwOUbqRColia1gZ/86/YCxXsrXGU
	aFvoAqZc995rMvKB3zCLssAQlqIV03mv8MzuA+CXHYk/fGKWxhEHFSJLntt6r4c0
X-Gm-Gg: AZFdTZcp9gt5sVLtnFZVaSXtbnvigVzkREKQqFiz/8NUOjL8pESbnWOWGd5q0jAbfUX
	WtfvLn2sK72Q7SndEKLNmGHZodMl8mUdUeKQEmsrIUNAHTYTnbYfzAMzr6d6S0xQ+x49SSvEeEF
	7waOZsuy1O6EzW3gA9kgc6BiGqPJm1O5ikV/QlFz3Ou6QSabAm432SmsN7OFMRyuMv+5WoWKnYz
	PIuy7hOhDiuWPOG++EmsdE2k0jnZMVTv8PVJn7y0b8f24c/caUt4MWoiNPq3dkqXSfkidHQkQnb
	utH/eMhvPPW0NBWARQbrZD+JdB+0iP4xmyHlqRlTuz8QIvc6TrnSx/6GQnGP3wLYJAlO9AuM0nu
	xUv5q7qTW1DSyhFZggCzyHCaM2w75TCrm8KlM3PqhxiiPrDj8LzHLq2HiU0bUEW3YDhfkbvCuDK
	w0nSJmyIGA13bX6Xyxc93bmJgMWz7Yg1FeRnd74qfP3pX0G6zF2UA4JERU8yxWydo9P9C7WjJXT
	7P+lwKz94682JnxhA5A9iZrWjHSVUYoR57iL75w6MqzkVcGnaAtvA/GteRzm2HslfBp2c6VM+mq
	Cde22SdqqUDU07rvGSkDdABNUvpP/3fTROTjRlXaTqtbsc6y6EHQZsGg7zv6mMGgtPIPtwFhu31
	lIxK3FzcXKcyTWSYNL8kCAg==
X-Received: by 2002:a17:90b:4cd0:b0:3b1:d40:2c4e with SMTP id 98e67ed59e1d1-3b5e047a18amr4451984a91.0.1796528418744;
        Sat, 05 Dec 2026 19:40:18 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc36965sm10915161a91.8.2026.12.05.19.40.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 19:40:18 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][blacksail][PATCH 4/5] gmime: Upgrade 3.2.15 -> 3.2.16
Date: Sun,  6 Dec 2026 16:39:53 +1300
Message-ID: <20261206033955.584654-4-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261206033955.584654-1-ankur.tyagi85@gmail.com>
References: <20261206033955.584654-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sun, 06 Dec 2026 03:40:23 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134138
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

Security hardening: fixes quadratic address-list parsing (CPU DoS on
untrusted mail) and a length underflow in preheader parsing, and drops
input-sized stack allocations. Restores the three-argument
g_mime_parser_options_set_warning_callback(); callers that pass a
destroy notifier must use ..._set_warning_callback_full(). Fixes the
iconv locale/UTF-8 conversion direction. Soname unchanged.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit d2cb7d3886e3e0b955d61561970bf9cb465ff42a)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../recipes-gnome/gmime/{gmime_3.2.15.bb => gmime_3.2.16.bb}    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-gnome/gmime/{gmime_3.2.15.bb => gmime_3.2.16.bb} (89%)

diff --git a/meta-oe/recipes-gnome/gmime/gmime_3.2.15.bb b/meta-oe/recipes-gnome/gmime/gmime_3.2.16.bb
similarity index 89%
rename from meta-oe/recipes-gnome/gmime/gmime_3.2.15.bb
rename to meta-oe/recipes-gnome/gmime/gmime_3.2.16.bb
index 1f84c5e20a..25026b2f06 100644
--- a/meta-oe/recipes-gnome/gmime/gmime_3.2.15.bb
+++ b/meta-oe/recipes-gnome/gmime/gmime_3.2.16.bb
@@ -11,7 +11,7 @@ inherit gnomebase gobject-introspection vala gtk-doc
 SRC_URI = "https://github.com/jstedfast/${BPN}/releases/download/${PV}/${BP}.tar.xz \
     file://iconv-detect.h \
 "
-SRC_URI[sha256sum] = "84cd2a481a27970ec39b5c95f72db026722904a2ccf3fdbd57b280cf2d02b5c4"
+SRC_URI[sha256sum] = "c633b79e4375f274ae4dfb19a7c7a1a8d687ebd502de39ee3521052068195342"
 
 UPSTREAM_CHECK_URI = "https://github.com/jstedfast/gmime/releases"
 UPSTREAM_CHECK_REGEX = "(?P<pver>\d+(\.\d+)+)"
