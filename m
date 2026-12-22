Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.76823.1797952030259639665
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 07:07:10 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=PjeMOcEU;
 spf=pass (domain: gmail.com, ip: 74.125.82.45, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5ffcf160dso831484c88.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 07:07:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797952029; x=1798556829; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fc68MMhd+OfG1Qg8wCH8iHfET+Z32vUU33c1cgbz3vA=;
        b=PjeMOcEUOQIzklDAlBCspdm4g7wy7Xg/geVoYRB3xEf+4CttldGuMCVBA2MJrvo8hn
         QLqNmLKuVyJ2xm5MPw0Wmtd2XbD5wRIiWG6uqEJLjh+KBAkEgJUALEsH1vovEcCZ8+Yv
         8fPnWTZkpJadrWpmO6vRaY4kEo152qJ7bwT7n0JRteQYYEyJ3teNuYH0vrDrepksnGgO
         FwNnIHA0iHVf5uIKhYNvZuzJQvsNPNrm+jYMYNVFUpu6S38KE9BjyGin2QhiPg1LalMT
         BjZ9thftYCnhEED4w0AdfmejI7nS60cALa1wmHydoeBL7/oIiy3icwgoeInqf4C9uBuW
         /AtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797952029; x=1798556829;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fc68MMhd+OfG1Qg8wCH8iHfET+Z32vUU33c1cgbz3vA=;
        b=Blvhd277k8IvXUW7D4XWZBqsUn2/HyjQ/7zn2vZO3ocLrGz3QrhqEJNY7Xo7BbEFjx
         n9GscVcspOIpLkNcj+fPLxYRFgeNtDswscaA/7e4sJVgqKiAmbERUHBrkt1Jq9306cP4
         avK4d0ZA5/XGvREskXdgqhvZKZ36vRoMK9Rx4/n/63QAuepDadhc1T3dez8OA66mjhQ1
         FQjN8URaJe3ab3crGC82laHI53l1kkkhP0XaGtq1yX99/5LOTXm2Q2PsUrIj9DColTlr
         cKZCxL7XANtZe1pPxA69jqyP9Su0PWPzWZfwiqdeBcxHPOzRhxjjTPSr1P9DBPe8BC5E
         7I3g==
X-Gm-Message-State: AB4q+uGHsDqYJ4yzN/VYvo9y1A3IMaVIJf1J8HO1PKaRDvD6YwGxvMRT
	3bUB1+r6K154hMBU/ilNWCn/piTd/XDhdzSkGdaY8dAYqsZZt/+QzIMdliw+BIB74Mw6hw6W
X-Gm-Gg: AZFdTZdA3TsjIteZl84DCPWqUX42IREoghbl+GtyUUm8yHu/G7ZirQh96eN+WNszBL4
	iJrHjUZA7yDfnwKTWoSqXIVGHLSjRRtsJj+aQ7U0R3acz/Iu2uYLTwdwD07xqA9lR7hcD822IuY
	GEUQX6xBB+Wu2QtioxEG+32Pghwbc7lu1M2mEWewoiH5g9AdlnnJM09BT/Drc4zgB/CXIXkfx8f
	FJy5skbd5e/RN2via0DCc5OqtWwJDjpneT9ITRPEIssRnJDvngrkD4vBRCQuCqjR31rmj4OBD8f
	tbcjOtQUswyVOWLVkO+xBotmtMz78f893v7Dj7YntNWrt3EfYM3qFE4aBVFicO5KVabJmS5vNkl
	NmzL3bmdX/uI0gV4lyCQeakPY0K6V5gUOoOsi/szH1mYBP9aQg0JiL3rhOAe1YdJbmkGb798uJH
	zarhdPRbhvTKEdLhQ6nE9eYd8IMtRdrRAI2LKtrYRUSgYJUswPGpFAMY4fMJxjC1rXK0ZWuNDzi
	TSXIoVEaNCOuy0VAwGxmatSzjVZ7DK23TKKCxfEj4EteEy0M0mC2e+4Zjd/Hxs547+XxBcFT1+y
	t/lFXShJn1uEpiV+RN6SNwNqYguwA5DIjSAxdb34HhOdotF2CJ1aTb+W3BA2NwHmDZs2PqFHEgY
	TrU15R3dANB6PffMCyw3yJJaYoy4dOfPA7WBVXpDhUsc0JduMsseYNZsz2wJTDtBLqh7ru0VQLz
	W4rkuQStK776/NRnnKg5tV/v0gbNn9nOdrTPDRrAwesO1IK91h2vh/m2sGZHiQg3L16LeqdkLGj
	kPsoIFC188iklY0BPigl8d2582SpS5XWDqiYijEqF0HreM2OKRwvTC6ejzumWRDN+sIa1NnvpM5
	4Mf0xqz7XaqcEbtwiUXfuI9Wxg==
X-Received: by 2002:a05:701a:6958:10b0:1b6:1b5a:777b with SMTP id a92af1059eb24-1c9b210a055mr2178025c88.3.1797952028292;
        Tue, 22 Dec 2026 07:07:08 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18c351sm33325891c88.3.2026.12.22.07.07.07
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:07:07 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-gnome][PATCH] sushi: Upgrade 51.2 -> 51.3
Date: Tue, 22 Dec 2026 07:07:06 -0800
Message-ID: <20261222150706.1730975-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 15:07:20 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134856
Content-Type: text/plain; charset="utf-8"

Bug fix release:
- Fix some warnings, leaks and potential crashes
- Make deep counts faster
- Show an error page when a font fails to load
- Fix the minimum size for some preview types
- Add Maori translation and translation updates

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-gnome/recipes-gnome/sushi/{sushi_51.2.bb => sushi_51.3.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-gnome/recipes-gnome/sushi/{sushi_51.2.bb => sushi_51.3.bb} (93%)

diff --git a/meta-gnome/recipes-gnome/sushi/sushi_51.2.bb b/meta-gnome/recipes-gnome/sushi/sushi_51.3.bb
similarity index 93%
rename from meta-gnome/recipes-gnome/sushi/sushi_51.2.bb
rename to meta-gnome/recipes-gnome/sushi/sushi_51.3.bb
index 034a967d6c..8c7c83638f 100644
--- a/meta-gnome/recipes-gnome/sushi/sushi_51.2.bb
+++ b/meta-gnome/recipes-gnome/sushi/sushi_51.3.bb
@@ -30,7 +30,7 @@ REQUIRED_DISTRO_FEATURES = "opengl gobject-introspection-data"
 
 SRC_URI += "file://0001-libsushi-guard-the-X11-Window-field-when-GDK_WINDOW.patch"
 
-SRC_URI[archive.sha256sum] = "928c0155bd5664098bdb4d591806e70e8219a4b66bf46c95382f72589e4e9a6e"
+SRC_URI[archive.sha256sum] = "c63d7e86eaa8f0a87b456c0f6d55c485b295f6d724289388d2822f79b9e489b5"
 
 export GI_TYPELIB_PATH = "${STAGING_LIBDIR}/girepository-1.0/"
 
