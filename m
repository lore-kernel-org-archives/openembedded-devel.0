Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.11611.1796296519717333778
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 03:15:19 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=jogYZds+;
 spf=pass (domain: gmail.com, ip: 209.85.214.170, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f02f04a426so106981085ad.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 03:15:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296519; x=1796901319; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d1xDullJ8Tgcwyyhbm6znpYp0Ri9mnV3cKnHbG2UB14=;
        b=jogYZds+5tWiJOv9yblo/JogYcP+FRXdYcBvWC9FTqXqiYcKpoFa/F0USB4T5iWLSq
         hWdbfo91ge52oVfInOqSgBiwBOaRFUq2Iceza95Q0tLt1XDkzdYzh76iNg265fs7Lb18
         H9eWyWpK9/F4r4kf4qtEXoxusuLaLE/dRkYSQoj014I52UFYmI69yE7oHrac2SUohTrl
         WqxRObFcE/LDKm7LnAvSKLboXimfCXLXzEoY1GNg5024gCxcdy1AyZpPqQXEttaYsr2E
         4HMCb6G0xup1a0KJA4HWv6gOziNAK/OGEIeVyhgMSOutrz7XOIOg0lHG3TK5RgsRhRD7
         boDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296519; x=1796901319;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d1xDullJ8Tgcwyyhbm6znpYp0Ri9mnV3cKnHbG2UB14=;
        b=ETWm+Qz3HiNhZJJ3Fllg9oDFCtcFp5TwZIUc/mhSbVdogNLhBG57fxU7MZuLc4mRyo
         rYwDIa+HvsaDzqdCv7tNWX7o2we/wHvXLyQv82LMPa6vwf3D+l80i0lMts5U5Bzno7g7
         qUYAqADGvMVEWWT/xtUpNzUNYJ5r1pGBeFlUtJZofJGRBxXb1LSJM7mSAPntiiLnQMaH
         kwltf5Y+aIGlHsFnSb91NwYOBiH4ip3sZqMnmmKXIUOvEfeGY1As01y8GadxE9Nkuw5Y
         IW1BaS/chDswbbvARczcHJJnYS09kTDLYo8yGl8lW/Ol7KbWMHAgjv4lnNWYw971tJjS
         O35Q==
X-Gm-Message-State: APuU4Z+TzKU62GYGTS7NOBYkkGv+/wSV5DuGbKSEuPnwVbOP5Sd5dTqD
	RaTvufynTF84im5UjWcX4sAmT0+quBEkt1mauMrx/Os74R3D0i+NZg6FPUQiObDM
X-Gm-Gg: AZFdTZcDaL2HmmMFlVFIcg2M7JOfvRc94XRFOn+xkzVDB4/j2Wf/CuyzFpCG9k1GtGB
	yUxiWlRtefB9oyLFkqVxny59LWPrWtrgfptRM37+U36v5uzVni8dzfCuIG6XJa+N6UOxZ1vQpWk
	XVZzeLhnMT08ypaaQkr/uzLcIStP/YrDw0VOYM2NmI6ZcTVirgCzvd7D57JBK1FD1yGlfF4Q+/k
	Xh4eL0e6fDrXSEVN9sFMHnaAM2nnyrHqBcXFiZLZhqk0Qym/eTIruytApaBTT4EiekiKzsHgI5z
	PHxLGGNRFYEaB5hjTkQdFUQtTLLYjmkXUSZx9wkUy+oSG6UYsDhnTqcR3uxqjwkJwvby6BbBesD
	MuZkUeH1yqhPX78LiPgBGHhUftYZ5YqCR0WMb0aGMhnzdaJDIO+0EsGbFUNXS5exm/P5mz4SXWc
	i/8WNE0JBkNHr7X+RVLq3TffeQfp9Hmi22G1V4iMM+RM2Eplmz5HYQ2hYWDvWEGSHPO6axeerYF
	sNpWt1n+B2qNrVa5+mxeMYMfNuK7viNmSX6kQu48qryfuiXe2fiZCA2aZEmqJV6zQauZFCHq446
	IYs0j19JmORefCug+7TKjGFcZPSLUn57JmBUFf2Q3HI5KWY6BHJMCwDMOpccKmYtATyIA5ipf5Q
	u9k8EckXCOS+xNCIdTMrQMg==
X-Received: by 2002:a17:90a:d2c7:b0:3b1:21d9:4c3d with SMTP id 98e67ed59e1d1-3b41c9324bcmr40115251a91.39.1796296518954;
        Thu, 03 Dec 2026 03:15:18 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm3890436a91.12.2026.12.03.03.15.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:15:18 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-networking][blacksail][PATCH 20/95] weechat: upgrade 4.10.4 -> 4.10.5
Date: Fri,  4 Dec 2026 00:12:51 +1300
Message-ID: <20261203111406.4182597-20-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
References: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 11:15:27 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133910
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

- Security: fix decoding of incomplete color codes, which could remove
  the sender of an IRC message with a crafted message tag, and open the
  socket of a passive DCC receive only when the transfer is accepted.
- Fix loss or deletion of secured data with /secure decrypt and on reload
  of sec.conf.
- Fix crashes when /plugin or /upgrade is run by a script, or a script
  is unloaded while one of its functions runs.
- IRC CTCP and xfer (DCC) fixes.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 026b0f7f0d3ffcaced3dbc0999689353af4e63a5)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../weechat/{weechat_4.10.4.bb => weechat_4.10.5.bb}            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-networking/recipes-irc/weechat/{weechat_4.10.4.bb => weechat_4.10.5.bb} (95%)

diff --git a/meta-networking/recipes-irc/weechat/weechat_4.10.4.bb b/meta-networking/recipes-irc/weechat/weechat_4.10.5.bb
similarity index 95%
rename from meta-networking/recipes-irc/weechat/weechat_4.10.4.bb
rename to meta-networking/recipes-irc/weechat/weechat_4.10.5.bb
index 9d2b314ddd..a0bdcd689d 100644
--- a/meta-networking/recipes-irc/weechat/weechat_4.10.4.bb
+++ b/meta-networking/recipes-irc/weechat/weechat_4.10.5.bb
@@ -8,7 +8,7 @@ DEPENDS = "zlib libgcrypt gnutls curl aspell zstd cjson gettext-native"
 
 SRC_URI = "https://weechat.org/files/src/weechat-${PV}.tar.xz"
 
-SRC_URI[sha256sum] = "9b67a869330f34498f08dcab49edc1c54e9a8af136188d30d5ed1fb8257106da"
+SRC_URI[sha256sum] = "1ad22c0ede147d952cf9eaa35a61c2327b05fb3d90b295234392559cb2f866ad"
 
 inherit cmake pkgconfig python3targetconfig
 
