Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9396.1796284346240701443
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 02 Dec 2026 23:52:26 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=aADoM4S7;
 spf=pass (domain: gmail.com, ip: 209.85.215.174, mailfrom: raj.khem@gmail.com)
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-cddc597d062so8299566a12.3
        for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 23:52:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796284346; x=1796889146; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LK326Ssz3K7K50h8Mv3LHRXTOuPIIEch5OciA8FMmUY=;
        b=aADoM4S75arqN64isho/xCfgCDaIlfkSGjvMgsj/bqN4Qp/Eda7fnPf0NwYDtOgNqM
         kcf+x4O/TmTaONSiCu4DlP/WUvaCZPu09JFi+WKwqripR9zAx1P0ZFbSLDuYqOnpbR/L
         wGu5W2dMFt9kNfIPEHIp8PZ0wYERf0w0YgPNDVAgmd2Jeq79zF3pjDRe5rKHurr0LW2h
         xL9Iqkpimh8AnosAdiLhSr+6gm0T6PIPo0G7jRSlhUqqk+wmsqJg7Rqdxs/JXo20ag8I
         yNZYCV4MzqgdFUFvSQFryEHbVIBXT4oIwQwTv9+Lk4iTEy8BdnZkDTcYpXykbIwG5FNt
         L/3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796284346; x=1796889146;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LK326Ssz3K7K50h8Mv3LHRXTOuPIIEch5OciA8FMmUY=;
        b=n17GUEvNKK8mp209D9WLMiFGHjtrfhDTRiQXR3IV5vmYcrGCZtPTwyNDfOS1uoECgc
         MY1W3YRJjAT1KzxfLe147rKny20fkBFLLH9hr/z4oq3BuCzgHaAOtvgOgroabrjTKZaW
         SjdRgtPE3ZfmDRJWB+x1zDz0tlgs5jAj34PwI3rJ4L6QhyVCi5BRMIg8m2oGOCzSr5C0
         tUcdGxJurwgdul5/qN1iA+K4zWaWlSW/1df+93VTrvCPTFVB2bw5DLNzc1j85TtNtwt5
         ALbFwV+PwJksxic+TGXc7zRzbCK9o1Fre+ugoQtl+Du4A1WsgAPQlFoy4wz4U35mS6qb
         aWMQ==
X-Gm-Message-State: APuU4Z/4VRNGETUH0WTbIQrjnxcl+TVxQ/eG4rJ+ghcXKAxE5mOMT1Og
	NHNEEvMRRPizYZ+BeInzZnGFaVdOJk+0QlLu3daxc0a2I8AqkVnFwvbb/msVDEFK
X-Gm-Gg: AZFdTZezRsMmM3m4N2U8oIJqmIE3IzvYCuCmx1zylLFSiiwiACoOXBg/sGL6jpw1rS9
	R0ASLCHgsdLq7BZA5qyB5gF4fDCMe4nnR9RvKEq7BgcL2dQN6QZf/EN7yFjFBO1/Iai/Lt+J/8u
	WPVrVDj6nTBT+g8sXfv6On5l2OXLGsCWKDEb9lCGub2JwbyS3B2XFAnNcm9TdxaEtJvefiQUkMB
	vTSeUMeqBiMCXkLJw3P2Tv3Imc0CMcQNMgdWc7LPlpu4y7adgeiBoFr+c52mbligdhl/8Bsh290
	4o+uaH70xoHzkH/6vwzKu31SwociLf4K4lpJMSuti3MF1zG7he5pg8OSZb4I0onmTwOAandCU1T
	Ew/CeNhA3xp0eZJa6OYuKjBt1mOPmDeCMp0nT6uOgCDQkbCPZAZnOr36qPrHLullQ0sbdOtWMrQ
	h232/RdqrC3/4zoplmTVYZdZrtuzs1JyiRrwBm5b6DA1pD4JzB+lpkyk1QuhAbLhAMi+NG39D4/
	ZROoKi0EZv2RtURM4UxvQ2gaVzY/dss42Fik2JLQCk+k4Ar5Eq6srWbdXGRm1AT8f6AQdOYdsw0
	QsCtyG0dMm3lF+oECfdwwuzoHJy9oDtuYuU8WbRYioHF//PNY9ukbcjUcGRL/bPBS/GnFR078Dl
	jZayF/UzBNHccy014ykpUZMqQ1UAwh0kOlU1MpwBF0SarXtYAXlWTXkfmLcqzglOdK3uPI8dUHc
	ai4PU1eJtFcSc2fx8fY2MWa5dETP0wG6XkbcYMUT2/kYA6D1ySCfOIQXZhXM4e1ctC6TbP93l9C
	IEL7yPVoQnlcsaAzKIke8HKt8kkF5j/GL6kyk6bZ+tV5NyxwFg9qCaXHiueA01Aj2yG5IKep2o0
	3FUhhtAwv3yX2khlIKk1lGVNXg==
X-Received: by 2002:a17:90b:1dcd:b0:3b0:968f:fdef with SMTP id 98e67ed59e1d1-3b41c9758d8mr46145846a91.49.1796284345595;
        Wed, 02 Dec 2026 23:52:25 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b50234fb25sm18345815a91.2.2026.12.02.23.52.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 23:52:25 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-networking][PATCH 5/5] tgt: Upgrade 1.0.98 -> 1.0.99
Date: Wed,  2 Dec 2026 23:52:18 -0800
Message-ID: <20261203075218.3404567-6-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203075218.3404567-1-khem.raj@oss.qualcomm.com>
References: <20261203075218.3404567-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 07:52:27 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133883
Content-Type: text/plain; charset="utf-8"

- iscsi: Reject an Extended CDB AHS with a zero length, which led to a
  negative length used in memmove() and heap corruption.
- sbc, ssc: Do not write the mode sense header past the input buffer;
  a MODE SENSE with allocation length 0 crashed tgtd.
- ssc: Implement tell and seek for tapes and tidy up the LOCATE and
  READ POSITION handlers.

Add tag=v${PV} to SRC_URI and an UPSTREAM_CHECK_GITTAGREGEX matching
the vX.Y.Z release tags.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../recipes-extended/tgt/{tgt_1.0.98.bb => tgt_1.0.99.bb}   | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)
 rename meta-networking/recipes-extended/tgt/{tgt_1.0.98.bb => tgt_1.0.99.bb} (95%)

diff --git a/meta-networking/recipes-extended/tgt/tgt_1.0.98.bb b/meta-networking/recipes-extended/tgt/tgt_1.0.99.bb
similarity index 95%
rename from meta-networking/recipes-extended/tgt/tgt_1.0.98.bb
rename to meta-networking/recipes-extended/tgt/tgt_1.0.99.bb
index c4ceb6a76a..689e9a0c83 100644
--- a/meta-networking/recipes-extended/tgt/tgt_1.0.98.bb
+++ b/meta-networking/recipes-extended/tgt/tgt_1.0.99.bb
@@ -4,9 +4,11 @@ LICENSE = "GPL-2.0-only"
 LIC_FILES_CHKSUM = "file://scripts/tgtd.spec;beginline=7;endline=7;md5=21c19ea7dad04648b9c2f791b6e29b4c"
 DEPENDS = "sg3-utils libaio"
 
-SRCREV = "4922507af70c65e4c6e35489f1651f841d01ebaf"
+SRCREV = "1741756aa244834bb67ddf2e7882f165d27b2d5c"
 
-SRC_URI = "git://github.com/fujita/tgt.git;branch=master;protocol=https \
+UPSTREAM_CHECK_GITTAGREGEX = "v(?P<pver>\d+(\.\d+)+)"
+
+SRC_URI = "git://github.com/fujita/tgt.git;branch=master;protocol=https;tag=v${PV} \
 	      file://0001-Correct-the-path-of-header-files-check-in-Yocto-buil.patch \
         file://0001-usr-Makefile-WARNING-fix.patch \
         file://usr-Makefile-apply-LDFLAGS-to-all-executables.patch \
