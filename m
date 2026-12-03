Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11795.1796296500908002039
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 03:15:00 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=SIoYUIx9;
 spf=pass (domain: gmail.com, ip: 209.85.215.170, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-cde1479f76fso7587133a12.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 03:15:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296500; x=1796901300; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T8DW0VQ3X4YdBfVTIjqfsQvJyWfoiudqrekbtHH2dH4=;
        b=SIoYUIx9p7ZRhXnrcV4m0bIs7t5javNMgv++rESUyNyJ01g5egp6lzahR+16uUcOxU
         9bTPNC/n4ALxkYFZwe2h5UKnC/1EEE1qbEtYtw2hJ3NGST/o2fZH9Xpf94Oh9Q3KjRXh
         tWsD+L6KK1Ga7WLyfW9o0hB4tNf05NcpmwGxhagouPujAXyhLiog37tDG2/HCi4JdygZ
         cXYJzypBp+NGU8eZwYKl7nzz3FMQujtCEyUw9RKEjamfNNeCsaOCn0YXl/vaCX9QoxjW
         n/LOwvmLPsMsG9Q8VBUB5SQwTEO+WyyfQxt3gVSCeyNu9xEq94x6+0XF8cSlVOI/mzvG
         9vXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296500; x=1796901300;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=T8DW0VQ3X4YdBfVTIjqfsQvJyWfoiudqrekbtHH2dH4=;
        b=BhaFJbUtRjd2LaEkxhVzvy0JrnIt4nAPDhA1BEwrZZhHcZShVx1ln2HKAPaH+EGF1F
         YZ6+m08dHaBHw/G3fhbAukFhMmeVH1j1lVcSeaV9zu6bPbzjb/B2L5X4McIUocwALGRQ
         j9rjCf+t4l4VYUOJlYZYp+JSFD5YWRjemvYAtDJ5IZne0QqgfnTJ1XSumAZdtIVYcNPH
         9eoZQH1HkLkCDpAIg3mjfIbWoSV7q3BaYvzPrA6/Bi/ZYDscenRAByKBd3trlc6UqQ7I
         2Wwzp/Bk7okXGAabluegjCS4j/ZTu+KwyrAZ5huW5gXFxPI5h0N2P2aOlJP6fmzKb/wX
         uDLg==
X-Gm-Message-State: APuU4Z8SRlvZFMiwiBObP27zwycdWCMNScerYS5BA2NS2Zjz0TimXleK
	8pHtoIW+6Ncthg3KL6j54rfZ7piGrJHwoE3eK97Qo9bt0JwUYpbid4XJ8FLrXoIP
X-Gm-Gg: AZFdTZe9sQyN0W1BCrqn+57phfpKzDThAL38Vh68HGfqrt8K7DC5RYzoWUteYXb6Std
	BTCC4zwGfkV3sYIm5Hyt6xjrKNevKx7rmd6Mk8fUYNNw1OP8T1G4C0jVC57GbGvJUGloCIyWiOa
	iF9+Ltoevu5aPE11nDRbVJgLRXA1600KtrPymf9nQEyOflY2reumX6upfsOIBql58YLvg2hGgnN
	YQiTLwJx0TIwoaHOXK81jluymASrHR9u9peEGkbCU89YiNuOR51nrrZ0dNZtrCwK9Vld5/mVVH8
	6lS31GbwBaIjtjqT+rsWEP238JijrDRUbDYIi1gBPrY32+Y3eoF9wNgdu+iNmQDaqXqACwI0to0
	x605wUJcWKAXUNm0eGA0zQYwPRBsBG6iVRsHpZCHr/s6Gh2huEKZ5pnloLN+n4wke4liLy7mmPW
	0HtPbpypSCrUZVLCVSxq9hhl5g9WEv3eHxDOK0pnfq3YBnVWHX8rvskDcuTu3aNOWuHZp+HUHdU
	BuTL4t/VhsrahPaLdrIVlUR1w9CEAR7x0nAZq+BmlCIJy+c4gTvhC2QW33By54YbL22muW0zVHH
	wL0o7JnsOH2tHuwBao8/bcPcvF0egl1gP9ZtlUfF0ujkbB7fUFEQKh1+tmrNM4HC3jWJEjyVAwF
	DkiTYED4FKnM8DHBA3jUilg==
X-Received: by 2002:a17:90b:390e:b0:3b4:fcba:8f7d with SMTP id 98e67ed59e1d1-3b4fcba9627mr29384304a91.29.1796296500357;
        Thu, 03 Dec 2026 03:15:00 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm3890436a91.12.2026.12.03.03.14.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:15:00 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>,
	Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [oe][meta-multimedia][blacksail][PATCH 14/95] openh264: upgrade 2.6.0 -> 2.7.0
Date: Fri,  4 Dec 2026 00:12:45 +1300
Message-ID: <20261203111406.4182597-14-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
References: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 11:15:07 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133904
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Changelog:
https://github.com/cisco/openh264/blob/v2.7.0/RELEASES

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 61effc2777424309d3d2837c16703dcf4e1043ce)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../openh264/{openh264_2.6.0.bb => openh264_2.7.0.bb}        | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)
 rename meta-multimedia/recipes-multimedia/openh264/{openh264_2.6.0.bb => openh264_2.7.0.bb} (86%)

diff --git a/meta-multimedia/recipes-multimedia/openh264/openh264_2.6.0.bb b/meta-multimedia/recipes-multimedia/openh264/openh264_2.7.0.bb
similarity index 86%
rename from meta-multimedia/recipes-multimedia/openh264/openh264_2.6.0.bb
rename to meta-multimedia/recipes-multimedia/openh264/openh264_2.7.0.bb
index b210454efd..33f6301df6 100644
--- a/meta-multimedia/recipes-multimedia/openh264/openh264_2.6.0.bb
+++ b/meta-multimedia/recipes-multimedia/openh264/openh264_2.7.0.bb
@@ -11,9 +11,8 @@ DEPENDS = " nasm-native"
 
 inherit meson pkgconfig
 
-SRCREV = "19120fcb8f89b16126e9cfee096b2f0751554fdc"
-BRANCH = "openh264v${PV}"
-SRC_URI = "git://github.com/cisco/openh264.git;protocol=https;branch=${BRANCH} \
+SRCREV = "1bca62311e447fd9c39fc93de2c4b96cd5ce971c"
+SRC_URI = "git://github.com/cisco/openh264.git;protocol=https;branch=master;tag=v${PV} \
            "
 
 COMPATIBLE_MACHINE:powerpc64le = "null"
