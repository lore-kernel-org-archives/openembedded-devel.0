Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3917.1797998937801555809
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 20:08:57 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=J+Ntsp63;
 spf=pass (domain: gmail.com, ip: 209.85.214.178, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f7726a6457so7279465ad.2
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 20:08:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797998937; x=1798603737; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KJnu1Mom0aK/9J37BEoT0Q6l7B5my9AFbsPDQnD3q9s=;
        b=J+Ntsp63Ofzpl2iqA2d+nV8ZOcXbK5MyBUaRKaP/vBH1BTViIjbkqYgLq36uXTyTbO
         TtJ89eGNiGIA8MBFK3n6rWTU4vf52iZnot87qeO45BMXMf8QQy3OCz+qRSuaTEdNPXxI
         wQJhB9wakRcfU3zuVJ1z3vfMNcxiR/1bpgdejjvRWKLK1kKz079fprm+Al37WWDl9cnw
         zJpdnxOh1iK7e0FHD6aqjr/UlH426JwAGe193u4sISRGnme2Awg597zWWggkbR3nZIn9
         cLW+b8nKQkrXSWjRoMOP2F/wrifNWzjvZoAhGxgqyVSHO48j5uxJ58kyAjvkuppXF02K
         9XTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797998937; x=1798603737;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KJnu1Mom0aK/9J37BEoT0Q6l7B5my9AFbsPDQnD3q9s=;
        b=af469wNqqJ99/dEpk8GaCZt/se8Zn9iadgfasKXW6iozqn4X8GtyMzh+4D3ErqjOof
         zmMWbYX85O02iLW34h026LSlINluLdwkEAPxUTUDhGDz1r7At09L8LMNsA3U66MQyHpH
         gpSnqORHucPoVwDYVVNqsmOwKmfz/rZO7cppOZOu/Kpd2AYNjBZQ5IZ1w8oIO02kEhbN
         0CPVswtynXPermuwbjoQmEhPknwvdfU6u94LxQMURsuJ0Y8r68uBwJn2vIg8IAc4KTxu
         ijgLum9O7euBGU02KJA+blLEKJOYfh66C0HMpg9KC0hi8iQSsYvvxoYREaw8K9Kg0TFT
         o22w==
X-Gm-Message-State: AB4q+uGvs+vW177jwnn4Pwfy1M8JL0qngj5eAt3kmCoT8n81gGLWLUS5
	DmOxFKk5kfjVEYVENSTx96WlJZIP5KrW4Jt4P58Sx/xQp0uDW3+16yDs4YZkjg==
X-Gm-Gg: AZFdTZesGyos0lTnxuftv50TzR55o4oN4VHYVVdk5FZwkiFnxrA/EAdmhVGxuMvSE/9
	s1yUyQmcvIRovU96aDL1NCBqzF8cyIW2Xh5+hY0Ft3wQ9wlqA4kLn7nWldVHFP1mVJasqhW8tPE
	xx0g2EmmbqgQq0UvkZSOaux61tDb7l6/s1djCzfB84eeMaDUY7iok832XT5sjA4oCEic8IsmJlV
	zuTz2kU33fI8v/vIgORsCYrovZEFR4Zsn7aLmZbwE939FTru2hpX+SHcgmQPApBskouRH7KS50w
	pguhKawdPDekm+AOaEgiUJHUpvJtAuDXOKwniByK0vJ34vUGhvYuAnX+jpxWT1wWWBGcYUr8bAT
	d78jyVXnsTPEDF/KM5WPWATvlSvhgHh8a+lqyFJYya7oBUsXXxKJHLI2AFZF02nwagSS1vAQ2du
	00dO3p6KNEeWfWBfrFeStbB8qnbShXO8Bi71mJstO3ugtE3wlwEivdyaXSHidO0IXdOKjTCIYK7
	HxSUqLzeAaNkQhf3msSLUsh/eRUgNNnZJTrWOGCwG2+aBV4cbtGnPfXiQyLqIcJmiprEvpirHIR
	G0Qe4jwUM8BwFglDlTxKeGJM+HQr6ULxSVsLQiAdOd7AqwDcTHjAPqHz2wLezNYYtgEYt+Ohb3/
	lqJi3ttipSJgKn2BvT1ew59rvU0rp8zyK0S+DKvQrupKeeg==
X-Received: by 2002:a17:902:d48d:b0:2f7:2f2e:429c with SMTP id d9443c01a7336-2f772300132mr40561465ad.51.1797998937221;
        Tue, 22 Dec 2026 20:08:57 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.17])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a50fcf3sm81808485ad.52.2026.12.22.20.08.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 20:08:56 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][blacksail][PATCH 26/39] v4l2rtspserver: Upgrade 0.3.13 -> 0.3.14
Date: Wed, 23 Dec 2026 17:07:20 +1300
Message-ID: <20261223040733.814184-26-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223040733.814184-1-ankur.tyagi85@gmail.com>
References: <20261223040733.814184-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 04:09:06 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134919
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

- HTTP server hardening: reject paths containing "..", more request
  validation
- Log an error when a frame is corrupted; JPEG precision fix
- libv4l2cpp submodule updated
- The version is now taken from the CMake VERSION variable instead of
  the V4L2RTSPSERVER_VERSION environment variable, so pass -DVERSION
- When linking OpenSSL, zlib, libzstd and jitterentropy are added if
  found (for static libcrypto builds)

Add UPSTREAM_CHECK_GITTAGREGEX for the vX.Y.Z tags.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 5a2e261c843078afbbc74ec8a0ad3e869869c149)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../{v4l2rtspserver_0.3.13.bb => v4l2rtspserver_0.3.14.bb}  | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)
 rename meta-oe/recipes-multimedia/v4l2apps/{v4l2rtspserver_0.3.13.bb => v4l2rtspserver_0.3.14.bb} (82%)

diff --git a/meta-oe/recipes-multimedia/v4l2apps/v4l2rtspserver_0.3.13.bb b/meta-oe/recipes-multimedia/v4l2apps/v4l2rtspserver_0.3.14.bb
similarity index 82%
rename from meta-oe/recipes-multimedia/v4l2apps/v4l2rtspserver_0.3.13.bb
rename to meta-oe/recipes-multimedia/v4l2apps/v4l2rtspserver_0.3.14.bb
index 93e0d62878..c87b749448 100644
--- a/meta-oe/recipes-multimedia/v4l2apps/v4l2rtspserver_0.3.13.bb
+++ b/meta-oe/recipes-multimedia/v4l2apps/v4l2rtspserver_0.3.14.bb
@@ -3,7 +3,8 @@ LICENSE = "Unlicense"
 LIC_FILES_CHKSUM = "file://Unlicense.txt;md5=d88e9e08385d2a17052dac348bde4bc1"
 
 SRC_URI = "gitsm://github.com/mpromonet/v4l2rtspserver.git;branch=master;protocol=https;tag=v${PV}"
-SRCREV = "fafc8cbd1c93bf0f7453efa8b7718c68941fd5eb"
+SRCREV = "76dc5b91b2e0190ecec1960994415aa924a5a079"
+UPSTREAM_CHECK_GITTAGREGEX = "v(?P<pver>\d+(\.\d+)+)$"
 
 inherit pkgconfig cmake systemd
 
@@ -15,8 +16,7 @@ PACKAGECONFIG[log4cpp] = "-DLOG4CPP=ON,-DLOG4CPP=OFF,log4cpp"
 PACKAGECONFIG[systemd] = "-DSYSTEMD=ON,-DSYSTEMD=OFF,systemd"
 
 # Keep CMake from running "git describe", Hand it the version instead.
-EXTRA_OECMAKE += "-DCMAKE_DISABLE_FIND_PACKAGE_Git=ON"
-export V4L2RTSPSERVER_VERSION = "${PV}"
+EXTRA_OECMAKE += "-DCMAKE_DISABLE_FIND_PACKAGE_Git=ON -DVERSION=${PV}"
 
 SYSTEMD_SERVICE:${PN} = "${@bb.utils.contains('PACKAGECONFIG', 'systemd', 'v4l2rtspserver.service', '', d)}"
 # The unit streams /dev/video0 to the network; let the image opt in.
