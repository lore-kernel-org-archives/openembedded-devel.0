Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3870.1796409142884828881
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:32:22 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=b3N7M2du;
 spf=pass (domain: gmail.com, ip: 74.125.82.179, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-387504e1934so1354731eec.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 10:32:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796409142; x=1797013942; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1Fl/WX6bVplbnS4hiicxBpS5cJsGJX1Ubg1YGm7YRmc=;
        b=b3N7M2duRQzk6q8UX49bDQzf8V9gOfB1BW9jfaSxgMUqQmUPS3BlD4vxMJjpfUxaYJ
         /0Gk006pBf6lGIu00m8nFyVagJ6R9pNk+rhTG4+m3vskZzGkctNiWQif7xtFAiFvStZh
         Z8AwpBMQ8+UNQlBxUmHztwhN5xnasmXi59CAXAEaS+aWRFmsRfewnR5WhRrFsXOR2e1u
         9GKbe2TwfAmc8HKOMgm/642c1ZzBef7qOVgj4bXYTPxXhZCW37m7fiqmksQq7PR4iEVG
         0yol4IGYEgxhRqaL54eZ98mByIuVl1bBkwDImdZppaLpb0pwYbmC4/WNCHRd+6rXXj0K
         xN5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409142; x=1797013942;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1Fl/WX6bVplbnS4hiicxBpS5cJsGJX1Ubg1YGm7YRmc=;
        b=v64TBztHPHKTGbtW7XwZIe2zF0gd25KDLqDkoVNj8yC7GYajsY0BIn3ZneAWfhtUIE
         BMTiYtv1T2wmYknwvKxqzuNJbbBdzXKkh8AXdOXhaSknA3ViPq2+sOx1QtS79r1Y6Jea
         vdfZuGmfWrtODR3HOnbr9WnXP9W57KTG+FtZDneO69MAxvZStB72GI6dIjcit+l4q3Mu
         rL/y02hYDUCoJmg8/GGA7bShz6V5rheSxTEx//THTruQtc4QCXjca6BWNo1+Mr6TAYGp
         r1iU1HXfgFiMv+tUY/eIm0i5jSTGUZQ8Ir/Q1wTwv30kEYtbKdhM7GGhSKiyBbwww7bW
         z46Q==
X-Gm-Message-State: AB4q+uG+11I+q+JulNc8dErgYfA3DBhmVtPanzqhYkC8YKLZOGDBOVcU
	nhz4yyRGCL/LcuXPLQVAn4mA0os3OteM3rUg3wfdW/2+gcZjglq2sk5Udxfnt8nA
X-Gm-Gg: AZFdTZdBGNdIz8jrgCURwsdfi+t0+CK7biy2Np4eYqPcv0yHFPB7U6SfcCdagW3NI8J
	n/AZGnG5EEezR6KQLLy+RXnAZsTFz2sqM4MDjk0SI3o2LdXMDwulLgaGabmOWX9dzP2j11Ln/Dl
	+YRPJ6QDl0htMagdhK9sPucB675l8IueBPnryAzl1Boy3OKzJvj4nr155SooWspBDWfa298mwFj
	PAA0r1eZKsnRoiJsSDNPcBztKLaXO8DRPMpLvgTnEID3Y2hZipfbw5bjPEKhdGKGddLWQ+LlIPv
	9HbuwGC7KIFrGZczC9PS2tLYYASmn6MemNGo5vamvUxE9213QvZOw556SjiE18/TJ9lEj2R7CZU
	U4HToul+RLKVbM/NSKf89m6NiAjvdZaf8W5YxQvtOFZ4psj2nE1CfkE6RnnBTdKL903sjHV9z0E
	y+E9bFAizdTnCKzGbbzn5tUWkHpdqZeFrgoDqQfvzuzh/EkegwLYlFPq+37K+OyQ+AiL52EEZ6u
	mJXsEWfpPKTXWCNvv4izF91TkkbXM3zrWtRk1pn7ds3pxc4fm/X2vuHfSoHI9KhUL/w47j74c+Y
	Mn1FVbw4lIKNLcf2TOmkBz/VVUZgWh8nIzIHZtZLaLK5QVf/pnvgla/t7QaSYfm+021tFiFoOT2
	9T2EFygeZbV6sdWffjgSmrAuQ0ZrDylEPO9xKTR2n+/kF9ZBOeqSYisKiw7hCM46qnLxLd5GwSR
	SLKe6W2kvot/vaWt0CwCeUkbpWOWp4y0anYSHEn7u1IeBl7/GK7RkiQWM8L2Rt3Qb+v+/xqnHDl
	RbQK6+pVGNUsvG7NzqEpZIlbROLklwrZxCDw3BY5zO4vTi0gJQNnNOfqMDaZxTVutOb16wzKBZw
	3f7rXZllc9iR7knAZPRQD8Iqmw==
X-Received: by 2002:a05:7300:4628:b0:385:e4d9:e0e7 with SMTP id 5a478bee46e88-38751fbefd9mr2867725eec.5.1796409142006;
        Fri, 04 Dec 2026 10:32:22 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bcc82sm11189231eec.14.2026.12.04.10.32.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:32:21 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 06/13] gmime: Upgrade 3.2.15 -> 3.2.16
Date: Fri,  4 Dec 2026 10:32:04 -0800
Message-ID: <20261204183211.546018-7-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204183211.546018-1-khem.raj@oss.qualcomm.com>
References: <20261204183211.546018-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 18:32:25 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134044
Content-Type: text/plain; charset="utf-8"

Security hardening: fixes quadratic address-list parsing (CPU DoS on
untrusted mail) and a length underflow in preheader parsing, and drops
input-sized stack allocations. Restores the three-argument
g_mime_parser_options_set_warning_callback(); callers that pass a
destroy notifier must use ..._set_warning_callback_full(). Fixes the
iconv locale/UTF-8 conversion direction. Soname unchanged.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../recipes-gnome/gmime/{gmime_3.2.15.bb => gmime_3.2.16.bb}    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-gnome/gmime/{gmime_3.2.15.bb => gmime_3.2.16.bb} (89%)

diff --git a/meta-oe/recipes-gnome/gmime/gmime_3.2.15.bb b/meta-oe/recipes-gnome/gmime/gmime_3.2.16.bb
similarity index 89%
rename from meta-oe/recipes-gnome/gmime/gmime_3.2.15.bb
rename to meta-oe/recipes-gnome/gmime/gmime_3.2.16.bb
index fa27eab370..da5a8a9fae 100644
--- a/meta-oe/recipes-gnome/gmime/gmime_3.2.15.bb
+++ b/meta-oe/recipes-gnome/gmime/gmime_3.2.16.bb
@@ -11,7 +11,7 @@ inherit gnomebase gobject-introspection vala gtk-doc
 SRC_URI = "https://github.com/jstedfast/${BPN}/releases/download/${PV}/${BP}.tar.xz \
     file://iconv-detect.h \
 "
-SRC_URI[sha256sum] = "84cd2a481a27970ec39b5c95f72db026722904a2ccf3fdbd57b280cf2d02b5c4"
+SRC_URI[sha256sum] = "c633b79e4375f274ae4dfb19a7c7a1a8d687ebd502de39ee3521052068195342"
 
 UPSTREAM_CHECK_URI = "https://github.com/jstedfast/gmime/releases"
 UPSTREAM_CHECK_REGEX = "releases/tag/(?P<pver>\d+(\.\d+)+)$"
