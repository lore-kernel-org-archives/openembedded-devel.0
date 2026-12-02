Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.33244.1796207059817132166
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 02 Dec 2026 02:24:20 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=goAq41eh;
 spf=pass (domain: konsulko.com, ip: 209.85.128.41, mailfrom: leon.anavi@konsulko.com)
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so106149185e9.1
        for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 02:24:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796207058; x=1796811858; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=I808OPziXKMs6W+hob8A3c7dBrUu5HsytIx1O1AI43g=;
        b=goAq41ehquXVQLZg75r2WuJe+NLUalHdI3FfPRJnV0Ffxxal9IKTKN4qstzxVGdBJP
         +2ZDK4FM80W2YOfw95/L1mNoQ4ZNEdsBDw1w6oCq2jftNUItM4YDkaXxi2L9xNuTmBi1
         pWvHvCn7MJ0WroEkzJyCFpfGnGWP1npCsVTaE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207058; x=1796811858;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I808OPziXKMs6W+hob8A3c7dBrUu5HsytIx1O1AI43g=;
        b=jbzVABhkc2AY5j+C+D/bqzIjFcTC0LWN0H5Rb2ZVsyBqLPe4anI1YyAafYupG7T9iX
         eSieDkOyjp+ZxifeyhTwQdt5bmp6ovtwYjDY38OrKSxNSbCetpynzd3KsAYJ9M5BZNUe
         Zx/9dadcai6nW8puipn4hkxxa+ubP3l9lGsB6n1wi5GTTaR3gLGf9TxvtoUsSgGRjeKN
         zQUsVEb4EeqdHwxrtdp0+6BWZIR6Mb5lQtA4n047nB0/QC7dYXRa8O9b+OR3RQS3Nbe+
         RANNap3RerWTMm5dkWnbazOcO/K+LTRwNzCQ9KTS5FLJCE+bGlctWiCd3azMwe+/MCdZ
         X4EA==
X-Gm-Message-State: APuU4Z9tQDlsr5X64d/oWQQoya+n4QOw8/mGqO/4hjWp7dvRRODBZaIv
	GI7LbtvCkpI1nk/Tl+k/7dwCaCFnKIncD8W+sDpOi2eHtr+YkhQIRzxC24HMt3fOggkozbcf/Yb
	Gsalm
X-Gm-Gg: AZFdTZd4ZxNPIs64oLMEFwVrGS3HGu0OTaoeou1WeZ1QUJBTk+pCWhUHAoM6OBxcTa6
	/q6S0rGjYSu3mTlrv82nPYpOcfl+1MdqzWlX98zzfl46k+X3xTQRYczZ0M2uPE7Q0hstuOR7GJ7
	RWmjP11uGW9DIK3vocXA2VTMO6bjCaJC1iZduQF54Qbs33jxtpquQbbqOI6K4rY/R0eS2VCUwiL
	f4EMm8T9cIsWPn97YFOYFV7YYsYgonVlmFsIvTeJvL5sBslfgEbmGasu4WaEZZo5qHfwXClC1xf
	AJX9iKPm/xlEibhOvb2YCgVVj0yK1UnDCIYEp/m1a1fLejYTQeYN7eGr/SLvtinXyLuXnG7HmuG
	jP6cmsDfnCLYxRpsX/u78Il1te46JTAmwfUzdAn4cD8TWF9Rm67AJdEazYb+KSff7oE+WVQ0ppv
	qle2ijPwa1DnXL9e9DtEsVRQTkP8vfu7L+DGUaFgnGwPqW/aue2HzCLpZ+MrsLqBgk7eoY1XU93
	kE2Mk3onboVR6/FlDReT5OzjVZSxvsO8KVy+xSbiWIbSP5wlbpjH/KKOzm8tQgT7mXzRoeuPR9g
	B5p63vvS4M09ujbcg7Zrv/Um2+INFDrHVArDSPOcXtU7qR7Ay+JaouGQNEW8yodTFYUoO4PCV+C
	I/hSd7RwDd7Pi7xcEMJYbKFOHsCrkS0CCd1NC0MDRvVfegXsAB6ZtUw==
X-Received: by 2002:a05:600c:674f:b0:4bb:7e4e:de69 with SMTP id 5b1f17b1804b1-4bb88814c37mr753761685e9.20.1796207057829;
        Wed, 02 Dec 2026 02:24:17 -0800 (PST)
Return-Path: <leon.anavi@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853ca452sm1030949455e9.15.2026.12.02.02.24.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:24:17 -0800 (PST)
From: Leon Anavi <leon.anavi@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>
Subject: [meta-oe][PATCH 1/6] xterm: Upgrade 412 -> 413
Date: Wed,  2 Dec 2026 12:24:10 +0200
Message-ID: <20261202102415.431921-1-leon.anavi@konsulko.com>
X-Mailer: git-send-email 2.47.3
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 10:24:20 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133826
Content-Type: text/plain; charset="utf-8"

Upgrade to release 413:

- improve compliance with ECMA-48 section 9, in particular
  supplementing the parser table improvements from patch #171 with
  changes to program logic, e.g., in parsing OSC strings.
- improve reports for format/modify keys by omitting the default
  value, i.e., the initial value set by resources.
- correct final-character for XTQFMTKEYS response in DECRQSS.
- add formatKeyboard resource which was omitted in patch #398.
- correct documented prefix for XTQFMTKEYS (report/analysis by
  Torrekie Gen).
- fix off-by-one in DECSLPP response for DECRQSS (report by Brian
  Pence)
- improve underlining by treating it as a special case of
  line-drawing. If the line-drawing option is not selected, use the
  font's underscore character, offset for readability. Add resource
  lineWidth to override the fontsize-based computation of the
  line-drawing character width (Debian #1151946).
- fix a regression in patch #411 in which selecting text interfered
  with repainting the screen after deleting a line (report/testcase
  by Jan Engelhardt).
- add resource marginOptions and control sequence to allow
  applications to enable/disable differences in xterm's
  carriage-return behavior with left/right margins to more closely
  match DEC 070.

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
---
 .../xterm/0001-include-missing-pty.h-header-for-openpty.patch   | 2 +-
 .../recipes-graphics/xorg-app/{xterm_412.bb => xterm_413.bb}    | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)
 rename meta-oe/recipes-graphics/xorg-app/{xterm_412.bb => xterm_413.bb} (95%)

diff --git a/meta-oe/recipes-graphics/xorg-app/xterm/0001-include-missing-pty.h-header-for-openpty.patch b/meta-oe/recipes-graphics/xorg-app/xterm/0001-include-missing-pty.h-header-for-openpty.patch
index 6fac6328d9..eb303e18bc 100644
--- a/meta-oe/recipes-graphics/xorg-app/xterm/0001-include-missing-pty.h-header-for-openpty.patch
+++ b/meta-oe/recipes-graphics/xorg-app/xterm/0001-include-missing-pty.h-header-for-openpty.patch
@@ -1,4 +1,4 @@
-From 5e34d71052f1ea63363fe7937859dfa8d46dfb4c Mon Sep 17 00:00:00 2001
+From 929ab7669f51dd9339c81aa02ca62048234749de Mon Sep 17 00:00:00 2001
 From: Khem Raj <raj.khem@gmail.com>
 Date: Thu, 16 May 2024 23:10:00 -0700
 Subject: [PATCH] include missing pty.h header for openpty()
diff --git a/meta-oe/recipes-graphics/xorg-app/xterm_412.bb b/meta-oe/recipes-graphics/xorg-app/xterm_413.bb
similarity index 95%
rename from meta-oe/recipes-graphics/xorg-app/xterm_412.bb
rename to meta-oe/recipes-graphics/xorg-app/xterm_413.bb
index c0e4e8c95d..f3b0628abb 100644
--- a/meta-oe/recipes-graphics/xorg-app/xterm_412.bb
+++ b/meta-oe/recipes-graphics/xorg-app/xterm_413.bb
@@ -7,7 +7,7 @@ LIC_FILES_CHKSUM = "file://xterm.h;beginline=3;endline=31;md5=413ff95100710d7a81
 SRC_URI = "http://invisible-mirror.net/archives/${BPN}/${BP}.tgz \
            file://0001-include-missing-pty.h-header-for-openpty.patch \
           "
-SRC_URI[sha256sum] = "b48bc780c1cbc14f6d89269f7e593712af6095876960d650be28b55e5dad65a6"
+SRC_URI[sha256sum] = "c7f6b6dd9aeab68e8cf23f152b10a39d36629c8e81b501703980242644de086e"
 
 PACKAGECONFIG ?= ""
 PACKAGECONFIG[xft] = "--enable-freetype,--disable-freetype,libxft fontconfig freetype-native"
-- 
2.47.3

