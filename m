Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.19557.1796658989136417451
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 07 Dec 2026 07:56:29 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=SU6TuZSL;
 spf=pass (domain: konsulko.com, ip: 209.85.221.41, mailfrom: leon.anavi@konsulko.com)
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-498f5fa5103so2291549f8f.2
        for <openembedded-devel@lists.openembedded.org>; Mon, 07 Dec 2026 07:56:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796658987; x=1797263787; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sDmkZ270ajeO1rBqAFIh+9qAOlFTlTnXKUKh8Bnj6i0=;
        b=SU6TuZSLMeqMXMeHOoJQ0425NJrun0W7yxFAixFBldUB5RmxIDs9qWShwqCycJg8Jk
         RgBtJEHlQdejv7hrCJ0lg+lsuBLICoHZsBj5aaWkgGqOlFkeAnOUjOuthQmMR9eu0b/0
         HUDvTFtE+7pcjqB4AVt1gb80T36XdkkpfnZpE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796658987; x=1797263787;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sDmkZ270ajeO1rBqAFIh+9qAOlFTlTnXKUKh8Bnj6i0=;
        b=xSWgmZkZx1NhN4SH3mUsg8bIMFgxcNm5hRO0kLlRGoePSL6/VGPx5zwsbSptymqtc/
         JvLu3e41n1xUP3NX5dyKIwRejdU+ooNkW0A6kk2+baAmYhptYwuH/NURpwD4XrG9Avix
         YpfToDEx4oOSVYgT4pMauuonFgwr+6AIGTK0t5XSubrfuazW7NVG/2kecZ5Mu0M2ABsq
         n/uXIn6ASczN1ZMMIaAbaqOMG/4HThbjIvIYSE+QMA3rlYLP+V3l5miWR2faO6iLL4zo
         TossG5jbGjt+ABtCFISdg5ub53EclQc99ms2uJbYceLieyuuXvjTqLzJCrP9ffDb9yew
         /9Pg==
X-Gm-Message-State: AB4q+uGm6HuAIy/XbiRoz78DWFgQY0/R1K6zcSDEzmFgTrEmUIfMRONT
	ox4K37dPTxdHf5yiNBY5RwS1bZ/5bdTnFgmAO/CB+5HdFd6cSlUezGyLVfOuhyBSxwwX3zV4J3F
	BgI+T
X-Gm-Gg: AZFdTZc5KwhzYr4j4OQ0SOORTclaj67Aus4BMRnlTeHQ332I91QQ+DKd4HdgGmIqyxD
	eNSyxJCvyB6t0a9N00TnqRJVsPyVfG9avo2NI7p3a80A1br2zF/pErUaF3k7PltttvgRNXnNSlU
	EupRVDcf1SjVMPl0wjOl4W3zDLfCPyXO6cNYIewGi8I5ch8NFBfyM+5kUKIcq5idtsq2D/BAizf
	JK6e6DP1JBcw1j/NbK3W9+NRO7KVXV/EMn7qgXzWKZMHFMNdVr/jr5ExJP58151amZ6wDxbskau
	V/jFemNCyuVz9XX2jB41L45Vi3Tx2Asx1/RAbWZvs10b0w+ALe0nzIXHn8FmEHWm/wdp5+026Yw
	jVz+/aA1UXWpI/d17XjEmkXFtpNeI8eKqZ50jFO7wi4H/x/Ma6llVfqAyKrbuDKkLagOOeMlNM4
	22J7ysPWr1F/VqQnR5PGwtcaV0KR6LXz1aAF/KPgy7c1GHUpi2aFSkJxH9oX6zOTqe2MGFVPkZI
	zLVzqz7JqW8YbHL4dJxVm/B5Srvxjq70ZH1NayoQN/f1DqTiAOpGkpH/R8Ao9hxXq9qNXBgwF6d
	qNKeXcnhrkwupOFZM/KFrZp7+tbdf1mSM72xaIUojA4reUqtPr07lNxu7kw8ICjnwAMFszYf9Dw
	xIhKX9InzMH6ypRW9IZsDFf+hBcxeKBNHib1Xz5YwpPuRyUd9oF9Izw==
X-Received: by 2002:a05:6000:40c7:b0:4d3:8d53:3309 with SMTP id ffacd0b85a97d-4d38d5333eamr18696550f8f.31.1796658987514;
        Mon, 07 Dec 2026 07:56:27 -0800 (PST)
Return-Path: <leon.anavi@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfa05sm25641083f8f.35.2026.12.07.07.56.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:56:27 -0800 (PST)
From: Leon Anavi <leon.anavi@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>
Subject: [meta-oe][PATCH 1/4] xterm: Upgrade 413 -> 414
Date: Mon,  7 Dec 2026 17:56:22 +0200
Message-ID: <20261207155625.3885710-1-leon.anavi@konsulko.com>
X-Mailer: git-send-email 2.47.3
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 07 Dec 2026 15:56:34 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134197
Content-Type: text/plain; charset="utf-8"

Upgrade to release 414:

- Add resource drawnUnderlines to make the font-based underlining
  in patch #413 optional (report by Christian Weisgerber).

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
---
 .../xterm/0001-include-missing-pty.h-header-for-openpty.patch   | 2 +-
 .../recipes-graphics/xorg-app/{xterm_413.bb => xterm_414.bb}    | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)
 rename meta-oe/recipes-graphics/xorg-app/{xterm_413.bb => xterm_414.bb} (95%)

diff --git a/meta-oe/recipes-graphics/xorg-app/xterm/0001-include-missing-pty.h-header-for-openpty.patch b/meta-oe/recipes-graphics/xorg-app/xterm/0001-include-missing-pty.h-header-for-openpty.patch
index eb303e18bc..f5e85903cc 100644
--- a/meta-oe/recipes-graphics/xorg-app/xterm/0001-include-missing-pty.h-header-for-openpty.patch
+++ b/meta-oe/recipes-graphics/xorg-app/xterm/0001-include-missing-pty.h-header-for-openpty.patch
@@ -1,4 +1,4 @@
-From 929ab7669f51dd9339c81aa02ca62048234749de Mon Sep 17 00:00:00 2001
+From 745aa32bd15e550adc49d1d81672480990555703 Mon Sep 17 00:00:00 2001
 From: Khem Raj <raj.khem@gmail.com>
 Date: Thu, 16 May 2024 23:10:00 -0700
 Subject: [PATCH] include missing pty.h header for openpty()
diff --git a/meta-oe/recipes-graphics/xorg-app/xterm_413.bb b/meta-oe/recipes-graphics/xorg-app/xterm_414.bb
similarity index 95%
rename from meta-oe/recipes-graphics/xorg-app/xterm_413.bb
rename to meta-oe/recipes-graphics/xorg-app/xterm_414.bb
index f3b0628abb..3eb25e40b3 100644
--- a/meta-oe/recipes-graphics/xorg-app/xterm_413.bb
+++ b/meta-oe/recipes-graphics/xorg-app/xterm_414.bb
@@ -7,7 +7,7 @@ LIC_FILES_CHKSUM = "file://xterm.h;beginline=3;endline=31;md5=413ff95100710d7a81
 SRC_URI = "http://invisible-mirror.net/archives/${BPN}/${BP}.tgz \
            file://0001-include-missing-pty.h-header-for-openpty.patch \
           "
-SRC_URI[sha256sum] = "c7f6b6dd9aeab68e8cf23f152b10a39d36629c8e81b501703980242644de086e"
+SRC_URI[sha256sum] = "1c51b31fa05e07cc4d9f18d72b1ceb5cb7bebb6575118f99e6fe2539467ad2b4"
 
 PACKAGECONFIG ?= ""
 PACKAGECONFIG[xft] = "--enable-freetype,--disable-freetype,libxft fontconfig freetype-native"
-- 
2.47.3

