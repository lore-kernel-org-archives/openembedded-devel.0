Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11776.1796296460373280368
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 03:14:20 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=OQwxUNTR;
 spf=pass (domain: gmail.com, ip: 209.85.216.53, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b59bcb3301so477339a91.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 03:14:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296460; x=1796901260; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=M90gDwwlViOj+ITzVsjjRYP0QKVrrv0gRLE7nxfW+sk=;
        b=OQwxUNTRVCitQUABy3scAKak2bLefJbU2VCyHQ2/t451AiruHEp+3oyuJqkkj2g285
         Fa+740engPi/KwI7mEtT2UtKSKtZjC7CUVrhHzf+wVogEkl+Dtcs/o19wtj5ps0CWqO7
         Iq48WowZbmi13J0pP+uCobPhsY7LKEQS0QCMq5y4yb955NafQ3Tdd1xmA6H8yyMHvojS
         SGovmSU4WUsad/frNXfbRxY0BWMzK+b+A9gYUxFkKXdemoHJm1vCUdJWV1OCBMKz07I7
         7nFAIOKnjBgQe8WhBf5UUkfWsZsLgI8fxnNZFzxtT3F9N3/3WugEOSC4EcRlLuaykor6
         cFjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296460; x=1796901260;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M90gDwwlViOj+ITzVsjjRYP0QKVrrv0gRLE7nxfW+sk=;
        b=HJJQZ5/jkZKlfLE64IKj9xnbaQOrCp2FvQ8gY1avmz11XQrkSr2Q3X+6RzexTHOL/T
         tQzKaSDEt5DvFPBEvGdDIynXI+JbtaCkwqqYxrFixTnnod+tfWa+24sVCcJeEqZdpqiT
         +2EOqv918N62ck2+1ESDd0VY595MKH0TrGK/bRwTivLzLWTLv7TNdjfV3m6/RcQMjHxe
         ptFTk3+Zv2TcEfmlq35ImwtUyFt9Rp18Z79yRgZu878VCa3iWNZ8HTp345pX6tnNgY+u
         hEpJH+XiSOCUF01OhcRariww0HsmxkYJ7KTeXE/qVxURivhGW9VklRvLWzOwK22ntUd+
         pfKA==
X-Gm-Message-State: APuU4Z91FU3tpBPAGIxqofcmKeZKIghb/tHE0PuYz3uQRWyginTTv5Q3
	Ifc1enJSOHe43cQH8p+L601/SxsmVwNa+vagIwWob60H8S5iqrRdg/D8eZbQmnfc
X-Gm-Gg: AZFdTZc8U3kIZZN6P7tBk1bBmSUjK+sTGZLjExe9qxLPptgbiNj0pTpM5WYs1nEtwd/
	zV5OJwZIH/W2OsuIVHW5CjVWrlpkO3os529C2M2ino0hH/CEHLtM1fcy+dMPgttL2y9jxaH2PH6
	cy+n+q32Hgca+kCqLH7lNvQVHuUMBeDbscyoehPy7lL47bOZx1yBy3WjAPWxI7SJz8YB9+RjNEw
	TXsDL6vNpRA5yT5fJjw+g9KFqb/fg1Myqaf/6bG20a0uocYay/YELJC7Gv0DNzsMoDNhfwJSNMQ
	H39fTdYhcc46iNV0KD3cBY+F6AqjkWonEwH3gVO8E5AZnaZtpki9J9VwV5j3hFfSh+TeICNmWWu
	Eu8mnTZCJ+QFVffCyrrIAudv11QaVbdw0oQp448hxha/VL/21uTNWndFbaaapaF04XjWhZw2uXJ
	D0E3Qmel+OIFmVk1MGKuh+C5lVPFx4SDqZ5/owaOnvfMggheu3F7o9pRywXJfYC2VkgEOXE435A
	mcCwExySKfk8S4hrYNaSNcDbHpn1MPHUEGhyDoDvZZr4Xui9bd7yDqF/CuUDVwtWXvCOYgHh9AH
	V9TpIpVI0E4F4HCBLIJbgt6HjB6Ap6prE+CwFKWiWXEnt75Cf/zyx7mifjzcGHGdMjKGJTa3om6
	f+x+P6zwKIYQ8+6B8P+9sBQ==
X-Received: by 2002:a17:90b:56ce:b0:3b0:9409:6969 with SMTP id 98e67ed59e1d1-3b5cb697781mr1053455a91.19.1796296459596;
        Thu, 03 Dec 2026 03:14:19 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm3890436a91.12.2026.12.03.03.14.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:14:19 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Markus Volk <f_l_k@t-online.de>,
	Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-gnome][blacksail][PATCH 1/95] eog: upgrade 50.3 -> 50.4
Date: Fri,  4 Dec 2026 00:12:32 +1300
Message-ID: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 11:14:36 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133891
Content-Type: text/plain; charset="utf-8"

From: Markus Volk <f_l_k@t-online.de>

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Markus Volk <f_l_k@t-online.de>
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 759580fea8d9c5aa35d83ece7e62a49735f11fcb)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 meta-gnome/recipes-gnome/eog/{eog_50.3.bb => eog_50.4.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-gnome/recipes-gnome/eog/{eog_50.3.bb => eog_50.4.bb} (90%)

diff --git a/meta-gnome/recipes-gnome/eog/eog_50.3.bb b/meta-gnome/recipes-gnome/eog/eog_50.4.bb
similarity index 90%
rename from meta-gnome/recipes-gnome/eog/eog_50.3.bb
rename to meta-gnome/recipes-gnome/eog/eog_50.4.bb
index 21c6853a69..e15abb45fd 100644
--- a/meta-gnome/recipes-gnome/eog/eog_50.3.bb
+++ b/meta-gnome/recipes-gnome/eog/eog_50.4.bb
@@ -23,7 +23,7 @@ inherit gnomebase pkgconfig gsettings gobject-introspection gettext mime-xdg fea
 # FIXME: whilst eog uses libpeas <2, g-i is needed. This can be removed when libpeas2 is used.
 REQUIRED_DISTRO_FEATURES = "opengl gobject-introspection-data"
 
-SRC_URI[archive.sha256sum] = "37280cd3874c6f219012b219f9f2c83bd88d750bf25f05bc7f742f41018466f4"
+SRC_URI[archive.sha256sum] = "db9a11ebad2fb1e5199c529d0eab8e566bd2d5138585ac467e5f6752206486c9"
 
 PACKAGECONFIG = "${@bb.utils.contains('DISTRO_FEATURES', 'x11','cms', '', d)}"
 
