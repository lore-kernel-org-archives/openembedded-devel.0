Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.47232.1797848285596697061
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 21 Dec 2026 02:18:05 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=IjsiUE5z;
 spf=pass (domain: gmail.com, ip: 209.85.215.180, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ce1a838a5b6so2320070a12.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 02:18:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797848285; x=1798453085; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f7Jc+IUspUizjjDHpaMc4JxN5v0ONEuxUlbQqMuTyqI=;
        b=IjsiUE5z4uRC03xKxtSLarYmE8PVymNn8MsqPFnYuSa+E6Hol08bO2PSYpnecIfSGu
         r3VMS3RdM9vBxqIp1/4s6x8RRWD63vcI4xIm+ezwQ6WNhhb3+w4UbnQK499XwZRaf5k+
         Qx/1ffH27axQoGlMWVDuigy3PaOsXRi3XowDmhYbcoGLIa50q+zWev56eN6hdS5ylssE
         SDHB8I9TG5An94YT+hPkZgYqQyvFRoN4BrxxJRazQ/BB90QoBeJFa4+HOcBTmPtlP8jd
         hwuxo8S4LUdRvBOiuPfSG6v9rR3mFE8UgAWy7sjVahyEl+0Mk2MO4ArogajrVcut8FWh
         0D+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848285; x=1798453085;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=f7Jc+IUspUizjjDHpaMc4JxN5v0ONEuxUlbQqMuTyqI=;
        b=HoI+BA0s4QOp1BrnSxpJfodmmhHJ2QGUGl0tGIuA1rknxAAL0ei/qVR7W2bluZEr7B
         J5Bk37m1R8J4XZGLcw7ywQybUm4+Dlr65gHUKVDZsU9TNMnUBNiWsmsPE9LMbqYC0rsS
         HzlBSB0XZAXSaWpadH1s3nYGcRVzJpNXsaqOBoLauzkQpVRjA3gLKmyoxfW3VSfkIno6
         vHwe3T2G41EVcp9PxoQja/i6UeRrIobg/erDEi7NRnBSnIlRpYqzQrGNVo7estwusTBV
         1EqOw4gvlQW+Pq+1cRQJsRMZeFwFmEFFRGdZaewHBsYZ+vjGVR9mehK0cRXdLsz+ZeL+
         hysQ==
X-Gm-Message-State: AB4q+uFMY/Lz3Y4Nx4awYTxQ2q1r9WYjjCphUcwlCH3z/Ord7VsTNykf
	AsYvL8p86vZFBuxE2kR3kbdVnGTh36UURiqZMJmaJJSzBmsv2fePVkGCQWIQyw==
X-Gm-Gg: AZFdTZfHKUGcl95eXGEkZ+y3UhuaylRSbNDVoaF92NETM/nNgUvR6w4ksL1BhOzIM/m
	0dJi/2c1bB3YoebNjGHBqr6cjVe60mqpIdWeU7krYNr1ZBcv8W1OJBMXcRcjsh3qyyWdCYDGUEc
	00+R+iK3YCMzarvjr8BrPCzhB/Jdwdurm3kbojxqzvaJNuib6lK5vwRJ+RZKBxjXyJjiJpjrZH+
	sO9PngRY0gQ57fytjJ8W62Vtl63eRYgHIlh60iiloi0NWpBtcjOXRZotsg87JDCj6fBZ+V1IHmO
	HgAEuJv9dhEhpKR8aQaoL2mQmeGC0k/AGso6ndzQV595scU1ztxh5J0gPwPGrDH86d05644Ss62
	wwyojqN7zKH36rmaQ+kUQ1mBQIQovf2p5FlyAbzmnUAD0qepYkujubeRDk45/Avck2YLE7HxBqS
	TO6al9xR/A+kWzinLn585PpdYcJXTpJLUAPkuta0HwgR4fUJMIKCv+mJKOcTnmXH22vKjbl/WPH
	IvDrhy7YAaTDP1TBX0uqQDE0CErmv+DKdJCwejCtw+UfCajf9yD11uRg/h/PwMsWAtqDVVF3IlO
	ZBW9W3B2LPwSZARSxHonwshDa51DqkIU/GbvJv8TH0f1AcKQtiWBvZB8+lOBnMlJclywGbJ17Uw
	V8uok82KxWslo3Wjh+YY7A6Naz33EQ8GvaMY9nYpoQTYU
X-Received: by 2002:a05:6a20:258a:b0:42b:ed72:4302 with SMTP id adf61e73a8af0-42cb678a50bmr6331753637.30.1797848284948;
        Mon, 21 Dec 2026 02:18:04 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.17])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d143acbsm5374566a12.11.2026.12.21.02.18.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 02:18:04 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-networking][blacksail][PATCH 8/25] weechat: Upgrade 4.10.5 -> 4.10.6
Date: Mon, 21 Dec 2026 23:17:18 +1300
Message-ID: <20261221101736.2032361-8-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221101736.2032361-1-ankur.tyagi85@gmail.com>
References: <20261221101736.2032361-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 10:18:07 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134739
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

Bug fix release: PHP 8.5/8.6 detection, several memory leaks (non-UTF-8
terminals, color rebuilds, /item, /repeat), /window scroll fixes
including big-endian scroll_unread, and /set diff with unchanged
options.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit a347e9c507bddd38899e286d1f65477069f651f6)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../weechat/{weechat_4.10.5.bb => weechat_4.10.6.bb}            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-networking/recipes-irc/weechat/{weechat_4.10.5.bb => weechat_4.10.6.bb} (95%)

diff --git a/meta-networking/recipes-irc/weechat/weechat_4.10.5.bb b/meta-networking/recipes-irc/weechat/weechat_4.10.6.bb
similarity index 95%
rename from meta-networking/recipes-irc/weechat/weechat_4.10.5.bb
rename to meta-networking/recipes-irc/weechat/weechat_4.10.6.bb
index a0bdcd689d..a616c9ea67 100644
--- a/meta-networking/recipes-irc/weechat/weechat_4.10.5.bb
+++ b/meta-networking/recipes-irc/weechat/weechat_4.10.6.bb
@@ -8,7 +8,7 @@ DEPENDS = "zlib libgcrypt gnutls curl aspell zstd cjson gettext-native"
 
 SRC_URI = "https://weechat.org/files/src/weechat-${PV}.tar.xz"
 
-SRC_URI[sha256sum] = "1ad22c0ede147d952cf9eaa35a61c2327b05fb3d90b295234392559cb2f866ad"
+SRC_URI[sha256sum] = "914263792e669252e0c0be0f4d671a182934efc2be4ab71576e5ad753cbc4a09"
 
 inherit cmake pkgconfig python3targetconfig
 
